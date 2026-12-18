import TL.Cert

namespace TL
set_option maxRecDepth 100000

def cert36 : Cert where
  bl := [(0, 1, 3), (0, 5, 11), (0, 6, 12), (0, 7, 9), (0, 8, 10), (1, 2, 10), (1, 6, 9), (1, 7, 12), (1, 8, 11), (2, 4, 5), (2, 6, 7), (2, 8, 12), (2, 9, 11), (3, 4, 12), (3, 6, 8), (3, 7, 11), (3, 9, 10), (4, 6, 11), (4, 7, 10), (4, 8, 9), (5, 6, 10), (5, 7, 8), (5, 9, 12), (10, 11, 12)]
  plan := ⟨0, 1, 2, 6, [.param 12 0 6 true, .meet 7 1 12 2 6, .meet 9 0 7 1 6, .param 11 2 9 false, .meet 3 0 1 7 11, .meet 4 3 12 6 11, .meet 5 0 11 2 4, .meet 8 1 11 2 12, .meet 10 0 8 1 2]⟩
  forced := none
  factors := [⟨(TTree.node (TTree.node (TTree.node (TTree.leaf (-1) 2 0 0) (TTree.leaf (-1) 0 1 0)) (TTree.node (TTree.leaf (-1) 1 1 0) (TTree.leaf (-1) 0 2 0))) (TTree.node (TTree.node (TTree.leaf (1) 1 2 0) (TTree.leaf (2) 2 2 0)) (TTree.node (TTree.leaf (1) 1 3 0) (TTree.leaf (1) 2 3 0)))), (5, 10, 12), (TTree.node (TTree.node (TTree.leaf (1) 1 1 0) (TTree.leaf (-1) 0 2 0)) (TTree.node (TTree.leaf (1) 1 2 0) (TTree.leaf (-1) 0 3 0)))⟩]
  border := [(3, 6, 8), (3, 9, 10), (4, 7, 10), (4, 8, 9), (5, 6, 10), (5, 7, 8), (5, 9, 12), (10, 11, 12)]
  ident0 := ⟨0, 1, [(TTree.node (TTree.node (TTree.leaf (-1) 1 0 1) (TTree.leaf (-1) 2 0 1)) (TTree.node (TTree.leaf (-1) 1 1 1) (TTree.leaf (-1) 2 1 1))), (TTree.node (TTree.leaf (1) 0 0 1) (TTree.leaf (2) 1 0 1)), TTree.nil, TTree.nil, TTree.nil, TTree.nil, TTree.nil, (TTree.node (TTree.leaf (1) 0 0 1) (TTree.leaf (1) 1 0 1))], (TTree.leaf (1) 0 0 0), TTree.nil⟩
  idents := []
  allowed := []

theorem cert36_ok : checkCert cert36 = true := by decide +kernel

end TL
