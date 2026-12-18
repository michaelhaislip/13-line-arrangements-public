import TL.Cert

namespace TL
set_option maxRecDepth 100000

def cert136 : Cert where
  bl := [(0, 1, 11), (0, 2, 9), (0, 3, 12), (0, 6, 8), (0, 7, 10), (1, 4, 12), (1, 5, 8), (1, 6, 10), (1, 7, 9), (2, 3, 7), (2, 4, 11), (2, 6, 12), (2, 8, 10), (3, 5, 6), (3, 8, 11), (3, 9, 10), (4, 5, 10), (4, 6, 7), (4, 8, 9), (5, 7, 11), (5, 9, 12), (6, 9, 11), (7, 8, 12), (10, 11, 12)]
  plan := ⟨0, 1, 2, 6, [.param 8 0 6 true, .meet 10 1 6 2 8, .param 12 2 6 false, .meet 7 0 10 8 12, .meet 9 0 2 1 7, .meet 11 0 1 6 9, .meet 3 0 12 2 7, .meet 4 1 12 2 11, .meet 5 1 8 3 6]⟩
  forced := none
  factors := [⟨(TTree.node (TTree.node (TTree.leaf (1) 2 0 0) (TTree.leaf (1) 2 1 0)) (TTree.node (TTree.leaf (-1) 1 2 0) (TTree.leaf (1) 0 3 0))), (9, 10, 12), (TTree.leaf (1) 0 0 0)⟩]
  border := [(3, 8, 11), (3, 9, 10), (4, 5, 10), (4, 6, 7), (4, 8, 9), (5, 7, 11), (5, 9, 12), (10, 11, 12)]
  ident0 := ⟨0, 1, [(TTree.node (TTree.leaf (3) 0 0 1) (TTree.node (TTree.leaf (-3) 1 0 1) (TTree.leaf (2) 0 1 1))), (TTree.node (TTree.leaf (-1) 0 0 1) (TTree.leaf (-1) 0 1 1)), TTree.nil, (TTree.leaf (-4) 0 0 1), (TTree.leaf (2) 0 0 1), TTree.nil, TTree.nil, (TTree.node (TTree.node (TTree.leaf (1) 0 0 1) (TTree.leaf (2) 1 0 1)) (TTree.node (TTree.leaf (-3) 2 0 1) (TTree.node (TTree.leaf (2) 0 1 1) (TTree.leaf (2) 1 1 1))))], (TTree.leaf (1) 0 0 0), TTree.nil⟩
  idents := []
  allowed := []

theorem cert136_ok : checkCert cert136 = true := by decide +kernel

end TL
