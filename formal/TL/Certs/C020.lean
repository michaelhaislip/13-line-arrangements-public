import TL.Cert

namespace TL
set_option maxRecDepth 100000

def cert20 : Cert where
  bl := [(0, 1, 12), (0, 2, 10), (0, 4, 8), (0, 6, 9), (0, 7, 11), (1, 3, 11), (1, 5, 6), (1, 7, 8), (1, 9, 10), (2, 3, 12), (2, 5, 7), (2, 6, 8), (2, 9, 11), (3, 4, 9), (3, 6, 7), (3, 8, 10), (4, 5, 12), (4, 6, 11), (4, 7, 10), (5, 8, 9), (5, 10, 11), (6, 10, 12), (7, 9, 12), (8, 11, 12)]
  plan := ⟨0, 1, 2, 3, [.meet 12 0 1 2 3, .param 10 0 2 true, .param 6 10 12 false, .meet 8 2 6 3 10, .meet 9 0 6 1 10, .meet 11 1 3 2 9, .meet 4 0 8 3 9, .meet 5 1 6 4 12, .meet 7 0 11 1 8]⟩
  forced := none
  factors := [⟨(TTree.leaf (1) 0 1 0), (0, 1, 4), (TTree.node (TTree.leaf (1) 0 0 0) (TTree.leaf (-1) 2 0 0))⟩]
  border := [(2, 5, 7), (3, 6, 7), (4, 6, 11), (4, 7, 10), (5, 8, 9), (5, 10, 11), (7, 9, 12), (8, 11, 12)]
  ident0 := ⟨0, 1, [TTree.nil, (TTree.leaf (1) 0 0 0), (TTree.node (TTree.leaf (-2) 0 0 0) (TTree.node (TTree.leaf (1) 1 0 0) (TTree.leaf (1) 0 0 1))), TTree.nil, TTree.nil, TTree.nil, (TTree.node (TTree.leaf (1) 0 0 0) (TTree.node (TTree.leaf (-1) 1 0 0) (TTree.leaf (-1) 0 0 1))), (TTree.leaf (-1) 0 0 0)], (TTree.node (TTree.leaf (1) 0 0 0) (TTree.leaf (1) 1 1 0)), TTree.nil⟩
  idents := []
  allowed := []

theorem cert20_ok : checkCert cert20 = true := by decide +kernel

end TL
