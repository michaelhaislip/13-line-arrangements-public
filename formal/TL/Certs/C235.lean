import TL.Cert

namespace TL
set_option maxRecDepth 100000

def cert235 : Cert where
  bl := [(0, 5, 9), (0, 6, 10), (0, 7, 8), (0, 11, 12), (1, 2, 11), (1, 3, 9), (1, 5, 6), (1, 7, 12), (1, 8, 10), (2, 4, 10), (2, 5, 12), (2, 6, 7), (2, 8, 9), (3, 4, 12), (3, 5, 8), (3, 6, 11), (3, 7, 10), (4, 5, 7), (4, 6, 9), (4, 8, 11), (5, 10, 11), (6, 8, 12), (7, 9, 11), (9, 10, 12)]
  plan := ⟨0, 1, 2, 7, [.param 8 0 7 true, .param 9 2 8 false, .meet 11 1 2 7 9, .meet 12 0 11 1 7, .meet 5 0 9 2 12, .meet 6 1 5 2 7, .meet 10 0 6 1 8, .meet 3 1 9 5 8, .meet 4 2 10 3 12]⟩
  forced := none
  factors := [⟨(TTree.leaf (1) 1 0 0), (0, 3, 4), (TTree.node (TTree.node (TTree.node (TTree.node (TTree.leaf (-1) 3 0 0) (TTree.node (TTree.leaf (-1) 4 0 0) (TTree.leaf (-5) 3 1 0))) (TTree.node (TTree.leaf (-5) 4 1 0) (TTree.node (TTree.leaf (-1) 5 1 0) (TTree.leaf (-2) 2 2 0)))) (TTree.node (TTree.node (TTree.leaf (-13) 3 2 0) (TTree.node (TTree.leaf (-7) 4 2 0) (TTree.leaf (-1) 5 2 0))) (TTree.node (TTree.leaf (-8) 2 3 0) (TTree.node (TTree.leaf (-26) 3 3 0) (TTree.leaf (-8) 4 3 0))))) (TTree.node (TTree.node (TTree.node (TTree.leaf (-1) 1 4 0) (TTree.node (TTree.leaf (-13) 2 4 0) (TTree.leaf (-28) 3 4 0))) (TTree.node (TTree.leaf (-6) 4 4 0) (TTree.node (TTree.leaf (-3) 1 5 0) (TTree.leaf (-16) 2 5 0)))) (TTree.node (TTree.node (TTree.leaf (-19) 3 5 0) (TTree.node (TTree.leaf (-1) 4 5 0) (TTree.leaf (-2) 1 6 0))) (TTree.node (TTree.node (TTree.leaf (-11) 2 6 0) (TTree.leaf (-10) 3 6 0)) (TTree.node (TTree.leaf (-2) 2 7 0) (TTree.leaf (-2) 3 7 0))))))⟩, ⟨(TTree.node (TTree.node (TTree.leaf (1) 1 0 0) (TTree.leaf (-1) 0 1 0)) (TTree.node (TTree.leaf (1) 1 1 0) (TTree.leaf (1) 1 2 0))), (7, 9, 10), (TTree.leaf (-1) 1 0 0)⟩]
  border := [(3, 6, 11), (3, 7, 10), (4, 5, 7), (4, 6, 9), (4, 8, 11), (5, 10, 11), (6, 8, 12), (9, 10, 12)]
  ident0 := ⟨0, 1, [TTree.nil, TTree.nil, TTree.nil, TTree.nil, TTree.nil, (TTree.node (TTree.node (TTree.leaf (4) 0 0 1) (TTree.node (TTree.leaf (8) 0 1 1) (TTree.leaf (4) 0 2 1))) (TTree.node (TTree.leaf (-4) 1 0 2) (TTree.node (TTree.leaf (-6) 1 1 2) (TTree.leaf (-2) 1 2 2)))), (TTree.node (TTree.node (TTree.node (TTree.leaf (-1) 0 0 1) (TTree.node (TTree.leaf (-1) 1 0 1) (TTree.leaf (2) 0 1 1))) (TTree.node (TTree.node (TTree.leaf (-1) 1 1 1) (TTree.leaf (6) 0 2 1)) (TTree.node (TTree.leaf (2) 1 2 1) (TTree.leaf (4) 0 3 1)))) (TTree.node (TTree.node (TTree.node (TTree.leaf (2) 1 3 1) (TTree.leaf (1) 2 0 2)) (TTree.node (TTree.leaf (-2) 1 1 2) (TTree.leaf (1) 2 1 2))) (TTree.node (TTree.node (TTree.leaf (-5) 1 2 2) (TTree.leaf (-2) 2 2 2)) (TTree.node (TTree.leaf (-2) 1 3 2) (TTree.leaf (-1) 2 3 2))))), (TTree.node (TTree.node (TTree.node (TTree.leaf (3) 0 0 1) (TTree.leaf (7) 0 1 1)) (TTree.node (TTree.leaf (6) 0 2 1) (TTree.leaf (2) 0 3 1))) (TTree.node (TTree.node (TTree.leaf (-3) 1 0 2) (TTree.leaf (-5) 1 1 2)) (TTree.node (TTree.leaf (-4) 1 2 2) (TTree.leaf (-1) 1 3 2))))], (TTree.node (TTree.leaf (1) 0 0 0) (TTree.node (TTree.leaf (-1) 1 1 1) (TTree.leaf (-1) 1 2 1))), TTree.nil⟩
  idents := []
  allowed := []

theorem cert235_ok : checkCert cert235 = true := by decide +kernel

end TL
