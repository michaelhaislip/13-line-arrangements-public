import TL.Cert

namespace TL
set_option maxRecDepth 100000

def cert152 : Cert where
  bl := [(0, 1, 11), (0, 3, 6), (0, 5, 12), (0, 7, 8), (0, 9, 10), (1, 2, 9), (1, 5, 8), (1, 6, 12), (1, 7, 10), (2, 3, 7), (2, 4, 11), (2, 6, 10), (2, 8, 12), (3, 4, 12), (3, 8, 10), (3, 9, 11), (4, 5, 10), (4, 6, 7), (4, 8, 9), (5, 6, 9), (5, 7, 11), (6, 8, 11), (7, 9, 12), (10, 11, 12)]
  plan := ⟨0, 1, 2, 5, [.param 8 1 5 true, .meet 12 0 5 2 8, .param 6 1 12 false, .meet 9 1 2 5 6, .meet 10 0 9 2 6, .meet 11 0 1 6 8, .meet 3 0 6 8 10, .meet 4 2 11 3 12, .meet 7 0 8 1 10]⟩
  forced := none
  factors := [⟨(TTree.node (TTree.node (TTree.node (TTree.leaf (1) 2 0 0) (TTree.leaf (1) 1 1 0)) (TTree.node (TTree.leaf (1) 1 2 0) (TTree.leaf (1) 0 3 0))) (TTree.node (TTree.node (TTree.leaf (-1) 1 3 0) (TTree.leaf (2) 0 4 0)) (TTree.node (TTree.leaf (-1) 1 4 0) (TTree.leaf (1) 0 5 0)))), (7, 11, 12), (TTree.leaf (1) 0 0 0)⟩]
  border := [(2, 3, 7), (3, 9, 11), (4, 5, 10), (4, 6, 7), (4, 8, 9), (5, 7, 11), (7, 9, 12), (10, 11, 12)]
  ident0 := ⟨0, 1, [TTree.nil, TTree.nil, TTree.nil, TTree.nil, TTree.nil, (TTree.node (TTree.leaf (-1) 0 0 1) (TTree.leaf (-1) 0 1 1)), (TTree.node (TTree.leaf (1) 0 0 1) (TTree.leaf (1) 0 1 1)), (TTree.leaf (1) 0 0 1)], (TTree.leaf (1) 0 0 0), TTree.nil⟩
  idents := []
  allowed := []

theorem cert152_ok : checkCert cert152 = true := by decide +kernel

end TL
