import TL.Cert

namespace TL
set_option maxRecDepth 100000

def cert108 : Cert where
  bl := [(0, 1, 8), (0, 2, 10), (0, 3, 11), (0, 6, 9), (0, 7, 12), (1, 2, 9), (1, 4, 12), (1, 6, 10), (1, 7, 11), (2, 5, 12), (2, 6, 7), (2, 8, 11), (3, 4, 5), (3, 6, 12), (3, 7, 8), (3, 9, 10), (4, 6, 11), (4, 7, 9), (4, 8, 10), (5, 6, 8), (5, 7, 10), (5, 9, 11), (8, 9, 12), (10, 11, 12)]
  plan := ⟨0, 1, 2, 4, [.param 8 0 1 true, .meet 10 0 2 4 8, .param 6 1 10 false, .meet 9 0 6 1 2, .meet 11 2 8 4 6, .meet 12 1 4 8 9, .meet 3 0 11 6 12, .meet 5 2 12 3 4, .meet 7 0 12 1 11]⟩
  forced := none
  factors := [⟨(TTree.node (TTree.node (TTree.leaf (-1) 0 0 0) (TTree.node (TTree.leaf (-1) 1 0 0) (TTree.leaf (2) 0 1 0))) (TTree.node (TTree.node (TTree.leaf (2) 1 1 0) (TTree.leaf (-1) 0 2 0)) (TTree.node (TTree.leaf (-1) 1 2 0) (TTree.leaf (1) 2 2 0)))), (9, 10, 11), (TTree.leaf (-1) 0 0 0)⟩]
  border := [(2, 6, 7), (3, 7, 8), (3, 9, 10), (4, 7, 9), (5, 6, 8), (5, 7, 10), (5, 9, 11), (10, 11, 12)]
  ident0 := ⟨0, 2, [(TTree.node (TTree.node (TTree.leaf (-1) 0 0 1) (TTree.leaf (2) 0 1 1)) (TTree.node (TTree.leaf (2) 1 1 1) (TTree.node (TTree.leaf (-1) 0 2 1) (TTree.leaf (-2) 1 2 1)))), TTree.nil, (TTree.node (TTree.leaf (-2) 0 0 1) (TTree.leaf (1) 0 1 1)), (TTree.node (TTree.leaf (-2) 1 1 1) (TTree.leaf (1) 1 2 1)), TTree.nil, TTree.nil, TTree.nil, (TTree.node (TTree.leaf (1) 0 0 1) (TTree.node (TTree.leaf (2) 1 1 1) (TTree.leaf (-2) 1 2 1)))], (TTree.leaf (2) 0 0 0), TTree.nil⟩
  idents := [⟨2, 1, [(TTree.node (TTree.node (TTree.leaf (1) 1 0 1) (TTree.node (TTree.leaf (1) 0 1 1) (TTree.leaf (1) 1 1 1))) (TTree.node (TTree.node (TTree.leaf (1) 0 3 1) (TTree.leaf (1) 1 3 1)) (TTree.node (TTree.leaf (1) 0 4 1) (TTree.leaf (1) 1 4 1)))), TTree.nil, (TTree.node (TTree.node (TTree.leaf (1) 0 0 1) (TTree.leaf (1) 0 1 1)) (TTree.node (TTree.leaf (1) 1 1 1) (TTree.node (TTree.leaf (1) 0 3 1) (TTree.leaf (1) 1 3 1)))), (TTree.node (TTree.node (TTree.leaf (1) 1 1 1) (TTree.node (TTree.leaf (1) 0 2 1) (TTree.leaf (1) 1 2 1))) (TTree.node (TTree.node (TTree.leaf (1) 2 2 1) (TTree.leaf (1) 0 3 1)) (TTree.node (TTree.leaf (1) 1 4 1) (TTree.leaf (1) 2 4 1)))), TTree.nil, TTree.nil, TTree.nil, (TTree.node (TTree.node (TTree.leaf (1) 0 0 1) (TTree.node (TTree.leaf (1) 1 0 1) (TTree.leaf (1) 1 1 1))) (TTree.node (TTree.node (TTree.leaf (1) 0 2 1) (TTree.leaf (1) 1 2 1)) (TTree.node (TTree.leaf (1) 0 3 1) (TTree.leaf (1) 1 3 1))))], (TTree.leaf (1) 0 0 0), (TTree.node (TTree.node (TTree.node (TTree.node (TTree.leaf (1) 0 0 1) (TTree.leaf (1) 1 0 1)) (TTree.node (TTree.leaf (-2) 0 1 1) (TTree.node (TTree.leaf (-1) 1 1 1) (TTree.leaf (1) 0 2 1)))) (TTree.node (TTree.node (TTree.leaf (-1) 1 2 1) (TTree.leaf (-2) 2 2 1)) (TTree.node (TTree.leaf (1) 1 3 1) (TTree.node (TTree.leaf (1) 2 3 1) (TTree.leaf (-1) 3 3 1))))) (TTree.node (TTree.node (TTree.node (TTree.leaf (1) 2 4 1) (TTree.leaf (1) 3 4 1)) (TTree.node (TTree.leaf (1) 0 5 1) (TTree.node (TTree.leaf (-2) 2 5 1) (TTree.leaf (-1) 3 5 1)))) (TTree.node (TTree.node (TTree.leaf (-1) 0 6 1) (TTree.leaf (2) 2 6 1)) (TTree.node (TTree.leaf (1) 3 6 1) (TTree.node (TTree.leaf (-1) 2 7 1) (TTree.leaf (-1) 3 7 1))))))⟩]
  allowed := []

theorem cert108_ok : checkCert cert108 = true := by decide +kernel

end TL
