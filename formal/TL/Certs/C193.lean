import TL.Cert

namespace TL
set_option maxRecDepth 100000

def cert193 : Cert where
  bl := [(0, 1, 12), (0, 3, 11), (0, 4, 6), (0, 7, 10), (0, 8, 9), (1, 2, 11), (1, 4, 7), (1, 6, 8), (1, 9, 10), (2, 3, 12), (2, 5, 8), (2, 6, 10), (2, 7, 9), (3, 5, 9), (3, 6, 7), (3, 8, 10), (4, 5, 10), (4, 8, 11), (4, 9, 12), (5, 6, 12), (5, 7, 11), (6, 9, 11), (7, 8, 12), (10, 11, 12)]
  plan := ⟨0, 1, 2, 3, [.meet 11 0 3 1 2, .meet 12 0 1 2 3, .param 10 11 12 true, .param 9 1 10 false, .meet 6 2 10 9 11, .meet 7 0 10 2 9, .meet 8 0 9 1 6, .meet 4 0 6 1 7, .meet 5 2 8 3 9]⟩
  forced := none
  factors := [⟨(TTree.leaf (1) 1 0 0), (0, 4, 5), (TTree.node (TTree.node (TTree.node (TTree.leaf (-1) 0 1 0) (TTree.node (TTree.leaf (2) 1 1 0) (TTree.leaf (-2) 3 1 0))) (TTree.node (TTree.leaf (1) 4 1 0) (TTree.node (TTree.leaf (2) 0 2 0) (TTree.leaf (-3) 1 2 0)))) (TTree.node (TTree.node (TTree.leaf (1) 3 2 0) (TTree.node (TTree.leaf (-2) 0 3 0) (TTree.leaf (3) 1 3 0))) (TTree.node (TTree.leaf (-1) 2 3 0) (TTree.node (TTree.leaf (1) 0 4 0) (TTree.leaf (-1) 1 4 0)))))⟩, ⟨(TTree.node (TTree.node (TTree.leaf (1) 0 0 0) (TTree.leaf (-1) 1 0 0)) (TTree.node (TTree.leaf (-1) 0 1 0) (TTree.node (TTree.leaf (1) 1 1 0) (TTree.leaf (-1) 0 2 0)))), (7, 8, 11), (TTree.leaf (1) 1 0 0)⟩]
  border := [(3, 6, 7), (3, 8, 10), (4, 5, 10), (4, 8, 11), (4, 9, 12), (5, 6, 12), (5, 7, 11), (7, 8, 12)]
  ident0 := ⟨0, 1, [(TTree.node (TTree.leaf (5) 0 0 1) (TTree.node (TTree.leaf (-2) 1 0 1) (TTree.leaf (2) 0 1 1))), (TTree.leaf (2) 0 0 1), TTree.nil, TTree.nil, TTree.nil, TTree.nil, (TTree.leaf (-2) 0 0 1), TTree.nil], (TTree.leaf (1) 0 0 0), TTree.nil⟩
  idents := []
  allowed := []

theorem cert193_ok : checkCert cert193 = true := by decide +kernel

end TL
