import TL.Cert

namespace TL
set_option maxRecDepth 100000

def cert243 : Cert where
  bl := [(0, 5, 9), (0, 6, 11), (0, 7, 10), (0, 8, 12), (1, 2, 11), (1, 3, 12), (1, 5, 8), (1, 6, 10), (1, 7, 9), (2, 4, 10), (2, 5, 12), (2, 6, 9), (2, 7, 8), (3, 4, 9), (3, 5, 6), (3, 7, 11), (3, 8, 10), (4, 5, 7), (4, 6, 8), (4, 11, 12), (5, 10, 11), (6, 7, 12), (8, 9, 11), (9, 10, 12)]
  plan := ⟨0, 1, 2, 6, [.meet 11 0 6 1 2, .param 9 2 6 true, .param 7 1 9 false, .meet 8 2 7 9 11, .meet 10 0 7 1 6, .meet 12 0 8 6 7, .meet 3 1 12 7 11, .meet 4 2 10 3 9, .meet 5 0 9 1 8]⟩
  forced := none
  factors := [⟨(TTree.node (TTree.node (TTree.node (TTree.leaf (1) 3 0 0) (TTree.leaf (1) 4 0 0)) (TTree.node (TTree.leaf (-2) 2 1 0) (TTree.node (TTree.leaf (1) 4 1 0) (TTree.leaf (-4) 2 2 0)))) (TTree.node (TTree.node (TTree.leaf (-2) 3 2 0) (TTree.leaf (2) 0 3 0)) (TTree.node (TTree.leaf (2) 1 3 0) (TTree.node (TTree.leaf (2) 0 4 0) (TTree.leaf (1) 1 4 0))))), (4, 5, 6), (TTree.leaf (-1) 1 0 0)⟩]
  border := [(2, 5, 12), (3, 5, 6), (3, 8, 10), (4, 5, 7), (4, 6, 8), (4, 11, 12), (5, 10, 11), (9, 10, 12)]
  ident0 := ⟨0, 1, [(TTree.node (TTree.node (TTree.node (TTree.leaf (6) 0 0 1) (TTree.node (TTree.leaf (-1) 1 0 1) (TTree.leaf (24) 0 1 1))) (TTree.node (TTree.leaf (1) 1 1 1) (TTree.node (TTree.leaf (12) 0 2 1) (TTree.leaf (-12) 1 1 2)))) (TTree.node (TTree.node (TTree.leaf (2) 2 1 2) (TTree.node (TTree.leaf (8) 0 2 2) (TTree.leaf (-56) 1 2 2))) (TTree.node (TTree.node (TTree.leaf (-2) 2 2 2) (TTree.leaf (48) 0 3 2)) (TTree.node (TTree.leaf (-20) 1 3 2) (TTree.leaf (16) 0 4 2))))), (TTree.node (TTree.leaf (2) 0 0 1) (TTree.node (TTree.leaf (-4) 1 1 2) (TTree.leaf (8) 0 2 2))), (TTree.node (TTree.leaf (2) 0 0 1) (TTree.node (TTree.leaf (-4) 1 1 2) (TTree.leaf (-4) 0 2 2))), TTree.nil, TTree.nil, TTree.nil, (TTree.node (TTree.node (TTree.node (TTree.leaf (-6) 1 0 1) (TTree.leaf (-6) 2 0 1)) (TTree.node (TTree.leaf (2) 0 1 1) (TTree.leaf (1) 1 1 1))) (TTree.node (TTree.node (TTree.leaf (12) 2 1 2) (TTree.leaf (12) 3 1 2)) (TTree.node (TTree.leaf (-8) 1 2 2) (TTree.leaf (-10) 2 2 2)))), (TTree.node (TTree.node (TTree.node (TTree.leaf (-13) 0 0 1) (TTree.leaf (-4) 1 0 1)) (TTree.node (TTree.leaf (-12) 0 1 1) (TTree.leaf (26) 1 1 2))) (TTree.node (TTree.node (TTree.leaf (8) 2 1 2) (TTree.leaf (-32) 0 2 2)) (TTree.node (TTree.leaf (16) 1 2 2) (TTree.leaf (-16) 0 3 2))))], (TTree.node (TTree.leaf (1) 0 0 0) (TTree.leaf (-2) 1 1 1)), TTree.nil⟩
  idents := []
  allowed := []

theorem cert243_ok : checkCert cert243 = true := by decide +kernel

end TL
