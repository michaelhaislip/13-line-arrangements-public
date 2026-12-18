import TL.Cert

namespace TL
set_option maxRecDepth 100000

def cert254 : Cert where
  bl := [(0, 5, 10), (0, 6, 9), (0, 7, 8), (0, 11, 12), (1, 2, 11), (1, 3, 9), (1, 5, 8), (1, 6, 10), (1, 7, 12), (2, 4, 10), (2, 5, 12), (2, 6, 7), (2, 8, 9), (3, 4, 12), (3, 5, 7), (3, 6, 11), (3, 8, 10), (4, 5, 6), (4, 7, 9), (4, 8, 11), (5, 9, 11), (6, 8, 12), (7, 10, 11), (9, 10, 12)]
  plan := ⟨0, 1, 2, 5, [.param 12 2 5 true, .meet 11 0 12 1 2, .param 9 5 11 false, .meet 8 1 5 2 9, .meet 10 0 5 9 12, .meet 3 1 9 8 10, .meet 4 2 10 3 12, .meet 6 0 9 1 10, .meet 7 0 8 1 12]⟩
  forced := none
  factors := [⟨(TTree.leaf (1) 0 1 0), (0, 1, 3), (TTree.node (TTree.leaf (-1) 1 0 0) (TTree.node (TTree.leaf (-1) 2 0 0) (TTree.leaf (-1) 1 1 0)))⟩, ⟨(TTree.node (TTree.node (TTree.node (TTree.leaf (-1) 0 0 0) (TTree.leaf (1) 2 0 0)) (TTree.node (TTree.leaf (-3) 0 1 0) (TTree.leaf (2) 2 1 0))) (TTree.node (TTree.node (TTree.leaf (-3) 0 2 0) (TTree.leaf (2) 2 2 0)) (TTree.node (TTree.leaf (1) 3 2 0) (TTree.node (TTree.leaf (-1) 0 3 0) (TTree.leaf (1) 2 3 0))))), (6, 7, 11), (TTree.leaf (1) 0 1 0)⟩]
  border := [(2, 6, 7), (3, 5, 7), (3, 6, 11), (4, 5, 6), (4, 7, 9), (4, 8, 11), (6, 8, 12), (7, 10, 11)]
  ident0 := ⟨0, 2, [TTree.nil, (TTree.node (TTree.leaf (-2) 1 0 1) (TTree.leaf (-2) 1 1 1)), TTree.nil, TTree.nil, TTree.nil, (TTree.leaf (2) 0 0 1), (TTree.leaf (1) 0 0 1), (TTree.node (TTree.leaf (-1) 0 0 1) (TTree.leaf (2) 1 1 1))], (TTree.leaf (2) 0 0 0), TTree.nil⟩
  idents := [⟨2, 1, [(TTree.leaf (1) 0 1 1), (TTree.node (TTree.leaf (1) 1 0 1) (TTree.leaf (1) 2 0 1)), TTree.nil, TTree.nil, TTree.nil, TTree.nil, TTree.nil, (TTree.node (TTree.leaf (1) 0 0 1) (TTree.node (TTree.leaf (1) 1 0 1) (TTree.leaf (1) 2 0 1)))], (TTree.leaf (1) 0 0 0), (TTree.node (TTree.node (TTree.node (TTree.leaf (1) 0 1 1) (TTree.leaf (-1) 2 1 1)) (TTree.node (TTree.leaf (-1) 3 1 1) (TTree.leaf (2) 0 2 1))) (TTree.node (TTree.node (TTree.leaf (-1) 2 2 1) (TTree.leaf (-1) 3 2 1)) (TTree.node (TTree.leaf (1) 0 3 1) (TTree.node (TTree.leaf (-1) 3 3 1) (TTree.leaf (-1) 4 3 1)))))⟩]
  allowed := []

theorem cert254_ok : checkCert cert254 = true := by decide +kernel

end TL
