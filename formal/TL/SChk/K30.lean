import TL.STree
namespace TL
theorem chk_4038 : (List.range' 4038 147).all (nodeOK census 267 NN stree) = true := by decide +kernel
theorem chk_4185 : (List.range' 4185 148).all (nodeOK census 267 NN stree) = true := by decide +kernel
theorem chk_4333 : (List.range' 4333 151).all (nodeOK census 267 NN stree) = true := by decide +kernel
theorem chk_4484 : (List.range' 4484 141).all (nodeOK census 267 NN stree) = true := by decide +kernel
end TL
