import TL.Cert

namespace TL
set_option maxRecDepth 100000

def cert15 : Cert where
  bl := [(0, 1, 11), (0, 2, 10), (0, 3, 7), (0, 6, 12), (0, 8, 9), (1, 4, 8), (1, 5, 12), (1, 6, 10), (1, 7, 9), (2, 4, 12), (2, 5, 9), (2, 6, 11), (2, 7, 8), (3, 4, 10), (3, 5, 11), (3, 6, 8), (3, 9, 12), (4, 6, 9), (4, 7, 11), (5, 6, 7), (5, 8, 10), (7, 10, 12), (8, 11, 12), (9, 10, 11)]
  plan := ⟨0, 1, 2, 6, [.meet 10 0 2 1 6, .meet 11 0 1 2 6, .param 9 10 11 true, .param 7 1 9 false, .meet 4 6 9 7 11, .meet 5 2 9 6 7, .meet 8 0 9 1 4, .meet 12 0 6 1 5, .meet 3 0 7 4 10]⟩
  forced := none
  factors := [⟨(TTree.node (TTree.node (TTree.leaf (-1) 1 0 0) (TTree.leaf (-1) 0 1 0)) (TTree.node (TTree.leaf (1) 1 1 0) (TTree.leaf (-1) 0 2 0))), (9, 10, 12), (TTree.leaf (1) 0 0 0)⟩]
  border := [(2, 4, 12), (2, 7, 8), (3, 5, 11), (3, 6, 8), (3, 9, 12), (5, 8, 10), (7, 10, 12), (8, 11, 12)]
  ident0 := ⟨0, 3, [TTree.nil, (TTree.leaf (-3) 0 0 1), TTree.nil, TTree.nil, TTree.nil, (TTree.node (TTree.leaf (2) 0 1 1) (TTree.leaf (2) 1 0 2)), (TTree.node (TTree.node (TTree.leaf (3) 0 0 1) (TTree.leaf (2) 1 0 1)) (TTree.node (TTree.leaf (1) 1 1 1) (TTree.node (TTree.leaf (2) 2 0 2) (TTree.leaf (-4) 1 1 2)))), TTree.nil], (TTree.node (TTree.leaf (3) 0 0 0) (TTree.node (TTree.leaf (2) 2 0 1) (TTree.leaf (-4) 1 1 1))), TTree.nil⟩
  idents := [⟨3, 1, [(TTree.leaf (2) 0 1 1), (TTree.node (TTree.leaf (1) 0 0 1) (TTree.leaf (2) 0 1 1)), TTree.nil, TTree.nil, TTree.nil, (TTree.node (TTree.leaf (1) 0 0 1) (TTree.leaf (1) 0 1 1)), (TTree.node (TTree.node (TTree.leaf (1) 0 0 1) (TTree.leaf (1) 0 2 1)) (TTree.node (TTree.leaf (2) 1 2 1) (TTree.leaf (2) 0 3 1))), TTree.nil], (TTree.leaf (1) 0 0 0), (TTree.node (TTree.node (TTree.leaf (-1) 2 2 1) (TTree.leaf (-1) 0 3 1)) (TTree.node (TTree.leaf (1) 1 3 1) (TTree.node (TTree.leaf (2) 2 3 1) (TTree.leaf (-1) 0 4 1))))⟩]
  allowed := []

theorem cert15_ok : checkCert cert15 = true := by decide +kernel

end TL
