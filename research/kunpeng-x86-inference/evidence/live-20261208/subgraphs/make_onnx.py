"""An isolated SiLU subgraph with one dynamic input dimension, specialized by ATC."""
import onnx
from onnx import TensorProto as T, helper as h
x=h.make_tensor_value_info("x",T.FLOAT,["tokens",128])
y=h.make_tensor_value_info("y",T.FLOAT,["tokens",128])
graph=h.make_graph([h.make_node("Sigmoid",["x"],["s"]),h.make_node("Mul",["x","s"],["y"])],"silu",[x],[y])
model=h.make_model(graph,opset_imports=[h.make_opsetid("",13)])
model.ir_version=8
onnx.checker.check_model(model)
onnx.save(model,"silu.onnx")
