import TL.Cert

namespace TL
set_option maxRecDepth 100000

def cert58 : Cert where
  bl := [(0, 1, 7), (0, 2, 8), (0, 5, 12), (0, 6, 9), (0, 10, 11), (1, 2, 10), (1, 3, 11), (1, 6, 8), (1, 9, 12), (2, 4, 9), (2, 6, 7), (2, 11, 12), (3, 4, 5), (3, 6, 10), (3, 7, 12), (3, 8, 9), (4, 6, 12), (4, 7, 10), (4, 8, 11), (5, 6, 11), (5, 7, 8), (5, 9, 10), (7, 9, 11), (8, 10, 12)]
  plan := ⟨0, 1, 2, 4, [.param 10 1 2 true, .meet 7 0 1 4 10, .param 6 2 7 false, .meet 8 0 2 1 6, .meet 9 0 6 2 4, .meet 11 0 10 4 8, .meet 12 1 9 2 11, .meet 3 1 11 6 10, .meet 5 0 12 3 4]⟩
  forced := none
  factors := [⟨(TTree.node (TTree.leaf (-1) 0 0 0) (TTree.node (TTree.leaf (1) 0 1 0) (TTree.leaf (1) 1 2 0))), (8, 9, 10), (TTree.leaf (1) 0 0 0)⟩]
  border := [(3, 7, 12), (3, 8, 9), (4, 6, 12), (5, 6, 11), (5, 7, 8), (5, 9, 10), (7, 9, 11), (8, 10, 12)]
  ident0 := ⟨0, 1, [TTree.nil, TTree.nil, (TTree.leaf (-1) 0 0 3), TTree.nil, TTree.nil, TTree.nil, (TTree.node (TTree.node (TTree.node (TTree.leaf (1) 0 2 2) (TTree.leaf (1) 0 0 3)) (TTree.node (TTree.leaf (1) 0 1 3) (TTree.leaf (-1) 0 2 3))) (TTree.node (TTree.node (TTree.leaf (1) 0 3 3) (TTree.leaf (2) 0 1 4)) (TTree.node (TTree.leaf (-1) 0 2 4) (TTree.node (TTree.leaf (-2) 0 3 4) (TTree.leaf (1) 0 4 4))))), (TTree.leaf (1) 0 0 3)], (TTree.node (TTree.node (TTree.node (TTree.leaf (1) 0 0 0) (TTree.node (TTree.leaf (-1) 0 0 1) (TTree.leaf (1) 0 1 1))) (TTree.node (TTree.leaf (1) 1 2 1) (TTree.node (TTree.leaf (1) 0 0 2) (TTree.leaf (-2) 0 1 2)))) (TTree.node (TTree.node (TTree.leaf (1) 0 2 2) (TTree.node (TTree.leaf (-1) 1 2 2) (TTree.leaf (1) 1 3 2))) (TTree.node (TTree.node (TTree.leaf (2) 1 1 3) (TTree.leaf (-1) 1 2 3)) (TTree.node (TTree.leaf (-2) 1 3 3) (TTree.leaf (1) 1 4 3))))), TTree.nil⟩
  idents := []
  allowed := []

theorem cert58_ok : checkCert cert58 = true := by decide +kernel

end TL
