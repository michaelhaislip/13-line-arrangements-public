import TL.Cert

namespace TL
set_option maxRecDepth 100000

def cert133 : Cert where
  bl := [(0, 1, 11), (0, 2, 7), (0, 3, 12), (0, 6, 9), (0, 8, 10), (1, 4, 12), (1, 5, 6), (1, 7, 8), (1, 9, 10), (2, 3, 9), (2, 4, 11), (2, 6, 10), (2, 8, 12), (3, 5, 8), (3, 6, 11), (3, 7, 10), (4, 5, 10), (4, 6, 8), (4, 7, 9), (5, 7, 11), (5, 9, 12), (6, 7, 12), (8, 9, 11), (10, 11, 12)]
  plan := ⟨0, 1, 2, 8, [.meet 7 0 2 1 8, .param 11 0 1 true, .param 9 8 11 false, .meet 4 2 11 7 9, .meet 6 0 9 4 8, .meet 10 0 8 1 9, .meet 12 1 4 2 8, .meet 3 0 12 2 9, .meet 5 1 6 3 8]⟩
  forced := some (0, 3, 6)
  factors := []
  border := []
  ident0 := ⟨0, 1, [], TTree.nil, TTree.nil⟩
  idents := []
  allowed := []

theorem cert133_ok : checkCert cert133 = true := by decide +kernel

end TL
