import TL.Cert

namespace TL
set_option maxRecDepth 100000

def cert262 : Cert where
  bl := [(0, 5, 10), (0, 6, 11), (0, 7, 8), (0, 9, 12), (1, 3, 12), (1, 4, 11), (1, 5, 8), (1, 6, 10), (1, 7, 9), (2, 3, 10), (2, 4, 12), (2, 5, 11), (2, 6, 7), (2, 8, 9), (3, 5, 9), (3, 6, 8), (3, 7, 11), (4, 5, 7), (4, 6, 9), (4, 8, 10), (5, 6, 12), (7, 10, 12), (8, 11, 12), (9, 10, 11)]
  plan := ⟨0, 1, 3, 5, [.param 8 1 5 true, .param 12 1 3 false, .meet 6 3 8 5 12, .meet 9 0 12 3 5, .meet 10 0 5 1 6, .meet 11 0 6 8 12, .meet 2 3 10 5 11, .meet 4 1 11 2 12, .meet 7 0 8 1 9]⟩
  forced := none
  factors := [⟨(TTree.leaf (1) 1 0 0), (0, 1, 4), (TTree.node (TTree.node (TTree.node (TTree.leaf (-2) 2 1 0) (TTree.leaf (3) 3 1 0)) (TTree.node (TTree.leaf (-1) 4 1 0) (TTree.leaf (-2) 1 2 0))) (TTree.node (TTree.node (TTree.leaf (1) 3 2 0) (TTree.leaf (-3) 1 3 0)) (TTree.node (TTree.leaf (1) 2 3 0) (TTree.leaf (-1) 1 4 0))))⟩, ⟨(TTree.node (TTree.node (TTree.leaf (1) 0 0 0) (TTree.leaf (-2) 1 0 0)) (TTree.node (TTree.leaf (1) 2 0 0) (TTree.leaf (1) 1 1 0))), (8, 9, 10), (TTree.leaf (1) 0 1 0)⟩]
  border := [(2, 6, 7), (2, 8, 9), (3, 7, 11), (4, 5, 7), (4, 6, 9), (4, 8, 10), (7, 10, 12), (9, 10, 11)]
  ident0 := ⟨0, 1, [TTree.nil, TTree.nil, TTree.nil, TTree.nil, TTree.nil, TTree.nil, (TTree.leaf (1) 0 0 1), TTree.nil], (TTree.leaf (1) 0 0 0), TTree.nil⟩
  idents := []
  allowed := []

theorem cert262_ok : checkCert cert262 = true := by decide +kernel

end TL
