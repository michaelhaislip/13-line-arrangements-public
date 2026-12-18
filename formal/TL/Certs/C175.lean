import TL.Cert

namespace TL
set_option maxRecDepth 100000

def cert175 : Cert where
  bl := [(0, 1, 12), (0, 2, 10), (0, 5, 6), (0, 7, 8), (0, 9, 11), (1, 3, 11), (1, 4, 8), (1, 6, 7), (1, 9, 10), (2, 3, 12), (2, 5, 7), (2, 6, 9), (2, 8, 11), (3, 4, 9), (3, 6, 8), (3, 7, 10), (4, 5, 12), (4, 6, 10), (4, 7, 11), (5, 8, 9), (5, 10, 11), (6, 11, 12), (7, 9, 12), (8, 10, 12)]
  plan := ⟨0, 1, 2, 3, [.meet 12 0 1 2 3, .param 11 1 3 true, .param 6 11 12 false, .meet 8 2 11 3 6, .meet 9 0 11 2 6, .meet 10 0 2 1 9, .meet 4 1 8 3 9, .meet 5 0 6 4 12, .meet 7 0 8 1 6]⟩
  forced := none
  factors := [⟨(TTree.leaf (1) 0 1 0), (0, 1, 4), (TTree.node (TTree.leaf (1) 0 1 0) (TTree.leaf (1) 1 1 0))⟩]
  border := [(2, 5, 7), (3, 7, 10), (4, 6, 10), (4, 7, 11), (5, 8, 9), (5, 10, 11), (7, 9, 12), (8, 10, 12)]
  ident0 := ⟨0, 7, [TTree.nil, (TTree.node (TTree.leaf (-9) 0 0 1) (TTree.node (TTree.leaf (-5) 0 1 1) (TTree.leaf (-7) 0 0 2))), (TTree.node (TTree.leaf (4) 0 0 1) (TTree.node (TTree.leaf (4) 2 0 1) (TTree.leaf (-4) 1 1 1))), (TTree.node (TTree.leaf (18) 0 0 1) (TTree.leaf (7) 0 1 1)), TTree.nil, (TTree.leaf (-4) 0 0 1), (TTree.node (TTree.node (TTree.node (TTree.leaf (-6) 0 0 1) (TTree.leaf (8) 1 0 1)) (TTree.node (TTree.leaf (5) 0 1 1) (TTree.leaf (8) 1 1 1))) (TTree.node (TTree.node (TTree.leaf (4) 2 1 1) (TTree.leaf (-11) 0 2 1)) (TTree.node (TTree.leaf (-7) 0 3 1) (TTree.leaf (7) 0 1 2)))), (TTree.node (TTree.node (TTree.leaf (-17) 0 0 1) (TTree.node (TTree.leaf (8) 1 1 1) (TTree.leaf (4) 2 1 1))) (TTree.node (TTree.node (TTree.leaf (-11) 0 2 1) (TTree.leaf (-7) 0 3 1)) (TTree.node (TTree.leaf (-7) 0 0 2) (TTree.leaf (7) 0 1 2))))], (TTree.node (TTree.node (TTree.leaf (7) 0 0 0) (TTree.leaf (-7) 0 1 1)) (TTree.node (TTree.leaf (14) 1 1 1) (TTree.leaf (-7) 0 2 1))), TTree.nil⟩
  idents := [⟨7, 1, [TTree.nil, (TTree.node (TTree.leaf (4) 0 0 1) (TTree.node (TTree.leaf (6) 0 1 1) (TTree.leaf (6) 0 0 2))), TTree.nil, (TTree.node (TTree.leaf (3) 0 0 1) (TTree.node (TTree.leaf (6) 0 1 1) (TTree.leaf (3) 0 0 2))), TTree.nil, TTree.nil, (TTree.node (TTree.node (TTree.leaf (5) 0 0 1) (TTree.node (TTree.leaf (6) 0 1 1) (TTree.leaf (3) 0 2 1))) (TTree.node (TTree.leaf (1) 0 3 1) (TTree.node (TTree.leaf (1) 0 1 2) (TTree.leaf (4) 0 2 2)))), (TTree.node (TTree.node (TTree.leaf (4) 0 0 1) (TTree.node (TTree.leaf (5) 0 1 1) (TTree.leaf (3) 0 2 1))) (TTree.node (TTree.node (TTree.leaf (1) 0 3 1) (TTree.leaf (6) 0 0 2)) (TTree.node (TTree.leaf (1) 0 1 2) (TTree.leaf (4) 0 2 2))))], (TTree.node (TTree.node (TTree.leaf (1) 0 0 0) (TTree.leaf (6) 0 1 1)) (TTree.node (TTree.leaf (2) 1 1 1) (TTree.leaf (2) 0 2 1))), (TTree.node (TTree.node (TTree.node (TTree.node (TTree.leaf (1) 1 1 1) (TTree.leaf (-1) 0 2 1)) (TTree.node (TTree.leaf (1) 1 2 1) (TTree.leaf (-1) 2 2 1))) (TTree.node (TTree.node (TTree.leaf (-2) 0 3 1) (TTree.leaf (1) 1 3 1)) (TTree.node (TTree.leaf (-1) 2 3 1) (TTree.leaf (-2) 0 4 1)))) (TTree.node (TTree.node (TTree.node (TTree.leaf (1) 1 4 1) (TTree.leaf (-1) 0 5 1)) (TTree.node (TTree.leaf (-2) 0 2 2) (TTree.leaf (-1) 1 2 2))) (TTree.node (TTree.node (TTree.leaf (1) 2 2 2) (TTree.leaf (-2) 0 3 2)) (TTree.node (TTree.leaf (1) 1 3 2) (TTree.node (TTree.leaf (1) 2 3 2) (TTree.leaf (-1) 0 4 2))))))⟩]
  allowed := []

theorem cert175_ok : checkCert cert175 = true := by decide +kernel

end TL
