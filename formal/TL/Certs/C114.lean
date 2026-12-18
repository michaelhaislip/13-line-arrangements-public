import TL.Cert

namespace TL
set_option maxRecDepth 100000

def cert114 : Cert where
  bl := [(0, 1, 8), (0, 2, 10), (0, 3, 11), (0, 6, 12), (0, 7, 9), (1, 2, 9), (1, 4, 12), (1, 6, 11), (1, 7, 10), (2, 5, 12), (2, 6, 8), (2, 7, 11), (3, 4, 5), (3, 6, 9), (3, 7, 12), (3, 8, 10), (4, 6, 7), (4, 8, 11), (4, 9, 10), (5, 6, 10), (5, 7, 8), (5, 9, 11), (8, 9, 12), (10, 11, 12)]
  plan := ⟨0, 1, 2, 4, [.param 12 1 4 true, .param 9 1 2 false, .meet 8 0 1 9 12, .meet 10 0 2 4 9, .meet 11 4 8 10 12, .meet 3 0 11 8 10, .meet 5 2 12 3 4, .meet 6 0 12 1 11, .meet 7 0 9 1 10]⟩
  forced := none
  factors := [⟨(TTree.leaf (1) 0 1 0), (0, 1, 3), (TTree.node (TTree.node (TTree.leaf (-1) 1 0 0) (TTree.leaf (2) 2 0 0)) (TTree.node (TTree.leaf (-1) 3 0 0) (TTree.node (TTree.leaf (-1) 1 1 0) (TTree.leaf (1) 2 1 0))))⟩]
  border := [(2, 6, 8), (2, 7, 11), (3, 6, 9), (3, 7, 12), (4, 6, 7), (5, 6, 10), (5, 7, 8), (5, 9, 11)]
  ident0 := ⟨0, 4, [(TTree.node (TTree.node (TTree.leaf (12) 0 0 0) (TTree.leaf (3) 0 1 0)) (TTree.node (TTree.leaf (1) 0 0 1) (TTree.leaf (-6) 0 1 1))), (TTree.leaf (-3) 0 0 1), TTree.nil, (TTree.node (TTree.leaf (-12) 0 0 0) (TTree.node (TTree.leaf (-3) 0 1 0) (TTree.leaf (-10) 0 0 1))), (TTree.node (TTree.node (TTree.node (TTree.leaf (12) 0 0 0) (TTree.node (TTree.leaf (12) 1 0 0) (TTree.leaf (-12) 2 0 0))) (TTree.node (TTree.leaf (-9) 0 1 0) (TTree.node (TTree.leaf (15) 1 1 0) (TTree.leaf (-3) 2 1 0)))) (TTree.node (TTree.node (TTree.leaf (-3) 0 2 0) (TTree.node (TTree.leaf (3) 1 2 0) (TTree.leaf (-5) 0 0 1))) (TTree.node (TTree.node (TTree.leaf (7) 1 0 1) (TTree.leaf (-10) 2 0 1)) (TTree.node (TTree.leaf (-19) 0 1 1) (TTree.leaf (10) 1 1 1))))), TTree.nil, TTree.nil, TTree.nil], (TTree.node (TTree.node (TTree.leaf (4) 0 0 0) (TTree.leaf (24) 0 1 0)) (TTree.node (TTree.leaf (-36) 1 1 0) (TTree.node (TTree.leaf (6) 0 2 0) (TTree.leaf (-9) 1 2 0)))), TTree.nil⟩
  idents := [⟨2, 1, [(TTree.leaf (1) 0 0 1), TTree.nil, TTree.nil, (TTree.node (TTree.leaf (1) 0 0 1) (TTree.leaf (1) 0 0 2)), (TTree.node (TTree.node (TTree.node (TTree.leaf (1) 0 0 1) (TTree.leaf (1) 1 0 1)) (TTree.node (TTree.leaf (1) 2 0 1) (TTree.leaf (1) 0 1 1))) (TTree.node (TTree.node (TTree.leaf (1) 1 1 1) (TTree.leaf (1) 1 0 2)) (TTree.node (TTree.leaf (1) 2 0 2) (TTree.node (TTree.leaf (1) 0 1 2) (TTree.leaf (1) 1 1 2))))), TTree.nil, TTree.nil, TTree.nil], (TTree.node (TTree.leaf (1) 0 0 0) (TTree.node (TTree.leaf (1) 0 1 1) (TTree.leaf (1) 1 1 1))), (TTree.node (TTree.node (TTree.node (TTree.node (TTree.leaf (-1) 0 1 1) (TTree.leaf (1) 1 1 1)) (TTree.node (TTree.leaf (2) 2 1 1) (TTree.leaf (-1) 3 1 1))) (TTree.node (TTree.node (TTree.leaf (-1) 0 2 1) (TTree.leaf (3) 2 2 1)) (TTree.node (TTree.leaf (-1) 3 2 1) (TTree.leaf (1) 2 3 1)))) (TTree.node (TTree.node (TTree.node (TTree.leaf (-1) 1 1 2) (TTree.leaf (2) 2 1 2)) (TTree.node (TTree.leaf (-1) 3 1 2) (TTree.leaf (-1) 0 2 2))) (TTree.node (TTree.node (TTree.leaf (-1) 1 2 2) (TTree.leaf (3) 2 2 2)) (TTree.node (TTree.leaf (-1) 3 2 2) (TTree.leaf (1) 2 3 2)))))⟩]
  allowed := []

theorem cert114_ok : checkCert cert114 = true := by decide +kernel

end TL
