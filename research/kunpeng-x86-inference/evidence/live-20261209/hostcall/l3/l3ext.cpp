// CPU-only measurement of the framework cost of one operator call.
//
// Two mock operators are registered with the exact schemas of the two operators that a
// w8a8 quantized linear layer calls on NPU (npu_dynamic_quant, npu_quant_matmul), but with
// empty CPU kernels. So every call costs only the Python -> torch -> dispatcher path,
// which is the part that does not depend on the card. The *_direct functions call the same
// operators from C++ through a pre-resolved typed handle (no schema parsing per call).
#include <torch/extension.h>

#include <torch/csrc/Exceptions.h>
#include <torch/csrc/autograd/python_variable.h>

#include <ATen/core/dispatch/Dispatcher.h>
#include <optional>
#include <string>
#include <tuple>

namespace {

using at::Tensor;
using Opt = std::optional<Tensor>;
using OInt = std::optional<int64_t>;
using OList = std::optional<at::IntArrayRef>;

// The mock kernels return tensors that were allocated once, so no allocator time is measured.
Tensor g_out1, g_out2;
int64_t g_last_dst = -1, g_last_out = -1;

std::tuple<Tensor, Tensor> dynamic_quant_cpu(const Tensor &, const Opt &, const Opt &, OInt dst,
                                             std::string, double) {
    g_last_dst = dst.value_or(-2);
    return {g_out1, g_out2};
}

Tensor quant_matmul_cpu(const Tensor &, const Tensor &, const Tensor &, const Opt &, const Opt &,
                        const Opt &, OInt out, OInt, OInt, OInt, OInt, OList, const Opt &) {
    g_last_out = out.value_or(-2);
    return g_out1;
}

}  // namespace

// Schemas copied from torch.ops.npu.<name>.default._schema (torch_npu 2.10.0.post7).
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

namespace {

const auto kDq = c10::Dispatcher::singleton()
                     .findSchemaOrThrow("kpmock::npu_dynamic_quant", "")
                     .typed<std::tuple<Tensor, Tensor>(const Tensor &, const Opt &, const Opt &, OInt,
                                                       std::string, double)>();
const auto kQmm = c10::Dispatcher::singleton()
                      .findSchemaOrThrow("kpmock::npu_quant_matmul", "")
                      .typed<Tensor(const Tensor &, const Tensor &, const Tensor &, const Opt &,
                                    const Opt &, const Opt &, OInt, OInt, OInt, OInt, OInt, OList,
                                    const Opt &)>();

}  // namespace

std::tuple<Tensor, Tensor> dynamic_quant_direct(const Tensor &x) {
    return kDq.call(x, std::nullopt, std::nullopt, static_cast<int64_t>(at::kChar), "pertoken", 0.0);
}

Tensor quant_matmul_direct(const Tensor &q, const Tensor &w, const Tensor &ws, const Tensor &ps,
                           const Opt &bias) {
    return kQmm.call(q, w, ws, std::nullopt, ps, bias, static_cast<int64_t>(at::kBFloat16),
                     std::nullopt, std::nullopt, std::nullopt, std::nullopt, std::nullopt,
                     std::nullopt);
}

// One Python -> C++ crossing for the whole quantized linear layer (two operator calls inside).
Tensor pair_direct(const Tensor &x, const Tensor &w, const Tensor &ws, const Opt &bias) {
    auto [q, ps] = dynamic_quant_direct(x);
    return quant_matmul_direct(q, w, ws, ps, bias);
}

// Floors: plain functions that do nothing, to see what a Python -> C++ crossing costs by itself.
Tensor noop5(const Tensor &, const Tensor &, const Tensor &, const Tensor &, const Opt &) {
    return g_out1;
}

void noop1(const Tensor &) {}

void init_outputs() {
    g_out1 = at::empty({64, 5120}, at::TensorOptions().dtype(at::kBFloat16));
    g_out2 = at::empty({64}, at::TensorOptions().dtype(at::kFloat));
}

