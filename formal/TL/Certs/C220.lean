import TL.Cert

namespace TL
set_option maxRecDepth 100000

def cert220 : Cert where
  bl := [(0, 3, 10), (0, 4, 9), (0, 5, 11), (0, 6, 12), (0, 7, 8), (1, 2, 12), (1, 3, 8), (1, 5, 10), (1, 6, 11), (1, 7, 9), (2, 4, 11), (2, 5, 7), (2, 6, 10), (2, 8, 9), (3, 4, 12), (3, 6, 9), (3, 7, 11), (4, 6, 7), (4, 8, 10), (5, 6, 8), (5, 9, 12), (7, 10, 12), (8, 11, 12), (9, 10, 11)]
  plan := ⟨0, 1, 2, 6, [.meet 12 0 6 1 2, .param 11 1 6 true, .param 5 0 11 false, .meet 8 5 6 11 12, .meet 9 2 8 5 12, .meet 10 1 5 2 6, .meet 3 0 10 1 8, .meet 4 0 9 2 11, .meet 7 0 8 1 9]⟩
  forced := none
  factors := [⟨(TTree.leaf (1) 0 1 0), (0, 1, 3), (TTree.node (TTree.leaf (-1) 0 0 0) (TTree.leaf (1) 1 0 0))⟩]
  border := [(2, 5, 7), (3, 4, 12), (3, 6, 9), (3, 7, 11), (4, 6, 7), (4, 8, 10), (7, 10, 12), (9, 10, 11)]
  ident0 := ⟨0, 1, [(TTree.node (TTree.node (TTree.leaf (-1) 1 0 3) (TTree.leaf (2) 0 1 3)) (TTree.node (TTree.leaf (1) 0 2 3) (TTree.node (TTree.leaf (1) 0 0 4) (TTree.leaf (-1) 0 1 4)))), (TTree.node (TTree.leaf (-1) 0 0 3) (TTree.leaf (-1) 0 1 3)), (TTree.node (TTree.node (TTree.leaf (-1) 1 0 3) (TTree.leaf (2) 0 1 3)) (TTree.node (TTree.leaf (1) 0 2 3) (TTree.leaf (-1) 0 1 4))), TTree.nil, TTree.nil, (TTree.node (TTree.leaf (1) 0 1 3) (TTree.leaf (-1) 0 0 4)), (TTree.node (TTree.node (TTree.leaf (1) 0 0 3) (TTree.leaf (2) 0 1 3)) (TTree.node (TTree.leaf (1) 0 2 3) (TTree.leaf (-1) 0 1 4))), (TTree.node (TTree.node (TTree.node (TTree.leaf (-2) 0 0 3) (TTree.leaf (1) 0 1 3)) (TTree.node (TTree.leaf (-1) 1 1 3) (TTree.leaf (2) 0 2 3))) (TTree.node (TTree.node (TTree.leaf (1) 0 3 3) (TTree.leaf (1) 0 0 4)) (TTree.node (TTree.leaf (2) 0 1 4) (TTree.leaf (-1) 0 1 5))))], (TTree.node (TTree.node (TTree.node (TTree.node (TTree.leaf (1) 0 0 0) (TTree.leaf (1) 0 1 1)) (TTree.node (TTree.leaf (1) 0 2 2) (TTree.node (TTree.leaf (-2) 2 1 3) (TTree.leaf (-2) 3 1 3)))) (TTree.node (TTree.node (TTree.leaf (2) 1 2 3) (TTree.leaf (4) 2 2 3)) (TTree.node (TTree.leaf (2) 3 2 3) (TTree.node (TTree.leaf (1) 0 3 3) (TTree.leaf (-2) 1 3 3))))) (TTree.node (TTree.node (TTree.node (TTree.leaf (-1) 2 3 3) (TTree.leaf (1) 3 3 3)) (TTree.node (TTree.leaf (-1) 1 4 3) (TTree.node (TTree.leaf (-1) 2 4 3) (TTree.leaf (1) 2 1 4)))) (TTree.node (TTree.node (TTree.leaf (1) 3 1 4) (TTree.node (TTree.leaf (-1) 1 2 4) (TTree.leaf (-2) 2 2 4))) (TTree.node (TTree.leaf (-1) 3 2 4) (TTree.node (TTree.leaf (1) 1 3 4) (TTree.leaf (1) 2 3 4)))))), TTree.nil⟩
  idents := []
  allowed := []

theorem cert220_ok : checkCert cert220 = true := by decide +kernel

end TL
