import TL.Cert

namespace TL
set_option maxRecDepth 100000

def cert38 : Cert where
  bl := [(0, 1, 7), (0, 2, 8), (0, 3, 10), (0, 6, 11), (0, 9, 12), (1, 3, 12), (1, 5, 11), (1, 6, 10), (1, 8, 9), (2, 4, 11), (2, 5, 10), (2, 6, 12), (2, 7, 9), (3, 4, 9), (3, 6, 8), (3, 7, 11), (4, 5, 12), (4, 6, 7), (4, 8, 10), (5, 6, 9), (5, 7, 8), (7, 10, 12), (8, 11, 12), (9, 10, 11)]
  plan := ⟨0, 1, 2, 3, [.param 7 0 1 true, .param 12 1 3 false, .meet 9 0 12 2 7, .meet 10 0 3 7 12, .meet 11 3 7 9 10, .meet 4 2 11 3 9, .meet 5 1 11 2 10, .meet 6 0 11 1 10, .meet 8 0 2 1 9]⟩
  forced := none
  factors := [⟨(TTree.node (TTree.node (TTree.leaf (1) 0 0 0) (TTree.node (TTree.leaf (-3) 0 1 0) (TTree.leaf (-3) 1 1 0))) (TTree.node (TTree.leaf (2) 0 2 0) (TTree.node (TTree.leaf (4) 1 2 0) (TTree.leaf (3) 2 2 0)))), (6, 7, 8), (TTree.leaf (-1) 0 0 0)⟩]
  border := [(2, 6, 12), (3, 6, 8), (4, 5, 12), (4, 6, 7), (4, 8, 10), (5, 6, 9), (5, 7, 8), (8, 11, 12)]
  ident0 := ⟨0, 2, [(TTree.leaf (1) 0 1 1), (TTree.leaf (2) 0 1 1), TTree.nil, TTree.nil, TTree.nil, TTree.nil, (TTree.leaf (-2) 0 0 1), (TTree.leaf (1) 0 1 1)], (TTree.leaf (2) 0 0 0), TTree.nil⟩
  idents := [⟨2, 1, [TTree.nil, (TTree.node (TTree.leaf (1) 0 2 1) (TTree.leaf (1) 1 2 1)), TTree.nil, TTree.nil, TTree.nil, TTree.nil, (TTree.leaf (1) 0 0 1), (TTree.node (TTree.leaf (1) 0 2 1) (TTree.leaf (1) 1 2 1))], (TTree.leaf (1) 0 0 0), (TTree.node (TTree.node (TTree.node (TTree.leaf (-1) 0 0 1) (TTree.leaf (3) 0 1 1)) (TTree.node (TTree.leaf (3) 1 1 1) (TTree.leaf (-2) 0 2 1))) (TTree.node (TTree.node (TTree.leaf (-5) 1 2 1) (TTree.leaf (-3) 2 2 1)) (TTree.node (TTree.leaf (1) 1 3 1) (TTree.node (TTree.leaf (2) 2 3 1) (TTree.leaf (1) 3 3 1)))))⟩]
  allowed := []

theorem cert38_ok : checkCert cert38 = true := by decide +kernel

end TL
