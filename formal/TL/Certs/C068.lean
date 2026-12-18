import TL.Cert

namespace TL
set_option maxRecDepth 100000

def cert68 : Cert where
  bl := [(0, 1, 7), (0, 2, 12), (0, 4, 9), (0, 6, 11), (0, 8, 10), (1, 3, 11), (1, 4, 10), (1, 6, 12), (1, 8, 9), (2, 3, 8), (2, 5, 11), (2, 6, 10), (2, 7, 9), (3, 5, 10), (3, 6, 7), (3, 9, 12), (4, 5, 12), (4, 6, 8), (4, 7, 11), (5, 6, 9), (5, 7, 8), (7, 10, 12), (8, 11, 12), (9, 10, 11)]
  plan := ⟨0, 1, 2, 6, [.meet 12 0 2 1 6, .param 7 0 1 true, .meet 10 2 6 7 12, .param 3 6 7 false, .meet 8 0 10 2 3, .meet 9 1 8 2 7, .meet 11 0 6 1 3, .meet 4 0 9 1 10, .meet 5 2 11 3 10]⟩
  forced := none
  factors := [⟨(TTree.node (TTree.node (TTree.leaf (-2) 1 0 0) (TTree.leaf (-1) 0 1 0)) (TTree.node (TTree.leaf (2) 1 1 0) (TTree.leaf (1) 2 1 0))), (9, 11, 12), (TTree.leaf (1) 0 1 0)⟩]
  border := [(3, 9, 12), (4, 5, 12), (4, 6, 8), (4, 7, 11), (5, 6, 9), (5, 7, 8), (8, 11, 12), (9, 10, 11)]
  ident0 := ⟨0, 3, [(TTree.node (TTree.node (TTree.node (TTree.leaf (12) 0 0 0) (TTree.leaf (-16) 1 0 0)) (TTree.node (TTree.leaf (-12) 0 1 0) (TTree.leaf (16) 0 2 0))) (TTree.node (TTree.node (TTree.leaf (3) 0 0 1) (TTree.leaf (-3) 1 0 1)) (TTree.node (TTree.leaf (-6) 0 1 1) (TTree.leaf (6) 1 1 1)))), TTree.nil, TTree.nil, TTree.nil, (TTree.leaf (16) 0 0 0), (TTree.leaf (28) 0 0 0), (TTree.node (TTree.node (TTree.node (TTree.leaf (28) 0 0 0) (TTree.leaf (-52) 0 1 0)) (TTree.node (TTree.leaf (-16) 1 1 0) (TTree.node (TTree.leaf (8) 0 2 0) (TTree.leaf (16) 0 3 0)))) (TTree.node (TTree.node (TTree.leaf (6) 0 0 1) (TTree.leaf (-21) 0 1 1)) (TTree.node (TTree.leaf (-3) 1 1 1) (TTree.node (TTree.leaf (18) 0 2 1) (TTree.leaf (6) 1 2 1))))), (TTree.node (TTree.leaf (4) 0 0 0) (TTree.leaf (-8) 0 1 0))], (TTree.node (TTree.leaf (3) 0 0 0) (TTree.node (TTree.leaf (-12) 0 1 0) (TTree.leaf (12) 0 2 0))), TTree.nil⟩
  idents := [⟨3, 1, [(TTree.node (TTree.node (TTree.node (TTree.leaf (1) 0 0 0) (TTree.leaf (2) 1 0 0)) (TTree.node (TTree.leaf (1) 2 0 0) (TTree.leaf (1) 1 1 0))) (TTree.node (TTree.node (TTree.leaf (2) 1 2 0) (TTree.leaf (1) 0 0 1)) (TTree.node (TTree.leaf (1) 1 0 1) (TTree.leaf (1) 2 0 1)))), TTree.nil, TTree.nil, (TTree.leaf (1) 1 0 0), (TTree.leaf (2) 1 0 0), TTree.nil, (TTree.node (TTree.node (TTree.node (TTree.leaf (2) 0 0 0) (TTree.leaf (2) 0 1 0)) (TTree.node (TTree.leaf (1) 1 1 0) (TTree.leaf (1) 2 1 0))) (TTree.node (TTree.node (TTree.leaf (2) 1 2 0) (TTree.leaf (2) 0 0 1)) (TTree.node (TTree.leaf (1) 1 0 1) (TTree.node (TTree.leaf (2) 1 1 1) (TTree.leaf (1) 2 1 1))))), (TTree.leaf (1) 1 1 0)], (TTree.node (TTree.node (TTree.leaf (1) 0 0 0) (TTree.leaf (2) 1 0 0)) (TTree.node (TTree.leaf (1) 0 1 0) (TTree.leaf (2) 1 1 0))), (TTree.node (TTree.node (TTree.node (TTree.node (TTree.leaf (2) 1 1 0) (TTree.leaf (2) 2 1 0)) (TTree.node (TTree.leaf (-1) 0 2 0) (TTree.leaf (-3) 2 2 0))) (TTree.node (TTree.node (TTree.leaf (-1) 3 2 0) (TTree.leaf (-3) 1 3 0)) (TTree.node (TTree.leaf (2) 2 3 0) (TTree.leaf (1) 3 3 0)))) (TTree.node (TTree.node (TTree.node (TTree.leaf (1) 1 4 0) (TTree.leaf (-2) 2 4 0)) (TTree.node (TTree.leaf (-1) 3 4 0) (TTree.leaf (1) 2 0 1))) (TTree.node (TTree.node (TTree.leaf (2) 1 1 1) (TTree.leaf (1) 2 1 1)) (TTree.node (TTree.leaf (-2) 1 2 1) (TTree.node (TTree.leaf (-3) 2 2 1) (TTree.leaf (-1) 3 2 1))))))⟩]
  allowed := []

theorem cert68_ok : checkCert cert68 = true := by decide +kernel

end TL
