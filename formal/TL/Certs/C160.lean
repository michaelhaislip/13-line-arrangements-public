import TL.Cert

namespace TL
set_option maxRecDepth 100000

def cert160 : Cert where
  bl := [(0, 1, 12), (0, 2, 8), (0, 3, 10), (0, 6, 11), (0, 7, 9), (1, 2, 9), (1, 4, 11), (1, 6, 10), (1, 7, 8), (2, 5, 12), (2, 6, 7), (2, 10, 11), (3, 4, 5), (3, 6, 12), (3, 7, 11), (3, 8, 9), (4, 6, 9), (4, 7, 12), (4, 8, 10), (5, 6, 8), (5, 7, 10), (5, 9, 11), (8, 11, 12), (9, 10, 12)]
  plan := ⟨0, 1, 2, 5, [.meet 12 0 1 2 5, .param 8 0 2 true, .param 11 8 12 false, .meet 6 0 11 5 8, .meet 7 1 8 2 6, .meet 9 0 7 1 2, .meet 10 1 6 2 11, .meet 3 0 10 6 12, .meet 4 1 11 3 5]⟩
  forced := none
  factors := [⟨(TTree.leaf (1) 0 1 0), (0, 2, 7), (TTree.leaf (1) 0 0 0)⟩]
  border := [(3, 7, 11), (3, 8, 9), (4, 6, 9), (4, 7, 12), (4, 8, 10), (5, 7, 10), (5, 9, 11), (9, 10, 12)]
  ident0 := ⟨0, 2, [(TTree.node (TTree.node (TTree.leaf (-13) 0 0 0) (TTree.node (TTree.leaf (-8) 1 0 0) (TTree.leaf (5) 0 1 0))) (TTree.node (TTree.node (TTree.leaf (10) 0 0 1) (TTree.leaf (-4) 1 0 1)) (TTree.node (TTree.leaf (4) 0 1 1) (TTree.leaf (8) 0 0 2)))), (TTree.node (TTree.node (TTree.leaf (15) 0 0 0) (TTree.leaf (12) 1 0 0)) (TTree.node (TTree.leaf (-6) 0 1 0) (TTree.leaf (-24) 0 0 1))), TTree.nil, TTree.nil, TTree.nil, (TTree.node (TTree.node (TTree.leaf (3) 0 0 0) (TTree.leaf (6) 0 0 1)) (TTree.node (TTree.leaf (4) 1 0 1) (TTree.node (TTree.leaf (-4) 0 1 1) (TTree.leaf (-8) 0 0 2)))), (TTree.node (TTree.node (TTree.node (TTree.leaf (10) 0 0 0) (TTree.leaf (8) 1 0 0)) (TTree.node (TTree.leaf (-7) 0 1 0) (TTree.node (TTree.leaf (-11) 1 1 0) (TTree.leaf (-8) 2 1 0)))) (TTree.node (TTree.node (TTree.leaf (1) 0 2 0) (TTree.node (TTree.leaf (2) 1 2 0) (TTree.leaf (-10) 0 0 1))) (TTree.node (TTree.leaf (4) 1 0 1) (TTree.node (TTree.leaf (4) 0 1 1) (TTree.leaf (16) 1 1 1))))), (TTree.node (TTree.node (TTree.leaf (8) 0 0 0) (TTree.leaf (4) 1 0 0)) (TTree.node (TTree.leaf (-4) 0 1 0) (TTree.leaf (-8) 0 0 1)))], (TTree.node (TTree.node (TTree.node (TTree.leaf (2) 0 0 0) (TTree.leaf (10) 0 1 0)) (TTree.node (TTree.leaf (24) 1 1 0) (TTree.node (TTree.leaf (8) 2 1 0) (TTree.leaf (-10) 0 2 0)))) (TTree.node (TTree.node (TTree.leaf (-12) 1 2 0) (TTree.leaf (4) 0 3 0)) (TTree.node (TTree.leaf (-8) 0 1 1) (TTree.node (TTree.leaf (8) 2 1 1) (TTree.leaf (8) 0 2 1))))), TTree.nil⟩
  idents := [⟨2, 1, [(TTree.leaf (1) 0 0 0), (TTree.leaf (1) 0 0 0), TTree.nil, TTree.nil, TTree.nil, (TTree.leaf (1) 1 0 0), (TTree.node (TTree.node (TTree.leaf (1) 0 0 0) (TTree.leaf (1) 1 0 0)) (TTree.node (TTree.leaf (1) 0 0 1) (TTree.leaf (1) 0 1 1))), TTree.nil], (TTree.node (TTree.node (TTree.leaf (1) 0 0 0) (TTree.leaf (1) 0 1 0)) (TTree.node (TTree.leaf (1) 2 1 0) (TTree.leaf (1) 2 2 0))), (TTree.node (TTree.node (TTree.leaf (-1) 1 2 0) (TTree.node (TTree.leaf (2) 2 3 0) (TTree.leaf (1) 3 3 0))) (TTree.node (TTree.node (TTree.leaf (-1) 0 1 1) (TTree.leaf (-1) 1 1 1)) (TTree.node (TTree.leaf (-1) 0 2 1) (TTree.leaf (1) 1 3 1))))⟩]
  allowed := []

theorem cert160_ok : checkCert cert160 = true := by decide +kernel

end TL
