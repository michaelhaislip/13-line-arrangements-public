import TL.Cert

namespace TL
set_option maxRecDepth 100000

def cert52 : Cert where
  bl := [(0, 1, 7), (0, 2, 8), (0, 5, 11), (0, 6, 10), (0, 9, 12), (1, 3, 12), (1, 5, 10), (1, 6, 11), (1, 8, 9), (2, 3, 10), (2, 4, 11), (2, 6, 12), (2, 7, 9), (3, 4, 9), (3, 6, 8), (3, 7, 11), (4, 5, 12), (4, 6, 7), (4, 8, 10), (5, 6, 9), (5, 7, 8), (7, 10, 12), (8, 11, 12), (9, 10, 11)]
  plan := ⟨0, 1, 2, 5, [.param 10 1 5 true, .param 6 0 10 false, .meet 11 0 5 1 6, .meet 9 5 6 10 11, .meet 12 0 9 2 6, .meet 3 1 12 2 10, .meet 4 2 11 3 9, .meet 7 0 1 2 9, .meet 8 0 2 1 9]⟩
  forced := none
  factors := [⟨(TTree.leaf (1) 1 0 0), (0, 1, 3), (TTree.node (TTree.leaf (2) 0 1 0) (TTree.leaf (2) 0 2 0))⟩, ⟨(TTree.leaf (1) 0 1 0), (0, 1, 3), (TTree.node (TTree.leaf (2) 1 0 0) (TTree.leaf (2) 1 1 0))⟩, ⟨(TTree.node (TTree.leaf (4) 1 0 0) (TTree.node (TTree.leaf (-2) 0 1 0) (TTree.leaf (1) 1 1 0))), (8, 10, 12), (TTree.node (TTree.leaf (1) 2 2 0) (TTree.leaf (1) 2 3 0))⟩]
  border := [(3, 6, 8), (3, 7, 11), (4, 5, 12), (4, 6, 7), (4, 8, 10), (5, 7, 8), (7, 10, 12), (8, 11, 12)]
  ident0 := ⟨0, 16, [TTree.nil, TTree.nil, TTree.nil, TTree.nil, TTree.nil, (TTree.node (TTree.node (TTree.leaf (6) 0 0 1) (TTree.node (TTree.leaf (-3) 0 1 1) (TTree.leaf (3) 0 2 1))) (TTree.node (TTree.node (TTree.leaf (64) 0 1 2) (TTree.leaf (96) 1 1 2)) (TTree.node (TTree.leaf (32) 0 2 2) (TTree.leaf (36) 1 2 2)))), (TTree.node (TTree.leaf (-6) 0 0 1) (TTree.node (TTree.leaf (64) 1 0 2) (TTree.leaf (24) 1 1 2))), (TTree.node (TTree.node (TTree.leaf (-12) 0 0 1) (TTree.node (TTree.leaf (3) 0 1 1) (TTree.leaf (128) 0 0 2))) (TTree.node (TTree.leaf (256) 1 0 2) (TTree.node (TTree.leaf (32) 0 1 2) (TTree.leaf (96) 1 1 2))))], (TTree.node (TTree.node (TTree.leaf (16) 0 0 0) (TTree.leaf (64) 2 1 1)) (TTree.node (TTree.leaf (-32) 1 2 1) (TTree.node (TTree.leaf (-8) 2 2 1) (TTree.leaf (-12) 2 3 1)))), TTree.nil⟩
  idents := [⟨2, 1, [TTree.nil, TTree.nil, TTree.nil, TTree.nil, TTree.nil, (TTree.leaf (1) 2 0 2), (TTree.leaf (1) 2 0 2), TTree.nil], (TTree.node (TTree.leaf (1) 0 0 0) (TTree.leaf (1) 2 2 1)), (TTree.node (TTree.node (TTree.node (TTree.leaf (-2) 2 1 1) (TTree.leaf (1) 1 2 1)) (TTree.node (TTree.leaf (2) 4 2 2) (TTree.leaf (4) 5 2 2))) (TTree.node (TTree.node (TTree.leaf (-2) 4 3 2) (TTree.leaf (3) 5 3 2)) (TTree.node (TTree.leaf (1) 3 4 2) (TTree.leaf (1) 5 4 2))))⟩]
  allowed := []

theorem cert52_ok : checkCert cert52 = true := by decide +kernel

end TL
