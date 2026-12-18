import TL.Cert

namespace TL
set_option maxRecDepth 100000

def cert141 : Cert where
  bl := [(0, 1, 11), (0, 2, 12), (0, 3, 6), (0, 7, 8), (0, 9, 10), (1, 4, 7), (1, 5, 12), (1, 6, 9), (1, 8, 10), (2, 3, 9), (2, 5, 8), (2, 6, 10), (2, 7, 11), (3, 4, 11), (3, 7, 10), (3, 8, 12), (4, 5, 10), (4, 6, 8), (4, 9, 12), (5, 6, 11), (5, 7, 9), (6, 7, 12), (8, 9, 11), (10, 11, 12)]
  plan := ⟨0, 1, 2, 5, [.meet 12 0 2 1 5, .param 11 0 1 true, .param 10 11 12 false, .meet 6 2 10 5 11, .meet 7 2 11 6 12, .meet 8 0 7 1 10, .meet 9 0 10 1 6, .meet 3 0 6 2 9, .meet 4 1 7 3 11]⟩
  forced := none
  factors := [⟨(TTree.node (TTree.node (TTree.leaf (-1) 1 0 0) (TTree.node (TTree.leaf (1) 2 0 0) (TTree.leaf (1) 0 1 0))) (TTree.node (TTree.node (TTree.leaf (1) 1 1 0) (TTree.leaf (-3) 2 1 0)) (TTree.node (TTree.leaf (1) 1 2 0) (TTree.leaf (1) 2 2 0)))), (5, 8, 9), (TTree.leaf (1) 0 1 0)⟩]
  border := [(2, 5, 8), (3, 7, 10), (3, 8, 12), (4, 5, 10), (4, 6, 8), (4, 9, 12), (5, 7, 9), (8, 9, 11)]
  ident0 := ⟨0, 1, [(TTree.node (TTree.node (TTree.leaf (1) 0 0 1) (TTree.node (TTree.leaf (-1) 1 0 1) (TTree.leaf (-2) 0 1 1))) (TTree.node (TTree.leaf (1) 1 1 1) (TTree.node (TTree.leaf (3) 0 2 1) (TTree.leaf (5) 1 2 1)))), TTree.nil, TTree.nil, TTree.nil, TTree.nil, TTree.nil, (TTree.leaf (-1) 0 1 1), (TTree.node (TTree.node (TTree.leaf (1) 0 0 1) (TTree.leaf (1) 1 0 1)) (TTree.node (TTree.leaf (-2) 0 1 1) (TTree.leaf (-4) 1 1 1)))], (TTree.leaf (1) 0 0 0), TTree.nil⟩
  idents := []
  allowed := []

theorem cert141_ok : checkCert cert141 = true := by decide +kernel

end TL
