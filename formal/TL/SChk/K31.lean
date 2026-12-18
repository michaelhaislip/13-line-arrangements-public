import TL.STree
namespace TL
theorem chk_4625 : (List.range' 4625 139).all (nodeOK census 267 NN stree) = true := by decide +kernel
theorem chk_4764 : (List.range' 4764 146).all (nodeOK census 267 NN stree) = true := by decide +kernel
theorem chk_4910 : (List.range' 4910 145).all (nodeOK census 267 NN stree) = true := by decide +kernel
theorem chk_5055 : (List.range' 5055 135).all (nodeOK census 267 NN stree) = true := by decide +kernel
end TL
