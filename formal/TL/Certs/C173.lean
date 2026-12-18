import TL.Cert

namespace TL
set_option maxRecDepth 100000

def cert173 : Cert where
  bl := [(0, 1, 12), (0, 2, 10), (0, 3, 11), (0, 6, 9), (0, 7, 8), (1, 4, 8), (1, 5, 6), (1, 7, 11), (1, 9, 10), (2, 3, 12), (2, 5, 7), (2, 6, 8), (2, 9, 11), (3, 4, 9), (3, 6, 7), (3, 8, 10), (4, 5, 12), (4, 6, 11), (4, 7, 10), (5, 8, 9), (5, 10, 11), (6, 10, 12), (7, 9, 12), (8, 11, 12)]
  plan := ⟨0, 1, 2, 3, [.meet 12 0 1 2 3, .param 10 0 2 true, .param 6 10 12 false, .meet 8 2 6 3 10, .meet 9 0 6 1 10, .meet 11 0 3 2 9, .meet 4 1 8 3 9, .meet 5 1 6 4 12, .meet 7 0 8 1 11]⟩
  forced := none
  factors := [⟨(TTree.leaf (1) 0 1 0), (0, 1, 4), (TTree.node (TTree.node (TTree.leaf (-1) 1 0 0) (TTree.leaf (1) 2 0 0)) (TTree.node (TTree.leaf (1) 1 1 0) (TTree.leaf (-1) 2 1 0)))⟩]
  border := [(2, 5, 7), (3, 6, 7), (4, 6, 11), (4, 7, 10), (5, 8, 9), (5, 10, 11), (7, 9, 12), (8, 11, 12)]
  ident0 := ⟨0, 11, [TTree.nil, (TTree.node (TTree.node (TTree.leaf (-8) 0 0 0) (TTree.leaf (-10) 1 0 0)) (TTree.node (TTree.leaf (2) 0 1 0) (TTree.leaf (-11) 0 0 1))), (TTree.leaf (2) 0 0 0), TTree.nil, TTree.nil, TTree.nil, (TTree.node (TTree.node (TTree.leaf (4) 0 0 0) (TTree.leaf (10) 1 0 0)) (TTree.node (TTree.leaf (-2) 0 1 0) (TTree.leaf (11) 0 0 1))), (TTree.node (TTree.node (TTree.leaf (-4) 0 0 0) (TTree.leaf (-12) 1 0 0)) (TTree.node (TTree.leaf (-2) 1 1 0) (TTree.leaf (11) 0 0 1)))], (TTree.node (TTree.leaf (11) 0 0 0) (TTree.leaf (-22) 2 1 0)), TTree.nil⟩
  idents := [⟨11, 1, [TTree.nil, (TTree.node (TTree.node (TTree.leaf (1) 0 0 0) (TTree.leaf (7) 1 0 0)) (TTree.node (TTree.leaf (6) 1 1 0) (TTree.node (TTree.leaf (10) 0 0 1) (TTree.leaf (6) 0 1 1)))), TTree.nil, TTree.nil, TTree.nil, TTree.nil, (TTree.node (TTree.node (TTree.leaf (5) 0 0 0) (TTree.leaf (4) 1 0 0)) (TTree.node (TTree.leaf (5) 1 1 0) (TTree.node (TTree.leaf (1) 0 0 1) (TTree.leaf (5) 0 1 1)))), (TTree.node (TTree.node (TTree.leaf (1) 0 0 0) (TTree.leaf (2) 1 0 0)) (TTree.node (TTree.leaf (6) 1 1 0) (TTree.node (TTree.leaf (1) 0 0 1) (TTree.leaf (5) 0 1 1))))], (TTree.node (TTree.node (TTree.leaf (1) 0 0 0) (TTree.leaf (5) 0 1 0)) (TTree.node (TTree.leaf (9) 2 1 0) (TTree.leaf (1) 2 2 0))), (TTree.node (TTree.node (TTree.node (TTree.leaf (-1) 1 1 0) (TTree.node (TTree.leaf (-1) 1 2 0) (TTree.leaf (-2) 2 2 0))) (TTree.node (TTree.node (TTree.leaf (1) 3 2 0) (TTree.leaf (1) 4 2 0)) (TTree.node (TTree.leaf (-1) 2 3 0) (TTree.leaf (1) 4 3 0)))) (TTree.node (TTree.node (TTree.leaf (-1) 0 1 1) (TTree.node (TTree.leaf (-1) 1 1 1) (TTree.leaf (-1) 0 2 1))) (TTree.node (TTree.node (TTree.leaf (-2) 1 2 1) (TTree.leaf (1) 3 2 1)) (TTree.node (TTree.leaf (-1) 1 3 1) (TTree.leaf (1) 3 3 1)))))⟩]
  allowed := []

theorem cert173_ok : checkCert cert173 = true := by decide +kernel

end TL
