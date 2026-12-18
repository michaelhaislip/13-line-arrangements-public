import TL.STree
namespace TL
theorem chk_32 : (List.range' 32 4).all (nodeOK census 267 NN stree) = true := by decide +kernel
theorem chk_36 : (List.range' 36 4).all (nodeOK census 267 NN stree) = true := by decide +kernel
theorem chk_40 : (List.range' 40 4).all (nodeOK census 267 NN stree) = true := by decide +kernel
theorem chk_44 : (List.range' 44 2).all (nodeOK census 267 NN stree) = true := by decide +kernel
end TL
