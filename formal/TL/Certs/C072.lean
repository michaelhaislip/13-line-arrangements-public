import TL.Cert

namespace TL
set_option maxRecDepth 100000

def cert72 : Cert where
  bl := [(0, 1, 7), (0, 4, 9), (0, 5, 10), (0, 6, 11), (0, 8, 12), (1, 3, 10), (1, 5, 11), (1, 6, 12), (1, 8, 9), (2, 3, 8), (2, 4, 11), (2, 5, 12), (2, 6, 10), (2, 7, 9), (3, 4, 12), (3, 6, 7), (3, 9, 11), (4, 6, 8), (4, 7, 10), (5, 6, 9), (5, 7, 8), (7, 11, 12), (8, 10, 11), (9, 10, 12)]
  plan := ⟨0, 1, 2, 5, [.param 11 1 5 true, .param 6 0 11 false, .meet 10 0 5 2 6, .meet 12 1 6 2 5, .meet 7 0 1 11 12, .meet 8 0 12 5 7, .meet 9 1 8 2 7, .meet 3 1 10 2 8, .meet 4 0 9 2 11]⟩
  forced := none
  factors := [⟨(TTree.node (TTree.node (TTree.node (TTree.leaf (1) 4 0 0) (TTree.leaf (-1) 2 1 0)) (TTree.node (TTree.leaf (-2) 3 1 0) (TTree.leaf (2) 1 2 0))) (TTree.node (TTree.node (TTree.leaf (3) 2 2 0) (TTree.leaf (1) 3 2 0)) (TTree.node (TTree.leaf (-1) 0 3 0) (TTree.leaf (-1) 1 3 0)))), (9, 10, 11), (TTree.leaf (-1) 0 0 0)⟩]
  border := [(3, 4, 12), (3, 6, 7), (3, 9, 11), (4, 6, 8), (4, 7, 10), (5, 6, 9), (8, 10, 11), (9, 10, 12)]
  ident0 := ⟨0, 8, [TTree.nil, (TTree.node (TTree.node (TTree.leaf (-3) 1 0 1) (TTree.leaf (-1) 0 1 1)) (TTree.node (TTree.leaf (6) 1 1 1) (TTree.leaf (-44) 0 2 1))), TTree.nil, (TTree.node (TTree.leaf (3) 0 0 1) (TTree.leaf (12) 0 1 1)), (TTree.node (TTree.leaf (4) 0 0 1) (TTree.leaf (-32) 0 1 1)), (TTree.node (TTree.node (TTree.leaf (-8) 0 0 1) (TTree.node (TTree.leaf (-6) 1 0 1) (TTree.leaf (-3) 0 1 1))) (TTree.node (TTree.node (TTree.leaf (12) 1 1 1) (TTree.leaf (-7) 0 2 1)) (TTree.node (TTree.leaf (18) 1 2 1) (TTree.leaf (-12) 0 3 1)))), (TTree.node (TTree.node (TTree.leaf (7) 1 0 1) (TTree.node (TTree.leaf (-3) 2 0 1) (TTree.leaf (1) 0 1 1))) (TTree.node (TTree.node (TTree.leaf (-38) 1 1 1) (TTree.leaf (6) 2 1 1)) (TTree.node (TTree.leaf (-26) 0 2 1) (TTree.leaf (-46) 1 2 1)))), (TTree.node (TTree.node (TTree.leaf (-4) 0 0 1) (TTree.leaf (-3) 1 0 1)) (TTree.node (TTree.leaf (-23) 0 1 1) (TTree.node (TTree.leaf (6) 1 1 1) (TTree.leaf (-2) 0 2 1))))], (TTree.leaf (8) 0 0 0), TTree.nil⟩
  idents := [⟨2, 1, [TTree.nil, (TTree.node (TTree.node (TTree.leaf (1) 0 0 1) (TTree.leaf (1) 1 0 1)) (TTree.node (TTree.leaf (1) 0 1 1) (TTree.leaf (1) 1 1 1))), TTree.nil, TTree.nil, TTree.nil, (TTree.node (TTree.leaf (1) 1 1 1) (TTree.leaf (1) 1 2 1)), (TTree.node (TTree.node (TTree.leaf (1) 0 0 1) (TTree.node (TTree.leaf (1) 1 0 1) (TTree.leaf (1) 2 0 1))) (TTree.node (TTree.node (TTree.leaf (1) 1 1 1) (TTree.leaf (1) 2 1 1)) (TTree.node (TTree.leaf (1) 0 2 1) (TTree.leaf (1) 1 2 1)))), (TTree.node (TTree.node (TTree.leaf (1) 0 0 1) (TTree.leaf (1) 1 0 1)) (TTree.node (TTree.leaf (1) 0 1 1) (TTree.node (TTree.leaf (1) 1 1 1) (TTree.leaf (1) 0 2 1))))], (TTree.leaf (1) 0 0 0), (TTree.node (TTree.node (TTree.node (TTree.node (TTree.leaf (1) 3 0 1) (TTree.leaf (1) 4 0 1)) (TTree.node (TTree.leaf (1) 5 0 1) (TTree.leaf (-2) 2 1 1))) (TTree.node (TTree.node (TTree.leaf (-2) 3 1 1) (TTree.leaf (1) 5 1 1)) (TTree.node (TTree.leaf (-4) 2 2 1) (TTree.leaf (-5) 3 2 1)))) (TTree.node (TTree.node (TTree.node (TTree.leaf (-1) 4 2 1) (TTree.leaf (1) 0 3 1)) (TTree.node (TTree.leaf (2) 1 3 1) (TTree.leaf (-2) 2 3 1))) (TTree.node (TTree.node (TTree.leaf (-3) 3 3 1) (TTree.leaf (1) 0 4 1)) (TTree.node (TTree.leaf (3) 1 4 1) (TTree.leaf (2) 2 4 1)))))⟩]
  allowed := []

theorem cert72_ok : checkCert cert72 = true := by decide +kernel

end TL
