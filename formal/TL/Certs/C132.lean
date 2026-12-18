import TL.Cert

namespace TL
set_option maxRecDepth 100000

def cert132 : Cert where
  bl := [(0, 1, 11), (0, 2, 6), (0, 3, 12), (0, 7, 9), (0, 8, 10), (1, 3, 9), (1, 4, 12), (1, 6, 8), (1, 7, 10), (2, 4, 11), (2, 5, 7), (2, 8, 12), (2, 9, 10), (3, 5, 8), (3, 6, 10), (3, 7, 11), (4, 5, 10), (4, 6, 9), (4, 7, 8), (5, 6, 11), (5, 9, 12), (6, 7, 12), (8, 9, 11), (10, 11, 12)]
  plan := ⟨0, 1, 2, 8, [.meet 6 0 2 1 8, .param 10 0 8 true, .param 3 6 10 false, .meet 9 1 3 2 10, .meet 11 0 1 8 9, .meet 12 0 3 2 8, .meet 4 1 12 2 11, .meet 5 3 8 4 10, .meet 7 0 9 1 10]⟩
  forced := none
  factors := [⟨(TTree.node (TTree.node (TTree.leaf (1) 1 0 0) (TTree.leaf (1) 2 0 0)) (TTree.node (TTree.leaf (1) 0 1 0) (TTree.node (TTree.leaf (1) 1 1 0) (TTree.leaf (1) 0 2 0)))), (6, 9, 12), (TTree.leaf (-1) 0 0 0)⟩]
  border := [(2, 5, 7), (3, 7, 11), (4, 6, 9), (4, 7, 8), (5, 6, 11), (5, 9, 12), (6, 7, 12), (10, 11, 12)]
  ident0 := ⟨0, 1, [TTree.nil, TTree.nil, (TTree.node (TTree.leaf (1) 0 0 1) (TTree.node (TTree.leaf (-1) 1 0 2) (TTree.leaf (-1) 1 1 2))), TTree.nil, TTree.nil, TTree.nil, (TTree.node (TTree.leaf (-1) 0 0 1) (TTree.leaf (1) 1 1 2)), (TTree.node (TTree.leaf (1) 0 0 1) (TTree.node (TTree.leaf (-1) 1 0 2) (TTree.leaf (-1) 1 1 2)))], (TTree.node (TTree.leaf (1) 0 0 0) (TTree.leaf (-1) 1 1 1)), TTree.nil⟩
  idents := []
  allowed := []

theorem cert132_ok : checkCert cert132 = true := by decide +kernel

end TL
