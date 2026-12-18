import TL.Cert

namespace TL
set_option maxRecDepth 100000

def cert185 : Cert where
  bl := [(0, 1, 12), (0, 2, 11), (0, 4, 8), (0, 6, 9), (0, 7, 10), (1, 3, 10), (1, 4, 9), (1, 6, 11), (1, 7, 8), (2, 3, 12), (2, 5, 6), (2, 7, 9), (2, 8, 10), (3, 5, 7), (3, 6, 8), (3, 9, 11), (4, 5, 12), (4, 6, 10), (4, 7, 11), (5, 8, 9), (5, 10, 11), (6, 7, 12), (8, 11, 12), (9, 10, 12)]
  plan := ⟨0, 1, 2, 6, [.meet 11 0 2 1 6, .param 12 0 1 true, .param 8 11 12 false, .meet 3 2 12 6 8, .meet 7 1 8 6 12, .meet 9 0 6 2 7, .meet 10 0 7 1 3, .meet 4 0 8 1 9, .meet 5 2 6 3 7]⟩
  forced := some (9, 10, 11)
  factors := []
  border := []
  ident0 := ⟨0, 1, [], TTree.nil, TTree.nil⟩
  idents := []
  allowed := []

theorem cert185_ok : checkCert cert185 = true := by decide +kernel

end TL
