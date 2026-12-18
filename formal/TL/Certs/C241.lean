import TL.Cert

namespace TL
set_option maxRecDepth 100000

def cert241 : Cert where
  bl := [(0, 5, 9), (0, 6, 10), (0, 7, 11), (0, 8, 12), (1, 3, 9), (1, 4, 11), (1, 5, 6), (1, 7, 8), (1, 10, 12), (2, 3, 10), (2, 4, 12), (2, 5, 7), (2, 6, 8), (2, 9, 11), (3, 5, 12), (3, 6, 7), (3, 8, 11), (4, 5, 8), (4, 6, 9), (4, 7, 10), (5, 10, 11), (6, 11, 12), (7, 9, 12), (8, 9, 10)]
  plan := ⟨0, 1, 3, 5, [.meet 9 0 5 1 3, .param 6 1 5 true, .param 12 3 5 false, .meet 7 3 6 9 12, .meet 8 0 12 1 7, .meet 10 0 6 1 12, .meet 11 0 7 3 8, .meet 2 3 10 5 7, .meet 4 1 11 2 12]⟩
  forced := none
  factors := [⟨(TTree.node (TTree.node (TTree.node (TTree.leaf (1) 1 0 0) (TTree.leaf (1) 2 0 0)) (TTree.node (TTree.leaf (1) 0 1 0) (TTree.leaf (3) 1 1 0))) (TTree.node (TTree.node (TTree.leaf (1) 2 1 0) (TTree.leaf (1) 0 2 0)) (TTree.node (TTree.leaf (2) 1 2 0) (TTree.leaf (1) 2 2 0)))), (9, 10, 11), (TTree.leaf (1) 0 0 0)⟩]
  border := [(2, 6, 8), (2, 9, 11), (4, 5, 8), (4, 6, 9), (4, 7, 10), (5, 10, 11), (6, 11, 12), (8, 9, 10)]
  ident0 := ⟨0, 19, [(TTree.node (TTree.leaf (-4) 0 0 1) (TTree.node (TTree.leaf (-4) 1 0 1) (TTree.leaf (-10) 0 1 1))), (TTree.node (TTree.leaf (-21) 0 0 1) (TTree.node (TTree.leaf (-6) 1 0 1) (TTree.leaf (-15) 0 1 1))), TTree.nil, TTree.nil, TTree.nil, (TTree.node (TTree.leaf (2) 0 0 1) (TTree.node (TTree.leaf (-16) 1 0 1) (TTree.leaf (-40) 0 1 1))), (TTree.node (TTree.leaf (5) 0 0 1) (TTree.node (TTree.leaf (-10) 1 0 1) (TTree.leaf (20) 0 1 1))), (TTree.node (TTree.node (TTree.node (TTree.leaf (19) 0 0 1) (TTree.leaf (-19) 1 0 1)) (TTree.node (TTree.leaf (-22) 2 0 1) (TTree.leaf (26) 0 1 1))) (TTree.node (TTree.node (TTree.leaf (-68) 1 1 1) (TTree.leaf (-14) 2 1 1)) (TTree.node (TTree.leaf (-13) 0 2 1) (TTree.node (TTree.leaf (-43) 1 2 1) (TTree.leaf (-20) 0 3 1)))))], (TTree.leaf (19) 0 0 0), TTree.nil⟩
  idents := [⟨19, 1, [(TTree.node (TTree.leaf (17) 0 0 1) (TTree.leaf (2) 0 1 1)), (TTree.node (TTree.leaf (3) 0 0 1) (TTree.leaf (1) 0 1 1)), TTree.nil, TTree.nil, TTree.nil, (TTree.node (TTree.leaf (15) 0 0 1) (TTree.leaf (8) 0 1 1)), (TTree.node (TTree.leaf (18) 0 0 1) (TTree.leaf (15) 0 1 1)), (TTree.node (TTree.node (TTree.leaf (1) 0 0 1) (TTree.node (TTree.leaf (18) 1 0 1) (TTree.leaf (15) 0 1 1))) (TTree.node (TTree.node (TTree.leaf (8) 1 1 1) (TTree.leaf (18) 0 2 1)) (TTree.node (TTree.leaf (5) 1 2 1) (TTree.leaf (4) 0 3 1))))], (TTree.leaf (1) 0 0 0), (TTree.node (TTree.node (TTree.node (TTree.leaf (-2) 3 1 1) (TTree.leaf (-1) 0 2 1)) (TTree.node (TTree.leaf (-1) 1 2 1) (TTree.leaf (-2) 2 2 1))) (TTree.node (TTree.node (TTree.leaf (-2) 3 2 1) (TTree.leaf (-2) 0 3 1)) (TTree.node (TTree.leaf (-1) 1 3 1) (TTree.leaf (-1) 0 4 1))))⟩]
  allowed := []

theorem cert241_ok : checkCert cert241 = true := by decide +kernel

end TL
