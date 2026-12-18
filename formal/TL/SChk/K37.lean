import TL.STree
namespace TL
theorem chk_8904 : (List.range' 8904 209).all (nodeOK census 267 NN stree) = true := by decide +kernel
theorem chk_9113 : (List.range' 9113 228).all (nodeOK census 267 NN stree) = true := by decide +kernel
theorem chk_9341 : (List.range' 9341 208).all (nodeOK census 267 NN stree) = true := by decide +kernel
theorem chk_9549 : (List.range' 9549 207).all (nodeOK census 267 NN stree) = true := by decide +kernel
end TL
