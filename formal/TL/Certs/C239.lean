import TL.Cert

namespace TL
set_option maxRecDepth 100000

def cert239 : Cert where
  bl := [(0, 5, 9), (0, 6, 10), (0, 7, 8), (0, 11, 12), (1, 3, 9), (1, 4, 11), (1, 5, 8), (1, 6, 12), (1, 7, 10), (2, 3, 10), (2, 4, 12), (2, 5, 11), (2, 6, 7), (2, 8, 9), (3, 5, 6), (3, 7, 11), (3, 8, 12), (4, 5, 7), (4, 6, 8), (4, 9, 10), (5, 10, 12), (6, 9, 11), (7, 9, 12), (8, 10, 11)]
  plan := ⟨0, 1, 3, 7, [.param 11 3 7 true, .param 12 0 11 false, .meet 8 0 7 3 12, .meet 9 1 3 7 12, .meet 10 1 7 8 11, .meet 2 3 10 8 9, .meet 4 1 11 2 12, .meet 5 0 9 1 8, .meet 6 0 10 1 12]⟩
  forced := none
  factors := [⟨(TTree.leaf (1) 0 1 0), (0, 2, 4), (TTree.node (TTree.node (TTree.node (TTree.leaf (-6) 4 1 0) (TTree.leaf (-7) 5 1 0)) (TTree.node (TTree.leaf (-2) 6 1 0) (TTree.node (TTree.leaf (-5) 3 2 0) (TTree.leaf (-10) 4 2 0)))) (TTree.node (TTree.node (TTree.leaf (-6) 5 2 0) (TTree.node (TTree.leaf (-1) 6 2 0) (TTree.leaf (-1) 2 3 0))) (TTree.node (TTree.leaf (-3) 3 3 0) (TTree.node (TTree.leaf (-3) 4 3 0) (TTree.leaf (-1) 5 3 0)))))⟩, ⟨(TTree.node (TTree.node (TTree.node (TTree.leaf (1) 4 0 0) (TTree.node (TTree.leaf (1) 3 1 0) (TTree.leaf (3) 4 1 0))) (TTree.node (TTree.leaf (4) 2 2 0) (TTree.node (TTree.leaf (4) 3 2 0) (TTree.leaf (3) 4 2 0)))) (TTree.node (TTree.node (TTree.leaf (-1) 1 3 0) (TTree.node (TTree.leaf (2) 2 3 0) (TTree.leaf (2) 3 3 0))) (TTree.node (TTree.leaf (1) 4 3 0) (TTree.node (TTree.leaf (-1) 0 4 0) (TTree.leaf (-1) 1 4 0))))), (4, 6, 9), (TTree.node (TTree.leaf (1) 1 1 0) (TTree.leaf (1) 2 1 0))⟩]
  border := [(2, 5, 11), (2, 6, 7), (3, 5, 6), (4, 5, 7), (4, 6, 8), (4, 9, 10), (5, 10, 12), (6, 9, 11)]
  ident0 := ⟨0, 1, [(TTree.node (TTree.leaf (-1) 0 0 1) (TTree.leaf (-1) 0 1 1)), TTree.nil, (TTree.node (TTree.node (TTree.node (TTree.leaf (3) 1 0 1) (TTree.leaf (-1) 2 0 1)) (TTree.node (TTree.leaf (2) 3 0 1) (TTree.leaf (-3) 0 1 1))) (TTree.node (TTree.node (TTree.leaf (1) 1 1 1) (TTree.leaf (1) 3 1 1)) (TTree.node (TTree.leaf (4) 0 2 1) (TTree.leaf (2) 1 2 1)))), TTree.nil, TTree.nil, TTree.nil, (TTree.node (TTree.node (TTree.leaf (3) 0 0 1) (TTree.node (TTree.leaf (3) 2 0 1) (TTree.leaf (-4) 0 1 1))) (TTree.node (TTree.node (TTree.leaf (-1) 1 1 1) (TTree.leaf (2) 2 1 1)) (TTree.node (TTree.leaf (-5) 0 2 1) (TTree.leaf (-2) 1 2 1)))), (TTree.node (TTree.leaf (1) 1 0 1) (TTree.node (TTree.leaf (-3) 0 1 1) (TTree.leaf (-1) 1 1 1)))], (TTree.leaf (1) 0 0 0), TTree.nil⟩
  idents := []
  allowed := []

theorem cert239_ok : checkCert cert239 = true := by decide +kernel

end TL
