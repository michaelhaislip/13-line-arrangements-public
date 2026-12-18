import TL.Cert

namespace TL
set_option maxRecDepth 100000

def cert41 : Cert where
  bl := [(0, 1, 7), (0, 2, 8), (0, 4, 11), (0, 6, 10), (0, 9, 12), (1, 2, 10), (1, 3, 12), (1, 6, 11), (1, 8, 9), (2, 5, 11), (2, 6, 12), (2, 7, 9), (3, 4, 9), (3, 5, 10), (3, 6, 8), (3, 7, 11), (4, 5, 12), (4, 6, 7), (4, 8, 10), (5, 6, 9), (5, 7, 8), (7, 10, 12), (8, 11, 12), (9, 10, 11)]
  plan := ⟨0, 1, 2, 4, [.param 7 0 1 true, .param 10 1 2 false, .meet 6 0 10 4 7, .meet 8 0 2 4 10, .meet 9 1 8 2 7, .meet 11 0 4 1 6, .meet 12 0 9 2 6, .meet 3 1 12 4 9, .meet 5 2 11 3 10]⟩
  forced := none
  factors := [⟨(TTree.leaf (1) 1 0 0), (0, 1, 3), (TTree.node (TTree.leaf (-1) 0 2 0) (TTree.leaf (1) 1 2 0))⟩]
  border := [(3, 6, 8), (3, 7, 11), (4, 5, 12), (5, 6, 9), (5, 7, 8), (7, 10, 12), (8, 11, 12), (9, 10, 11)]
  ident0 := ⟨0, 13, [TTree.nil, (TTree.node (TTree.node (TTree.leaf (6) 0 0 1) (TTree.leaf (-3) 1 0 1)) (TTree.node (TTree.leaf (2) 2 0 1) (TTree.node (TTree.leaf (13) 0 0 2) (TTree.leaf (2) 1 0 2)))), TTree.nil, TTree.nil, (TTree.leaf (4) 0 0 1), (TTree.node (TTree.leaf (-17) 0 0 1) (TTree.node (TTree.leaf (3) 1 0 1) (TTree.leaf (2) 2 0 1))), (TTree.leaf (4) 0 0 1), (TTree.node (TTree.node (TTree.leaf (-5) 1 0 1) (TTree.node (TTree.leaf (-2) 2 0 1) (TTree.leaf (6) 0 1 1))) (TTree.node (TTree.node (TTree.leaf (-7) 1 1 1) (TTree.leaf (2) 2 1 1)) (TTree.node (TTree.leaf (13) 0 1 2) (TTree.leaf (2) 1 1 2))))], (TTree.node (TTree.leaf (13) 0 0 0) (TTree.node (TTree.leaf (13) 1 1 1) (TTree.leaf (2) 2 1 1))), TTree.nil⟩
  idents := [⟨13, 1, [(TTree.leaf (6) 0 0 1), (TTree.node (TTree.leaf (10) 0 0 1) (TTree.node (TTree.leaf (1) 1 0 1) (TTree.leaf (2) 0 0 2))), TTree.nil, TTree.nil, TTree.nil, TTree.nil, (TTree.leaf (7) 0 0 1), (TTree.node (TTree.node (TTree.leaf (8) 0 0 1) (TTree.leaf (6) 1 0 1)) (TTree.node (TTree.leaf (3) 0 1 1) (TTree.node (TTree.leaf (8) 1 1 1) (TTree.leaf (2) 0 1 2))))], (TTree.node (TTree.leaf (1) 0 0 0) (TTree.leaf (2) 1 1 1)), (TTree.node (TTree.node (TTree.node (TTree.leaf (2) 2 0 1) (TTree.leaf (-1) 2 1 1)) (TTree.node (TTree.leaf (3) 3 1 1) (TTree.node (TTree.leaf (-1) 4 1 1) (TTree.leaf (-1) 1 2 1)))) (TTree.node (TTree.node (TTree.leaf (2) 2 2 1) (TTree.node (TTree.leaf (-1) 3 2 1) (TTree.leaf (1) 1 3 1))) (TTree.node (TTree.leaf (-3) 2 3 1) (TTree.node (TTree.leaf (3) 3 3 1) (TTree.leaf (-1) 4 3 1)))))⟩]
  allowed := []

theorem cert41_ok : checkCert cert41 = true := by decide +kernel

end TL
