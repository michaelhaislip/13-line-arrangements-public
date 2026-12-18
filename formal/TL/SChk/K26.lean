import TL.STree
namespace TL
theorem chk_2169 : (List.range' 2169 86).all (nodeOK census 267 NN stree) = true := by decide +kernel
theorem chk_2255 : (List.range' 2255 90).all (nodeOK census 267 NN stree) = true := by decide +kernel
theorem chk_2345 : (List.range' 2345 89).all (nodeOK census 267 NN stree) = true := by decide +kernel
theorem chk_2434 : (List.range' 2434 82).all (nodeOK census 267 NN stree) = true := by decide +kernel
end TL
