import TL.Cert

namespace TL
set_option maxRecDepth 100000

def cert67 : Cert where
  bl := [(0, 1, 7), (0, 2, 12), (0, 4, 9), (0, 6, 11), (0, 8, 10), (1, 2, 11), (1, 5, 10), (1, 6, 12), (1, 8, 9), (2, 3, 8), (2, 6, 10), (2, 7, 9), (3, 4, 10), (3, 5, 11), (3, 6, 7), (3, 9, 12), (4, 5, 12), (4, 6, 8), (4, 7, 11), (5, 6, 9), (5, 7, 8), (7, 10, 12), (8, 11, 12), (9, 10, 11)]
  plan := ⟨0, 1, 2, 3, [.param 8 2 3 true, .param 9 1 8 false, .meet 7 0 1 2 9, .meet 12 0 2 3 9, .meet 6 1 12 3 7, .meet 10 0 8 2 6, .meet 11 0 6 1 2, .meet 4 0 9 3 10, .meet 5 1 10 3 11]⟩
  forced := none
  factors := [⟨(TTree.leaf (1) 1 0 0), (0, 1, 4), (TTree.node (TTree.leaf (-1) 0 1 0) (TTree.node (TTree.leaf (-2) 0 2 0) (TTree.leaf (-1) 0 3 0)))⟩, ⟨(TTree.node (TTree.node (TTree.leaf (-1) 1 0 0) (TTree.leaf (2) 0 1 0)) (TTree.node (TTree.leaf (2) 1 1 0) (TTree.leaf (1) 1 2 0))), (10, 11, 12), (TTree.node (TTree.leaf (-1) 2 0 0) (TTree.leaf (-1) 2 1 0))⟩]
  border := [(4, 5, 12), (4, 6, 8), (4, 7, 11), (5, 6, 9), (5, 7, 8), (7, 10, 12), (8, 11, 12), (9, 10, 11)]
  ident0 := ⟨0, 1, [TTree.nil, TTree.nil, TTree.nil, TTree.nil, TTree.nil, (TTree.leaf (1) 0 1 1), (TTree.node (TTree.node (TTree.leaf (1) 0 0 1) (TTree.leaf (1) 1 0 1)) (TTree.node (TTree.leaf (-1) 0 1 1) (TTree.leaf (1) 1 1 1))), (TTree.leaf (1) 0 0 1)], (TTree.leaf (1) 0 0 0), TTree.nil⟩
  idents := []
  allowed := []

theorem cert67_ok : checkCert cert67 = true := by decide +kernel

end TL
