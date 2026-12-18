import TL.Cert

namespace TL
set_option maxRecDepth 100000

def cert225 : Cert where
  bl := [(0, 5, 8), (0, 6, 7), (0, 9, 10), (0, 11, 12), (1, 2, 9), (1, 3, 12), (1, 5, 7), (1, 6, 11), (1, 8, 10), (2, 4, 10), (2, 5, 12), (2, 6, 8), (2, 7, 11), (3, 4, 11), (3, 5, 9), (3, 6, 10), (3, 7, 8), (4, 5, 6), (4, 7, 9), (4, 8, 12), (5, 10, 11), (6, 9, 12), (7, 10, 12), (8, 9, 11)]
  plan := ⟨0, 1, 2, 6, [.param 9 1 2 true, .param 11 1 6 false, .meet 7 0 6 2 11, .meet 8 2 6 9 11, .meet 10 0 9 1 8, .meet 12 0 11 6 9, .meet 3 1 12 6 10, .meet 4 2 10 3 11, .meet 5 0 8 1 7]⟩
  forced := none
  factors := [⟨(TTree.leaf (1) 1 0 0), (0, 1, 3), (TTree.node (TTree.leaf (-1) 0 0 0) (TTree.leaf (1) 0 1 0))⟩, ⟨(TTree.node (TTree.node (TTree.leaf (1) 0 0 0) (TTree.leaf (1) 1 0 0)) (TTree.node (TTree.leaf (-1) 0 1 0) (TTree.leaf (1) 0 2 0))), (7, 8, 12), (TTree.leaf (-1) 2 0 0)⟩]
  border := [(2, 5, 12), (3, 5, 9), (3, 7, 8), (4, 5, 6), (4, 7, 9), (4, 8, 12), (5, 10, 11), (7, 10, 12)]
  ident0 := ⟨0, 1, [(TTree.node (TTree.node (TTree.node (TTree.leaf (-1) 0 0 1) (TTree.leaf (1) 1 0 1)) (TTree.node (TTree.leaf (1) 2 0 1) (TTree.leaf (-1) 0 1 1))) (TTree.node (TTree.node (TTree.leaf (-2) 1 1 1) (TTree.leaf (2) 0 2 1)) (TTree.node (TTree.leaf (1) 1 2 1) (TTree.leaf (-1) 0 3 1)))), TTree.nil, (TTree.leaf (1) 0 0 1), TTree.nil, TTree.nil, TTree.nil, TTree.nil, (TTree.leaf (-1) 0 0 1)], (TTree.leaf (1) 0 0 0), TTree.nil⟩
  idents := []
  allowed := []

theorem cert225_ok : checkCert cert225 = true := by decide +kernel

end TL
