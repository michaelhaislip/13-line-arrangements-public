import TL.STree
namespace TL
theorem chk_128 : (List.range' 128 2).all (nodeOK census 267 NN stree) = true := by decide +kernel
theorem chk_130 : (List.range' 130 5).all (nodeOK census 267 NN stree) = true := by decide +kernel
theorem chk_135 : (List.range' 135 6).all (nodeOK census 267 NN stree) = true := by decide +kernel
theorem chk_141 : (List.range' 141 6).all (nodeOK census 267 NN stree) = true := by decide +kernel
end TL
