import TL.Cert

namespace TL
set_option maxRecDepth 100000

def cert126 : Cert where
  bl := [(0, 1, 10), (0, 2, 11), (0, 4, 8), (0, 6, 12), (0, 7, 9), (1, 3, 7), (1, 5, 12), (1, 6, 11), (1, 8, 9), (2, 4, 12), (2, 5, 9), (2, 6, 10), (2, 7, 8), (3, 4, 10), (3, 5, 11), (3, 6, 8), (3, 9, 12), (4, 6, 9), (4, 7, 11), (5, 6, 7), (5, 8, 10), (7, 10, 12), (8, 11, 12), (9, 10, 11)]
  plan := ⟨0, 1, 2, 6, [.meet 10 0 1 2 6, .meet 11 0 2 1 6, .param 12 0 6 true, .param 8 11 12 false, .meet 4 0 8 2 12, .meet 5 1 12 8 10, .meet 7 2 8 4 11, .meet 9 0 7 1 8, .meet 3 1 7 4 10]⟩
  forced := none
  factors := [⟨(TTree.node (TTree.node (TTree.leaf (2) 1 0 0) (TTree.node (TTree.leaf (4) 2 0 0) (TTree.leaf (2) 3 0 0))) (TTree.node (TTree.node (TTree.leaf (-1) 0 1 0) (TTree.leaf (-1) 1 1 0)) (TTree.node (TTree.leaf (1) 0 2 0) (TTree.leaf (2) 1 2 0)))), (3, 6, 9), (TTree.leaf (-1) 1 0 0)⟩]
  border := [(2, 5, 9), (3, 5, 11), (3, 6, 8), (3, 9, 12), (4, 6, 9), (5, 6, 7), (7, 10, 12), (9, 10, 11)]
  ident0 := ⟨0, 1, [TTree.nil, TTree.nil, TTree.nil, TTree.nil, TTree.nil, TTree.nil, (TTree.node (TTree.node (TTree.leaf (2) 0 0 1) (TTree.leaf (8) 1 0 1)) (TTree.node (TTree.leaf (10) 2 0 1) (TTree.leaf (4) 3 0 1))), (TTree.node (TTree.node (TTree.leaf (4) 1 0 1) (TTree.leaf (8) 2 0 1)) (TTree.node (TTree.leaf (4) 3 0 1) (TTree.leaf (-1) 0 1 1)))], (TTree.leaf (1) 0 0 0), TTree.nil⟩
  idents := []
  allowed := []

theorem cert126_ok : checkCert cert126 = true := by decide +kernel

end TL
