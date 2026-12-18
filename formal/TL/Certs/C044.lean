import TL.Cert

namespace TL
set_option maxRecDepth 100000

def cert44 : Cert where
  bl := [(0, 1, 7), (0, 2, 8), (0, 5, 10), (0, 6, 11), (0, 9, 12), (1, 3, 9), (1, 4, 11), (1, 6, 12), (1, 8, 10), (2, 4, 12), (2, 5, 11), (2, 6, 10), (2, 7, 9), (3, 4, 10), (3, 5, 12), (3, 6, 8), (3, 7, 11), (4, 6, 7), (4, 8, 9), (5, 6, 9), (5, 7, 8), (7, 10, 12), (8, 11, 12), (9, 10, 11)]
  plan := ⟨0, 1, 2, 5, [.param 11 2 5 true, .param 10 0 5 false, .meet 6 0 11 2 10, .meet 8 0 2 1 10, .meet 9 5 6 10 11, .meet 12 0 9 1 6, .meet 3 1 9 5 12, .meet 4 1 11 2 12, .meet 7 0 1 2 9]⟩
  forced := none
  factors := [⟨(TTree.leaf (1) 1 0 0), (0, 1, 3), (TTree.node (TTree.node (TTree.leaf (-4) 2 2 0) (TTree.node (TTree.leaf (4) 1 3 0) (TTree.leaf (-4) 2 3 0))) (TTree.node (TTree.leaf (4) 1 4 0) (TTree.node (TTree.leaf (-1) 2 4 0) (TTree.leaf (1) 1 5 0))))⟩, ⟨(TTree.leaf (1) 0 1 0), (0, 1, 3), (TTree.node (TTree.node (TTree.leaf (-4) 3 1 0) (TTree.node (TTree.leaf (4) 2 2 0) (TTree.leaf (-4) 3 2 0))) (TTree.node (TTree.leaf (4) 2 3 0) (TTree.node (TTree.leaf (-1) 3 3 0) (TTree.leaf (1) 2 4 0))))⟩]
  border := [(3, 4, 10), (3, 6, 8), (3, 7, 11), (4, 6, 7), (4, 8, 9), (5, 7, 8), (7, 10, 12), (8, 11, 12)]
  ident0 := ⟨0, 32, [TTree.nil, TTree.nil, TTree.nil, TTree.nil, (TTree.leaf (270) 0 0 1), (TTree.node (TTree.node (TTree.node (TTree.leaf (16) 0 0 1) (TTree.leaf (-60) 1 1 1)) (TTree.node (TTree.leaf (360) 2 1 1) (TTree.leaf (12) 0 2 1))) (TTree.node (TTree.node (TTree.leaf (63) 1 2 1) (TTree.leaf (540) 2 2 1)) (TTree.node (TTree.leaf (-42) 0 3 1) (TTree.node (TTree.leaf (21) 1 3 1) (TTree.leaf (180) 2 3 1))))), (TTree.leaf (-117) 0 0 1), (TTree.node (TTree.leaf (-24) 0 0 1) (TTree.leaf (84) 0 1 1))], (TTree.leaf (32) 0 0 0), TTree.nil⟩
  idents := [⟨2, 1, [TTree.nil, TTree.nil, TTree.nil, TTree.nil, TTree.nil, (TTree.leaf (1) 0 1 2), TTree.nil, TTree.nil], (TTree.node (TTree.leaf (1) 0 0 0) (TTree.leaf (1) 1 1 1)), (TTree.node (TTree.leaf (1) 1 2 2) (TTree.leaf (1) 2 2 2))⟩]
  allowed := []

theorem cert44_ok : checkCert cert44 = true := by decide +kernel

end TL
