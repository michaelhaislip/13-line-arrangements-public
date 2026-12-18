import TL.Cert

namespace TL
set_option maxRecDepth 100000

def cert144 : Cert where
  bl := [(0, 1, 11), (0, 2, 12), (0, 3, 9), (0, 6, 7), (0, 8, 10), (1, 2, 6), (1, 4, 12), (1, 7, 10), (1, 8, 9), (2, 5, 7), (2, 8, 11), (2, 9, 10), (3, 4, 11), (3, 5, 8), (3, 6, 10), (3, 7, 12), (4, 5, 10), (4, 6, 9), (4, 7, 8), (5, 6, 11), (5, 9, 12), (6, 8, 12), (7, 9, 11), (10, 11, 12)]
  plan := ⟨0, 1, 2, 4, [.meet 12 0 2 1 4, .param 6 1 2 true, .param 8 6 12 false, .meet 7 0 6 4 8, .meet 9 1 8 4 6, .meet 10 0 8 1 7, .meet 11 0 1 2 8, .meet 3 0 9 4 11, .meet 5 2 7 3 8]⟩
  forced := some (5, 10, 12)
  factors := []
  border := []
  ident0 := ⟨0, 1, [], TTree.nil, TTree.nil⟩
  idents := []
  allowed := []

theorem cert144_ok : checkCert cert144 = true := by decide +kernel

end TL
