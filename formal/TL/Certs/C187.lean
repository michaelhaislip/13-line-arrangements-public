import TL.Cert

namespace TL
set_option maxRecDepth 100000

def cert187 : Cert where
  bl := [(0, 1, 12), (0, 2, 11), (0, 5, 6), (0, 7, 10), (0, 8, 9), (1, 2, 9), (1, 4, 11), (1, 6, 7), (1, 8, 10), (2, 3, 12), (2, 6, 10), (2, 7, 8), (3, 4, 8), (3, 5, 7), (3, 6, 11), (3, 9, 10), (4, 5, 10), (4, 6, 9), (4, 7, 12), (5, 8, 11), (5, 9, 12), (6, 8, 12), (7, 9, 11), (10, 11, 12)]
  plan := ⟨0, 1, 2, 6, [.param 7 1 6 true, .meet 10 0 7 2 6, .meet 8 1 10 2 7, .meet 9 0 8 1 2, .meet 11 0 2 7 9, .meet 12 0 1 6 8, .meet 3 2 12 6 11, .meet 4 1 11 3 8, .meet 5 0 6 3 7]⟩
  forced := some (1, 2, 5)
  factors := []
  border := []
  ident0 := ⟨0, 1, [], TTree.nil, TTree.nil⟩
  idents := []
  allowed := []

theorem cert187_ok : checkCert cert187 = true := by decide +kernel

end TL
