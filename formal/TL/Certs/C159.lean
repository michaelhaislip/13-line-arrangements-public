import TL.Cert

namespace TL
set_option maxRecDepth 100000

def cert159 : Cert where
  bl := [(0, 1, 12), (0, 2, 8), (0, 3, 10), (0, 6, 11), (0, 7, 9), (1, 2, 9), (1, 4, 11), (1, 6, 8), (1, 7, 10), (2, 5, 12), (2, 6, 7), (2, 10, 11), (3, 4, 5), (3, 6, 12), (3, 7, 11), (3, 8, 9), (4, 6, 9), (4, 7, 12), (4, 8, 10), (5, 6, 10), (5, 7, 8), (5, 9, 11), (8, 11, 12), (9, 10, 12)]
  plan := ⟨0, 1, 2, 3, [.param 12 0 1 true, .param 6 3 12 false, .meet 8 0 2 1 6, .meet 9 1 2 3 8, .meet 10 0 3 9 12, .meet 11 0 6 2 10, .meet 4 1 11 6 9, .meet 5 2 12 3 4, .meet 7 0 9 1 10]⟩
  forced := none
  factors := [⟨(TTree.leaf (1) 0 1 0), (0, 1, 4), (TTree.node (TTree.leaf (-1) 2 1 0) (TTree.leaf (-1) 1 2 0))⟩]
  border := [(2, 6, 7), (3, 7, 11), (4, 7, 12), (4, 8, 10), (5, 6, 10), (5, 7, 8), (5, 9, 11), (8, 11, 12)]
  ident0 := ⟨0, 1, [(TTree.node (TTree.node (TTree.leaf (1) 1 0 3) (TTree.leaf (-4) 1 0 4)) (TTree.node (TTree.leaf (-2) 2 0 4) (TTree.node (TTree.leaf (-2) 0 1 4) (TTree.leaf (-2) 1 1 4)))), (TTree.leaf (-1) 0 0 3), TTree.nil, TTree.nil, TTree.nil, TTree.nil, TTree.nil, (TTree.node (TTree.node (TTree.leaf (-1) 0 0 3) (TTree.leaf (2) 1 0 4)) (TTree.node (TTree.leaf (6) 0 1 4) (TTree.leaf (2) 1 1 4)))], (TTree.node (TTree.node (TTree.leaf (1) 0 0 0) (TTree.node (TTree.leaf (1) 0 1 1) (TTree.leaf (1) 0 2 2))) (TTree.node (TTree.node (TTree.leaf (-2) 2 1 3) (TTree.leaf (-2) 1 2 3)) (TTree.node (TTree.leaf (2) 0 3 3) (TTree.leaf (2) 1 3 3)))), TTree.nil⟩
  idents := []
  allowed := []

theorem cert159_ok : checkCert cert159 = true := by decide +kernel

end TL
