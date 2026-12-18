import TL.STree
namespace TL
theorem chk_9756 : (List.range' 9756 156).all (nodeOK census 267 NN stree) = true := by decide +kernel
theorem chk_9912 : (List.range' 9912 289).all (nodeOK census 267 NN stree) = true := by decide +kernel
end TL
