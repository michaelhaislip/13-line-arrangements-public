import TL.Cert

namespace TL
set_option maxRecDepth 100000

def cert161 : Cert where
  bl := [(0, 1, 12), (0, 2, 8), (0, 3, 11), (0, 6, 9), (0, 7, 10), (1, 2, 9), (1, 4, 10), (1, 6, 7), (1, 8, 11), (2, 5, 12), (2, 6, 10), (2, 7, 11), (3, 4, 5), (3, 6, 12), (3, 7, 8), (3, 9, 10), (4, 6, 8), (4, 7, 12), (4, 9, 11), (5, 6, 11), (5, 7, 9), (5, 8, 10), (8, 9, 12), (10, 11, 12)]
  plan := ⟨0, 1, 2, 5, [.meet 12 0 1 2 5, .param 8 0 2 true, .meet 9 1 2 8 12, .param 6 0 9 false, .meet 7 1 6 5 9, .meet 10 0 7 2 6, .meet 11 1 8 2 7, .meet 3 0 11 6 12, .meet 4 1 10 3 5]⟩
  forced := none
  factors := [⟨(TTree.node (TTree.node (TTree.leaf (2) 2 0 0) (TTree.node (TTree.leaf (2) 1 1 0) (TTree.leaf (3) 2 1 0))) (TTree.node (TTree.leaf (1) 0 2 0) (TTree.node (TTree.leaf (1) 1 2 0) (TTree.leaf (1) 2 2 0)))), (9, 10, 11), (TTree.leaf (1) 1 1 0)⟩]
  border := [(3, 7, 8), (3, 9, 10), (4, 6, 8), (4, 7, 12), (4, 9, 11), (5, 6, 11), (5, 8, 10), (10, 11, 12)]
  ident0 := ⟨0, 2, [(TTree.node (TTree.node (TTree.leaf (1) 0 0 1) (TTree.leaf (4) 0 1 1)) (TTree.node (TTree.leaf (-1) 0 1 2) (TTree.node (TTree.leaf (-3) 0 2 2) (TTree.leaf (-4) 0 3 2)))), TTree.nil, TTree.nil, TTree.nil, TTree.nil, (TTree.node (TTree.node (TTree.node (TTree.leaf (4) 0 0 1) (TTree.leaf (6) 1 0 1)) (TTree.node (TTree.leaf (10) 0 1 1) (TTree.leaf (6) 1 1 1))) (TTree.node (TTree.node (TTree.leaf (-2) 1 1 2) (TTree.leaf (-6) 0 2 2)) (TTree.node (TTree.leaf (-8) 1 2 2) (TTree.node (TTree.leaf (-10) 0 3 2) (TTree.leaf (-6) 1 3 2))))), (TTree.node (TTree.node (TTree.node (TTree.leaf (-8) 0 0 1) (TTree.node (TTree.leaf (13) 1 0 1) (TTree.leaf (-5) 2 0 1))) (TTree.node (TTree.node (TTree.leaf (3) 0 1 1) (TTree.leaf (7) 1 1 1)) (TTree.node (TTree.leaf (11) 0 2 1) (TTree.leaf (-3) 1 1 2)))) (TTree.node (TTree.node (TTree.leaf (3) 2 1 2) (TTree.node (TTree.leaf (7) 0 2 2) (TTree.leaf (-16) 1 2 2))) (TTree.node (TTree.node (TTree.leaf (5) 2 2 2) (TTree.leaf (-8) 0 3 2)) (TTree.node (TTree.leaf (-7) 1 3 2) (TTree.leaf (-11) 0 4 2))))), (TTree.node (TTree.node (TTree.node (TTree.leaf (-18) 0 0 1) (TTree.leaf (5) 1 0 1)) (TTree.node (TTree.leaf (3) 0 1 1) (TTree.node (TTree.leaf (11) 0 2 1) (TTree.leaf (4) 0 1 2)))) (TTree.node (TTree.node (TTree.leaf (-3) 1 1 2) (TTree.leaf (17) 0 2 2)) (TTree.node (TTree.leaf (-5) 1 2 2) (TTree.node (TTree.leaf (-8) 0 3 2) (TTree.leaf (-11) 0 4 2)))))], (TTree.node (TTree.leaf (2) 0 0 0) (TTree.leaf (-2) 0 2 1)), TTree.nil⟩
  idents := [⟨2, 1, [(TTree.node (TTree.leaf (1) 1 0 2) (TTree.leaf (1) 2 0 2)), TTree.nil, TTree.nil, TTree.nil, TTree.nil, (TTree.node (TTree.leaf (1) 0 0 1) (TTree.leaf (1) 1 1 2)), (TTree.node (TTree.leaf (1) 2 0 2) (TTree.leaf (1) 3 0 2)), TTree.nil], (TTree.node (TTree.leaf (1) 0 0 0) (TTree.node (TTree.leaf (1) 2 0 1) (TTree.leaf (1) 1 1 1))), (TTree.node (TTree.node (TTree.node (TTree.leaf (-1) 2 0 1) (TTree.leaf (-1) 2 1 1)) (TTree.node (TTree.leaf (-1) 4 0 2) (TTree.node (TTree.leaf (-2) 3 1 2) (TTree.leaf (-1) 4 1 2)))) (TTree.node (TTree.node (TTree.leaf (-1) 2 2 2) (TTree.node (TTree.leaf (-2) 3 2 2) (TTree.leaf (-1) 4 2 2))) (TTree.node (TTree.leaf (-1) 2 3 2) (TTree.node (TTree.leaf (-2) 3 3 2) (TTree.leaf (-1) 4 3 2)))))⟩]
  allowed := []

theorem cert161_ok : checkCert cert161 = true := by decide +kernel

end TL
