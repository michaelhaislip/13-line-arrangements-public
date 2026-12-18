import TL.Cert

namespace TL
set_option maxRecDepth 100000

def cert33 : Cert where
  bl := [(0, 1, 3), (0, 5, 11), (0, 6, 9), (0, 7, 12), (0, 8, 10), (1, 2, 10), (1, 6, 12), (1, 7, 9), (1, 8, 11), (2, 4, 5), (2, 6, 7), (2, 8, 12), (2, 9, 11), (3, 4, 12), (3, 6, 8), (3, 7, 11), (3, 9, 10), (4, 6, 11), (4, 7, 10), (4, 8, 9), (5, 6, 10), (5, 7, 8), (5, 9, 12), (10, 11, 12)]
  plan := ⟨0, 1, 2, 7, [.param 9 1 7 true, .meet 6 0 9 2 7, .meet 12 0 7 1 6, .param 5 9 12 false, .meet 8 2 12 5 7, .meet 10 0 8 1 2, .meet 11 0 5 1 8, .meet 3 0 1 6 8, .meet 4 2 5 3 12]⟩
  forced := none
  factors := [⟨(TTree.leaf (1) 0 1 0), (0, 1, 4), (TTree.node (TTree.node (TTree.leaf (1) 0 1 0) (TTree.node (TTree.leaf (-1) 2 1 0) (TTree.leaf (1) 0 2 0))) (TTree.node (TTree.node (TTree.leaf (2) 1 2 0) (TTree.leaf (1) 2 2 0)) (TTree.node (TTree.leaf (1) 1 3 0) (TTree.leaf (1) 2 3 0))))⟩]
  border := [(2, 9, 11), (3, 7, 11), (3, 9, 10), (4, 6, 11), (4, 7, 10), (4, 8, 9), (5, 6, 10), (10, 11, 12)]
  ident0 := ⟨0, 32, [(TTree.node (TTree.node (TTree.node (TTree.leaf (7) 0 0 0) (TTree.leaf (3) 1 0 0)) (TTree.node (TTree.leaf (9) 1 1 0) (TTree.leaf (7) 2 1 0))) (TTree.node (TTree.node (TTree.leaf (-1) 1 2 0) (TTree.leaf (-1) 2 3 0)) (TTree.node (TTree.leaf (-8) 0 0 1) (TTree.leaf (16) 0 0 2)))), TTree.nil, (TTree.leaf (-1) 0 0 0), TTree.nil, TTree.nil, TTree.nil, (TTree.leaf (-6) 0 0 0), TTree.nil], (TTree.node (TTree.node (TTree.leaf (32) 0 0 0) (TTree.leaf (-8) 0 2 0)) (TTree.node (TTree.leaf (32) 0 1 1) (TTree.leaf (16) 0 2 1))), TTree.nil⟩
  idents := [⟨2, 1, [(TTree.leaf (1) 0 0 3), TTree.nil, TTree.nil, TTree.nil, TTree.nil, TTree.nil, TTree.nil, TTree.nil], (TTree.node (TTree.leaf (1) 0 0 0) (TTree.node (TTree.leaf (1) 0 1 1) (TTree.leaf (1) 0 2 2))), (TTree.leaf (1) 0 2 3)⟩]
  allowed := []

theorem cert33_ok : checkCert cert33 = true := by decide +kernel

end TL
