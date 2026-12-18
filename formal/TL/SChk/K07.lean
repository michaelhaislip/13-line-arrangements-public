import TL.STree
namespace TL
theorem chk_82 : (List.range' 82 5).all (nodeOK census 267 NN stree) = true := by decide +kernel
theorem chk_87 : (List.range' 87 5).all (nodeOK census 267 NN stree) = true := by decide +kernel
theorem chk_92 : (List.range' 92 3).all (nodeOK census 267 NN stree) = true := by decide +kernel
theorem chk_95 : (List.range' 95 1).all (nodeOK census 267 NN stree) = true := by decide +kernel
end TL
