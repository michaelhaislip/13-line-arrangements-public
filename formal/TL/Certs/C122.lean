import TL.Cert

namespace TL
set_option maxRecDepth 100000

def cert122 : Cert where
  bl := [(0, 1, 9), (0, 2, 12), (0, 3, 11), (0, 6, 10), (0, 7, 8), (1, 4, 11), (1, 5, 12), (1, 6, 8), (1, 7, 10), (2, 3, 6), (2, 5, 8), (2, 7, 11), (2, 9, 10), (3, 4, 7), (3, 8, 10), (3, 9, 12), (4, 5, 10), (4, 6, 9), (4, 8, 12), (5, 6, 11), (5, 7, 9), (6, 7, 12), (8, 9, 11), (10, 11, 12)]
  plan := ⟨0, 1, 2, 6, [.param 8 1 6 true, .param 7 0 8 false, .meet 10 0 6 1 7, .meet 12 0 2 6 7, .meet 3 2 6 8 10, .meet 4 3 7 8 12, .meet 5 1 12 2 8, .meet 9 0 1 2 10, .meet 11 0 3 1 4]⟩
  forced := none
  factors := [⟨(TTree.node (TTree.node (TTree.node (TTree.leaf (-1) 3 0 0) (TTree.leaf (1) 2 1 0)) (TTree.node (TTree.leaf (1) 1 2 0) (TTree.leaf (2) 2 2 0))) (TTree.node (TTree.node (TTree.leaf (2) 3 2 0) (TTree.leaf (-1) 0 3 0)) (TTree.node (TTree.leaf (1) 2 3 0) (TTree.leaf (1) 3 3 0)))), (9, 11, 12), (TTree.leaf (1) 1 1 0)⟩]
  border := [(2, 7, 11), (3, 9, 12), (4, 5, 10), (4, 6, 9), (5, 6, 11), (5, 7, 9), (8, 9, 11), (10, 11, 12)]
  ident0 := ⟨0, 3, [TTree.nil, (TTree.node (TTree.node (TTree.leaf (3) 1 0 1) (TTree.leaf (-3) 0 1 1)) (TTree.node (TTree.leaf (7) 1 1 1) (TTree.leaf (3) 1 2 1))), TTree.nil, (TTree.leaf (2) 0 0 1), TTree.nil, (TTree.node (TTree.node (TTree.leaf (-4) 1 1 1) (TTree.leaf (-2) 0 2 1)) (TTree.node (TTree.leaf (6) 1 2 1) (TTree.node (TTree.leaf (1) 0 3 1) (TTree.leaf (4) 1 3 1)))), (TTree.leaf (1) 0 0 1), TTree.nil], (TTree.leaf (3) 0 0 0), TTree.nil⟩
  idents := [⟨3, 1, [TTree.nil, (TTree.node (TTree.leaf (1) 1 0 1) (TTree.node (TTree.leaf (2) 0 1 1) (TTree.leaf (1) 1 1 1))), TTree.nil, TTree.nil, (TTree.leaf (2) 0 0 1), (TTree.node (TTree.node (TTree.leaf (1) 0 2 1) (TTree.leaf (2) 2 2 1)) (TTree.node (TTree.leaf (1) 0 3 1) (TTree.leaf (2) 0 4 1))), TTree.nil, TTree.nil], (TTree.leaf (1) 0 0 0), (TTree.node (TTree.node (TTree.leaf (-1) 2 1 1) (TTree.node (TTree.leaf (-2) 4 2 1) (TTree.leaf (1) 0 3 1))) (TTree.node (TTree.leaf (1) 1 3 1) (TTree.node (TTree.leaf (-2) 4 3 1) (TTree.leaf (-1) 2 4 1))))⟩]
  allowed := []

theorem cert122_ok : checkCert cert122 = true := by decide +kernel

end TL
