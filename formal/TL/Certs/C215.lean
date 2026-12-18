import TL.Cert

namespace TL
set_option maxRecDepth 100000

def cert215 : Cert where
  bl := [(0, 2, 11), (0, 3, 6), (0, 4, 12), (0, 7, 8), (0, 9, 10), (1, 2, 9), (1, 4, 11), (1, 5, 8), (1, 6, 12), (1, 7, 10), (2, 3, 7), (2, 6, 10), (2, 8, 12), (3, 5, 12), (3, 8, 10), (3, 9, 11), (4, 5, 10), (4, 6, 7), (4, 8, 9), (5, 6, 9), (5, 7, 11), (6, 8, 11), (7, 9, 12), (10, 11, 12)]
  plan := ⟨0, 1, 2, 4, [.meet 11 0 2 1 4, .param 12 0 4 true, .param 8 2 12 false, .meet 6 1 12 8 11, .meet 7 0 8 4 6, .meet 9 1 2 4 8, .meet 10 0 9 1 7, .meet 3 0 6 2 7, .meet 5 1 8 3 12]⟩
  forced := some (0, 3, 9)
  factors := []
  border := []
  ident0 := ⟨0, 1, [], TTree.nil, TTree.nil⟩
  idents := []
  allowed := []

theorem cert215_ok : checkCert cert215 = true := by decide +kernel

end TL
