import TL.STree
namespace TL
theorem chk_16 : (List.range' 16 4).all (nodeOK census 267 NN stree) = true := by decide +kernel
theorem chk_20 : (List.range' 20 4).all (nodeOK census 267 NN stree) = true := by decide +kernel
theorem chk_24 : (List.range' 24 4).all (nodeOK census 267 NN stree) = true := by decide +kernel
theorem chk_28 : (List.range' 28 4).all (nodeOK census 267 NN stree) = true := by decide +kernel
end TL
