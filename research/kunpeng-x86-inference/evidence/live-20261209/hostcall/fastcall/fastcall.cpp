// Fast entry points for the two operators that a w8a8 quantized linear layer calls on NPU.
//
// Why: on NPU, `torch_npu.npu_dynamic_quant(x, dst_type=...)` goes through the generic custom-operator
// path on every call (Python OpOverload -> pybind11 -> schema parsing -> IValue stack -> dispatcher).
// That path costs about 9 us (dynamic quant) and 13 us (quant matmul) per call on a Kunpeng 920 host,
// against about 2 us for the same operators called from C++ through a pre-resolved typed handle.
// The operators themselves are not changed; this file only removes the per-call parsing.
//
// Build with -DKP_FAKE_OPS to exercise the same code against empty mock operators on CPU
// (no NPU card needed); see verify_fastcall.py.
#include <torch/extension.h>

#include <ATen/core/dispatch/Dispatcher.h>
#include <torch/csrc/Exceptions.h>
#include <torch/csrc/autograd/python_variable.h>
#include <torch/csrc/utils/python_numbers.h>

#include <memory>
#include <optional>
#include <string>
#include <string_view>
#include <tuple>
#include <utility>
#include <vector>

namespace {

using at::Tensor;
using OptTensor = std::optional<Tensor>;
using OptInt = std::optional<int64_t>;
using OptList = c10::OptionalArrayRef<int64_t>;  // the type of `int[]?` in a registered signature

// The string argument type that the operator was registered with (checked by the dispatcher).
#ifdef KP_FAKE_OPS
using StrArg = std::string;
#else
using StrArg = std::string_view;
#endif

using DynamicQuantFn = std::tuple<Tensor, Tensor>(const Tensor &, const OptTensor &, const OptTensor &,
                                                  OptInt, StrArg, double);
using QuantMatmulFn = Tensor(const Tensor &, const Tensor &, const Tensor &, const OptTensor &,
                             const OptTensor &, const OptTensor &, OptInt, OptInt, OptInt, OptInt,
                             OptInt, OptList, const OptTensor &);

struct Handles {
    c10::TypedOperatorHandle<DynamicQuantFn> dynamic_quant;
    c10::TypedOperatorHandle<QuantMatmulFn> quant_matmul;
};
std::unique_ptr<Handles> g_handles;

#ifdef KP_FAKE_OPS
// ---- mock operators (same schemas as torch_npu 2.10.0.post7), empty kernels that record their args ----
Tensor g_out1, g_out2, g_out2_3d;
std::vector<std::string> g_calls;
bool g_record = true;

std::string opt_int(OptInt v) { return v ? std::to_string(*v) : "none"; }

std::tuple<Tensor, Tensor> dynamic_quant_cpu(const Tensor &x, const OptTensor &, const OptTensor &, OptInt dst,
                                             std::string mode, double max) {
    if (!g_record) {
        return {g_out1, x.dim() == 3 ? g_out2_3d : g_out2};
    }
    g_calls.push_back("dynamic_quant x=" + std::to_string(reinterpret_cast<intptr_t>(x.data_ptr())) + " dst=" + opt_int(dst) + " mode=" + mode +
                      " max=" + std::to_string(max));
    return {g_out1, x.dim() == 3 ? g_out2_3d : g_out2};
}

Tensor quant_matmul_cpu(const Tensor &x1, const Tensor &x2, const Tensor &scale, const OptTensor &offset,
                        const OptTensor &pertoken, const OptTensor &bias, OptInt out, OptInt x1d, OptInt x2d,
                        OptInt psd, OptInt sd, OptList groups, const OptTensor &yscale) {
    if (!g_record) {
        return g_out1;
    }
    auto p = [](const OptTensor &t) { return t ? std::to_string(reinterpret_cast<intptr_t>(t->data_ptr())) : "none"; };
    g_calls.push_back("quant_matmul x1=" + std::to_string(reinterpret_cast<intptr_t>(x1.data_ptr())) + " x2=" + std::to_string(reinterpret_cast<intptr_t>(x2.data_ptr())) +
                      " scale=" + std::to_string(reinterpret_cast<intptr_t>(scale.data_ptr())) + " offset=" + p(offset) + " pertoken=" +
                      p(pertoken) + " bias=" + p(bias) + " out=" + opt_int(out) + " x1d=" + opt_int(x1d) +
                      " x2d=" + opt_int(x2d) + " psd=" + opt_int(psd) + " sd=" + opt_int(sd) +
                      " groups=" + (groups ? std::to_string(groups->size()) : "none") + " yscale=" + p(yscale));
    return g_out1;
}
#endif

const Tensor &arg_tensor(PyObject *o, Py_ssize_t i) {
    if (!THPVariable_Check(o)) {
        throw std::runtime_error("argument " + std::to_string(i) + " must be a Tensor");
    }
    return THPVariable_Unpack(o);
}

OptTensor arg_opt_tensor(PyObject *o) {
    if (o == Py_None) {
        return std::nullopt;
    }
    return THPVariable_Unpack(o);
}

// torch.dtype objects arrive as their underlying integer, the same value the generic path passes.
int64_t arg_dtype(PyObject *o, Py_ssize_t i) {
    if (THPDtype_Check(o)) {
        return static_cast<int64_t>(reinterpret_cast<THPDtype *>(o)->scalar_type);
    }
    throw std::runtime_error("argument " + std::to_string(i) + " must be a torch.dtype");
}

void check_nargs(Py_ssize_t got, Py_ssize_t want, const char *sig) {
    if (got != want) {
        throw std::runtime_error(std::string("expected ") + sig);
    }
}

std::tuple<Tensor, Tensor> dynamic_quant(const Tensor &x, int64_t dst_type) {
    return g_handles->dynamic_quant.call(x, std::nullopt, std::nullopt, dst_type, "pertoken", 0.0);
}

Tensor quant_matmul(const Tensor &q, const Tensor &w, const Tensor &ws, const Tensor &ps,
                    const OptTensor &bias, int64_t output_dtype) {
    return g_handles->quant_matmul.call(q, w, ws, std::nullopt, ps, bias, output_dtype, std::nullopt,
                                        std::nullopt, std::nullopt, std::nullopt, std::nullopt, std::nullopt);
}

PyObject *py_dynamic_quant(PyObject *, PyObject *const *args, Py_ssize_t nargs) {
    HANDLE_TH_ERRORS
    check_nargs(nargs, 2, "dynamic_quant(x, dst_type)");
    auto out = dynamic_quant(arg_tensor(args[0], 0), arg_dtype(args[1], 1));
    return PyTuple_Pack(2, THPVariable_Wrap(std::get<0>(out)), THPVariable_Wrap(std::get<1>(out)));
    END_HANDLE_TH_ERRORS
}

PyObject *py_quant_matmul(PyObject *, PyObject *const *args, Py_ssize_t nargs) {
    HANDLE_TH_ERRORS
    check_nargs(nargs, 6, "quant_matmul(q, w, ws, ps, bias, output_dtype)");
    return THPVariable_Wrap(quant_matmul(arg_tensor(args[0], 0), arg_tensor(args[1], 1), arg_tensor(args[2], 2),
                                         arg_tensor(args[3], 3), arg_opt_tensor(args[4]), arg_dtype(args[5], 5)));
    END_HANDLE_TH_ERRORS
}

// The whole quantized linear layer (both operators) behind one Python -> C++ crossing.
PyObject *py_dynamic_quant_matmul(PyObject *, PyObject *const *args, Py_ssize_t nargs) {
    HANDLE_TH_ERRORS
    check_nargs(nargs, 6, "dynamic_quant_matmul(x, w, ws, bias, dst_type, output_dtype)");
    const Tensor &x = arg_tensor(args[0], 0);
    int64_t dst_type = arg_dtype(args[4], 4);
    auto [q, ps] = dynamic_quant(x, dst_type);
    bool need_unsqz = ps.dim() == 2;
    if (need_unsqz) {
        q = q.squeeze(1);
        ps = ps.squeeze(1);
    }
    Tensor out = quant_matmul(q, arg_tensor(args[1], 1), arg_tensor(args[2], 2), ps, arg_opt_tensor(args[3]),
                              arg_dtype(args[5], 5));
    if (need_unsqz) {
        out = out.unsqueeze(1);
    }
    return THPVariable_Wrap(out);
    END_HANDLE_TH_ERRORS
}

PyObject *py_not_implemented(PyObject *, PyObject *const *, Py_ssize_t) {
    Py_RETURN_NOTIMPLEMENTED;
}

#ifdef KP_FAKE_OPS
void init_fake() {
    g_out1 = at::empty({64, 5120}, at::TensorOptions().dtype(at::kBFloat16));
    g_out2 = at::empty({64}, at::TensorOptions().dtype(at::kFloat));
    g_out2_3d = at::empty({64, 1}, at::TensorOptions().dtype(at::kFloat));
    g_handles = std::make_unique<Handles>(Handles{
        c10::Dispatcher::singleton().findSchemaOrThrow("kpmock::npu_dynamic_quant", "").typed<DynamicQuantFn>(),
        c10::Dispatcher::singleton().findSchemaOrThrow("kpmock::npu_quant_matmul", "").typed<QuantMatmulFn>()});
}

PyObject *py_init(PyObject *, PyObject *const *args, Py_ssize_t nargs) {
    HANDLE_TH_ERRORS
    check_nargs(nargs, 0, "init()");
    init_fake();
    Py_RETURN_NONE;
    END_HANDLE_TH_ERRORS
}

PyObject *py_calls(PyObject *, PyObject *const *args, Py_ssize_t nargs) {
    HANDLE_TH_ERRORS
    check_nargs(nargs, 0, "calls()");
    PyObject *list = PyList_New(g_calls.size());
    for (size_t i = 0; i < g_calls.size(); ++i) {
        PyList_SetItem(list, i, PyUnicode_FromString(g_calls[i].c_str()));
    }
    g_calls.clear();
    return list;
    END_HANDLE_TH_ERRORS
}

PyObject *py_record(PyObject *, PyObject *const *args, Py_ssize_t nargs) {
    g_record = PyObject_IsTrue(args[0]) == 1;
    Py_RETURN_NONE;
}

PyMethodDef extra_methods[] = {
    {"record", (PyCFunction)(void *)py_record, METH_FASTCALL, nullptr},
    {"calls", (PyCFunction)(void *)py_calls, METH_FASTCALL, nullptr},
    {nullptr, nullptr, 0, nullptr},
};
#endif

PyMethodDef methods[] = {
    {"dynamic_quant", (PyCFunction)(void *)py_dynamic_quant, METH_FASTCALL, nullptr},
    {"quant_matmul", (PyCFunction)(void *)py_quant_matmul, METH_FASTCALL, nullptr},
    {"dynamic_quant_matmul", (PyCFunction)(void *)py_dynamic_quant_matmul, METH_FASTCALL, nullptr},
    {"init", (PyCFunction)(void *)
#ifdef KP_FAKE_OPS
                 py_init,
#else
                 py_not_implemented,
#endif
             METH_FASTCALL, nullptr},
    {nullptr, nullptr, 0, nullptr},
};

}  // namespace

