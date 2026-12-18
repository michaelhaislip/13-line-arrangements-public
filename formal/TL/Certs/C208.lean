import TL.Cert

namespace TL
set_option maxRecDepth 100000

def cert208 : Cert where
  bl := [(0, 2, 8), (0, 3, 11), (0, 4, 12), (0, 6, 10), (0, 7, 9), (1, 2, 12), (1, 4, 11), (1, 5, 9), (1, 6, 8), (1, 7, 10), (2, 3, 7), (2, 6, 11), (2, 9, 10), (3, 5, 6), (3, 8, 10), (3, 9, 12), (4, 5, 10), (4, 6, 9), (4, 7, 8), (5, 7, 11), (5, 8, 12), (6, 7, 12), (8, 9, 11), (10, 11, 12)]
  plan := ⟨0, 1, 2, 6, [.meet 8 0 2 1 6, .param 11 2 6 true, .param 4 1 11 false, .meet 9 4 6 8 11, .meet 10 0 6 2 9, .meet 12 0 4 1 2, .meet 3 0 11 8 10, .meet 5 1 9 3 6, .meet 7 0 9 1 10]⟩
  forced := none
  factors := [⟨(TTree.leaf (1) 0 1 0), (0, 1, 3), (TTree.node (TTree.leaf (1) 0 0 0) (TTree.leaf (1) 0 1 0))⟩]
  border := [(2, 3, 7), (3, 9, 12), (4, 5, 10), (4, 7, 8), (5, 7, 11), (5, 8, 12), (6, 7, 12), (10, 11, 12)]
  ident0 := ⟨0, 9, [(TTree.node (TTree.node (TTree.leaf (-6) 0 0 2) (TTree.leaf (-4) 1 0 2)) (TTree.node (TTree.leaf (1) 0 1 2) (TTree.leaf (-9) 0 0 3))), (TTree.node (TTree.leaf (8) 1 0 2) (TTree.leaf (9) 0 0 3)), TTree.nil, (TTree.node (TTree.leaf (-2) 0 0 2) (TTree.node (TTree.leaf (4) 1 0 2) (TTree.leaf (9) 0 0 3))), TTree.nil, (TTree.leaf (1) 0 0 2), (TTree.node (TTree.leaf (1) 0 0 2) (TTree.node (TTree.leaf (-4) 1 0 2) (TTree.leaf (-1) 0 1 2))), (TTree.node (TTree.node (TTree.leaf (11) 0 0 2) (TTree.node (TTree.leaf (1) 1 0 2) (TTree.leaf (1) 0 1 2))) (TTree.node (TTree.node (TTree.leaf (-7) 1 1 2) (TTree.leaf (-1) 0 2 2)) (TTree.node (TTree.leaf (-11) 0 1 3) (TTree.leaf (-1) 1 1 3))))], (TTree.node (TTree.node (TTree.node (TTree.leaf (9) 0 0 0) (TTree.leaf (9) 0 1 1)) (TTree.node (TTree.leaf (11) 2 1 2) (TTree.leaf (1) 3 1 2))) (TTree.node (TTree.node (TTree.leaf (-2) 0 2 2) (TTree.leaf (-12) 1 2 2)) (TTree.node (TTree.leaf (1) 2 2 2) (TTree.leaf (1) 3 2 2)))), TTree.nil⟩
  idents := [⟨3, 1, [(TTree.node (TTree.node (TTree.leaf (1) 0 0 2) (TTree.leaf (2) 1 0 2)) (TTree.node (TTree.leaf (2) 0 1 2) (TTree.node (TTree.leaf (2) 1 1 2) (TTree.leaf (2) 0 0 3)))), (TTree.node (TTree.leaf (1) 1 0 2) (TTree.leaf (1) 0 0 3)), (TTree.leaf (2) 0 0 2), (TTree.node (TTree.leaf (2) 1 0 2) (TTree.leaf (1) 0 0 3)), TTree.nil, (TTree.node (TTree.leaf (1) 0 0 2) (TTree.node (TTree.leaf (2) 0 1 2) (TTree.leaf (1) 1 1 2))), (TTree.node (TTree.leaf (2) 0 0 2) (TTree.leaf (2) 0 1 2)), (TTree.node (TTree.node (TTree.node (TTree.leaf (1) 1 0 2) (TTree.leaf (1) 0 1 2)) (TTree.node (TTree.leaf (1) 1 1 2) (TTree.leaf (1) 2 1 2))) (TTree.node (TTree.node (TTree.leaf (1) 0 2 2) (TTree.leaf (2) 1 2 2)) (TTree.node (TTree.leaf (1) 0 3 2) (TTree.leaf (2) 1 1 3))))], (TTree.node (TTree.node (TTree.leaf (1) 0 0 0) (TTree.node (TTree.leaf (1) 0 1 1) (TTree.leaf (1) 3 1 2))) (TTree.node (TTree.node (TTree.leaf (1) 0 2 2) (TTree.leaf (2) 1 2 2)) (TTree.node (TTree.leaf (1) 2 2 2) (TTree.leaf (1) 3 2 2)))), (TTree.node (TTree.node (TTree.node (TTree.node (TTree.leaf (1) 2 2 2) (TTree.leaf (-1) 3 2 2)) (TTree.node (TTree.leaf (1) 0 3 2) (TTree.leaf (-2) 1 3 2))) (TTree.node (TTree.node (TTree.leaf (2) 2 3 2) (TTree.leaf (-1) 4 3 2)) (TTree.node (TTree.leaf (2) 0 4 2) (TTree.leaf (-3) 1 4 2)))) (TTree.node (TTree.node (TTree.node (TTree.leaf (2) 3 4 2) (TTree.leaf (2) 0 5 2)) (TTree.node (TTree.leaf (-2) 2 5 2) (TTree.leaf (1) 1 6 2))) (TTree.node (TTree.node (TTree.leaf (-1) 3 2 3) (TTree.leaf (-1) 1 3 3)) (TTree.node (TTree.leaf (1) 2 3 3) (TTree.node (TTree.leaf (-1) 3 3 3) (TTree.leaf (-1) 1 4 3))))))⟩]
  allowed := []

theorem cert208_ok : checkCert cert208 = true := by decide +kernel

end TL
