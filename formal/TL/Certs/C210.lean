import TL.Cert

namespace TL
set_option maxRecDepth 100000

def cert210 : Cert where
  bl := [(0, 2, 8), (0, 3, 11), (0, 5, 12), (0, 6, 10), (0, 7, 9), (1, 2, 11), (1, 4, 12), (1, 5, 9), (1, 6, 8), (1, 7, 10), (2, 3, 7), (2, 6, 12), (2, 9, 10), (3, 4, 6), (3, 8, 10), (3, 9, 12), (4, 5, 10), (4, 7, 11), (4, 8, 9), (5, 6, 7), (5, 8, 11), (6, 9, 11), (7, 8, 12), (10, 11, 12)]
  plan := ⟨0, 1, 2, 6, [.meet 8 0 2 1 6, .param 12 2 6 true, .param 7 8 12 false, .meet 5 0 12 6 7, .meet 9 0 7 1 5, .meet 10 0 6 1 7, .meet 11 1 2 5 8, .meet 3 0 11 2 7, .meet 4 1 12 3 6]⟩
  forced := none
  factors := [⟨(TTree.node (TTree.node (TTree.node (TTree.leaf (-1) 2 0 0) (TTree.node (TTree.leaf (-1) 3 0 0) (TTree.leaf (-1) 1 1 0))) (TTree.node (TTree.leaf (-1) 2 1 0) (TTree.node (TTree.leaf (1) 3 1 0) (TTree.leaf (2) 1 2 0)))) (TTree.node (TTree.node (TTree.leaf (4) 2 2 0) (TTree.node (TTree.leaf (1) 3 2 0) (TTree.leaf (1) 0 3 0))) (TTree.node (TTree.node (TTree.leaf (4) 1 3 0) (TTree.leaf (2) 2 3 0)) (TTree.node (TTree.leaf (1) 0 4 0) (TTree.leaf (1) 1 4 0))))), (9, 10, 11), (TTree.leaf (1) 0 1 0)⟩]
  border := [(2, 9, 10), (3, 8, 10), (3, 9, 12), (4, 5, 10), (4, 7, 11), (4, 8, 9), (6, 9, 11), (10, 11, 12)]
  ident0 := ⟨0, 5, [(TTree.node (TTree.node (TTree.leaf (8) 1 0 1) (TTree.leaf (5) 0 1 1)) (TTree.node (TTree.leaf (-2) 1 1 1) (TTree.leaf (-6) 0 2 1))), (TTree.node (TTree.node (TTree.leaf (-5) 1 0 1) (TTree.leaf (-2) 1 1 1)) (TTree.node (TTree.leaf (5) 0 2 1) (TTree.node (TTree.leaf (1) 1 2 1) (TTree.leaf (3) 0 3 1)))), (TTree.leaf (-3) 0 0 1), TTree.nil, TTree.nil, TTree.nil, (TTree.leaf (2) 0 0 1), (TTree.node (TTree.node (TTree.node (TTree.leaf (-3) 0 0 1) (TTree.leaf (-4) 1 0 1)) (TTree.node (TTree.leaf (-1) 2 0 1) (TTree.leaf (5) 1 1 1))) (TTree.node (TTree.node (TTree.leaf (1) 2 1 1) (TTree.leaf (8) 0 2 1)) (TTree.node (TTree.leaf (4) 1 2 1) (TTree.leaf (3) 0 3 1))))], (TTree.leaf (5) 0 0 0), TTree.nil⟩
  idents := [⟨5, 1, [(TTree.node (TTree.leaf (2) 1 0 1) (TTree.node (TTree.leaf (2) 0 1 1) (TTree.leaf (4) 0 2 1))), (TTree.node (TTree.leaf (4) 1 0 1) (TTree.leaf (4) 1 1 1)), (TTree.leaf (4) 0 0 1), TTree.nil, TTree.nil, (TTree.leaf (4) 0 0 1), (TTree.leaf (1) 0 0 1), (TTree.node (TTree.leaf (1) 0 1 1) (TTree.node (TTree.leaf (1) 1 1 1) (TTree.leaf (1) 0 2 1)))], (TTree.leaf (1) 0 0 0), (TTree.node (TTree.node (TTree.node (TTree.leaf (1) 2 0 1) (TTree.node (TTree.leaf (3) 3 0 1) (TTree.leaf (2) 4 0 1))) (TTree.node (TTree.node (TTree.leaf (1) 1 1 1) (TTree.leaf (9) 2 1 1)) (TTree.node (TTree.leaf (9) 3 1 1) (TTree.leaf (2) 4 1 1)))) (TTree.node (TTree.node (TTree.node (TTree.leaf (5) 1 2 1) (TTree.leaf (11) 2 2 1)) (TTree.node (TTree.leaf (6) 3 2 1) (TTree.leaf (3) 1 3 1))) (TTree.node (TTree.node (TTree.leaf (5) 2 3 1) (TTree.leaf (1) 0 4 1)) (TTree.node (TTree.leaf (2) 1 4 1) (TTree.leaf (1) 0 5 1)))))⟩]
  allowed := []

theorem cert210_ok : checkCert cert210 = true := by decide +kernel

end TL
