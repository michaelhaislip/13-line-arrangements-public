import TL.Cert

namespace TL
set_option maxRecDepth 100000

def cert18 : Cert where
  bl := [(0, 1, 11), (0, 3, 12), (0, 4, 8), (0, 6, 10), (0, 7, 9), (1, 2, 9), (1, 5, 12), (1, 6, 8), (1, 7, 10), (2, 3, 7), (2, 4, 11), (2, 6, 12), (2, 8, 10), (3, 5, 6), (3, 8, 11), (3, 9, 10), (4, 5, 10), (4, 6, 7), (4, 9, 12), (5, 7, 11), (5, 8, 9), (6, 9, 11), (7, 8, 12), (10, 11, 12)]
  plan := ⟨0, 1, 2, 4, [.meet 11 0 1 2 4, .param 9 1 2 true, .param 6 9 11 false, .meet 7 0 9 4 6, .meet 8 0 4 1 6, .meet 10 0 6 1 7, .meet 12 2 6 4 9, .meet 3 0 12 2 7, .meet 5 1 12 3 6]⟩
  forced := none
  factors := [⟨(TTree.node (TTree.leaf (1) 0 0 0) (TTree.node (TTree.leaf (-1) 2 0 0) (TTree.leaf (1) 2 1 0))), (8, 11, 12), (TTree.leaf (-1) 0 1 0)⟩]
  border := [(2, 8, 10), (3, 8, 11), (3, 9, 10), (4, 5, 10), (5, 7, 11), (5, 8, 9), (7, 8, 12), (10, 11, 12)]
  ident0 := ⟨0, 1, [(TTree.node (TTree.node (TTree.node (TTree.leaf (1) 0 0 1) (TTree.leaf (-1) 1 0 1)) (TTree.node (TTree.leaf (16) 0 1 1) (TTree.node (TTree.leaf (5) 1 1 1) (TTree.leaf (1) 2 1 1)))) (TTree.node (TTree.node (TTree.leaf (5) 0 2 1) (TTree.node (TTree.leaf (-1) 1 2 1) (TTree.leaf (-3) 0 3 1))) (TTree.node (TTree.leaf (1) 0 1 2) (TTree.node (TTree.leaf (1) 1 1 2) (TTree.leaf (-1) 1 2 2))))), TTree.nil, (TTree.leaf (2) 0 0 1), TTree.nil, TTree.nil, (TTree.leaf (1) 0 0 1), (TTree.node (TTree.node (TTree.node (TTree.leaf (-5) 0 0 1) (TTree.leaf (-5) 1 0 1)) (TTree.node (TTree.leaf (-1) 2 0 1) (TTree.leaf (-4) 0 1 1))) (TTree.node (TTree.node (TTree.leaf (1) 1 1 1) (TTree.leaf (-1) 0 2 1)) (TTree.node (TTree.leaf (1) 1 2 1) (TTree.node (TTree.leaf (-1) 1 0 2) (TTree.leaf (1) 1 1 2))))), (TTree.node (TTree.node (TTree.node (TTree.leaf (-12) 0 0 1) (TTree.leaf (-4) 1 0 1)) (TTree.node (TTree.leaf (-1) 2 0 1) (TTree.leaf (-7) 0 1 1))) (TTree.node (TTree.node (TTree.leaf (1) 1 1 1) (TTree.leaf (-1) 0 2 1)) (TTree.node (TTree.leaf (-1) 1 0 2) (TTree.node (TTree.leaf (-1) 0 1 2) (TTree.leaf (1) 1 1 2)))))], (TTree.node (TTree.leaf (1) 0 0 0) (TTree.node (TTree.leaf (1) 0 1 1) (TTree.leaf (-1) 0 2 1))), TTree.nil⟩
  idents := []
  allowed := []

theorem cert18_ok : checkCert cert18 = true := by decide +kernel

end TL
