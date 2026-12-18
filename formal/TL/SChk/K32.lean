import TL.STree
namespace TL
theorem chk_5190 : (List.range' 5190 144).all (nodeOK census 267 NN stree) = true := by decide +kernel
theorem chk_5334 : (List.range' 5334 165).all (nodeOK census 267 NN stree) = true := by decide +kernel
theorem chk_5499 : (List.range' 5499 150).all (nodeOK census 267 NN stree) = true := by decide +kernel
theorem chk_5649 : (List.range' 5649 158).all (nodeOK census 267 NN stree) = true := by decide +kernel
end TL
