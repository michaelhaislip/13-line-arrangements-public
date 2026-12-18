import TL.Cert

namespace TL
set_option maxRecDepth 100000

def cert85 : Cert where
  bl := [(0, 1, 8), (0, 2, 7), (0, 4, 10), (0, 6, 12), (0, 9, 11), (1, 3, 9), (1, 5, 10), (1, 6, 11), (1, 7, 12), (2, 4, 12), (2, 5, 11), (2, 6, 10), (2, 8, 9), (3, 4, 11), (3, 5, 12), (3, 6, 7), (3, 8, 10), (4, 6, 8), (4, 7, 9), (5, 6, 9), (5, 7, 8), (7, 10, 11), (8, 11, 12), (9, 10, 12)]
  plan := ⟨0, 1, 2, 6, [.param 7 0 2 true, .meet 12 0 6 1 7, .param 11 1 6 false, .meet 8 0 1 11 12, .meet 9 0 11 2 8, .meet 10 2 6 7 11, .meet 3 1 9 6 7, .meet 4 0 10 2 12, .meet 5 1 10 2 11]⟩
  forced := some (4, 5, 8)
  factors := []
  border := []
  ident0 := ⟨0, 1, [], TTree.nil, TTree.nil⟩
  idents := []
  allowed := []

theorem cert85_ok : checkCert cert85 = true := by decide +kernel

end TL
