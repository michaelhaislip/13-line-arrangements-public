import TL.Cert

namespace TL
set_option maxRecDepth 100000

def cert104 : Cert where
  bl := [(0, 1, 8), (0, 2, 9), (0, 3, 11), (0, 6, 10), (0, 7, 12), (1, 2, 10), (1, 4, 12), (1, 6, 11), (1, 7, 9), (2, 5, 12), (2, 6, 8), (2, 7, 11), (3, 4, 5), (3, 6, 12), (3, 7, 8), (3, 9, 10), (4, 6, 7), (4, 8, 10), (4, 9, 11), (5, 6, 9), (5, 7, 10), (5, 8, 11), (8, 9, 12), (10, 11, 12)]
  plan := ⟨0, 1, 2, 4, [.param 12 1 4 true, .param 8 0 1 false, .meet 9 0 2 8 12, .meet 10 1 2 4 8, .meet 11 4 9 10 12, .meet 3 0 11 9 10, .meet 5 2 12 3 4, .meet 6 0 10 1 11, .meet 7 0 12 1 9]⟩
  forced := none
  factors := [⟨(TTree.leaf (1) 1 0 0), (0, 1, 3), (TTree.node (TTree.node (TTree.leaf (-1) 0 1 0) (TTree.leaf (1) 2 1 0)) (TTree.node (TTree.leaf (-1) 1 2 0) (TTree.leaf (1) 2 2 0)))⟩, ⟨(TTree.leaf (1) 0 1 0), (0, 1, 3), (TTree.node (TTree.node (TTree.leaf (-1) 1 0 0) (TTree.leaf (1) 3 0 0)) (TTree.node (TTree.leaf (-1) 2 1 0) (TTree.leaf (1) 3 1 0)))⟩, ⟨(TTree.node (TTree.leaf (1) 0 0 0) (TTree.leaf (1) 0 1 0)), (0, 2, 3), (TTree.node (TTree.leaf (1) 2 1 0) (TTree.leaf (-1) 3 1 0))⟩]
  border := [(2, 6, 8), (2, 7, 11), (3, 6, 12), (3, 7, 8), (4, 6, 7), (5, 6, 9), (5, 7, 10), (5, 8, 11)]
  ident0 := ⟨0, 5, [(TTree.node (TTree.leaf (6) 0 0 1) (TTree.leaf (6) 0 1 1)), (TTree.node (TTree.leaf (5) 0 0 1) (TTree.node (TTree.leaf (-16) 1 0 1) (TTree.leaf (-12) 1 1 1))), TTree.nil, (TTree.leaf (11) 0 0 1), (TTree.node (TTree.node (TTree.leaf (6) 0 0 1) (TTree.leaf (5) 1 0 1)) (TTree.node (TTree.leaf (-4) 0 1 1) (TTree.node (TTree.leaf (18) 1 1 1) (TTree.leaf (8) 1 2 1)))), TTree.nil, (TTree.leaf (-16) 0 0 1), TTree.nil], (TTree.leaf (5) 0 0 0), TTree.nil⟩
  idents := [⟨5, 1, [TTree.nil, (TTree.node (TTree.leaf (4) 1 0 1) (TTree.node (TTree.leaf (1) 1 1 2) (TTree.leaf (1) 1 2 2))), TTree.nil, (TTree.leaf (1) 1 0 1), (TTree.node (TTree.leaf (1) 2 0 1) (TTree.node (TTree.leaf (2) 1 1 2) (TTree.leaf (2) 1 2 2))), TTree.nil, TTree.nil, TTree.nil], (TTree.node (TTree.node (TTree.leaf (1) 0 0 0) (TTree.node (TTree.leaf (1) 1 1 1) (TTree.leaf (1) 2 1 1))) (TTree.node (TTree.node (TTree.leaf (3) 3 1 1) (TTree.leaf (1) 1 2 1)) (TTree.node (TTree.leaf (1) 2 2 1) (TTree.leaf (3) 3 2 1)))), (TTree.node (TTree.node (TTree.node (TTree.leaf (1) 2 1 1) (TTree.leaf (1) 4 1 1)) (TTree.node (TTree.leaf (1) 2 2 1) (TTree.leaf (2) 4 2 1))) (TTree.node (TTree.node (TTree.leaf (1) 4 3 1) (TTree.leaf (1) 4 3 2)) (TTree.node (TTree.leaf (2) 4 4 2) (TTree.leaf (1) 4 5 2))))⟩]
  allowed := []

theorem cert104_ok : checkCert cert104 = true := by decide +kernel

end TL
