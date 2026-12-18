import TL.Cert

namespace TL
set_option maxRecDepth 100000

def cert218 : Cert where
  bl := [(0, 3, 7), (0, 4, 11), (0, 5, 12), (0, 6, 9), (0, 8, 10), (1, 2, 12), (1, 3, 11), (1, 5, 9), (1, 6, 8), (1, 7, 10), (2, 3, 8), (2, 4, 6), (2, 7, 11), (2, 9, 10), (3, 6, 10), (3, 9, 12), (4, 5, 10), (4, 7, 9), (4, 8, 12), (5, 6, 11), (5, 7, 8), (6, 7, 12), (8, 9, 11), (10, 11, 12)]
  plan := ⟨0, 1, 2, 7, [.param 11 2 7 true, .meet 3 0 7 1 11, .param 12 1 2 false, .meet 10 1 7 11 12, .meet 6 3 10 7 12, .meet 8 0 10 1 6, .meet 9 0 6 2 10, .meet 4 0 11 2 6, .meet 5 0 12 1 9]⟩
  forced := none
  factors := [⟨(TTree.leaf (1) 0 1 0), (0, 1, 4), (TTree.node (TTree.node (TTree.leaf (-1) 0 0 0) (TTree.leaf (-1) 0 1 0)) (TTree.node (TTree.leaf (-1) 2 1 0) (TTree.leaf (-1) 2 2 0)))⟩, ⟨(TTree.node (TTree.node (TTree.leaf (-1) 0 0 0) (TTree.node (TTree.leaf (1) 1 0 0) (TTree.leaf (1) 2 0 0))) (TTree.node (TTree.leaf (1) 1 1 0) (TTree.node (TTree.leaf (1) 3 1 0) (TTree.leaf (1) 3 2 0)))), (8, 9, 12), (TTree.leaf (-1) 1 3 0)⟩]
  border := [(2, 3, 8), (3, 9, 12), (4, 5, 10), (4, 7, 9), (4, 8, 12), (5, 6, 11), (5, 7, 8), (8, 9, 11)]
  ident0 := ⟨0, 1, [(TTree.node (TTree.node (TTree.node (TTree.leaf (1) 1 0 1) (TTree.node (TTree.leaf (1) 0 1 1) (TTree.leaf (-1) 1 1 1))) (TTree.node (TTree.leaf (1) 0 0 2) (TTree.node (TTree.leaf (-2) 1 0 2) (TTree.leaf (-1) 2 0 2)))) (TTree.node (TTree.node (TTree.leaf (2) 3 0 2) (TTree.node (TTree.leaf (1) 4 0 2) (TTree.leaf (-1) 0 1 2))) (TTree.node (TTree.node (TTree.leaf (1) 1 1 2) (TTree.leaf (1) 3 1 2)) (TTree.node (TTree.leaf (1) 4 1 2) (TTree.leaf (1) 2 2 2))))), (TTree.node (TTree.node (TTree.leaf (1) 0 0 1) (TTree.node (TTree.leaf (1) 0 1 1) (TTree.leaf (-1) 1 1 1))) (TTree.node (TTree.node (TTree.leaf (1) 1 1 2) (TTree.leaf (-1) 2 1 2)) (TTree.node (TTree.leaf (-1) 3 1 2) (TTree.leaf (-1) 1 2 2)))), TTree.nil, TTree.nil, (TTree.leaf (1) 1 0 1), TTree.nil, TTree.nil, TTree.nil], (TTree.node (TTree.node (TTree.leaf (1) 0 0 0) (TTree.leaf (-1) 0 1 1)) (TTree.node (TTree.leaf (1) 1 1 1) (TTree.node (TTree.leaf (1) 2 1 1) (TTree.leaf (1) 0 2 1)))), TTree.nil⟩
  idents := []
  allowed := []

theorem cert218_ok : checkCert cert218 = true := by decide +kernel

end TL
