import TL.Cert

namespace TL
set_option maxRecDepth 100000

def cert172 : Cert where
  bl := [(0, 1, 12), (0, 2, 9), (0, 4, 11), (0, 6, 10), (0, 7, 8), (1, 2, 11), (1, 5, 6), (1, 7, 10), (1, 8, 9), (2, 3, 12), (2, 6, 7), (2, 8, 10), (3, 4, 8), (3, 5, 7), (3, 6, 11), (3, 9, 10), (4, 5, 10), (4, 6, 9), (4, 7, 12), (5, 8, 11), (5, 9, 12), (6, 8, 12), (7, 9, 11), (10, 11, 12)]
  plan := ⟨0, 1, 2, 6, [.param 7 2 6 true, .meet 10 0 6 1 7, .meet 8 0 7 2 10, .meet 9 0 2 1 8, .meet 11 1 2 7 9, .meet 12 0 1 6 8, .meet 3 2 12 6 11, .meet 4 0 11 3 8, .meet 5 1 6 3 7]⟩
  forced := some (0, 2, 5)
  factors := []
  border := []
  ident0 := ⟨0, 1, [], TTree.nil, TTree.nil⟩
  idents := []
  allowed := []

theorem cert172_ok : checkCert cert172 = true := by decide +kernel

end TL
