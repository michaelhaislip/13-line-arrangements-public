import TL.STree
namespace TL
theorem chk_0 : (List.range' 0 4).all (nodeOK census 267 NN stree) = true := by decide +kernel
theorem chk_4 : (List.range' 4 4).all (nodeOK census 267 NN stree) = true := by decide +kernel
theorem chk_8 : (List.range' 8 4).all (nodeOK census 267 NN stree) = true := by decide +kernel
theorem chk_12 : (List.range' 12 4).all (nodeOK census 267 NN stree) = true := by decide +kernel
end TL
