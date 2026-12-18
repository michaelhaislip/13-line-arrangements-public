import TL.Cert

namespace TL
set_option maxRecDepth 100000

def cert265 : Cert where
  bl := [(0, 5, 11), (0, 6, 10), (0, 7, 8), (0, 9, 12), (1, 2, 12), (1, 3, 10), (1, 5, 8), (1, 6, 11), (1, 7, 9), (2, 4, 11), (2, 5, 9), (2, 6, 7), (2, 8, 10), (3, 4, 12), (3, 5, 7), (3, 6, 9), (3, 8, 11), (4, 5, 6), (4, 7, 10), (4, 8, 9), (5, 10, 12), (6, 8, 12), (7, 11, 12), (9, 10, 11)]
  plan := ⟨0, 1, 2, 5, [.param 9 2 5 true, .meet 12 0 9 1 2, .param 10 5 12 false, .meet 8 1 5 2 10, .meet 11 0 5 9 10, .meet 3 1 10 8 11, .meet 4 2 11 3 12, .meet 6 0 10 1 11, .meet 7 0 8 1 9]⟩
  forced := none
  factors := [⟨(TTree.leaf (1) 0 1 0), (0, 1, 3), (TTree.node (TTree.leaf (1) 1 0 0) (TTree.node (TTree.leaf (1) 2 0 0) (TTree.leaf (1) 1 1 0)))⟩, ⟨(TTree.node (TTree.node (TTree.leaf (-1) 0 0 0) (TTree.node (TTree.leaf (-1) 1 0 0) (TTree.leaf (-2) 0 1 0))) (TTree.node (TTree.leaf (-1) 1 1 0) (TTree.node (TTree.leaf (-1) 0 2 0) (TTree.leaf (1) 2 2 0)))), (6, 8, 9), (TTree.leaf (-1) 0 1 0)⟩]
  border := [(2, 6, 7), (3, 5, 7), (3, 6, 9), (4, 5, 6), (4, 7, 10), (4, 8, 9), (6, 8, 12), (7, 11, 12)]
  ident0 := ⟨0, 1, [TTree.nil, (TTree.leaf (4) 2 1 2), TTree.nil, TTree.nil, TTree.nil, TTree.nil, TTree.nil, (TTree.node (TTree.node (TTree.leaf (1) 0 0 1) (TTree.leaf (-2) 1 1 2)) (TTree.node (TTree.leaf (-4) 2 1 2) (TTree.leaf (-2) 1 2 2)))], (TTree.node (TTree.leaf (1) 0 0 0) (TTree.node (TTree.leaf (-2) 1 1 1) (TTree.leaf (-2) 1 2 1))), TTree.nil⟩
  idents := []
  allowed := []

theorem cert265_ok : checkCert cert265 = true := by decide +kernel

end TL
