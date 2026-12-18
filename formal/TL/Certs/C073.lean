import TL.Cert

namespace TL
set_option maxRecDepth 100000

def cert73 : Cert where
  bl := [(0, 1, 7), (0, 4, 9), (0, 5, 10), (0, 6, 12), (0, 8, 11), (1, 2, 12), (1, 3, 10), (1, 6, 11), (1, 8, 9), (2, 3, 8), (2, 5, 11), (2, 6, 10), (2, 7, 9), (3, 4, 11), (3, 6, 7), (3, 9, 12), (4, 5, 12), (4, 6, 8), (4, 7, 10), (5, 6, 9), (5, 7, 8), (7, 11, 12), (8, 10, 12), (9, 10, 11)]
  plan := ⟨0, 1, 2, 6, [.meet 12 0 6 1 2, .param 10 2 6 true, .param 3 1 10 false, .meet 7 0 1 3 6, .meet 8 2 3 10 12, .meet 9 1 8 2 7, .meet 11 0 8 1 6, .meet 4 0 9 3 11, .meet 5 0 10 2 11]⟩
  forced := none
  factors := [⟨(TTree.node (TTree.node (TTree.leaf (1) 1 0 0) (TTree.node (TTree.leaf (1) 2 0 0) (TTree.leaf (2) 1 1 0))) (TTree.node (TTree.leaf (1) 2 1 0) (TTree.node (TTree.leaf (2) 1 2 0) (TTree.leaf (1) 0 3 0)))), (9, 11, 12), (TTree.leaf (-1) 0 0 0)⟩]
  border := [(3, 9, 12), (4, 5, 12), (4, 6, 8), (4, 7, 10), (5, 6, 9), (5, 7, 8), (7, 11, 12), (9, 10, 11)]
  ident0 := ⟨0, 2, [(TTree.node (TTree.node (TTree.leaf (2) 0 0 1) (TTree.leaf (2) 1 0 1)) (TTree.node (TTree.leaf (-1) 0 1 1) (TTree.node (TTree.leaf (1) 1 1 1) (TTree.leaf (-2) 0 2 1)))), TTree.nil, TTree.nil, TTree.nil, (TTree.node (TTree.leaf (4) 0 0 1) (TTree.leaf (4) 0 1 1)), TTree.nil, (TTree.leaf (-2) 0 2 1), (TTree.leaf (1) 0 0 1)], (TTree.leaf (2) 0 0 0), TTree.nil⟩
  idents := [⟨2, 1, [(TTree.node (TTree.node (TTree.leaf (1) 0 0 1) (TTree.leaf (1) 1 0 1)) (TTree.node (TTree.leaf (1) 1 1 1) (TTree.node (TTree.leaf (1) 0 2 1) (TTree.leaf (1) 1 2 1)))), TTree.nil, TTree.nil, TTree.nil, TTree.nil, TTree.nil, (TTree.leaf (1) 0 2 1), TTree.nil], (TTree.leaf (1) 0 0 0), (TTree.node (TTree.node (TTree.leaf (1) 2 1 1) (TTree.node (TTree.leaf (-1) 1 2 1) (TTree.leaf (1) 2 2 1))) (TTree.node (TTree.leaf (1) 1 3 1) (TTree.node (TTree.leaf (1) 2 3 1) (TTree.leaf (1) 0 4 1))))⟩]
  allowed := []

theorem cert73_ok : checkCert cert73 = true := by decide +kernel

end TL
