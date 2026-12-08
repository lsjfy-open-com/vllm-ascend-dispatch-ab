// CPU-only CPython extension. The callers own all arrays and reuse them in the runner.
#define PY_SSIZE_T_CLEAN
#include <Python.h>
#ifdef __aarch64__
#include <arm_neon.h>
#endif
#include <stdint.h>
#include <string.h>

typedef struct {
    const int32_t *counts, *table;
    int64_t *positions, *query;
    int32_t *ids;
    Py_ssize_t rows, width;
} Arrays;

#ifdef SCALAR_ONLY
__attribute__((optimize("no-tree-vectorize")))
#endif
static int scalar(Arrays a, Py_ssize_t start) {
    for (Py_ssize_t i = start; i < a.rows; i++) {
        int32_t col = a.counts[i];
        if (col < 0 || col >= a.width) return 0;
        a.positions[i] = col;
        a.query[i] = 0;
        a.ids[i] = a.table[i * a.width + col];
    }
    return 1;
}

#ifdef __aarch64__
static int neon(Arrays a, int ahead) {
    const int64x2_t zero = vdupq_n_s64(0);
    Py_ssize_t i = 0;
    for (; i + 4 <= a.rows; i += 4) {
        int32x4_t col = vld1q_s32(a.counts + i);
        if (vminvq_s32(col) < 0 || vmaxvq_s32(col) >= a.width) return 0;
        if (ahead && i + ahead + 4 <= a.rows) {
            for (int k = 0; k < 4; k++) {
                Py_ssize_t row = i + ahead + k;
                int32_t c = a.counts[row];
                if (c >= 0 && c < a.width)
                    __builtin_prefetch(a.table + row * a.width + c, 0, 1);
            }
        }
        vst1q_s64(a.positions + i, vmovl_s32(vget_low_s32(col)));
        vst1q_s64(a.positions + i + 2, vmovl_high_s32(col));
        vst1q_s64(a.query + i, zero);
        vst1q_s64(a.query + i + 2, zero);
        for (int k = 0; k < 4; k++) {
            a.ids[i+k] = a.table[(i+k) * a.width + a.counts[i+k]];
        }
    }
    return scalar(a, i);
}

#endif
static PyObject *pack(PyObject *self, PyObject *args) {
    PyObject *objects[5];
    Py_buffer views[5] = {0};
    Py_ssize_t n;
    int mode;
    if (!PyArg_ParseTuple(args, "OOOOOni", &objects[0], &objects[1], &objects[2],
                          &objects[3], &objects[4], &n, &mode)) return NULL;
    if (mode < -1 || mode > 64 || n < 0) {
        PyErr_SetString(PyExc_ValueError, "unsupported mode or row count");
        return NULL;
    }
    int acquired = 0, ok = 0;
    for (int j=0; j<5; j++) {
        int flags = PyBUF_C_CONTIGUOUS | PyBUF_FORMAT | (j >= 2 ? PyBUF_WRITABLE : 0);
        if (PyObject_GetBuffer(objects[j], &views[j], flags) < 0) goto done;
        acquired++;
        Py_buffer *v = &views[j];
        int wide = j == 2 || j == 3;
        if (v->ndim != (j == 1 ? 2 : 1) || n > v->shape[0] ||
            v->itemsize != (wide ? 8 : 4) ||
            (wide ? (strcmp(v->format,"l") && strcmp(v->format,"q")) : strcmp(v->format,"i")) ||
            ((uintptr_t)v->buf % (size_t)v->itemsize) != 0) {
            PyErr_SetString(PyExc_ValueError, "expected aligned native int32/int64 contiguous arrays with adequate capacity");
            goto done;
        }
    }
    Arrays a = {views[0].buf, views[1].buf, views[2].buf, views[3].buf, views[4].buf, n, views[1].shape[1]};
    #ifdef __aarch64__
    ok = mode < 0 ? scalar(a, 0) : neon(a, mode);
#else
    if (mode >= 0) {PyErr_SetString(PyExc_ValueError, "NEON requires AArch64"); goto done;}
    ok=scalar(a,0);
#endif
done:
    for (int j=0; j<acquired; j++) PyBuffer_Release(&views[j]);
    if (PyErr_Occurred()) return NULL;
    return PyBool_FromLong(ok);
}

static PyMethodDef methods[] = {
    {"pack", pack, METH_VARARGS, "Fill a single-token decode batch. False requires full baseline recomputation."},
    {NULL, NULL, 0, NULL}
};
static struct PyModuleDef mod = {PyModuleDef_HEAD_INIT, "kp_decode", NULL, -1, methods};
PyMODINIT_FUNC PyInit_kp_decode(void) { return PyModule_Create(&mod); }
