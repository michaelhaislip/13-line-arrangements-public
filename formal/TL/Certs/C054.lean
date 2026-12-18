import TL.Cert

namespace TL
set_option maxRecDepth 100000

def cert54 : Cert where
  bl := [(0, 1, 7), (0, 2, 8), (0, 5, 12), (0, 6, 9), (0, 10, 11), (1, 2, 10), (1, 3, 9), (1, 6, 8), (1, 11, 12), (2, 4, 11), (2, 6, 7), (2, 9, 12), (3, 4, 5), (3, 6, 10), (3, 7, 11), (3, 8, 12), (4, 6, 12), (4, 7, 9), (4, 8, 10), (5, 6, 11), (5, 7, 8), (5, 9, 10), (7, 10, 12), (8, 9, 11)]
  plan := ⟨0, 1, 2, 3, [.param 8 0 2 true, .param 6 1 8 false, .meet 7 0 1 2 6, .meet 9 0 6 1 3, .meet 10 1 2 3 6, .meet 11 0 10 3 7, .meet 12 1 11 2 9, .meet 4 2 11 6 12, .meet 5 0 12 3 4]⟩
  forced := some (0, 4, 5)
  factors := []
  border := []
  ident0 := ⟨0, 1, [], TTree.nil, TTree.nil⟩
  idents := []
  allowed := []

theorem cert54_ok : checkCert cert54 = true := by decide +kernel

end TL
