import TL.STree
namespace TL
theorem chk_8040 : (List.range' 8040 258).all (nodeOK census 267 NN stree) = true := by decide +kernel
theorem chk_8298 : (List.range' 8298 192).all (nodeOK census 267 NN stree) = true := by decide +kernel
theorem chk_8490 : (List.range' 8490 189).all (nodeOK census 267 NN stree) = true := by decide +kernel
theorem chk_8679 : (List.range' 8679 225).all (nodeOK census 267 NN stree) = true := by decide +kernel
end TL
