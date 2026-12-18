import TL.Cert

namespace TL
set_option maxRecDepth 100000

def cert116 : Cert where
  bl := [(0, 1, 9), (0, 2, 10), (0, 3, 11), (0, 6, 8), (0, 7, 12), (1, 2, 8), (1, 4, 12), (1, 6, 11), (1, 7, 10), (2, 5, 12), (2, 6, 7), (2, 9, 11), (3, 4, 5), (3, 6, 12), (3, 7, 8), (3, 9, 10), (4, 6, 10), (4, 7, 9), (4, 8, 11), (5, 6, 9), (5, 7, 11), (5, 8, 10), (8, 9, 12), (10, 11, 12)]
  plan := ⟨0, 1, 2, 4, [.param 8 1 2 true, .param 12 1 4 false, .meet 9 0 1 8 12, .meet 11 2 9 4 8, .meet 6 0 8 1 11, .meet 7 0 12 2 6, .meet 10 0 2 1 7, .meet 3 0 11 6 12, .meet 5 2 12 3 4]⟩
  forced := none
  factors := [⟨(TTree.leaf (1) 0 1 0), (0, 1, 7), (TTree.leaf (1) 1 0 0)⟩, ⟨(TTree.node (TTree.node (TTree.leaf (1) 0 0 0) (TTree.leaf (2) 1 0 0)) (TTree.node (TTree.leaf (1) 2 0 0) (TTree.leaf (-1) 0 1 0))), (8, 9, 10), (TTree.leaf (1) 0 1 0)⟩]
  border := [(3, 7, 8), (3, 9, 10), (4, 6, 10), (4, 7, 9), (5, 6, 9), (5, 7, 11), (5, 8, 10), (10, 11, 12)]
  ident0 := ⟨0, 1, [TTree.nil, TTree.nil, (TTree.node (TTree.node (TTree.leaf (-1) 0 0 1) (TTree.leaf (-2) 1 0 1)) (TTree.node (TTree.leaf (2) 0 1 1) (TTree.leaf (4) 1 1 1))), (TTree.node (TTree.node (TTree.leaf (-1) 0 0 1) (TTree.leaf (-1) 1 0 1)) (TTree.node (TTree.leaf (1) 0 1 1) (TTree.leaf (-4) 0 2 1))), TTree.nil, TTree.nil, TTree.nil, (TTree.node (TTree.leaf (-1) 0 0 1) (TTree.leaf (4) 0 1 1))], (TTree.leaf (1) 0 0 0), TTree.nil⟩
  idents := []
  allowed := []

theorem cert116_ok : checkCert cert116 = true := by decide +kernel

end TL
