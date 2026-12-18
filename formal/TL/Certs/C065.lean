import TL.Cert

namespace TL
set_option maxRecDepth 100000

def cert65 : Cert where
  bl := [(0, 1, 7), (0, 2, 11), (0, 5, 12), (0, 6, 8), (0, 9, 10), (1, 2, 6), (1, 4, 11), (1, 8, 10), (1, 9, 12), (2, 3, 9), (2, 7, 10), (2, 8, 12), (3, 4, 12), (3, 5, 8), (3, 6, 10), (3, 7, 11), (4, 5, 10), (4, 6, 9), (4, 7, 8), (5, 6, 11), (5, 7, 9), (6, 7, 12), (8, 9, 11), (10, 11, 12)]
  plan := ⟨0, 1, 2, 8, [.meet 6 0 8 1 2, .param 12 2 8 true, .meet 7 0 1 6 12, .meet 10 1 8 2 7, .meet 11 0 2 10 12, .meet 3 6 10 7 11, .meet 4 1 11 3 12, .meet 5 0 12 3 8, .meet 9 0 10 1 12]⟩
  forced := none
  factors := []
  border := [(2, 3, 9), (4, 5, 10), (4, 6, 9), (4, 7, 8), (5, 6, 11), (5, 7, 9), (8, 9, 11)]
  ident0 := ⟨0, 14, [(TTree.node (TTree.node (TTree.leaf (19) 0 0 0) (TTree.leaf (32) 0 1 0)) (TTree.node (TTree.leaf (15) 0 2 0) (TTree.leaf (-7) 0 3 0))), TTree.nil, TTree.nil, TTree.nil, TTree.nil, (TTree.leaf (-14) 0 0 0), (TTree.leaf (23) 0 0 0)], TTree.nil, TTree.nil⟩
  idents := [⟨2, 1, [(TTree.node (TTree.leaf (1) 0 0 0) (TTree.node (TTree.leaf (1) 0 1 0) (TTree.leaf (1) 0 4 0))), TTree.nil, TTree.nil, TTree.nil, TTree.nil, (TTree.leaf (1) 0 0 0), TTree.nil], TTree.nil, (TTree.node (TTree.node (TTree.leaf (-1) 0 0 0) (TTree.leaf (-2) 0 1 0)) (TTree.node (TTree.leaf (-4) 0 2 0) (TTree.node (TTree.leaf (-3) 0 3 0) (TTree.leaf (-1) 0 6 0))))⟩, ⟨7, 1, [(TTree.node (TTree.node (TTree.leaf (4) 0 0 0) (TTree.leaf (1) 0 1 0)) (TTree.node (TTree.leaf (6) 0 2 0) (TTree.leaf (3) 0 3 0))), TTree.nil, TTree.nil, TTree.nil, (TTree.leaf (6) 0 0 0), (TTree.leaf (5) 0 0 0), TTree.nil], TTree.nil, (TTree.node (TTree.node (TTree.leaf (-1) 0 1 0) (TTree.leaf (-4) 0 2 0)) (TTree.node (TTree.leaf (-4) 0 3 0) (TTree.node (TTree.leaf (-3) 0 4 0) (TTree.leaf (-1) 0 5 0))))⟩]
  allowed := []

theorem cert65_ok : checkCert cert65 = true := by decide +kernel

end TL
