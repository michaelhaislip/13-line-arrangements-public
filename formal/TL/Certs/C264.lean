import TL.Cert

namespace TL
set_option maxRecDepth 100000

def cert264 : Cert where
  bl := [(0, 5, 11), (0, 6, 10), (0, 7, 8), (0, 9, 12), (1, 2, 12), (1, 3, 10), (1, 5, 8), (1, 6, 11), (1, 7, 9), (2, 4, 11), (2, 5, 7), (2, 6, 9), (2, 8, 10), (3, 4, 12), (3, 5, 9), (3, 6, 7), (3, 8, 11), (4, 5, 6), (4, 7, 10), (4, 8, 9), (5, 10, 12), (6, 8, 12), (7, 11, 12), (9, 10, 11)]
  plan := ⟨0, 1, 2, 6, [.param 9 2 6 true, .meet 12 0 9 1 2, .param 10 0 6 false, .meet 8 2 10 6 12, .meet 11 1 6 9 10, .meet 3 1 10 8 11, .meet 4 2 11 3 12, .meet 5 0 11 1 8, .meet 7 0 8 1 9]⟩
  forced := some (0, 4, 6)
  factors := []
  border := []
  ident0 := ⟨0, 1, [], TTree.nil, TTree.nil⟩
  idents := []
  allowed := []

theorem cert264_ok : checkCert cert264 = true := by decide +kernel

end TL
