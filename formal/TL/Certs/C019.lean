import TL.Cert

namespace TL
set_option maxRecDepth 100000

def cert19 : Cert where
  bl := [(0, 1, 12), (0, 2, 10), (0, 4, 8), (0, 6, 7), (0, 9, 11), (1, 3, 11), (1, 5, 6), (1, 7, 8), (1, 9, 10), (2, 3, 12), (2, 5, 7), (2, 6, 9), (2, 8, 11), (3, 4, 9), (3, 6, 8), (3, 7, 10), (4, 5, 12), (4, 6, 10), (4, 7, 11), (5, 8, 9), (5, 10, 11), (6, 11, 12), (7, 9, 12), (8, 10, 12)]
  plan := ⟨0, 1, 2, 3, [.meet 12 0 1 2 3, .param 11 1 3 true, .param 8 2 11 false, .meet 6 3 8 11 12, .meet 7 0 6 1 8, .meet 9 0 11 2 6, .meet 10 0 2 1 9, .meet 4 0 8 3 9, .meet 5 1 6 2 7]⟩
  forced := none
  factors := [⟨(TTree.leaf (1) 0 1 0), (0, 1, 4), (TTree.node (TTree.node (TTree.leaf (1) 0 1 0) (TTree.leaf (-1) 2 1 0)) (TTree.node (TTree.leaf (1) 0 2 0) (TTree.leaf (1) 1 2 0)))⟩, ⟨(TTree.node (TTree.node (TTree.leaf (1) 0 0 0) (TTree.node (TTree.leaf (-2) 2 0 0) (TTree.leaf (1) 3 0 0))) (TTree.node (TTree.node (TTree.leaf (2) 0 1 0) (TTree.leaf (-3) 2 1 0)) (TTree.node (TTree.leaf (1) 0 2 0) (TTree.leaf (1) 1 2 0)))), (7, 10, 12), (TTree.leaf (1) 0 2 0)⟩]
  border := [(3, 7, 10), (4, 5, 12), (4, 6, 10), (4, 7, 11), (5, 8, 9), (5, 10, 11), (7, 9, 12), (8, 10, 12)]
  ident0 := ⟨0, 1, [(TTree.node (TTree.node (TTree.node (TTree.leaf (-6) 0 0 1) (TTree.leaf (-4) 1 0 1)) (TTree.node (TTree.leaf (2) 0 0 2) (TTree.node (TTree.leaf (-2) 2 0 2) (TTree.leaf (10) 0 1 2)))) (TTree.node (TTree.node (TTree.leaf (-6) 2 1 2) (TTree.node (TTree.leaf (14) 0 2 2) (TTree.leaf (4) 1 2 2))) (TTree.node (TTree.leaf (-4) 2 2 2) (TTree.node (TTree.leaf (6) 0 3 2) (TTree.leaf (4) 1 3 2))))), TTree.nil, TTree.nil, TTree.nil, TTree.nil, TTree.nil, (TTree.node (TTree.node (TTree.node (TTree.node (TTree.leaf (-2) 0 0 1) (TTree.leaf (-2) 1 0 1)) (TTree.node (TTree.leaf (3) 0 1 1) (TTree.leaf (2) 1 1 1))) (TTree.node (TTree.node (TTree.leaf (1) 1 0 2) (TTree.leaf (-1) 2 0 2)) (TTree.node (TTree.leaf (1) 0 1 2) (TTree.leaf (2) 1 1 2)))) (TTree.node (TTree.node (TTree.node (TTree.leaf (-2) 2 1 2) (TTree.leaf (-1) 0 2 2)) (TTree.node (TTree.leaf (3) 1 2 2) (TTree.leaf (1) 2 2 2))) (TTree.node (TTree.node (TTree.leaf (-5) 0 3 2) (TTree.leaf (2) 2 3 2)) (TTree.node (TTree.leaf (-3) 0 4 2) (TTree.leaf (-2) 1 4 2))))), (TTree.node (TTree.node (TTree.node (TTree.node (TTree.leaf (2) 0 0 1) (TTree.leaf (-1) 1 0 1)) (TTree.node (TTree.leaf (-3) 1 1 1) (TTree.leaf (-2) 2 1 1))) (TTree.node (TTree.node (TTree.leaf (-1) 0 1 2) (TTree.leaf (3) 1 1 2)) (TTree.node (TTree.leaf (-1) 2 1 2) (TTree.node (TTree.leaf (-1) 3 1 2) (TTree.leaf (-2) 0 2 2))))) (TTree.node (TTree.node (TTree.node (TTree.leaf (8) 1 2 2) (TTree.leaf (-1) 2 2 2)) (TTree.node (TTree.leaf (-3) 3 2 2) (TTree.leaf (-1) 0 3 2))) (TTree.node (TTree.node (TTree.leaf (8) 1 3 2) (TTree.leaf (2) 2 3 2)) (TTree.node (TTree.leaf (-2) 3 3 2) (TTree.node (TTree.leaf (3) 1 4 2) (TTree.leaf (2) 2 4 2))))))], (TTree.node (TTree.node (TTree.leaf (1) 0 0 0) (TTree.node (TTree.leaf (-1) 0 1 1) (TTree.leaf (1) 1 1 1))) (TTree.node (TTree.leaf (-2) 0 2 1) (TTree.node (TTree.leaf (1) 1 2 1) (TTree.leaf (-1) 0 3 1)))), TTree.nil⟩
  idents := []
  allowed := []

theorem cert19_ok : checkCert cert19 = true := by decide +kernel

end TL
