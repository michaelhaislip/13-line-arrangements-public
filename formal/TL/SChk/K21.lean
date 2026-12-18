import TL.STree
namespace TL
theorem chk_761 : (List.range' 761 39).all (nodeOK census 267 NN stree) = true := by decide +kernel
theorem chk_800 : (List.range' 800 40).all (nodeOK census 267 NN stree) = true := by decide +kernel
theorem chk_840 : (List.range' 840 42).all (nodeOK census 267 NN stree) = true := by decide +kernel
theorem chk_882 : (List.range' 882 40).all (nodeOK census 267 NN stree) = true := by decide +kernel
end TL
