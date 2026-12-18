import TL.Cert

namespace TL
set_option maxRecDepth 100000

def cert29 : Cert where
  bl := [(0, 2, 12), (0, 3, 10), (0, 4, 8), (0, 6, 11), (0, 7, 9), (1, 2, 11), (1, 3, 12), (1, 4, 9), (1, 6, 8), (1, 7, 10), (2, 5, 6), (2, 7, 8), (2, 9, 10), (3, 5, 7), (3, 6, 9), (3, 8, 11), (4, 5, 12), (4, 6, 10), (4, 7, 11), (5, 8, 9), (5, 10, 11), (6, 7, 12), (8, 10, 12), (9, 11, 12)]
  plan := ⟨0, 1, 2, 6, [.meet 11 0 6 1 2, .param 12 0 2 true, .param 7 6 12 false, .meet 8 1 6 2 7, .meet 9 0 7 11 12, .meet 10 1 7 2 9, .meet 3 0 10 1 12, .meet 4 0 8 1 9, .meet 5 2 6 3 7]⟩
  forced := none
  factors := [⟨(TTree.node (TTree.node (TTree.leaf (1) 3 0 0) (TTree.leaf (1) 2 1 0)) (TTree.node (TTree.leaf (-2) 1 2 0) (TTree.node (TTree.leaf (-1) 2 2 0) (TTree.leaf (-1) 0 3 0)))), (5, 10, 12), (TTree.node (TTree.leaf (-1) 2 0 0) (TTree.leaf (1) 2 1 0))⟩, ⟨(TTree.node (TTree.leaf (1) 2 0 0) (TTree.node (TTree.leaf (-1) 0 1 0) (TTree.leaf (1) 0 2 0))), (8, 10, 11), (TTree.node (TTree.leaf (1) 1 0 0) (TTree.leaf (1) 0 1 0))⟩]
  border := [(3, 6, 9), (3, 8, 11), (4, 5, 12), (4, 6, 10), (4, 7, 11), (5, 8, 9), (5, 10, 11), (8, 10, 12)]
  ident0 := ⟨0, 1, [(TTree.node (TTree.node (TTree.leaf (1) 1 0 1) (TTree.leaf (-1) 2 0 1)) (TTree.node (TTree.leaf (2) 0 2 1) (TTree.leaf (-3) 0 3 1))), (TTree.leaf (1) 0 2 1), TTree.nil, TTree.nil, (TTree.node (TTree.node (TTree.node (TTree.leaf (-1) 0 0 1) (TTree.leaf (-1) 1 0 1)) (TTree.node (TTree.leaf (2) 2 0 1) (TTree.leaf (2) 0 1 1))) (TTree.node (TTree.node (TTree.leaf (1) 1 1 1) (TTree.leaf (-1) 2 1 1)) (TTree.node (TTree.leaf (-4) 0 2 1) (TTree.node (TTree.leaf (-2) 1 2 1) (TTree.leaf (4) 0 3 1))))), TTree.nil, TTree.nil, (TTree.leaf (1) 0 0 1)], (TTree.leaf (1) 0 0 0), TTree.nil⟩
  idents := []
  allowed := []

theorem cert29_ok : checkCert cert29 = true := by decide +kernel

end TL
