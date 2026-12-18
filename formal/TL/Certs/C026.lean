import TL.Cert

namespace TL
set_option maxRecDepth 100000

def cert26 : Cert where
  bl := [(0, 1, 12), (0, 3, 11), (0, 4, 6), (0, 7, 9), (0, 8, 10), (1, 2, 11), (1, 5, 7), (1, 6, 8), (1, 9, 10), (2, 3, 12), (2, 4, 8), (2, 6, 9), (2, 7, 10), (3, 5, 9), (3, 6, 10), (3, 7, 8), (4, 5, 10), (4, 7, 11), (4, 9, 12), (5, 6, 11), (5, 8, 12), (6, 7, 12), (8, 9, 11), (10, 11, 12)]
  plan := ⟨0, 1, 2, 3, [.meet 11 0 3 1 2, .meet 12 0 1 2 3, .param 10 11 12 true, .param 6 3 10 false, .meet 7 2 10 6 12, .meet 8 0 10 1 6, .meet 9 0 7 1 10, .meet 4 0 6 2 8, .meet 5 1 7 3 9]⟩
  forced := none
  factors := [⟨(TTree.leaf (1) 0 1 0), (0, 1, 5), (TTree.node (TTree.node (TTree.leaf (-1) 2 1 0) (TTree.node (TTree.leaf (-2) 1 2 0) (TTree.leaf (-1) 2 2 0))) (TTree.node (TTree.leaf (-1) 0 3 0) (TTree.node (TTree.leaf (-2) 1 3 0) (TTree.leaf (-1) 0 4 0))))⟩, ⟨(TTree.leaf (1) 1 0 0), (0, 4, 5), (TTree.node (TTree.node (TTree.node (TTree.leaf (1) 2 2 0) (TTree.node (TTree.leaf (2) 1 3 0) (TTree.leaf (-2) 2 3 0))) (TTree.node (TTree.leaf (-1) 3 3 0) (TTree.node (TTree.leaf (1) 0 4 0) (TTree.leaf (-4) 1 4 0)))) (TTree.node (TTree.node (TTree.leaf (-2) 2 4 0) (TTree.node (TTree.leaf (1) 3 4 0) (TTree.leaf (-2) 0 5 0))) (TTree.node (TTree.node (TTree.leaf (-1) 1 5 0) (TTree.leaf (3) 2 5 0)) (TTree.node (TTree.leaf (3) 1 6 0) (TTree.leaf (1) 0 7 0)))))⟩, ⟨(TTree.node (TTree.leaf (1) 0 0 0) (TTree.leaf (1) 1 1 0)), (6, 9, 11), (TTree.leaf (-1) 1 1 0)⟩]
  border := [(2, 6, 9), (3, 7, 8), (4, 5, 10), (4, 7, 11), (4, 9, 12), (5, 6, 11), (5, 8, 12), (8, 9, 11)]
  ident0 := ⟨0, 2, [(TTree.node (TTree.leaf (-1) 0 0 1) (TTree.leaf (1) 0 1 1)), (TTree.node (TTree.leaf (1) 0 0 1) (TTree.leaf (1) 0 1 1)), TTree.nil, TTree.nil, TTree.nil, TTree.nil, TTree.nil, TTree.nil], (TTree.leaf (2) 0 0 0), TTree.nil⟩
  idents := [⟨2, 1, [TTree.nil, (TTree.node (TTree.leaf (1) 0 0 1) (TTree.node (TTree.leaf (1) 1 0 1) (TTree.leaf (1) 0 1 1))), TTree.nil, TTree.nil, (TTree.leaf (1) 0 0 1), TTree.nil, TTree.nil, TTree.nil], (TTree.leaf (1) 0 0 0), (TTree.node (TTree.node (TTree.node (TTree.leaf (1) 2 1 1) (TTree.leaf (1) 3 1 1)) (TTree.node (TTree.leaf (1) 1 2 1) (TTree.leaf (2) 2 2 1))) (TTree.node (TTree.node (TTree.leaf (-1) 3 2 1) (TTree.leaf (1) 1 3 1)) (TTree.node (TTree.leaf (-2) 2 3 1) (TTree.leaf (-1) 1 4 1))))⟩]
  allowed := []

theorem cert26_ok : checkCert cert26 = true := by decide +kernel

end TL
