import TL.STree
namespace TL
theorem chk_6582 : (List.range' 6582 192).all (nodeOK census 267 NN stree) = true := by decide +kernel
theorem chk_6774 : (List.range' 6774 142).all (nodeOK census 267 NN stree) = true := by decide +kernel
theorem chk_6916 : (List.range' 6916 157).all (nodeOK census 267 NN stree) = true := by decide +kernel
theorem chk_7073 : (List.range' 7073 163).all (nodeOK census 267 NN stree) = true := by decide +kernel
end TL
