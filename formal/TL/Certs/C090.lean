import TL.Cert

namespace TL
set_option maxRecDepth 100000

def cert90 : Cert where
  bl := [(0, 1, 8), (0, 2, 7), (0, 4, 12), (0, 6, 10), (0, 9, 11), (1, 3, 9), (1, 5, 10), (1, 6, 11), (1, 7, 12), (2, 4, 10), (2, 5, 11), (2, 6, 12), (2, 8, 9), (3, 4, 11), (3, 5, 12), (3, 6, 7), (3, 8, 10), (4, 6, 8), (4, 7, 9), (5, 6, 9), (5, 7, 8), (7, 10, 11), (8, 11, 12), (9, 10, 12)]
  plan := ⟨0, 1, 2, 6, [.param 7 0 2 true, .meet 12 1 7 2 6, .param 11 1 6 false, .meet 8 0 1 11 12, .meet 9 0 11 2 8, .meet 10 0 6 7 11, .meet 3 1 9 6 7, .meet 4 0 12 2 10, .meet 5 1 10 2 11]⟩
  forced := none
  factors := [⟨(TTree.node (TTree.node (TTree.leaf (-1) 1 0 0) (TTree.leaf (2) 0 1 0)) (TTree.node (TTree.leaf (2) 1 1 0) (TTree.leaf (-1) 0 2 0))), (5, 7, 9), (TTree.node (TTree.leaf (-1) 1 1 0) (TTree.leaf (-1) 2 1 0))⟩, ⟨(TTree.node (TTree.node (TTree.leaf (1) 0 0 0) (TTree.node (TTree.leaf (-1) 2 0 0) (TTree.leaf (-1) 0 1 0))) (TTree.node (TTree.leaf (2) 1 1 0) (TTree.node (TTree.leaf (2) 2 1 0) (TTree.leaf (-1) 1 2 0)))), (5, 9, 12), (TTree.leaf (1) 1 1 0)⟩]
  border := [(3, 4, 11), (3, 5, 12), (3, 8, 10), (4, 6, 8), (4, 7, 9), (5, 6, 9), (5, 7, 8), (9, 10, 12)]
  ident0 := ⟨0, 3, [TTree.nil, TTree.nil, (TTree.leaf (5) 0 0 1), (TTree.node (TTree.leaf (2) 0 0 1) (TTree.node (TTree.leaf (11) 1 0 1) (TTree.leaf (-4) 0 1 1))), (TTree.leaf (3) 0 0 1), (TTree.leaf (-3) 0 0 1), (TTree.node (TTree.leaf (-9) 0 0 1) (TTree.node (TTree.leaf (-15) 1 0 1) (TTree.leaf (6) 0 1 1))), (TTree.node (TTree.leaf (11) 0 0 1) (TTree.node (TTree.leaf (21) 1 0 1) (TTree.leaf (-12) 0 1 1)))], (TTree.leaf (3) 0 0 0), TTree.nil⟩
  idents := [⟨3, 1, [TTree.nil, TTree.nil, TTree.nil, (TTree.node (TTree.leaf (2) 0 0 1) (TTree.node (TTree.leaf (2) 1 0 1) (TTree.leaf (1) 0 1 1))), (TTree.leaf (1) 0 1 1), (TTree.leaf (2) 0 0 1), (TTree.node (TTree.node (TTree.leaf (1) 0 0 1) (TTree.leaf (2) 1 0 1)) (TTree.node (TTree.leaf (2) 1 1 1) (TTree.leaf (1) 0 2 1))), (TTree.node (TTree.leaf (2) 0 0 1) (TTree.leaf (2) 0 1 1))], (TTree.leaf (1) 0 0 0), (TTree.node (TTree.node (TTree.node (TTree.leaf (1) 1 0 1) (TTree.node (TTree.leaf (2) 2 0 1) (TTree.leaf (1) 3 0 1))) (TTree.node (TTree.node (TTree.leaf (-1) 0 1 1) (TTree.leaf (-3) 1 1 1)) (TTree.node (TTree.leaf (-2) 2 1 1) (TTree.leaf (1) 0 2 1)))) (TTree.node (TTree.node (TTree.leaf (-2) 1 2 1) (TTree.node (TTree.leaf (-6) 2 2 1) (TTree.leaf (-3) 3 2 1))) (TTree.node (TTree.node (TTree.leaf (5) 1 3 1) (TTree.leaf (5) 2 3 1)) (TTree.node (TTree.leaf (1) 3 3 1) (TTree.leaf (-1) 1 4 1)))))⟩]
  allowed := []

theorem cert90_ok : checkCert cert90 = true := by decide +kernel

end TL
