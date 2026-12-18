import TL.STree
namespace TL
theorem chk_5807 : (List.range' 5807 183).all (nodeOK census 267 NN stree) = true := by decide +kernel
theorem chk_5990 : (List.range' 5990 200).all (nodeOK census 267 NN stree) = true := by decide +kernel
theorem chk_6190 : (List.range' 6190 200).all (nodeOK census 267 NN stree) = true := by decide +kernel
theorem chk_6390 : (List.range' 6390 192).all (nodeOK census 267 NN stree) = true := by decide +kernel
end TL
