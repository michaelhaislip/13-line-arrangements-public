import TL.Cert

namespace TL
set_option maxRecDepth 100000

def cert105 : Cert where
  bl := [(0, 1, 8), (0, 2, 9), (0, 3, 11), (0, 6, 10), (0, 7, 12), (1, 2, 10), (1, 4, 12), (1, 6, 11), (1, 7, 9), (2, 5, 12), (2, 6, 8), (2, 7, 11), (3, 4, 5), (3, 6, 12), (3, 7, 8), (3, 9, 10), (4, 6, 9), (4, 7, 10), (4, 8, 11), (5, 6, 7), (5, 8, 10), (5, 9, 11), (8, 9, 12), (10, 11, 12)]
  plan := ⟨0, 1, 2, 3, [.param 8 0 1 true, .param 7 3 8 false, .meet 9 0 2 1 7, .meet 10 1 2 3 9, .meet 11 0 3 2 7, .meet 12 0 7 8 9, .meet 4 1 12 7 10, .meet 5 2 12 3 4, .meet 6 0 10 1 11]⟩
  forced := none
  factors := [⟨(TTree.leaf (1) 1 0 0), (0, 1, 4), (TTree.node (TTree.leaf (-1) 2 1 0) (TTree.leaf (-1) 1 2 0))⟩, ⟨(TTree.node (TTree.leaf (2) 1 0 0) (TTree.node (TTree.leaf (1) 2 0 0) (TTree.leaf (1) 0 1 0))), (8, 10, 11), (TTree.leaf (-1) 0 1 0)⟩]
  border := [(2, 6, 8), (3, 6, 12), (4, 6, 9), (4, 8, 11), (5, 6, 7), (5, 8, 10), (5, 9, 11), (10, 11, 12)]
  ident0 := ⟨0, 1, [(TTree.node (TTree.node (TTree.node (TTree.leaf (-1) 0 0 1) (TTree.leaf (-1) 1 0 1)) (TTree.node (TTree.leaf (-1) 2 0 1) (TTree.leaf (2) 0 1 1))) (TTree.node (TTree.node (TTree.leaf (-6) 1 0 2) (TTree.leaf (-10) 2 0 2)) (TTree.node (TTree.leaf (-4) 3 0 2) (TTree.leaf (5) 1 1 2)))), (TTree.node (TTree.leaf (1) 0 1 1) (TTree.node (TTree.leaf (-2) 2 0 2) (TTree.leaf (3) 1 1 2))), TTree.nil, TTree.nil, TTree.nil, TTree.nil, TTree.nil, (TTree.node (TTree.node (TTree.leaf (-1) 0 0 1) (TTree.leaf (1) 0 1 1)) (TTree.node (TTree.leaf (-4) 1 0 2) (TTree.node (TTree.leaf (-2) 2 0 2) (TTree.leaf (3) 1 1 2))))], (TTree.node (TTree.node (TTree.leaf (1) 0 0 0) (TTree.leaf (2) 2 0 1)) (TTree.node (TTree.leaf (1) 1 1 1) (TTree.node (TTree.leaf (-2) 2 1 1) (TTree.leaf (-1) 1 2 1)))), TTree.nil⟩
  idents := []
  allowed := []

theorem cert105_ok : checkCert cert105 = true := by decide +kernel

end TL
