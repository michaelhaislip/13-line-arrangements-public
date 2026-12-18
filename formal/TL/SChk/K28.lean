import TL.STree
namespace TL
theorem chk_2900 : (List.range' 2900 122).all (nodeOK census 267 NN stree) = true := by decide +kernel
theorem chk_3022 : (List.range' 3022 127).all (nodeOK census 267 NN stree) = true := by decide +kernel
theorem chk_3149 : (List.range' 3149 163).all (nodeOK census 267 NN stree) = true := by decide +kernel
theorem chk_3312 : (List.range' 3312 168).all (nodeOK census 267 NN stree) = true := by decide +kernel
end TL
