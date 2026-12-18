import TL.Cert

namespace TL
set_option maxRecDepth 100000

def cert177 : Cert where
  bl := [(0, 1, 12), (0, 2, 10), (0, 5, 7), (0, 6, 8), (0, 9, 11), (1, 2, 11), (1, 4, 8), (1, 6, 7), (1, 9, 10), (2, 3, 12), (2, 6, 9), (2, 7, 8), (3, 4, 9), (3, 5, 6), (3, 7, 11), (3, 8, 10), (4, 5, 12), (4, 6, 11), (4, 7, 10), (5, 8, 9), (5, 10, 11), (6, 10, 12), (7, 9, 12), (8, 11, 12)]
  plan := ⟨0, 1, 2, 6, [.param 9 2 6 true, .meet 10 0 2 1 9, .meet 11 0 9 1 2, .meet 12 0 1 6 10, .meet 7 1 6 9 12, .meet 8 0 6 2 7, .meet 3 2 12 7 11, .meet 4 1 8 3 9, .meet 5 0 7 3 6]⟩
  forced := some (0, 1, 5)
  factors := []
  border := []
  ident0 := ⟨0, 1, [], TTree.nil, TTree.nil⟩
  idents := []
  allowed := []

theorem cert177_ok : checkCert cert177 = true := by decide +kernel

end TL
