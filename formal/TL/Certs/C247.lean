import TL.Cert

namespace TL
set_option maxRecDepth 100000

def cert247 : Cert where
  bl := [(0, 5, 10), (0, 6, 9), (0, 7, 8), (0, 11, 12), (1, 2, 9), (1, 3, 10), (1, 5, 6), (1, 7, 12), (1, 8, 11), (2, 4, 11), (2, 5, 7), (2, 6, 12), (2, 8, 10), (3, 4, 12), (3, 5, 11), (3, 6, 7), (3, 8, 9), (4, 5, 9), (4, 6, 8), (4, 7, 10), (5, 8, 12), (6, 10, 11), (7, 9, 11), (9, 10, 12)]
  plan := ⟨0, 1, 2, 7, [.param 8 0 7 true, .param 11 1 8 false, .meet 9 1 2 7 11, .meet 12 0 11 1 7, .meet 5 2 7 8 12, .meet 6 0 9 1 5, .meet 10 0 5 2 8, .meet 3 1 10 5 11, .meet 4 2 11 3 12]⟩
  forced := none
  factors := [⟨(TTree.leaf (1) 1 0 0), (0, 3, 4), (TTree.node (TTree.node (TTree.node (TTree.leaf (-1) 5 2 0) (TTree.leaf (-3) 5 3 0)) (TTree.node (TTree.leaf (1) 3 4 0) (TTree.node (TTree.leaf (1) 4 4 0) (TTree.leaf (-3) 5 4 0)))) (TTree.node (TTree.node (TTree.leaf (2) 3 5 0) (TTree.leaf (2) 4 5 0)) (TTree.node (TTree.leaf (-1) 5 5 0) (TTree.node (TTree.leaf (1) 3 6 0) (TTree.leaf (1) 4 6 0)))))⟩, ⟨(TTree.node (TTree.node (TTree.node (TTree.leaf (2) 2 0 0) (TTree.leaf (3) 1 1 0)) (TTree.node (TTree.leaf (2) 2 1 0) (TTree.leaf (1) 0 2 0))) (TTree.node (TTree.node (TTree.leaf (4) 1 2 0) (TTree.leaf (1) 2 2 0)) (TTree.node (TTree.leaf (1) 0 3 0) (TTree.leaf (1) 1 3 0)))), (6, 10, 12), (TTree.leaf (-1) 1 1 0)⟩]
  border := [(2, 6, 12), (3, 6, 7), (3, 8, 9), (4, 5, 9), (4, 6, 8), (4, 7, 10), (6, 10, 11), (9, 10, 12)]
  ident0 := ⟨0, 3, [(TTree.node (TTree.node (TTree.leaf (6) 1 0 1) (TTree.node (TTree.leaf (3) 0 1 1) (TTree.leaf (-7) 1 1 1))) (TTree.node (TTree.leaf (-5) 0 2 1) (TTree.node (TTree.leaf (-6) 1 2 1) (TTree.leaf (-8) 0 3 1)))), TTree.nil, (TTree.leaf (8) 0 0 1), TTree.nil, TTree.nil, TTree.nil, (TTree.leaf (-1) 0 0 1), (TTree.node (TTree.node (TTree.leaf (-2) 1 0 1) (TTree.leaf (-2) 0 1 1)) (TTree.node (TTree.leaf (2) 1 1 1) (TTree.leaf (-8) 0 2 1)))], (TTree.leaf (3) 0 0 0), TTree.nil⟩
  idents := [⟨3, 1, [(TTree.node (TTree.node (TTree.leaf (2) 1 0 1) (TTree.node (TTree.leaf (1) 0 1 1) (TTree.leaf (2) 1 1 1))) (TTree.node (TTree.leaf (2) 2 1 1) (TTree.node (TTree.leaf (1) 0 2 1) (TTree.leaf (2) 2 2 1)))), TTree.nil, TTree.nil, TTree.nil, TTree.nil, TTree.nil, (TTree.node (TTree.leaf (2) 0 0 1) (TTree.leaf (2) 1 0 1)), (TTree.node (TTree.node (TTree.leaf (2) 1 0 1) (TTree.leaf (2) 2 0 1)) (TTree.node (TTree.leaf (2) 0 1 1) (TTree.leaf (2) 2 1 1)))], (TTree.leaf (1) 0 0 0), (TTree.node (TTree.node (TTree.node (TTree.leaf (-2) 3 1 1) (TTree.leaf (-2) 4 1 1)) (TTree.node (TTree.leaf (-2) 2 2 1) (TTree.leaf (-3) 3 2 1))) (TTree.node (TTree.node (TTree.leaf (-4) 4 2 1) (TTree.leaf (-3) 2 3 1)) (TTree.node (TTree.leaf (-2) 3 3 1) (TTree.node (TTree.leaf (-2) 4 3 1) (TTree.leaf (-1) 2 4 1)))))⟩]
  allowed := []

theorem cert247_ok : checkCert cert247 = true := by decide +kernel

end TL
