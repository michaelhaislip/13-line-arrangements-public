import TL.STree
namespace TL
theorem chk_377 : (List.range' 377 45).all (nodeOK census 267 NN stree) = true := by decide +kernel
theorem chk_422 : (List.range' 422 45).all (nodeOK census 267 NN stree) = true := by decide +kernel
theorem chk_467 : (List.range' 467 46).all (nodeOK census 267 NN stree) = true := by decide +kernel
theorem chk_513 : (List.range' 513 54).all (nodeOK census 267 NN stree) = true := by decide +kernel
end TL