#ifdef KP_FAKE_OPS
TORCH_LIBRARY(kpmock, m) {
    m.def("npu_dynamic_quant(Tensor input, *, Tensor? smooth_scales=None, Tensor? group_index=None, "
          "int? dst_type=None, str quant_mode=\"pertoken\", float dst_type_max=0.) -> (Tensor, Tensor)");
    m.impl("npu_dynamic_quant", c10::DispatchKey::CPU, TORCH_FN(dynamic_quant_cpu));
    m.def("npu_quant_matmul(Tensor x1, Tensor x2, Tensor scale, *, Tensor? offset=None, "
          "Tensor? pertoken_scale=None, Tensor? bias=None, int? output_dtype=None, "
          "int? x1_dtype=None, int? x2_dtype=None, int? pertoken_scale_dtype=None, "
          "int? scale_dtype=None, int[]? group_sizes=None, Tensor? y_scale=None) -> Tensor");
    m.impl("npu_quant_matmul", c10::DispatchKey::CPU, TORCH_FN(quant_matmul_cpu));
}
#endif

void init_handles() {
#ifdef KP_FAKE_OPS
    init_fake();
#else
    // Throws if an operator is missing or its schema does not match the function types above,
    // in which case the Python side keeps using the generic path.
    g_handles = std::make_unique<Handles>(Handles{
        c10::Dispatcher::singleton().findSchemaOrThrow("npu::npu_dynamic_quant", "").typed<DynamicQuantFn>(),
        c10::Dispatcher::singleton().findSchemaOrThrow("npu::npu_quant_matmul", "").typed<QuantMatmulFn>()});
#endif
}

PYBIND11_MODULE(TORCH_EXTENSION_NAME, m) {
    if (PyModule_AddFunctions(m.ptr(), methods) != 0) {
        throw std::runtime_error("PyModule_AddFunctions failed");
    }
#ifdef KP_FAKE_OPS
    if (PyModule_AddFunctions(m.ptr(), extra_methods) != 0) {
        throw std::runtime_error("PyModule_AddFunctions failed");
    }
#endif
    m.def("init_handles", &init_handles);
}
