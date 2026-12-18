import TL.STree
namespace TL
theorem chk_3480 : (List.range' 3480 137).all (nodeOK census 267 NN stree) = true := by decide +kernel
theorem chk_3617 : (List.range' 3617 125).all (nodeOK census 267 NN stree) = true := by decide +kernel
theorem chk_3742 : (List.range' 3742 132).all (nodeOK census 267 NN stree) = true := by decide +kernel
theorem chk_3874 : (List.range' 3874 164).all (nodeOK census 267 NN stree) = true := by decide +kernel
end TL
