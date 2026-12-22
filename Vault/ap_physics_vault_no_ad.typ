// Hide only the Unit 2 promo block without altering the source file
#show block: it => {
  if it.has("body") and repr(it.body).contains("UP NEXT IN THE MASTERY VAULT SERIES") {
    none
  } else {
    it
  }
}

#include "ap_physics_vault.typ"
