import TL.STree
namespace TL
theorem chk_100 : (List.range' 100 1).all (nodeOK census 267 NN stree) = true := by decide +kernel
theorem chk_101 : (List.range' 101 1).all (nodeOK census 267 NN stree) = true := by decide +kernel
theorem chk_102 : (List.range' 102 1).all (nodeOK census 267 NN stree) = true := by decide +kernel
theorem chk_103 : (List.range' 103 1).all (nodeOK census 267 NN stree) = true := by decide +kernel
end TL
