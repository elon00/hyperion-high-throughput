import LeanVerify.Security
namespace LeanVerify
theorem hyperion_high_throughput_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : hyperion_high_throughputMint st amt val = some st') :
    st'.totalSupply <= hyperion_high_throughputMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold hyperion_high_throughputMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem hyperion_high_throughput_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : hyperion_high_throughputMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold hyperion_high_throughputMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
