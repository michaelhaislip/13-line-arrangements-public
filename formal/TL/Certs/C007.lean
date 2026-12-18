import TL.Cert

namespace TL
set_option maxRecDepth 100000

def cert7 : Cert where
  bl := [(0, 1, 7), (0, 2, 12), (0, 4, 9), (0, 6, 11), (0, 8, 10), (1, 3, 11), (1, 5, 10), (1, 6, 12), (1, 8, 9), (2, 3, 8), (2, 5, 11), (2, 6, 10), (2, 7, 9), (3, 4, 10), (3, 6, 7), (3, 9, 12), (4, 5, 12), (4, 6, 8), (4, 7, 11), (5, 6, 9), (5, 7, 8), (7, 10, 12), (8, 11, 12), (9, 10, 11)]
  plan := ⟨0, 1, 2, 6, [.meet 12 0 2 1 6, .param 10 2 6 true, .meet 7 0 1 10 12, .param 9 2 7 false, .meet 3 6 7 9 12, .meet 4 0 9 3 10, .meet 5 1 10 4 12, .meet 8 0 10 1 9, .meet 11 0 6 1 3]⟩
  forced := none
  factors := [⟨(TTree.node (TTree.node (TTree.leaf (1) 1 0 0) (TTree.node (TTree.leaf (1) 0 1 0) (TTree.leaf (2) 1 1 0))) (TTree.node (TTree.leaf (2) 0 2 0) (TTree.node (TTree.leaf (2) 1 2 0) (TTree.leaf (1) 0 3 0)))), (7, 8, 11), (TTree.leaf (-1) 1 0 0)⟩]
  border := [(2, 3, 8), (2, 5, 11), (4, 6, 8), (4, 7, 11), (5, 6, 9), (5, 7, 8), (8, 11, 12), (9, 10, 11)]
  ident0 := ⟨0, 1, [(TTree.node (TTree.node (TTree.node (TTree.leaf (1) 1 0 1) (TTree.node (TTree.leaf (-1) 0 1 1) (TTree.leaf (2) 1 1 1))) (TTree.node (TTree.leaf (1) 0 0 2) (TTree.node (TTree.leaf (-3) 1 0 2) (TTree.leaf (1) 2 0 2)))) (TTree.node (TTree.node (TTree.leaf (3) 0 1 2) (TTree.node (TTree.leaf (-7) 1 1 2) (TTree.leaf (2) 2 1 2))) (TTree.node (TTree.node (TTree.leaf (2) 0 2 2) (TTree.leaf (-3) 1 2 2)) (TTree.node (TTree.leaf (-1) 0 3 2) (TTree.leaf (2) 1 3 2))))), TTree.nil, TTree.nil, TTree.nil, TTree.nil, TTree.nil, (TTree.node (TTree.node (TTree.node (TTree.leaf (1) 1 0 1) (TTree.node (TTree.leaf (-3) 0 1 1) (TTree.leaf (2) 1 1 1))) (TTree.node (TTree.node (TTree.leaf (-2) 0 2 1) (TTree.leaf (2) 0 0 2)) (TTree.node (TTree.leaf (-3) 1 0 2) (TTree.leaf (1) 2 0 2)))) (TTree.node (TTree.node (TTree.node (TTree.leaf (9) 0 1 2) (TTree.leaf (-9) 1 1 2)) (TTree.node (TTree.leaf (2) 2 1 2) (TTree.leaf (10) 0 2 2))) (TTree.node (TTree.node (TTree.leaf (-5) 1 2 2) (TTree.leaf (1) 0 3 2)) (TTree.node (TTree.leaf (2) 1 3 2) (TTree.leaf (-2) 0 4 2))))), (TTree.node (TTree.node (TTree.node (TTree.leaf (-1) 0 0 1) (TTree.node (TTree.leaf (-1) 1 0 1) (TTree.leaf (-1) 0 1 1))) (TTree.node (TTree.leaf (-2) 1 1 1) (TTree.node (TTree.leaf (2) 1 0 2) (TTree.leaf (-1) 2 0 2)))) (TTree.node (TTree.node (TTree.leaf (1) 0 1 2) (TTree.node (TTree.leaf (5) 1 1 2) (TTree.leaf (-2) 2 1 2))) (TTree.node (TTree.node (TTree.leaf (1) 0 2 2) (TTree.leaf (3) 1 2 2)) (TTree.node (TTree.leaf (-1) 0 3 2) (TTree.leaf (-2) 1 3 2)))))], (TTree.node (TTree.node (TTree.leaf (1) 0 0 0) (TTree.leaf (1) 1 0 1)) (TTree.node (TTree.leaf (1) 0 1 1) (TTree.leaf (1) 0 2 1))), TTree.nil⟩
  idents := []
  allowed := []

theorem cert7_ok : checkCert cert7 = true := by decide +kernel

end TL
