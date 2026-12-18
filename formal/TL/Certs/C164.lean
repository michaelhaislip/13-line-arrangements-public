import TL.Cert

namespace TL
set_option maxRecDepth 100000

def cert164 : Cert where
  bl := [(0, 1, 12), (0, 2, 8), (0, 3, 11), (0, 6, 9), (0, 7, 10), (1, 2, 9), (1, 4, 10), (1, 6, 11), (1, 7, 8), (2, 5, 12), (2, 6, 10), (2, 7, 11), (3, 4, 5), (3, 6, 8), (3, 7, 12), (3, 9, 10), (4, 6, 12), (4, 7, 9), (4, 8, 11), (5, 6, 7), (5, 8, 9), (5, 10, 11), (8, 10, 12), (9, 11, 12)]
  plan := ⟨0, 1, 2, 5, [.meet 12 0 1 2 5, .param 8 0 2 true, .meet 9 1 2 5 8, .param 10 8 12 false, .meet 6 0 9 2 10, .meet 7 0 10 1 8, .meet 11 1 6 2 7, .meet 3 0 11 6 8, .meet 4 1 10 3 5]⟩
  forced := none
  factors := [⟨(TTree.node (TTree.node (TTree.leaf (-1) 0 0 0) (TTree.leaf (-1) 1 1 0)) (TTree.node (TTree.leaf (1) 1 2 0) (TTree.leaf (1) 2 2 0))), (8, 10, 11), (TTree.leaf (-1) 0 1 0)⟩]
  border := [(3, 7, 12), (3, 9, 10), (4, 6, 12), (4, 7, 9), (4, 8, 11), (5, 6, 7), (5, 10, 11), (9, 11, 12)]
  ident0 := ⟨0, 1, [TTree.nil, TTree.nil, TTree.nil, TTree.nil, TTree.nil, (TTree.leaf (1) 0 0 1), TTree.nil, TTree.nil], (TTree.leaf (1) 0 0 0), TTree.nil⟩
  idents := []
  allowed := []

theorem cert164_ok : checkCert cert164 = true := by decide +kernel

end TL
