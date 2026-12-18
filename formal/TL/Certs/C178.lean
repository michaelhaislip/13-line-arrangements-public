import TL.Cert

namespace TL
set_option maxRecDepth 100000

def cert178 : Cert where
  bl := [(0, 1, 12), (0, 2, 10), (0, 5, 7), (0, 6, 9), (0, 8, 11), (1, 3, 11), (1, 4, 8), (1, 6, 7), (1, 9, 10), (2, 3, 12), (2, 5, 6), (2, 7, 8), (2, 9, 11), (3, 4, 9), (3, 6, 8), (3, 7, 10), (4, 5, 12), (4, 6, 10), (4, 7, 11), (5, 8, 9), (5, 10, 11), (6, 11, 12), (7, 9, 12), (8, 10, 12)]
  plan := ⟨0, 1, 2, 3, [.meet 12 0 1 2 3, .param 10 0 2 true, .param 8 10 12 false, .meet 7 2 8 3 10, .meet 9 1 10 7 12, .meet 11 0 8 1 3, .meet 4 1 8 3 9, .meet 5 0 7 4 12, .meet 6 0 9 1 7]⟩
  forced := none
  factors := [⟨(TTree.leaf (1) 0 1 0), (0, 1, 4), (TTree.node (TTree.node (TTree.leaf (1) 1 0 0) (TTree.leaf (-1) 2 0 0)) (TTree.node (TTree.leaf (-1) 1 1 0) (TTree.leaf (1) 2 1 0)))⟩]
  border := [(2, 5, 6), (2, 9, 11), (3, 6, 8), (4, 6, 10), (4, 7, 11), (5, 8, 9), (5, 10, 11), (6, 11, 12)]
  ident0 := ⟨0, 1, [TTree.nil, (TTree.leaf (1) 0 0 2), TTree.nil, TTree.nil, TTree.nil, TTree.nil, TTree.nil, TTree.nil], (TTree.node (TTree.leaf (1) 0 0 0) (TTree.leaf (1) 0 1 1)), TTree.nil⟩
  idents := []
  allowed := []

theorem cert178_ok : checkCert cert178 = true := by decide +kernel

end TL
