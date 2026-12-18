import TL.STree
namespace TL
theorem chk_172 : (List.range' 172 28).all (nodeOK census 267 NN stree) = true := by decide +kernel
theorem chk_200 : (List.range' 200 61).all (nodeOK census 267 NN stree) = true := by decide +kernel
theorem chk_261 : (List.range' 261 57).all (nodeOK census 267 NN stree) = true := by decide +kernel
theorem chk_318 : (List.range' 318 59).all (nodeOK census 267 NN stree) = true := by decide +kernel
end TL
