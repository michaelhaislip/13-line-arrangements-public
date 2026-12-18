import TL.Cert

namespace TL
set_option maxRecDepth 100000

def cert125 : Cert where
  bl := [(0, 1, 10), (0, 2, 8), (0, 4, 9), (0, 6, 12), (0, 7, 11), (1, 2, 12), (1, 3, 7), (1, 6, 11), (1, 8, 9), (2, 5, 11), (2, 6, 10), (2, 7, 9), (3, 4, 11), (3, 5, 10), (3, 6, 8), (3, 9, 12), (4, 5, 12), (4, 6, 7), (4, 8, 10), (5, 6, 9), (5, 7, 8), (7, 10, 12), (8, 11, 12), (9, 10, 11)]
  plan := ⟨0, 1, 2, 4, [.param 9 0 4 true, .meet 8 0 2 1 9, .meet 10 0 1 4 8, .param 11 9 10 false, .meet 6 1 11 2 10, .meet 7 0 11 2 9, .meet 12 0 6 1 2, .meet 3 1 7 4 11, .meet 5 2 11 3 10]⟩
  forced := none
  factors := [⟨(TTree.node (TTree.leaf (2) 1 0 0) (TTree.node (TTree.leaf (-1) 0 1 0) (TTree.leaf (3) 1 1 0))), (9, 10, 12), (TTree.leaf (-1) 0 1 0)⟩]
  border := [(3, 6, 8), (3, 9, 12), (4, 5, 12), (4, 6, 7), (5, 6, 9), (5, 7, 8), (7, 10, 12), (8, 11, 12)]
  ident0 := ⟨0, 2, [(TTree.node (TTree.leaf (6) 0 0 1) (TTree.leaf (-1) 0 0 2)), TTree.nil, TTree.nil, (TTree.node (TTree.leaf (4) 0 0 1) (TTree.node (TTree.leaf (6) 0 1 1) (TTree.leaf (-1) 0 1 2))), TTree.nil, TTree.nil, (TTree.leaf (8) 0 0 1), (TTree.node (TTree.node (TTree.leaf (14) 0 0 1) (TTree.leaf (12) 0 1 1)) (TTree.node (TTree.leaf (-3) 0 0 2) (TTree.leaf (-2) 0 1 2)))], (TTree.node (TTree.leaf (2) 0 0 0) (TTree.node (TTree.leaf (2) 0 1 1) (TTree.leaf (2) 1 1 1))), TTree.nil⟩
  idents := [⟨2, 1, [(TTree.node (TTree.node (TTree.leaf (1) 1 0 0) (TTree.leaf (1) 0 0 1)) (TTree.node (TTree.leaf (1) 1 1 1) (TTree.leaf (1) 0 1 2))), TTree.nil, TTree.nil, (TTree.node (TTree.leaf (1) 0 0 0) (TTree.node (TTree.leaf (1) 0 1 2) (TTree.leaf (1) 0 2 2))), (TTree.node (TTree.leaf (1) 0 0 0) (TTree.leaf (1) 0 1 1)), TTree.nil, (TTree.leaf (1) 0 0 2), TTree.nil], (TTree.node (TTree.node (TTree.node (TTree.leaf (1) 0 0 0) (TTree.leaf (1) 1 0 0)) (TTree.node (TTree.leaf (1) 0 1 0) (TTree.leaf (1) 1 1 0))) (TTree.node (TTree.node (TTree.leaf (1) 0 1 1) (TTree.leaf (1) 1 1 1)) (TTree.node (TTree.leaf (1) 0 2 1) (TTree.leaf (1) 1 2 1)))), (TTree.node (TTree.node (TTree.node (TTree.node (TTree.node (TTree.leaf (1) 1 0 0) (TTree.leaf (2) 1 1 0)) (TTree.node (TTree.leaf (1) 2 1 0) (TTree.leaf (-1) 3 1 0))) (TTree.node (TTree.node (TTree.leaf (-1) 0 2 0) (TTree.leaf (1) 1 2 0)) (TTree.node (TTree.leaf (3) 2 2 0) (TTree.leaf (-3) 3 2 0)))) (TTree.node (TTree.node (TTree.node (TTree.leaf (3) 2 3 0) (TTree.leaf (-2) 3 3 0)) (TTree.node (TTree.leaf (2) 2 4 0) (TTree.leaf (-1) 1 0 1))) (TTree.node (TTree.node (TTree.leaf (-1) 2 0 1) (TTree.leaf (1) 0 1 1)) (TTree.node (TTree.leaf (-1) 1 1 1) (TTree.node (TTree.leaf (-3) 2 1 1) (TTree.leaf (1) 0 2 1)))))) (TTree.node (TTree.node (TTree.node (TTree.node (TTree.leaf (1) 1 2 1) (TTree.leaf (-2) 2 2 1)) (TTree.node (TTree.leaf (-1) 3 2 1) (TTree.leaf (1) 1 3 1))) (TTree.node (TTree.node (TTree.leaf (2) 2 3 1) (TTree.leaf (-3) 3 3 1)) (TTree.node (TTree.leaf (3) 2 4 1) (TTree.leaf (-2) 3 4 1)))) (TTree.node (TTree.node (TTree.node (TTree.leaf (2) 2 5 1) (TTree.leaf (1) 1 2 2)) (TTree.node (TTree.leaf (-1) 2 2 2) (TTree.leaf (-1) 0 3 2))) (TTree.node (TTree.node (TTree.leaf (3) 1 3 2) (TTree.leaf (-1) 2 3 2)) (TTree.node (TTree.leaf (-1) 0 4 2) (TTree.node (TTree.leaf (2) 1 4 2) (TTree.leaf (1) 2 4 2)))))))⟩]
  allowed := []

theorem cert125_ok : checkCert cert125 = true := by decide +kernel

end TL
