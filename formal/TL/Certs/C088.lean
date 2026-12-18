import TL.Cert

namespace TL
set_option maxRecDepth 100000

def cert88 : Cert where
  bl := [(0, 1, 8), (0, 2, 7), (0, 4, 12), (0, 6, 10), (0, 9, 11), (1, 3, 9), (1, 4, 10), (1, 6, 11), (1, 7, 12), (2, 3, 11), (2, 5, 10), (2, 6, 12), (2, 8, 9), (3, 5, 12), (3, 6, 7), (3, 8, 10), (4, 5, 11), (4, 6, 8), (4, 7, 9), (5, 6, 9), (5, 7, 8), (7, 10, 11), (8, 11, 12), (9, 10, 12)]
  plan := ⟨0, 1, 2, 3, [.param 11 2 3 true, .meet 9 0 11 1 3, .meet 8 0 1 2 9, .param 6 1 11 false, .meet 7 0 2 3 6, .meet 10 0 6 3 8, .meet 12 1 7 2 6, .meet 4 0 12 1 10, .meet 5 2 10 3 12]⟩
  forced := none
  factors := [⟨(TTree.node (TTree.node (TTree.leaf (1) 3 0 0) (TTree.node (TTree.leaf (2) 3 1 0) (TTree.leaf (1) 1 2 0))) (TTree.node (TTree.node (TTree.leaf (1) 3 2 0) (TTree.leaf (-1) 0 3 0)) (TTree.node (TTree.leaf (-1) 1 3 0) (TTree.leaf (-1) 2 3 0)))), (10, 11, 12), (TTree.leaf (1) 0 0 0)⟩]
  border := [(4, 5, 11), (4, 6, 8), (4, 7, 9), (5, 6, 9), (5, 7, 8), (7, 10, 11), (8, 11, 12), (9, 10, 12)]
  ident0 := ⟨0, 13, [TTree.nil, (TTree.leaf (-4) 0 1 1), (TTree.node (TTree.leaf (10) 0 0 1) (TTree.node (TTree.leaf (-9) 1 0 1) (TTree.leaf (-2) 0 1 1))), (TTree.node (TTree.leaf (5) 0 0 1) (TTree.node (TTree.leaf (-3) 1 0 1) (TTree.leaf (2) 0 1 1))), (TTree.leaf (12) 0 0 1), (TTree.node (TTree.node (TTree.leaf (10) 0 0 1) (TTree.node (TTree.leaf (-17) 1 0 1) (TTree.leaf (3) 2 0 1))) (TTree.node (TTree.node (TTree.leaf (11) 0 1 1) (TTree.leaf (-13) 1 1 1)) (TTree.node (TTree.leaf (3) 2 1 1) (TTree.leaf (-2) 1 2 1)))), (TTree.node (TTree.node (TTree.leaf (-10) 0 0 1) (TTree.node (TTree.leaf (-22) 1 0 1) (TTree.leaf (-6) 2 0 1))) (TTree.node (TTree.leaf (13) 0 1 1) (TTree.node (TTree.leaf (7) 1 1 1) (TTree.leaf (6) 0 2 1)))), (TTree.node (TTree.leaf (4) 0 0 1) (TTree.leaf (12) 0 1 1))], (TTree.leaf (13) 0 0 0), TTree.nil⟩
  idents := [⟨13, 1, [TTree.nil, (TTree.leaf (2) 0 1 1), (TTree.node (TTree.leaf (1) 0 0 1) (TTree.node (TTree.leaf (11) 1 0 1) (TTree.leaf (1) 0 1 1))), (TTree.node (TTree.leaf (11) 0 0 1) (TTree.node (TTree.leaf (8) 1 0 1) (TTree.leaf (12) 0 1 1))), (TTree.leaf (7) 0 0 1), (TTree.node (TTree.node (TTree.leaf (8) 0 0 1) (TTree.node (TTree.leaf (8) 1 0 1) (TTree.leaf (5) 2 0 1))) (TTree.node (TTree.leaf (6) 1 1 1) (TTree.node (TTree.leaf (5) 2 1 1) (TTree.leaf (1) 1 2 1)))), (TTree.node (TTree.node (TTree.leaf (5) 0 0 1) (TTree.leaf (5) 1 0 1)) (TTree.node (TTree.leaf (3) 2 0 1) (TTree.node (TTree.leaf (10) 1 1 1) (TTree.leaf (3) 0 2 1)))), (TTree.leaf (4) 0 0 1)], (TTree.leaf (1) 0 0 0), (TTree.node (TTree.node (TTree.node (TTree.node (TTree.leaf (-1) 2 0 1) (TTree.leaf (-2) 3 0 1)) (TTree.node (TTree.leaf (-2) 4 0 1) (TTree.leaf (-2) 2 1 1))) (TTree.node (TTree.node (TTree.leaf (-3) 3 1 1) (TTree.leaf (-3) 4 1 1)) (TTree.node (TTree.leaf (-3) 2 2 1) (TTree.leaf (-2) 3 2 1)))) (TTree.node (TTree.node (TTree.node (TTree.leaf (-1) 4 2 1) (TTree.leaf (-3) 2 3 1)) (TTree.node (TTree.leaf (-1) 3 3 1) (TTree.leaf (-1) 0 4 1))) (TTree.node (TTree.node (TTree.leaf (-1) 1 4 1) (TTree.leaf (-1) 2 4 1)) (TTree.node (TTree.leaf (-1) 0 5 1) (TTree.leaf (-1) 1 5 1)))))⟩]
  allowed := []

theorem cert88_ok : checkCert cert88 = true := by decide +kernel

end TL
