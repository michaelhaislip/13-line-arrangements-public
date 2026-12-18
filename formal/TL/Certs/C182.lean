import TL.Cert

namespace TL
set_option maxRecDepth 100000

def cert182 : Cert where
  bl := [(0, 1, 12), (0, 2, 11), (0, 4, 6), (0, 7, 9), (0, 8, 10), (1, 3, 11), (1, 4, 7), (1, 6, 10), (1, 8, 9), (2, 3, 12), (2, 5, 8), (2, 6, 7), (2, 9, 10), (3, 5, 9), (3, 6, 8), (3, 7, 10), (4, 5, 10), (4, 8, 11), (4, 9, 12), (5, 6, 12), (5, 7, 11), (6, 9, 11), (7, 8, 12), (10, 11, 12)]
  plan := ⟨0, 1, 2, 6, [.param 4 0 6 true, .meet 7 1 4 2 6, .param 11 0 2 false, .meet 9 0 7 6 11, .meet 10 1 6 2 9, .meet 12 0 1 4 9, .meet 3 1 11 2 12, .meet 5 3 9 4 10, .meet 8 0 10 1 9]⟩
  forced := none
  factors := [⟨(TTree.leaf (1) 0 1 0), (0, 1, 3), (TTree.leaf (1) 1 0 0)⟩, ⟨(TTree.node (TTree.node (TTree.leaf (1) 0 0 0) (TTree.leaf (1) 0 1 0)) (TTree.node (TTree.leaf (-2) 1 1 0) (TTree.leaf (1) 2 1 0))), (8, 11, 12), (TTree.node (TTree.leaf (1) 0 1 0) (TTree.leaf (1) 0 2 0))⟩]
  border := [(2, 5, 8), (3, 6, 8), (3, 7, 10), (4, 8, 11), (5, 6, 12), (5, 7, 11), (7, 8, 12), (10, 11, 12)]
  ident0 := ⟨0, 1, [TTree.nil, TTree.nil, TTree.nil, (TTree.node (TTree.node (TTree.leaf (6) 0 1 1) (TTree.leaf (4) 0 2 1)) (TTree.node (TTree.leaf (-3) 0 2 2) (TTree.node (TTree.leaf (-8) 0 3 2) (TTree.leaf (-4) 0 4 2)))), TTree.nil, TTree.nil, (TTree.node (TTree.node (TTree.node (TTree.leaf (-5) 0 0 1) (TTree.leaf (-2) 0 1 1)) (TTree.node (TTree.leaf (-2) 1 1 1) (TTree.leaf (3) 0 1 2))) (TTree.node (TTree.node (TTree.leaf (6) 0 2 2) (TTree.leaf (1) 1 2 2)) (TTree.node (TTree.leaf (2) 0 3 2) (TTree.leaf (2) 1 3 2)))), (TTree.node (TTree.node (TTree.node (TTree.leaf (2) 0 0 1) (TTree.leaf (-2) 1 1 1)) (TTree.node (TTree.leaf (-4) 1 2 1) (TTree.leaf (-1) 0 1 2))) (TTree.node (TTree.node (TTree.leaf (-1) 0 2 2) (TTree.leaf (1) 1 2 2)) (TTree.node (TTree.leaf (4) 1 3 2) (TTree.leaf (4) 1 4 2))))], (TTree.node (TTree.leaf (1) 0 0 0) (TTree.node (TTree.leaf (-1) 0 1 1) (TTree.leaf (-1) 0 2 1))), TTree.nil⟩
  idents := []
  allowed := []

theorem cert182_ok : checkCert cert182 = true := by decide +kernel

end TL
