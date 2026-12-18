import TL.Cert

namespace TL
set_option maxRecDepth 100000

def cert179 : Cert where
  bl := [(0, 1, 12), (0, 2, 10), (0, 5, 7), (0, 6, 9), (0, 8, 11), (1, 3, 11), (1, 5, 6), (1, 7, 8), (1, 9, 10), (2, 3, 12), (2, 4, 8), (2, 6, 7), (2, 9, 11), (3, 4, 9), (3, 6, 8), (3, 7, 10), (4, 5, 12), (4, 6, 10), (4, 7, 11), (5, 8, 9), (5, 10, 11), (6, 11, 12), (7, 9, 12), (8, 10, 12)]
  plan := ⟨0, 1, 2, 6, [.param 12 0 1 true, .param 9 0 6 false, .meet 7 2 6 9 12, .meet 10 0 2 1 9, .meet 11 2 9 6 12, .meet 3 1 11 2 12, .meet 4 3 9 6 10, .meet 5 0 7 1 6, .meet 8 0 11 1 7]⟩
  forced := none
  factors := [⟨(TTree.node (TTree.leaf (1) 1 0 0) (TTree.node (TTree.leaf (1) 0 1 0) (TTree.leaf (-1) 0 2 0))), (5, 10, 12), (TTree.leaf (1) 0 0 0)⟩]
  border := [(2, 4, 8), (3, 6, 8), (3, 7, 10), (4, 5, 12), (4, 7, 11), (5, 8, 9), (5, 10, 11), (8, 10, 12)]
  ident0 := ⟨0, 1, [TTree.nil, TTree.nil, (TTree.leaf (-1) 0 0 2), TTree.nil, TTree.nil, (TTree.leaf (1) 0 0 2), (TTree.leaf (-1) 0 2 2), (TTree.node (TTree.leaf (1) 0 1 2) (TTree.leaf (1) 1 1 2))], (TTree.node (TTree.node (TTree.leaf (1) 0 0 0) (TTree.leaf (1) 1 0 1)) (TTree.node (TTree.leaf (1) 0 1 1) (TTree.leaf (-1) 0 2 1))), TTree.nil⟩
  idents := []
  allowed := []

theorem cert179_ok : checkCert cert179 = true := by decide +kernel

end TL
