import TL.Cert

namespace TL
set_option maxRecDepth 100000

def cert27 : Cert where
  bl := [(0, 2, 7), (0, 3, 12), (0, 4, 11), (0, 6, 9), (0, 8, 10), (1, 2, 11), (1, 3, 6), (1, 4, 12), (1, 7, 8), (1, 9, 10), (2, 5, 8), (2, 6, 10), (2, 9, 12), (3, 5, 9), (3, 7, 10), (3, 8, 11), (4, 5, 10), (4, 6, 7), (4, 8, 9), (5, 6, 11), (5, 7, 12), (6, 8, 12), (7, 9, 11), (10, 11, 12)]
  plan := ⟨0, 1, 2, 4, [.meet 11 0 4 1 2, .param 7 0 2 true, .param 9 7 11 false, .meet 6 0 9 4 7, .meet 8 1 7 4 9, .meet 10 0 8 1 9, .meet 12 1 4 2 9, .meet 3 0 12 1 6, .meet 5 2 8 3 9]⟩
  forced := none
  factors := [⟨(TTree.node (TTree.node (TTree.leaf (-1) 0 0 0) (TTree.leaf (-2) 1 0 0)) (TTree.node (TTree.leaf (-1) 2 0 0) (TTree.node (TTree.leaf (2) 1 1 0) (TTree.leaf (1) 2 1 0)))), (7, 10, 12), (TTree.leaf (-1) 0 1 0)⟩]
  border := [(2, 6, 10), (3, 7, 10), (3, 8, 11), (4, 5, 10), (5, 6, 11), (5, 7, 12), (6, 8, 12), (10, 11, 12)]
  ident0 := ⟨0, 36, [(TTree.node (TTree.node (TTree.leaf (23) 0 0 1) (TTree.leaf (36) 1 0 1)) (TTree.node (TTree.leaf (-1) 0 1 1) (TTree.leaf (-18) 1 1 1))), (TTree.node (TTree.leaf (24) 0 0 1) (TTree.node (TTree.leaf (10) 1 0 1) (TTree.leaf (8) 1 1 1))), (TTree.node (TTree.leaf (-28) 0 0 1) (TTree.node (TTree.leaf (-18) 1 0 1) (TTree.leaf (-10) 0 1 1))), TTree.nil, TTree.nil, TTree.nil, (TTree.node (TTree.leaf (-13) 0 0 1) (TTree.leaf (-10) 0 1 1)), (TTree.leaf (16) 0 0 1)], (TTree.leaf (36) 0 0 0), TTree.nil⟩
  idents := [⟨2, 1, [(TTree.node (TTree.leaf (1) 0 0 1) (TTree.node (TTree.leaf (1) 1 0 1) (TTree.leaf (1) 0 1 1))), (TTree.node (TTree.leaf (1) 1 0 1) (TTree.leaf (1) 2 1 1)), (TTree.leaf (1) 0 0 1), TTree.nil, TTree.nil, TTree.nil, TTree.nil, TTree.nil], (TTree.leaf (1) 0 0 0), (TTree.node (TTree.node (TTree.leaf (2) 2 1 1) (TTree.node (TTree.leaf (1) 3 1 1) (TTree.leaf (-1) 1 2 1))) (TTree.node (TTree.node (TTree.leaf (-3) 2 2 1) (TTree.leaf (1) 4 2 1)) (TTree.node (TTree.leaf (-1) 3 3 1) (TTree.leaf (-1) 4 3 1))))⟩, ⟨3, 1, [(TTree.node (TTree.node (TTree.leaf (1) 0 0 1) (TTree.leaf (2) 1 0 1)) (TTree.node (TTree.leaf (1) 0 1 1) (TTree.leaf (2) 1 1 1))), (TTree.leaf (1) 0 0 1), (TTree.node (TTree.leaf (1) 0 0 1) (TTree.node (TTree.leaf (2) 0 1 1) (TTree.leaf (2) 1 1 1))), TTree.nil, TTree.nil, TTree.nil, (TTree.node (TTree.leaf (1) 1 0 1) (TTree.node (TTree.leaf (2) 0 1 1) (TTree.leaf (2) 1 1 1))), TTree.nil], (TTree.leaf (1) 0 0 0), (TTree.node (TTree.node (TTree.leaf (1) 0 1 1) (TTree.node (TTree.leaf (1) 1 1 1) (TTree.leaf (-2) 1 2 1))) (TTree.node (TTree.node (TTree.leaf (-1) 2 2 1) (TTree.leaf (1) 3 2 1)) (TTree.node (TTree.leaf (-2) 2 3 1) (TTree.leaf (-3) 3 3 1))))⟩]
  allowed := []

theorem cert27_ok : checkCert cert27 = true := by decide +kernel

end TL
