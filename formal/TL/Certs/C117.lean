import TL.Cert

namespace TL
set_option maxRecDepth 100000

def cert117 : Cert where
  bl := [(0, 1, 9), (0, 2, 10), (0, 3, 11), (0, 6, 8), (0, 7, 12), (1, 2, 8), (1, 4, 12), (1, 6, 11), (1, 7, 10), (2, 5, 12), (2, 6, 9), (2, 7, 11), (3, 4, 5), (3, 6, 12), (3, 7, 8), (3, 9, 10), (4, 6, 10), (4, 7, 9), (4, 8, 11), (5, 6, 7), (5, 8, 10), (5, 9, 11), (8, 9, 12), (10, 11, 12)]
  plan := ⟨0, 1, 2, 4, [.param 8 1 2 true, .param 9 0 1 false, .meet 6 0 8 2 9, .meet 10 0 2 4 6, .meet 11 1 6 4 8, .meet 12 1 4 8 9, .meet 3 0 11 6 12, .meet 5 2 12 3 4, .meet 7 0 12 1 10]⟩
  forced := none
  factors := [⟨(TTree.leaf (1) 0 1 0), (0, 2, 3), (TTree.node (TTree.leaf (-1) 0 0 0) (TTree.node (TTree.leaf (-1) 1 0 0) (TTree.leaf (1) 1 1 0)))⟩, ⟨(TTree.node (TTree.node (TTree.leaf (-1) 0 0 0) (TTree.leaf (1) 1 0 0)) (TTree.node (TTree.leaf (1) 2 0 0) (TTree.node (TTree.leaf (-2) 2 1 0) (TTree.leaf (1) 2 2 0)))), (9, 10, 11), (TTree.leaf (1) 0 1 0)⟩]
  border := [(2, 7, 11), (3, 7, 8), (3, 9, 10), (4, 7, 9), (5, 6, 7), (5, 8, 10), (5, 9, 11), (10, 11, 12)]
  ident0 := ⟨0, 18, [(TTree.node (TTree.leaf (3) 0 0 1) (TTree.node (TTree.leaf (14) 1 0 1) (TTree.leaf (3) 2 0 1))), (TTree.node (TTree.leaf (-11) 0 0 1) (TTree.leaf (-5) 1 0 1)), (TTree.node (TTree.leaf (8) 0 0 1) (TTree.leaf (5) 1 0 1)), (TTree.node (TTree.node (TTree.leaf (-11) 0 1 1) (TTree.leaf (-14) 1 1 1)) (TTree.node (TTree.leaf (-3) 2 1 1) (TTree.leaf (-3) 1 2 1))), TTree.nil, TTree.nil, TTree.nil, (TTree.node (TTree.leaf (10) 0 0 1) (TTree.node (TTree.leaf (-13) 1 0 1) (TTree.leaf (-3) 2 0 1)))], (TTree.leaf (18) 0 0 0), TTree.nil⟩
  idents := [⟨2, 1, [(TTree.node (TTree.leaf (1) 0 0 1) (TTree.leaf (1) 1 0 1)), TTree.nil, TTree.nil, (TTree.leaf (1) 1 1 1), TTree.nil, TTree.nil, TTree.nil, (TTree.node (TTree.leaf (1) 0 0 1) (TTree.leaf (1) 1 0 1))], (TTree.leaf (1) 0 0 0), (TTree.node (TTree.node (TTree.leaf (2) 2 1 1) (TTree.leaf (-1) 3 2 1)) (TTree.node (TTree.leaf (-1) 4 2 1) (TTree.node (TTree.leaf (-1) 2 3 1) (TTree.leaf (1) 4 3 1))))⟩, ⟨3, 1, [(TTree.node (TTree.leaf (2) 0 0 1) (TTree.node (TTree.leaf (1) 1 0 1) (TTree.leaf (1) 1 1 1))), (TTree.leaf (1) 0 0 1), (TTree.leaf (1) 0 0 1), (TTree.node (TTree.leaf (2) 0 1 1) (TTree.node (TTree.leaf (2) 1 1 1) (TTree.leaf (2) 1 2 1))), TTree.nil, TTree.nil, TTree.nil, (TTree.node (TTree.leaf (2) 1 0 1) (TTree.leaf (2) 1 1 1))], (TTree.leaf (1) 0 0 0), (TTree.node (TTree.node (TTree.node (TTree.leaf (1) 1 1 1) (TTree.leaf (1) 2 1 1)) (TTree.node (TTree.leaf (-1) 1 2 1) (TTree.leaf (4) 2 2 1))) (TTree.node (TTree.node (TTree.leaf (-1) 4 2 1) (TTree.leaf (-3) 2 3 1)) (TTree.node (TTree.leaf (-2) 3 3 1) (TTree.leaf (1) 4 4 1))))⟩]
  allowed := []

theorem cert117_ok : checkCert cert117 = true := by decide +kernel

end TL