// The same entry points written with the plain CPython calling convention instead of pybind11,
// to measure how much the pybind11 argument conversion itself costs.
const at::Tensor &arg_tensor(PyObject *o, Py_ssize_t i) {
    if (!THPVariable_Check(o)) {
        throw std::runtime_error("argument " + std::to_string(i) + " must be a Tensor");
    }
    return THPVariable_Unpack(o);
}

std::optional<at::Tensor> arg_opt_tensor(PyObject *o) {
    if (o == Py_None) {
        return std::nullopt;
    }
    return THPVariable_Unpack(o);
}

PyObject *fast_dq(PyObject *, PyObject *const *args, Py_ssize_t nargs) {
    HANDLE_TH_ERRORS
    if (nargs != 1) {
        throw std::runtime_error("dynamic_quant_fast(x) takes 1 argument");
    }
    auto out = dynamic_quant_direct(arg_tensor(args[0], 0));
    return PyTuple_Pack(2, THPVariable_Wrap(std::get<0>(out)), THPVariable_Wrap(std::get<1>(out)));
    END_HANDLE_TH_ERRORS
}

PyObject *fast_qmm(PyObject *, PyObject *const *args, Py_ssize_t nargs) {
    HANDLE_TH_ERRORS
    if (nargs != 5) {
        throw std::runtime_error("quant_matmul_fast(q, w, ws, ps, bias) takes 5 arguments");
    }
    return THPVariable_Wrap(quant_matmul_direct(arg_tensor(args[0], 0), arg_tensor(args[1], 1),
                                                arg_tensor(args[2], 2), arg_tensor(args[3], 3),
                                                arg_opt_tensor(args[4])));
    END_HANDLE_TH_ERRORS
}

PyObject *fast_pair(PyObject *, PyObject *const *args, Py_ssize_t nargs) {
    HANDLE_TH_ERRORS
    if (nargs != 4) {
        throw std::runtime_error("pair_fast(x, w, ws, bias) takes 4 arguments");
    }
    return THPVariable_Wrap(pair_direct(arg_tensor(args[0], 0), arg_tensor(args[1], 1),
                                        arg_tensor(args[2], 2), arg_opt_tensor(args[3])));
    END_HANDLE_TH_ERRORS
}

PyObject *fast_noop1(PyObject *, PyObject *const *args, Py_ssize_t nargs) {
    HANDLE_TH_ERRORS
    if (nargs != 1 || !THPVariable_Check(args[0])) {
        throw std::runtime_error("noop1_fast(x) takes 1 Tensor");
    }
    Py_RETURN_NONE;
    END_HANDLE_TH_ERRORS
}

PyMethodDef fast_methods[] = {
    {"dynamic_quant_fast", (PyCFunction)(void *)fast_dq, METH_FASTCALL, nullptr},
    {"quant_matmul_fast", (PyCFunction)(void *)fast_qmm, METH_FASTCALL, nullptr},
    {"pair_fast", (PyCFunction)(void *)fast_pair, METH_FASTCALL, nullptr},
    {"noop1_fast", (PyCFunction)(void *)fast_noop1, METH_FASTCALL, nullptr},
    {nullptr, nullptr, 0, nullptr},
};

PYBIND11_MODULE(TORCH_EXTENSION_NAME, m) {
    m.def("dynamic_quant_direct", &dynamic_quant_direct);
    m.def("quant_matmul_direct", &quant_matmul_direct);
    m.def("pair_direct", &pair_direct);
    m.def("noop5", &noop5);
    m.def("noop1", &noop1);
    m.def("init_outputs", &init_outputs);
    m.def("last_dtype_args", [] { return std::make_pair(g_last_dst, g_last_out); });
    if (PyModule_AddFunctions(m.ptr(), fast_methods) != 0) {
        throw std::runtime_error("PyModule_AddFunctions failed");
    }
}
