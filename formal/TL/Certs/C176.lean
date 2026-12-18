import TL.Cert

namespace TL
set_option maxRecDepth 100000

def cert176 : Cert where
  bl := [(0, 1, 12), (0, 2, 10), (0, 5, 7), (0, 6, 8), (0, 9, 11), (1, 2, 11), (1, 4, 8), (1, 6, 7), (1, 9, 10), (2, 3, 12), (2, 6, 9), (2, 7, 8), (3, 4, 9), (3, 5, 6), (3, 7, 10), (3, 8, 11), (4, 5, 12), (4, 6, 10), (4, 7, 11), (5, 8, 9), (5, 10, 11), (6, 11, 12), (7, 9, 12), (8, 10, 12)]
  plan := ⟨0, 1, 2, 6, [.param 7 1 6 true, .meet 8 0 6 2 7, .param 4 1 8 false, .meet 10 0 2 4 6, .meet 11 1 2 4 7, .meet 12 0 1 6 11, .meet 3 2 12 7 10, .meet 5 0 7 3 6, .meet 9 0 11 1 10]⟩
  forced := none
  factors := [⟨(TTree.node (TTree.leaf (1) 2 0 0) (TTree.node (TTree.leaf (-1) 0 1 0) (TTree.leaf (-1) 0 2 0))), (8, 10, 11), (TTree.leaf (-1) 0 1 0)⟩]
  border := [(2, 6, 9), (3, 4, 9), (3, 8, 11), (4, 5, 12), (5, 8, 9), (5, 10, 11), (7, 9, 12), (8, 10, 12)]
  ident0 := ⟨0, 1, [(TTree.node (TTree.node (TTree.node (TTree.node (TTree.leaf (1) 0 0 0) (TTree.leaf (-1) 1 0 0)) (TTree.node (TTree.leaf (2) 0 1 0) (TTree.node (TTree.leaf (-1) 1 1 0) (TTree.leaf (2) 0 0 1)))) (TTree.node (TTree.node (TTree.leaf (1) 1 0 1) (TTree.leaf (-1) 2 0 1)) (TTree.node (TTree.leaf (1) 3 0 1) (TTree.node (TTree.leaf (2) 0 1 1) (TTree.leaf (-1) 2 1 1))))) (TTree.node (TTree.node (TTree.node (TTree.leaf (2) 0 2 1) (TTree.leaf (-1) 2 2 1)) (TTree.node (TTree.leaf (1) 0 3 1) (TTree.node (TTree.leaf (-1) 2 0 2) (TTree.leaf (-1) 3 0 2)))) (TTree.node (TTree.node (TTree.leaf (1) 0 1 2) (TTree.node (TTree.leaf (2) 1 1 2) (TTree.leaf (1) 2 1 2))) (TTree.node (TTree.leaf (1) 0 2 2) (TTree.node (TTree.leaf (2) 1 2 2) (TTree.leaf (1) 2 2 2)))))), TTree.nil, TTree.nil, TTree.nil, TTree.nil, TTree.nil, TTree.nil, (TTree.node (TTree.node (TTree.node (TTree.leaf (-2) 0 0 0) (TTree.node (TTree.leaf (1) 1 0 0) (TTree.leaf (-1) 0 0 1))) (TTree.node (TTree.node (TTree.leaf (-1) 1 0 1) (TTree.leaf (1) 2 0 1)) (TTree.node (TTree.leaf (-2) 0 1 1) (TTree.leaf (1) 2 1 1)))) (TTree.node (TTree.node (TTree.leaf (-1) 0 2 1) (TTree.node (TTree.leaf (-1) 0 0 2) (TTree.leaf (-2) 1 0 2))) (TTree.node (TTree.node (TTree.leaf (-1) 2 0 2) (TTree.leaf (-1) 0 1 2)) (TTree.node (TTree.leaf (-2) 1 1 2) (TTree.leaf (-1) 2 1 2)))))], (TTree.node (TTree.node (TTree.node (TTree.leaf (1) 0 0 0) (TTree.leaf (-1) 2 0 0)) (TTree.node (TTree.leaf (1) 3 0 0) (TTree.node (TTree.leaf (-1) 1 1 0) (TTree.leaf (1) 2 1 0)))) (TTree.node (TTree.node (TTree.leaf (-1) 0 2 0) (TTree.node (TTree.leaf (-1) 2 0 1) (TTree.leaf (-1) 3 0 1))) (TTree.node (TTree.leaf (-1) 0 1 1) (TTree.node (TTree.leaf (-2) 1 1 1) (TTree.leaf (-1) 2 1 1))))), TTree.nil⟩
  idents := []
  allowed := []

theorem cert176_ok : checkCert cert176 = true := by decide +kernel

end TL
