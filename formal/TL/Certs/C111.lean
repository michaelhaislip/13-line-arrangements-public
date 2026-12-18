import TL.Cert

namespace TL
set_option maxRecDepth 100000

def cert111 : Cert where
  bl := [(0, 1, 8), (0, 2, 10), (0, 3, 11), (0, 6, 12), (0, 7, 9), (1, 2, 9), (1, 4, 12), (1, 6, 10), (1, 7, 11), (2, 5, 12), (2, 6, 11), (2, 7, 8), (3, 4, 5), (3, 6, 9), (3, 7, 12), (3, 8, 10), (4, 6, 7), (4, 8, 11), (4, 9, 10), (5, 6, 8), (5, 7, 10), (5, 9, 11), (8, 9, 12), (10, 11, 12)]
  plan := ⟨0, 1, 2, 4, [.param 8 0 1 true, .param 9 1 2 false, .meet 7 0 9 2 8, .meet 10 0 2 4 9, .meet 11 1 7 4 8, .meet 12 1 4 8 9, .meet 3 0 11 7 12, .meet 5 2 12 3 4, .meet 6 0 12 1 10]⟩
  forced := none
  factors := []
  border := [(2, 6, 11), (3, 6, 9), (3, 8, 10), (4, 6, 7), (5, 6, 8), (5, 7, 10), (5, 9, 11), (10, 11, 12)]
  ident0 := ⟨0, 20, [(TTree.node (TTree.node (TTree.leaf (-40) 0 0 0) (TTree.leaf (-10) 1 0 0)) (TTree.node (TTree.leaf (-42) 0 1 0) (TTree.leaf (29) 0 2 0))), (TTree.node (TTree.node (TTree.leaf (88) 0 0 0) (TTree.node (TTree.leaf (10) 1 0 0) (TTree.leaf (123) 0 1 0))) (TTree.node (TTree.leaf (-23) 1 1 0) (TTree.node (TTree.leaf (-29) 0 2 0) (TTree.leaf (-58) 1 2 0)))), (TTree.node (TTree.node (TTree.leaf (72) 0 0 0) (TTree.node (TTree.leaf (20) 1 0 0) (TTree.leaf (210) 0 1 0))) (TTree.node (TTree.node (TTree.leaf (-84) 1 1 0) (TTree.leaf (-29) 0 2 0)) (TTree.node (TTree.leaf (-58) 1 2 0) (TTree.leaf (-20) 2 2 0)))), (TTree.node (TTree.leaf (20) 0 0 0) (TTree.node (TTree.leaf (-58) 0 1 0) (TTree.leaf (58) 0 2 0))), TTree.nil, (TTree.leaf (-20) 0 0 0), TTree.nil, (TTree.node (TTree.node (TTree.leaf (-30) 0 0 0) (TTree.leaf (-30) 1 0 0)) (TTree.node (TTree.leaf (-123) 0 1 0) (TTree.leaf (29) 0 2 0)))], TTree.nil, TTree.nil⟩
  idents := [⟨2, 1, [(TTree.leaf (1) 0 0 0), (TTree.node (TTree.node (TTree.leaf (1) 1 0 0) (TTree.leaf (1) 2 0 0)) (TTree.node (TTree.leaf (1) 0 1 0) (TTree.leaf (1) 1 1 0))), (TTree.node (TTree.leaf (1) 0 1 0) (TTree.node (TTree.leaf (1) 1 1 0) (TTree.leaf (1) 2 2 0))), (TTree.leaf (1) 0 0 0), TTree.nil, (TTree.leaf (1) 0 0 0), TTree.nil, (TTree.leaf (1) 0 1 0)], TTree.nil, (TTree.node (TTree.node (TTree.node (TTree.leaf (-1) 1 0 0) (TTree.leaf (2) 1 1 0)) (TTree.node (TTree.leaf (1) 0 2 0) (TTree.leaf (-2) 2 2 0))) (TTree.node (TTree.node (TTree.leaf (1) 3 2 0) (TTree.leaf (1) 4 2 0)) (TTree.node (TTree.leaf (-1) 0 3 0) (TTree.node (TTree.leaf (-1) 1 3 0) (TTree.leaf (1) 2 3 0)))))⟩, ⟨5, 1, [(TTree.node (TTree.leaf (4) 0 0 0) (TTree.node (TTree.leaf (3) 1 0 0) (TTree.leaf (1) 1 1 0))), (TTree.node (TTree.node (TTree.leaf (2) 0 0 0) (TTree.leaf (4) 1 0 0)) (TTree.node (TTree.leaf (1) 0 1 0) (TTree.node (TTree.leaf (3) 1 1 0) (TTree.leaf (3) 2 1 0)))), (TTree.node (TTree.node (TTree.leaf (2) 0 0 0) (TTree.node (TTree.leaf (1) 1 0 0) (TTree.leaf (1) 0 1 0))) (TTree.node (TTree.leaf (3) 1 1 0) (TTree.node (TTree.leaf (3) 2 1 0) (TTree.leaf (4) 2 2 0)))), (TTree.node (TTree.leaf (1) 0 0 0) (TTree.leaf (2) 1 1 0)), TTree.nil, (TTree.leaf (4) 0 0 0), TTree.nil, (TTree.node (TTree.node (TTree.leaf (3) 0 0 0) (TTree.leaf (2) 1 0 0)) (TTree.node (TTree.leaf (4) 0 1 0) (TTree.leaf (1) 1 1 0)))], TTree.nil, (TTree.node (TTree.node (TTree.node (TTree.leaf (-1) 1 0 0) (TTree.leaf (1) 0 1 0)) (TTree.node (TTree.leaf (5) 1 1 0) (TTree.node (TTree.leaf (-2) 1 2 0) (TTree.leaf (-1) 2 2 0)))) (TTree.node (TTree.node (TTree.leaf (3) 3 2 0) (TTree.node (TTree.leaf (-1) 0 3 0) (TTree.leaf (-1) 1 3 0))) (TTree.node (TTree.leaf (1) 2 3 0) (TTree.node (TTree.leaf (-3) 3 3 0) (TTree.leaf (2) 4 3 0)))))⟩]
  allowed := []

theorem cert111_ok : checkCert cert111 = true := by decide +kernel

end TL
