import TL.Cert

namespace TL
set_option maxRecDepth 100000

def cert43 : Cert where
  bl := [(0, 1, 7), (0, 2, 8), (0, 5, 10), (0, 6, 11), (0, 9, 12), (1, 2, 11), (1, 3, 9), (1, 6, 12), (1, 8, 10), (2, 4, 12), (2, 6, 10), (2, 7, 9), (3, 4, 10), (3, 5, 12), (3, 6, 8), (3, 7, 11), (4, 5, 11), (4, 6, 7), (4, 8, 9), (5, 6, 9), (5, 7, 8), (7, 10, 12), (8, 11, 12), (9, 10, 11)]
  plan := ⟨0, 1, 2, 5, [.param 7 0 1 true, .meet 8 0 2 5 7, .meet 10 0 5 1 8, .param 12 7 10 false, .meet 6 1 12 2 10, .meet 9 0 12 2 7, .meet 11 0 6 1 2, .meet 3 1 9 5 12, .meet 4 2 12 3 10]⟩
  forced := none
  factors := [⟨(TTree.node (TTree.node (TTree.leaf (-1) 1 0 0) (TTree.node (TTree.leaf (1) 0 1 0) (TTree.leaf (2) 1 1 0))) (TTree.node (TTree.leaf (-1) 0 2 0) (TTree.node (TTree.leaf (-2) 1 2 0) (TTree.leaf (1) 2 2 0)))), (8, 9, 11), (TTree.leaf (-1) 0 0 0)⟩]
  border := [(3, 6, 8), (3, 7, 11), (4, 5, 11), (4, 6, 7), (4, 8, 9), (5, 6, 9), (8, 11, 12), (9, 10, 11)]
  ident0 := ⟨0, 1, [TTree.nil, (TTree.leaf (1) 0 0 1), TTree.nil, TTree.nil, TTree.nil, (TTree.leaf (-2) 0 0 1), (TTree.node (TTree.leaf (1) 1 0 1) (TTree.leaf (-1) 0 1 1)), (TTree.leaf (1) 1 0 1)], (TTree.leaf (1) 0 0 0), TTree.nil⟩
  idents := []
  allowed := []

theorem cert43_ok : checkCert cert43 = true := by decide +kernel

end TL
