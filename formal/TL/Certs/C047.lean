import TL.Cert

namespace TL
set_option maxRecDepth 100000

def cert47 : Cert where
  bl := [(0, 1, 7), (0, 2, 8), (0, 5, 10), (0, 6, 12), (0, 9, 11), (1, 3, 9), (1, 4, 12), (1, 6, 11), (1, 8, 10), (2, 3, 11), (2, 5, 12), (2, 6, 10), (2, 7, 9), (3, 4, 10), (3, 6, 8), (3, 7, 12), (4, 5, 11), (4, 6, 7), (4, 8, 9), (5, 6, 9), (5, 7, 8), (7, 10, 11), (8, 11, 12), (9, 10, 12)]
  plan := ⟨0, 1, 2, 5, [.param 12 2 5 true, .param 6 0 12 false, .meet 10 0 5 2 6, .meet 8 0 2 1 10, .meet 9 5 6 10 12, .meet 11 0 9 1 6, .meet 3 1 9 2 11, .meet 4 1 12 3 10, .meet 7 0 1 2 9]⟩
  forced := none
  factors := [⟨(TTree.leaf (1) 1 0 0), (0, 1, 3), (TTree.node (TTree.node (TTree.leaf (4) 1 2 0) (TTree.node (TTree.leaf (4) 2 2 0) (TTree.leaf (4) 1 3 0))) (TTree.node (TTree.leaf (4) 2 3 0) (TTree.node (TTree.leaf (1) 1 4 0) (TTree.leaf (1) 2 4 0))))⟩, ⟨(TTree.leaf (1) 0 1 0), (0, 1, 3), (TTree.node (TTree.node (TTree.leaf (4) 2 1 0) (TTree.node (TTree.leaf (4) 3 1 0) (TTree.leaf (4) 2 2 0))) (TTree.node (TTree.leaf (4) 3 2 0) (TTree.node (TTree.leaf (1) 2 3 0) (TTree.leaf (1) 3 3 0))))⟩]
  border := [(3, 6, 8), (3, 7, 12), (4, 5, 11), (4, 6, 7), (4, 8, 9), (5, 7, 8), (7, 10, 11), (8, 11, 12)]
  ident0 := ⟨0, 32, [(TTree.leaf (135) 0 0 1), TTree.nil, TTree.nil, TTree.nil, TTree.nil, (TTree.node (TTree.node (TTree.node (TTree.leaf (-16) 0 0 1) (TTree.leaf (30) 1 1 1)) (TTree.node (TTree.leaf (90) 2 1 1) (TTree.leaf (-12) 0 2 1))) (TTree.node (TTree.node (TTree.leaf (-273) 1 2 1) (TTree.leaf (45) 2 2 1)) (TTree.node (TTree.leaf (27) 0 3 1) (TTree.node (TTree.leaf (-216) 1 3 1) (TTree.leaf (-45) 2 3 1))))), (TTree.leaf (198) 0 0 1), (TTree.node (TTree.leaf (24) 0 0 1) (TTree.leaf (-54) 0 1 1))], (TTree.leaf (32) 0 0 0), TTree.nil⟩
  idents := [⟨2, 1, [TTree.nil, TTree.nil, TTree.nil, TTree.nil, TTree.nil, (TTree.leaf (1) 0 1 2), TTree.nil, TTree.nil], (TTree.node (TTree.leaf (1) 0 0 0) (TTree.leaf (1) 1 1 1)), (TTree.node (TTree.leaf (-1) 1 2 2) (TTree.leaf (-2) 2 2 2))⟩]
  allowed := []

theorem cert47_ok : checkCert cert47 = true := by decide +kernel

end TL
