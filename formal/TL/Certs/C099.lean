import TL.Cert

namespace TL
set_option maxRecDepth 100000

def cert99 : Cert where
  bl := [(0, 1, 8), (0, 2, 9), (0, 3, 10), (0, 6, 11), (0, 7, 12), (1, 2, 7), (1, 4, 11), (1, 6, 12), (1, 9, 10), (2, 5, 12), (2, 6, 10), (2, 8, 11), (3, 4, 12), (3, 5, 11), (3, 6, 9), (3, 7, 8), (4, 5, 10), (4, 6, 8), (4, 7, 9), (5, 6, 7), (5, 8, 9), (7, 10, 11), (8, 10, 12), (9, 11, 12)]
  plan := ⟨0, 1, 2, 3, [.param 8 0 1 true, .meet 7 1 2 3 8, .param 9 0 2 false, .meet 10 0 3 1 9, .meet 11 2 8 7 10, .meet 12 0 7 8 10, .meet 4 1 11 3 12, .meet 5 2 12 3 11, .meet 6 0 11 1 12]⟩
  forced := none
  factors := [⟨(TTree.leaf (1) 0 1 0), (0, 1, 4), (TTree.node (TTree.leaf (-2) 0 1 0) (TTree.node (TTree.leaf (3) 1 1 0) (TTree.leaf (-1) 2 1 0)))⟩, ⟨(TTree.node (TTree.leaf (-1) 0 0 0) (TTree.leaf (1) 1 1 0)), (6, 8, 9), (TTree.leaf (1) 0 2 0)⟩]
  border := [(2, 6, 10), (3, 6, 9), (4, 5, 10), (4, 6, 8), (4, 7, 9), (5, 6, 7), (5, 8, 9), (9, 11, 12)]
  ident0 := ⟨0, 4, [(TTree.node (TTree.node (TTree.node (TTree.leaf (-1) 0 0 0) (TTree.leaf (-1) 1 0 0)) (TTree.node (TTree.leaf (2) 0 1 0) (TTree.leaf (1) 1 1 0))) (TTree.node (TTree.node (TTree.leaf (-1) 0 2 0) (TTree.leaf (2) 0 1 1)) (TTree.node (TTree.leaf (-4) 0 0 2) (TTree.leaf (4) 1 0 2)))), (TTree.node (TTree.node (TTree.leaf (-3) 0 0 0) (TTree.node (TTree.leaf (2) 0 1 0) (TTree.leaf (-1) 0 2 0))) (TTree.node (TTree.leaf (-4) 0 0 1) (TTree.node (TTree.leaf (4) 1 0 2) (TTree.leaf (-4) 0 1 2)))), TTree.nil, TTree.nil, (TTree.leaf (-1) 0 0 0), TTree.nil, (TTree.node (TTree.leaf (1) 0 0 0) (TTree.leaf (-4) 0 0 2)), (TTree.node (TTree.node (TTree.leaf (4) 0 0 0) (TTree.node (TTree.leaf (-3) 0 1 0) (TTree.leaf (4) 0 0 1))) (TTree.node (TTree.leaf (-2) 0 1 1) (TTree.node (TTree.leaf (4) 0 0 2) (TTree.leaf (-4) 1 0 2))))], (TTree.node (TTree.node (TTree.leaf (4) 0 0 0) (TTree.leaf (-2) 1 1 0)) (TTree.node (TTree.leaf (2) 0 2 0) (TTree.node (TTree.leaf (-4) 0 1 1) (TTree.leaf (4) 0 2 1)))), TTree.nil⟩
  idents := [⟨2, 1, [TTree.nil, (TTree.node (TTree.leaf (1) 0 0 2) (TTree.leaf (1) 1 1 2)), TTree.nil, TTree.nil, TTree.nil, TTree.nil, TTree.nil, (TTree.node (TTree.leaf (1) 0 0 2) (TTree.leaf (1) 1 1 2))], (TTree.node (TTree.leaf (1) 0 0 0) (TTree.node (TTree.leaf (1) 0 1 1) (TTree.leaf (1) 1 2 1))), (TTree.node (TTree.node (TTree.node (TTree.leaf (1) 0 1 1) (TTree.leaf (1) 1 1 2)) (TTree.node (TTree.leaf (-1) 2 1 2) (TTree.node (TTree.leaf (1) 0 2 2) (TTree.leaf (-1) 1 2 2)))) (TTree.node (TTree.node (TTree.leaf (2) 2 2 2) (TTree.leaf (-1) 3 2 2)) (TTree.node (TTree.leaf (-1) 2 3 2) (TTree.node (TTree.leaf (1) 3 3 2) (TTree.leaf (-1) 2 4 2)))))⟩]
  allowed := []

theorem cert99_ok : checkCert cert99 = true := by decide +kernel

end TL
