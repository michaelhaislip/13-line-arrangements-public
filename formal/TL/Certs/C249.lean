import TL.Cert

namespace TL
set_option maxRecDepth 100000

def cert249 : Cert where
  bl := [(0, 5, 10), (0, 6, 9), (0, 7, 8), (0, 11, 12), (1, 2, 10), (1, 3, 9), (1, 5, 6), (1, 7, 11), (1, 8, 12), (2, 4, 11), (2, 5, 8), (2, 6, 12), (2, 7, 9), (3, 4, 12), (3, 5, 11), (3, 6, 7), (3, 8, 10), (4, 5, 9), (4, 6, 8), (4, 7, 10), (5, 7, 12), (6, 10, 11), (8, 9, 11), (9, 10, 12)]
  plan := ⟨0, 1, 2, 8, [.param 7 0 8 true, .param 11 1 7 false, .meet 9 2 7 8 11, .meet 12 0 11 1 8, .meet 5 2 8 7 12, .meet 6 0 9 1 5, .meet 10 0 5 1 2, .meet 3 1 9 5 11, .meet 4 2 11 3 12]⟩
  forced := none
  factors := [⟨(TTree.leaf (1) 1 0 0), (0, 3, 4), (TTree.node (TTree.node (TTree.node (TTree.leaf (-1) 5 2 0) (TTree.leaf (-3) 5 3 0)) (TTree.node (TTree.leaf (1) 3 4 0) (TTree.node (TTree.leaf (1) 4 4 0) (TTree.leaf (-3) 5 4 0)))) (TTree.node (TTree.node (TTree.leaf (2) 3 5 0) (TTree.leaf (2) 4 5 0)) (TTree.node (TTree.leaf (-1) 5 5 0) (TTree.node (TTree.leaf (1) 3 6 0) (TTree.leaf (1) 4 6 0)))))⟩, ⟨(TTree.node (TTree.leaf (1) 1 0 0) (TTree.node (TTree.leaf (1) 0 1 0) (TTree.leaf (1) 0 2 0))), (8, 9, 10), (TTree.leaf (-1) 1 1 0)⟩]
  border := [(2, 6, 12), (3, 6, 7), (3, 8, 10), (4, 5, 9), (4, 6, 8), (4, 7, 10), (6, 10, 11), (9, 10, 12)]
  ident0 := ⟨0, 1, [(TTree.node (TTree.leaf (-1) 2 0 2) (TTree.node (TTree.leaf (-1) 1 1 2) (TTree.leaf (-1) 1 2 2))), TTree.nil, TTree.nil, TTree.nil, TTree.nil, TTree.nil, TTree.nil, (TTree.node (TTree.node (TTree.node (TTree.leaf (-1) 1 0 2) (TTree.leaf (-1) 2 0 2)) (TTree.node (TTree.leaf (-1) 0 1 2) (TTree.leaf (-1) 1 1 2))) (TTree.node (TTree.node (TTree.leaf (-1) 2 1 2) (TTree.leaf (-1) 0 2 2)) (TTree.node (TTree.leaf (-2) 1 2 2) (TTree.leaf (-1) 1 3 2))))], (TTree.node (TTree.node (TTree.leaf (1) 0 0 0) (TTree.leaf (1) 2 0 1)) (TTree.node (TTree.leaf (1) 1 1 1) (TTree.leaf (1) 1 2 1))), TTree.nil⟩
  idents := []
  allowed := []

theorem cert249_ok : checkCert cert249 = true := by decide +kernel

end TL
