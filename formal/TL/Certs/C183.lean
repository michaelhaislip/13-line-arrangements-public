import TL.Cert

namespace TL
set_option maxRecDepth 100000

def cert183 : Cert where
  bl := [(0, 1, 12), (0, 2, 11), (0, 4, 6), (0, 7, 10), (0, 8, 9), (1, 3, 11), (1, 4, 7), (1, 6, 8), (1, 9, 10), (2, 3, 12), (2, 5, 8), (2, 6, 10), (2, 7, 9), (3, 5, 9), (3, 6, 7), (3, 8, 10), (4, 5, 10), (4, 8, 11), (4, 9, 12), (5, 6, 12), (5, 7, 11), (6, 9, 11), (7, 8, 12), (10, 11, 12)]
  plan := ⟨0, 1, 2, 3, [.meet 11 0 2 1 3, .meet 12 0 1 2 3, .param 10 11 12 true, .param 8 3 10 false, .meet 6 1 8 2 10, .meet 7 0 10 3 6, .meet 9 0 8 1 10, .meet 4 0 6 1 7, .meet 5 2 8 3 9]⟩
  forced := none
  factors := [⟨(TTree.leaf (1) 1 0 0), (0, 4, 5), (TTree.node (TTree.node (TTree.node (TTree.leaf (1) 0 1 0) (TTree.node (TTree.leaf (-1) 1 1 0) (TTree.leaf (-2) 1 2 0))) (TTree.node (TTree.node (TTree.leaf (2) 2 2 0) (TTree.leaf (-2) 0 3 0)) (TTree.node (TTree.leaf (2) 1 3 0) (TTree.leaf (1) 2 3 0)))) (TTree.node (TTree.node (TTree.leaf (-1) 3 3 0) (TTree.node (TTree.leaf (1) 1 4 0) (TTree.leaf (-2) 2 4 0))) (TTree.node (TTree.node (TTree.leaf (-1) 1 5 0) (TTree.leaf (1) 2 5 0)) (TTree.node (TTree.leaf (2) 1 6 0) (TTree.leaf (1) 0 7 0)))))⟩]
  border := [(2, 7, 9), (4, 5, 10), (4, 8, 11), (4, 9, 12), (5, 6, 12), (5, 7, 11), (6, 9, 11), (7, 8, 12)]
  ident0 := ⟨0, 2, [(TTree.leaf (2) 0 0 1), TTree.nil, TTree.nil, TTree.nil, TTree.nil, (TTree.leaf (1) 0 0 1), (TTree.node (TTree.node (TTree.leaf (-3) 0 0 1) (TTree.node (TTree.leaf (-4) 0 1 1) (TTree.leaf (-1) 0 2 1))) (TTree.node (TTree.node (TTree.leaf (2) 1 0 2) (TTree.leaf (2) 0 1 2)) (TTree.node (TTree.leaf (1) 1 1 2) (TTree.leaf (1) 0 2 2)))), (TTree.node (TTree.node (TTree.leaf (-1) 0 0 1) (TTree.leaf (-2) 0 1 1)) (TTree.node (TTree.leaf (2) 0 0 2) (TTree.leaf (1) 0 1 2)))], (TTree.node (TTree.node (TTree.leaf (2) 0 0 0) (TTree.node (TTree.leaf (2) 1 0 1) (TTree.leaf (-2) 2 0 1))) (TTree.node (TTree.leaf (-1) 1 1 1) (TTree.node (TTree.leaf (-1) 2 1 1) (TTree.leaf (-1) 1 2 1)))), TTree.nil⟩
  idents := [⟨2, 1, [(TTree.leaf (1) 0 0 1), TTree.nil, TTree.nil, TTree.nil, (TTree.leaf (1) 0 0 1), TTree.nil, (TTree.node (TTree.leaf (1) 0 1 1) (TTree.node (TTree.leaf (1) 1 1 1) (TTree.leaf (1) 0 2 1))), (TTree.leaf (1) 0 1 1)], (TTree.leaf (1) 0 0 0), (TTree.node (TTree.node (TTree.leaf (-1) 3 1 1) (TTree.leaf (-2) 1 2 1)) (TTree.node (TTree.leaf (1) 2 3 1) (TTree.leaf (1) 1 4 1)))⟩]
  allowed := []

theorem cert183_ok : checkCert cert183 = true := by decide +kernel

end TL
