import TL.Cert

namespace TL
set_option maxRecDepth 100000

def cert155 : Cert where
  bl := [(0, 1, 11), (0, 3, 12), (0, 5, 7), (0, 6, 9), (0, 8, 10), (1, 2, 8), (1, 5, 12), (1, 6, 7), (1, 9, 10), (2, 3, 9), (2, 4, 11), (2, 6, 10), (2, 7, 12), (3, 4, 6), (3, 7, 10), (3, 8, 11), (4, 5, 10), (4, 7, 8), (4, 9, 12), (5, 6, 11), (5, 8, 9), (6, 8, 12), (7, 9, 11), (10, 11, 12)]
  plan := ⟨0, 1, 2, 6, [.param 7 1 6 true, .param 10 2 6 false, .meet 8 0 10 1 2, .meet 9 0 6 1 10, .meet 11 0 1 7 9, .meet 12 2 7 6 8, .meet 3 0 12 2 9, .meet 4 2 11 3 6, .meet 5 0 7 1 12]⟩
  forced := none
  factors := [⟨(TTree.node (TTree.leaf (1) 2 0 0) (TTree.node (TTree.leaf (-1) 0 1 0) (TTree.leaf (-1) 1 1 0))), (7, 8, 9), (TTree.leaf (-1) 0 0 0)⟩]
  border := [(3, 7, 10), (3, 8, 11), (4, 5, 10), (4, 7, 8), (4, 9, 12), (5, 6, 11), (5, 8, 9), (10, 11, 12)]
  ident0 := ⟨0, 2, [(TTree.leaf (-1) 0 0 1), TTree.nil, TTree.nil, TTree.nil, TTree.nil, (TTree.leaf (3) 0 0 1), (TTree.node (TTree.leaf (-2) 0 0 1) (TTree.leaf (-2) 0 1 1)), (TTree.node (TTree.leaf (1) 0 0 1) (TTree.leaf (2) 0 1 1))], (TTree.leaf (2) 0 0 0), TTree.nil⟩
  idents := [⟨2, 1, [TTree.nil, TTree.nil, TTree.nil, TTree.nil, TTree.nil, (TTree.node (TTree.leaf (1) 0 0 1) (TTree.leaf (1) 1 0 1)), (TTree.leaf (1) 0 0 1), TTree.nil], (TTree.leaf (1) 0 0 0), (TTree.node (TTree.node (TTree.node (TTree.leaf (-1) 2 0 1) (TTree.leaf (1) 0 1 1)) (TTree.node (TTree.leaf (2) 1 1 1) (TTree.leaf (1) 2 1 1))) (TTree.node (TTree.node (TTree.leaf (1) 0 2 1) (TTree.leaf (3) 1 2 1)) (TTree.node (TTree.leaf (3) 2 2 1) (TTree.leaf (1) 3 2 1))))⟩]
  allowed := []

theorem cert155_ok : checkCert cert155 = true := by decide +kernel

end TL
