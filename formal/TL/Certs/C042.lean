import TL.Cert

namespace TL
set_option maxRecDepth 100000

def cert42 : Cert where
  bl := [(0, 1, 7), (0, 2, 8), (0, 4, 11), (0, 6, 10), (0, 9, 12), (1, 3, 9), (1, 5, 11), (1, 6, 12), (1, 8, 10), (2, 4, 12), (2, 5, 10), (2, 6, 11), (2, 7, 9), (3, 4, 10), (3, 5, 12), (3, 6, 8), (3, 7, 11), (4, 6, 7), (4, 8, 9), (5, 6, 9), (5, 7, 8), (7, 10, 12), (8, 11, 12), (9, 10, 11)]
  plan := ⟨0, 1, 2, 6, [.param 7 0 1 true, .param 11 2 6 false, .meet 4 0 11 6 7, .meet 12 1 6 2 4, .meet 8 0 2 11 12, .meet 9 0 12 2 7, .meet 10 0 6 1 8, .meet 3 1 9 4 10, .meet 5 1 11 2 10]⟩
  forced := none
  factors := [⟨(TTree.leaf (1) 1 0 0), (0, 1, 3), (TTree.node (TTree.node (TTree.node (TTree.leaf (1) 0 0 0) (TTree.leaf (2) 1 0 0)) (TTree.node (TTree.leaf (1) 2 0 0) (TTree.leaf (-1) 1 1 0))) (TTree.node (TTree.node (TTree.leaf (-1) 2 1 0) (TTree.leaf (-1) 1 2 0)) (TTree.node (TTree.leaf (-1) 2 2 0) (TTree.leaf (1) 2 3 0))))⟩]
  border := [(3, 5, 12), (3, 6, 8), (3, 7, 11), (4, 8, 9), (5, 6, 9), (5, 7, 8), (7, 10, 12), (9, 10, 11)]
  ident0 := ⟨0, 36, [TTree.nil, TTree.nil, TTree.nil, (TTree.leaf (3) 0 0 2), (TTree.node (TTree.node (TTree.leaf (16) 0 0 1) (TTree.node (TTree.leaf (-18) 1 0 1) (TTree.leaf (-8) 0 1 1))) (TTree.node (TTree.node (TTree.leaf (9) 1 1 1) (TTree.leaf (2) 1 0 2)) (TTree.node (TTree.leaf (3) 0 1 2) (TTree.leaf (-1) 1 1 2)))), (TTree.node (TTree.leaf (18) 0 0 1) (TTree.leaf (-9) 0 1 1)), (TTree.node (TTree.node (TTree.leaf (-54) 0 0 1) (TTree.leaf (18) 1 0 1)) (TTree.node (TTree.leaf (27) 0 1 1) (TTree.leaf (-9) 1 1 1))), (TTree.node (TTree.node (TTree.node (TTree.leaf (-38) 0 0 1) (TTree.leaf (18) 1 0 1)) (TTree.node (TTree.leaf (91) 0 1 1) (TTree.node (TTree.leaf (-27) 1 1 1) (TTree.leaf (-36) 0 2 1)))) (TTree.node (TTree.node (TTree.leaf (9) 1 2 1) (TTree.leaf (6) 0 0 2)) (TTree.node (TTree.leaf (2) 1 0 2) (TTree.node (TTree.leaf (3) 0 1 2) (TTree.leaf (-1) 1 1 2)))))], (TTree.node (TTree.node (TTree.leaf (36) 0 0 0) (TTree.node (TTree.leaf (-2) 1 0 1) (TTree.leaf (-4) 2 0 1))) (TTree.node (TTree.node (TTree.leaf (3) 1 1 1) (TTree.leaf (8) 2 1 1)) (TTree.node (TTree.leaf (8) 1 2 1) (TTree.leaf (-3) 2 2 1)))), TTree.nil⟩
  idents := [⟨2, 1, [TTree.nil, TTree.nil, TTree.nil, (TTree.node (TTree.leaf (1) 2 0 1) (TTree.leaf (1) 1 1 1)), (TTree.leaf (1) 1 0 1), TTree.nil, (TTree.leaf (1) 0 0 1), TTree.nil], (TTree.leaf (1) 0 0 0), (TTree.node (TTree.node (TTree.node (TTree.leaf (-1) 1 0 1) (TTree.leaf (-1) 2 0 1)) (TTree.node (TTree.leaf (-1) 3 0 1) (TTree.leaf (1) 2 1 1))) (TTree.node (TTree.node (TTree.leaf (2) 3 1 1) (TTree.leaf (1) 4 1 1)) (TTree.node (TTree.leaf (-1) 4 2 1) (TTree.leaf (-1) 3 3 1))))⟩, ⟨3, 1, [TTree.nil, TTree.nil, TTree.nil, TTree.nil, (TTree.leaf (1) 0 0 1), TTree.nil, (TTree.node (TTree.leaf (1) 0 0 1) (TTree.leaf (1) 0 1 1)), (TTree.node (TTree.leaf (1) 0 0 1) (TTree.leaf (2) 0 2 1))], (TTree.leaf (1) 0 0 0), (TTree.node (TTree.node (TTree.leaf (-1) 1 0 1) (TTree.leaf (-1) 2 0 1)) (TTree.node (TTree.leaf (1) 2 1 1) (TTree.leaf (1) 2 4 1)))⟩]
  allowed := []

theorem cert42_ok : checkCert cert42 = true := by decide +kernel

end TL
