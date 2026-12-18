import TL.Cert

namespace TL
set_option maxRecDepth 100000

def cert100 : Cert where
  bl := [(0, 1, 8), (0, 2, 9), (0, 3, 11), (0, 6, 10), (0, 7, 12), (1, 2, 10), (1, 4, 12), (1, 6, 7), (1, 9, 11), (2, 5, 12), (2, 6, 8), (2, 7, 11), (3, 4, 5), (3, 6, 12), (3, 7, 8), (3, 9, 10), (4, 6, 11), (4, 7, 9), (4, 8, 10), (5, 6, 9), (5, 7, 10), (5, 8, 11), (8, 9, 12), (10, 11, 12)]
  plan := ⟨0, 1, 2, 3, [.param 11 0 3 true, .meet 9 0 2 1 11, .meet 10 1 2 3 9, .param 12 10 11 false, .meet 6 0 10 3 12, .meet 7 0 12 1 6, .meet 8 0 1 2 6, .meet 4 1 12 6 11, .meet 5 2 12 3 4]⟩
  forced := none
  factors := [⟨(TTree.leaf (1) 0 1 0), (0, 1, 4), (TTree.node (TTree.node (TTree.leaf (1) 0 0 0) (TTree.leaf (-1) 1 0 0)) (TTree.node (TTree.leaf (-1) 2 1 0) (TTree.leaf (-1) 2 2 0)))⟩]
  border := [(2, 7, 11), (3, 7, 8), (4, 7, 9), (4, 8, 10), (5, 6, 9), (5, 7, 10), (5, 8, 11), (8, 9, 12)]
  ident0 := ⟨0, 4, [(TTree.node (TTree.node (TTree.node (TTree.leaf (-4) 0 0 0) (TTree.leaf (1) 1 0 0)) (TTree.node (TTree.leaf (-8) 0 1 0) (TTree.node (TTree.leaf (1) 1 1 0) (TTree.leaf (-1) 0 2 0)))) (TTree.node (TTree.node (TTree.leaf (-4) 1 2 0) (TTree.node (TTree.leaf (-2) 1 3 0) (TTree.leaf (-2) 0 0 1))) (TTree.node (TTree.leaf (6) 0 2 1) (TTree.node (TTree.leaf (-2) 1 2 1) (TTree.leaf (4) 0 2 2))))), TTree.nil, TTree.nil, (TTree.leaf (-1) 0 0 0), (TTree.leaf (-1) 0 0 0), TTree.nil, TTree.nil, (TTree.node (TTree.node (TTree.node (TTree.leaf (-4) 0 0 0) (TTree.leaf (1) 1 0 0)) (TTree.node (TTree.leaf (-5) 0 1 0) (TTree.node (TTree.leaf (2) 0 2 0) (TTree.leaf (-4) 1 2 0)))) (TTree.node (TTree.node (TTree.leaf (-2) 1 3 0) (TTree.leaf (-2) 0 0 1)) (TTree.node (TTree.leaf (6) 0 2 1) (TTree.node (TTree.leaf (-2) 1 2 1) (TTree.leaf (4) 0 2 2)))))], (TTree.node (TTree.node (TTree.node (TTree.leaf (4) 0 0 0) (TTree.leaf (-8) 0 1 0)) (TTree.node (TTree.leaf (2) 1 1 0) (TTree.leaf (-12) 0 2 0))) (TTree.node (TTree.node (TTree.leaf (-6) 1 3 0) (TTree.leaf (2) 2 3 0)) (TTree.node (TTree.leaf (-8) 0 2 1) (TTree.leaf (-4) 1 3 1)))), TTree.nil⟩
  idents := [⟨2, 1, [(TTree.node (TTree.node (TTree.leaf (1) 2 0 1) (TTree.leaf (1) 0 0 2)) (TTree.node (TTree.leaf (1) 1 0 2) (TTree.leaf (1) 2 0 2))), (TTree.leaf (1) 0 0 1), TTree.nil, TTree.nil, TTree.nil, TTree.nil, TTree.nil, (TTree.node (TTree.node (TTree.leaf (1) 0 0 1) (TTree.node (TTree.leaf (1) 1 0 1) (TTree.leaf (1) 2 0 1))) (TTree.node (TTree.leaf (1) 0 0 2) (TTree.node (TTree.leaf (1) 1 0 2) (TTree.leaf (1) 2 0 2))))], (TTree.node (TTree.node (TTree.leaf (1) 0 0 0) (TTree.leaf (1) 1 1 1)) (TTree.node (TTree.leaf (1) 2 1 1) (TTree.leaf (1) 3 1 1))), (TTree.node (TTree.node (TTree.node (TTree.leaf (-1) 0 1 1) (TTree.node (TTree.leaf (-1) 1 1 1) (TTree.leaf (-1) 2 1 1))) (TTree.node (TTree.leaf (-1) 1 2 1) (TTree.node (TTree.leaf (-1) 2 2 1) (TTree.leaf (-1) 3 2 1)))) (TTree.node (TTree.node (TTree.leaf (-1) 2 3 1) (TTree.node (TTree.leaf (-1) 0 1 2) (TTree.leaf (-1) 1 1 2))) (TTree.node (TTree.node (TTree.leaf (-1) 2 1 2) (TTree.leaf (-1) 1 2 2)) (TTree.node (TTree.leaf (-1) 2 2 2) (TTree.leaf (-1) 3 2 2)))))⟩]
  allowed := []

theorem cert100_ok : checkCert cert100 = true := by decide +kernel

end TL
