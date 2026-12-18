import TL.Cert

namespace TL
set_option maxRecDepth 100000

def cert217 : Cert where
  bl := [(0, 2, 11), (0, 3, 6), (0, 5, 12), (0, 7, 8), (0, 9, 10), (1, 2, 9), (1, 4, 11), (1, 5, 8), (1, 6, 12), (1, 7, 10), (2, 3, 7), (2, 6, 10), (2, 8, 12), (3, 4, 12), (3, 8, 10), (3, 9, 11), (4, 5, 10), (4, 6, 7), (4, 8, 9), (5, 6, 9), (5, 7, 11), (6, 8, 11), (7, 9, 12), (10, 11, 12)]
  plan := ⟨0, 1, 2, 3, [.param 7 2 3 true, .param 10 1 7 false, .meet 6 0 3 2 10, .meet 8 0 7 3 10, .meet 9 0 10 1 2, .meet 11 0 2 3 9, .meet 12 1 6 2 8, .meet 4 1 11 3 12, .meet 5 0 12 1 8]⟩
  forced := none
  factors := [⟨(TTree.node (TTree.node (TTree.leaf (1) 2 0 0) (TTree.node (TTree.leaf (1) 3 0 0) (TTree.leaf (-1) 1 1 0))) (TTree.node (TTree.node (TTree.leaf (-1) 2 1 0) (TTree.leaf (1) 3 1 0)) (TTree.node (TTree.leaf (1) 0 2 0) (TTree.leaf (2) 1 2 0)))), (7, 11, 12), (TTree.leaf (1) 0 0 0)⟩]
  border := [(4, 5, 10), (4, 6, 7), (4, 8, 9), (5, 6, 9), (5, 7, 11), (6, 8, 11), (7, 9, 12), (10, 11, 12)]
  ident0 := ⟨0, 3, [TTree.nil, (TTree.leaf (-3) 0 0 1), TTree.nil, TTree.nil, (TTree.node (TTree.node (TTree.leaf (-5) 0 0 1) (TTree.leaf (-5) 1 0 1)) (TTree.node (TTree.leaf (-1) 2 0 1) (TTree.leaf (-1) 0 1 1))), (TTree.node (TTree.node (TTree.node (TTree.leaf (3) 1 0 1) (TTree.leaf (-1) 2 0 1)) (TTree.node (TTree.leaf (-6) 0 1 1) (TTree.node (TTree.leaf (12) 1 1 1) (TTree.leaf (1) 2 1 1)))) (TTree.node (TTree.node (TTree.leaf (-7) 0 2 1) (TTree.leaf (10) 1 2 1)) (TTree.node (TTree.leaf (2) 2 2 1) (TTree.node (TTree.leaf (-4) 0 3 1) (TTree.leaf (3) 1 3 1))))), (TTree.node (TTree.node (TTree.leaf (3) 0 0 1) (TTree.node (TTree.leaf (-8) 1 0 1) (TTree.leaf (17) 0 1 1))) (TTree.node (TTree.node (TTree.leaf (-9) 1 1 1) (TTree.leaf (-3) 2 1 1)) (TTree.node (TTree.leaf (18) 0 2 1) (TTree.leaf (6) 0 3 1)))), (TTree.leaf (-6) 0 1 1)], (TTree.leaf (3) 0 0 0), TTree.nil⟩
  idents := [⟨3, 1, [TTree.nil, (TTree.leaf (2) 0 0 1), TTree.nil, TTree.nil, (TTree.node (TTree.leaf (1) 1 0 1) (TTree.node (TTree.leaf (1) 0 1 1) (TTree.leaf (2) 0 2 1))), (TTree.node (TTree.node (TTree.leaf (2) 1 0 1) (TTree.node (TTree.leaf (1) 0 1 1) (TTree.leaf (1) 1 1 1))) (TTree.node (TTree.leaf (2) 1 2 1) (TTree.node (TTree.leaf (2) 0 3 1) (TTree.leaf (2) 0 4 1)))), (TTree.node (TTree.node (TTree.leaf (1) 0 0 1) (TTree.leaf (2) 1 0 1)) (TTree.node (TTree.leaf (2) 1 1 1) (TTree.leaf (2) 0 2 1))), (TTree.leaf (2) 0 1 1)], (TTree.leaf (1) 0 0 0), (TTree.node (TTree.node (TTree.node (TTree.node (TTree.leaf (1) 4 0 1) (TTree.leaf (-2) 3 1 1)) (TTree.node (TTree.leaf (1) 4 1 1) (TTree.leaf (1) 2 2 1))) (TTree.node (TTree.node (TTree.leaf (-2) 3 2 1) (TTree.leaf (1) 4 2 1)) (TTree.node (TTree.leaf (1) 0 3 1) (TTree.node (TTree.leaf (2) 1 3 1) (TTree.leaf (2) 2 3 1))))) (TTree.node (TTree.node (TTree.node (TTree.leaf (-3) 3 3 1) (TTree.leaf (1) 0 4 1)) (TTree.node (TTree.leaf (-1) 1 4 1) (TTree.leaf (1) 2 4 1))) (TTree.node (TTree.node (TTree.leaf (2) 0 5 1) (TTree.leaf (-1) 1 5 1)) (TTree.node (TTree.leaf (-2) 2 5 1) (TTree.node (TTree.leaf (2) 0 6 1) (TTree.leaf (2) 1 6 1))))))⟩]
  allowed := []

theorem cert217_ok : checkCert cert217 = true := by decide +kernel

end TL
