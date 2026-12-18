import TL.STree
namespace TL
theorem chk_1710 : (List.range' 1710 79).all (nodeOK census 267 NN stree) = true := by decide +kernel
theorem chk_1789 : (List.range' 1789 139).all (nodeOK census 267 NN stree) = true := by decide +kernel
theorem chk_1928 : (List.range' 1928 143).all (nodeOK census 267 NN stree) = true := by decide +kernel
theorem chk_2071 : (List.range' 2071 98).all (nodeOK census 267 NN stree) = true := by decide +kernel
end TL
