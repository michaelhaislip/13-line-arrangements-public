import TL.Cert

namespace TL
set_option maxRecDepth 100000

def cert130 : Cert where
  bl := [(0, 1, 10), (0, 2, 11), (0, 5, 9), (0, 6, 12), (0, 7, 8), (1, 3, 8), (1, 4, 12), (1, 6, 11), (1, 7, 9), (2, 4, 7), (2, 5, 12), (2, 6, 10), (2, 8, 9), (3, 4, 11), (3, 5, 10), (3, 6, 7), (3, 9, 12), (4, 6, 9), (4, 8, 10), (5, 6, 8), (5, 7, 11), (7, 10, 12), (8, 11, 12), (9, 10, 11)]
  plan := ⟨0, 1, 2, 6, [.meet 10 0 1 2 6, .meet 11 0 2 1 6, .param 9 10 11 true, .param 8 2 9 false, .meet 4 6 9 8 10, .meet 5 0 9 6 8, .meet 7 0 8 1 9, .meet 12 0 6 1 4, .meet 3 1 8 4 11]⟩
  forced := none
  factors := [⟨(TTree.node (TTree.node (TTree.leaf (1) 0 0 0) (TTree.leaf (2) 1 0 0)) (TTree.node (TTree.leaf (1) 2 0 0) (TTree.leaf (1) 0 1 0))), (7, 11, 12), (TTree.leaf (-1) 0 1 0)⟩]
  border := [(2, 4, 7), (2, 5, 12), (3, 5, 10), (3, 6, 7), (3, 9, 12), (5, 7, 11), (7, 10, 12), (8, 11, 12)]
  ident0 := ⟨0, 4, [(TTree.leaf (1) 0 0 1), (TTree.node (TTree.leaf (-3) 0 0 1) (TTree.leaf (1) 0 1 1)), (TTree.node (TTree.leaf (4) 0 0 1) (TTree.leaf (-1) 0 1 1)), TTree.nil, TTree.nil, TTree.nil, (TTree.node (TTree.leaf (1) 0 0 1) (TTree.leaf (-1) 0 1 1)), (TTree.node (TTree.node (TTree.leaf (-2) 0 0 1) (TTree.leaf (4) 1 0 1)) (TTree.node (TTree.leaf (-3) 0 1 1) (TTree.node (TTree.leaf (-1) 1 1 1) (TTree.leaf (1) 0 2 1))))], (TTree.leaf (4) 0 0 0), TTree.nil⟩
  idents := [⟨2, 1, [TTree.nil, (TTree.leaf (1) 0 1 1), (TTree.leaf (1) 0 0 1), TTree.nil, TTree.nil, TTree.nil, (TTree.node (TTree.leaf (1) 0 0 1) (TTree.leaf (1) 0 1 1)), (TTree.node (TTree.leaf (1) 1 0 1) (TTree.leaf (1) 0 2 1))], (TTree.leaf (1) 0 0 0), (TTree.node (TTree.leaf (-1) 1 2 1) (TTree.leaf (-1) 2 2 1))⟩]
  allowed := []

theorem cert130_ok : checkCert cert130 = true := by decide +kernel

end TL
