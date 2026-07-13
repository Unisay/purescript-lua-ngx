module Lua.Ngx where

import Data.Unit (Unit)
import Effect (Effect)
import Effect.Uncurried (EffectFn1, runEffectFn1)

foreign import sayImpl :: EffectFn1 String Unit

say :: String -> Effect Unit
say = runEffectFn1 sayImpl
