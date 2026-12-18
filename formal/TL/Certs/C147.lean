import TL.Cert

namespace TL
set_option maxRecDepth 100000

def cert147 : Cert where
  bl := [(0, 1, 11), (0, 2, 12), (0, 5, 6), (0, 7, 9), (0, 8, 10), (1, 2, 9), (1, 4, 12), (1, 6, 8), (1, 7, 10), (2, 3, 7), (2, 6, 10), (2, 8, 11), (3, 4, 11), (3, 5, 8), (3, 6, 12), (3, 9, 10), (4, 5, 10), (4, 6, 7), (4, 8, 9), (5, 7, 11), (5, 9, 12), (6, 9, 11), (7, 8, 12), (10, 11, 12)]
  plan := ⟨0, 1, 2, 5, [.param 11 0 1 true, .param 7 5 11 false, .meet 9 0 7 1 2, .meet 12 0 2 5 9, .meet 6 0 5 9 11, .meet 8 1 6 2 11, .meet 10 0 8 1 7, .meet 3 2 7 5 8, .meet 4 1 12 3 11]⟩
  forced := some (0, 1, 3)
  factors := []
  border := []
  ident0 := ⟨0, 1, [], TTree.nil, TTree.nil⟩
  idents := []
  allowed := []

theorem cert147_ok : checkCert cert147 = true := by decide +kernel

end TL
