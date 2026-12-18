import TL.Cert

namespace TL
set_option maxRecDepth 100000

def cert10 : Cert where
  bl := [(0, 1, 8), (0, 2, 7), (0, 5, 10), (0, 6, 12), (0, 9, 11), (1, 3, 9), (1, 4, 10), (1, 6, 11), (1, 7, 12), (2, 3, 11), (2, 4, 12), (2, 6, 10), (2, 8, 9), (3, 5, 12), (3, 6, 7), (3, 8, 10), (4, 5, 11), (4, 6, 8), (4, 7, 9), (5, 6, 9), (5, 7, 8), (7, 10, 11), (8, 11, 12), (9, 10, 12)]
  plan := ⟨0, 1, 2, 3, [.param 8 0 1 true, .meet 9 1 3 2 8, .meet 11 0 9 2 3, .param 12 8 11 false, .meet 6 0 12 1 11, .meet 7 0 2 1 12, .meet 10 2 6 3 8, .meet 4 1 10 2 12, .meet 5 0 10 3 12]⟩
  forced := none
  factors := [⟨(TTree.leaf (1) 0 1 0), (0, 1, 4), (TTree.node (TTree.node (TTree.leaf (-1) 0 0 0) (TTree.leaf (1) 0 1 0)) (TTree.node (TTree.leaf (-1) 1 2 0) (TTree.leaf (1) 2 2 0)))⟩, ⟨(TTree.node (TTree.node (TTree.leaf (1) 0 0 0) (TTree.node (TTree.leaf (-3) 0 1 0) (TTree.leaf (1) 1 1 0))) (TTree.node (TTree.node (TTree.leaf (3) 0 2 0) (TTree.leaf (-2) 2 2 0)) (TTree.node (TTree.leaf (-1) 0 3 0) (TTree.leaf (1) 2 3 0)))), (7, 9, 10), (TTree.leaf (-1) 0 1 0)⟩]
  border := [(3, 6, 7), (4, 5, 11), (4, 6, 8), (4, 7, 9), (5, 6, 9), (5, 7, 8), (7, 10, 11), (9, 10, 12)]
  ident0 := ⟨0, 1, [TTree.nil, TTree.nil, TTree.nil, (TTree.leaf (1) 0 0 1), TTree.nil, TTree.nil, (TTree.node (TTree.leaf (1) 0 0 1) (TTree.node (TTree.leaf (-1) 0 1 1) (TTree.leaf (-1) 1 1 1))), (TTree.node (TTree.leaf (-1) 0 0 1) (TTree.leaf (1) 1 1 1))], (TTree.leaf (1) 0 0 0), TTree.nil⟩
  idents := []
  allowed := []

theorem cert10_ok : checkCert cert10 = true := by decide +kernel

end TL
