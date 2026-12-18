import TL.Cert

namespace TL
set_option maxRecDepth 100000

def cert199 : Cert where
  bl := [(0, 2, 6), (0, 3, 11), (0, 5, 12), (0, 7, 9), (0, 8, 10), (1, 2, 12), (1, 4, 11), (1, 5, 9), (1, 6, 8), (1, 7, 10), (2, 3, 8), (2, 7, 11), (2, 9, 10), (3, 4, 7), (3, 6, 10), (3, 9, 12), (4, 5, 10), (4, 6, 9), (4, 8, 12), (5, 6, 11), (5, 7, 8), (6, 7, 12), (8, 9, 11), (10, 11, 12)]
  plan := ⟨0, 1, 2, 7, [.param 9 0 7 true, .meet 10 1 7 2 9, .param 5 1 9 false, .meet 8 0 10 5 7, .meet 11 2 7 8 9, .meet 12 0 5 1 2, .meet 3 0 11 2 8, .meet 4 1 11 3 7, .meet 6 0 2 1 8]⟩
  forced := none
  factors := [⟨(TTree.node (TTree.node (TTree.leaf (1) 1 0 0) (TTree.leaf (1) 1 1 0)) (TTree.node (TTree.leaf (1) 1 2 0) (TTree.node (TTree.leaf (1) 0 3 0) (TTree.leaf (1) 1 3 0)))), (6, 10, 12), (TTree.leaf (1) 0 0 0)⟩]
  border := [(3, 6, 10), (3, 9, 12), (4, 5, 10), (4, 6, 9), (4, 8, 12), (5, 6, 11), (6, 7, 12), (10, 11, 12)]
  ident0 := ⟨0, 1, [TTree.nil, (TTree.leaf (1) 0 1 1), TTree.nil, TTree.nil, TTree.nil, (TTree.leaf (1) 0 0 1), (TTree.node (TTree.node (TTree.leaf (1) 0 0 1) (TTree.leaf (1) 0 2 1)) (TTree.node (TTree.leaf (1) 1 2 1) (TTree.leaf (-1) 0 3 1))), (TTree.node (TTree.leaf (-1) 0 0 1) (TTree.node (TTree.leaf (-1) 1 0 1) (TTree.leaf (-1) 1 1 1)))], (TTree.leaf (1) 0 0 0), TTree.nil⟩
  idents := []
  allowed := []

theorem cert199_ok : checkCert cert199 = true := by decide +kernel

end TL
