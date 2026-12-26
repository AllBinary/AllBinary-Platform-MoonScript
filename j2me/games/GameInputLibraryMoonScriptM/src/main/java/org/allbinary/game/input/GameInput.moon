-- 
-- AllBinary Open License Version 1
-- Copyright (c) 2011 AllBinary
-- 
-- By agreeing to this license you and any business entity you represent are
-- legally bound to the AllBinary Open License Version 1 legal agreement.
-- 
-- You may obtain the AllBinary Open License Version 1 legal agreement from
-- AllBinary or the root directory of AllBinary's AllBinary Platform repository.
-- 
-- Created By: Travis Berthelot
-- 
-- Generated Code Do Not Modify
-- package org.allbinary.game.input
GameInput = {}
package.loaded['org.allbinary.game.input.GameInput'] = GameInput
require('java.lang.String')
local java_lazy
java_lazy = (name) ->
  local module
  jm_fn_1 = (_, key) ->
    module = module or require(name)
    return module[key]
  jm_fn_2 = (_, key, value) ->
    module = module or require(name)
    module[key] = value
    return
  return setmetatable({}, {__jmodule: name, __index: jm_fn_1, __newindex: jm_fn_2})
local java_real
java_real = (class_jm) ->
  metatable = type(class_jm) == 'table' and getmetatable(class_jm)
  if metatable and rawget(metatable, '__jmodule')
    return require(metatable.__jmodule)
  return class_jm
Features = java_lazy('org.allbinary.game.configuration.feature.Features')
InputFeatureFactory = java_lazy('org.allbinary.game.configuration.feature.InputFeatureFactory')
GameKeyEvent = java_lazy('org.allbinary.game.input.event.GameKeyEvent')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
java_fmod = math.fmod
local java_div_zero
java_div_zero = ->
  error(require('java.lang.ArithmeticException').new('/ by zero'), 0)
  return
local java_idiv
java_idiv = (a, b) ->
  if b == 0
    java_div_zero()
  q = a // b
  if q < 0 and q * b != a
    q = q + 1
  if q == 0x80000000
    return -0x80000000
  return q | 0
local java_ldiv
java_ldiv = (a, b) ->
  if b == 0
    java_div_zero()
  q = a // b
  if q < 0 and q * b != a
    q = q + 1
  return q | 0
local java_irem
java_irem = (a, b) ->
  if b == 0
    java_div_zero()
  return java_fmod(a, b)
local java_div
java_div = (a, b) ->
  if math.type(a) == 'integer' and math.type(b) == 'integer'
    if b == 0
      java_div_zero()
    q = a // b
    if q < 0 and q * b != a
      q = q + 1
    return q
  return a / b
local java_rem
java_rem = (a, b) ->
  if b == 0 and math.type(a) == 'integer' and math.type(b) == 'integer'
    java_div_zero()
  return java_fmod(a, b)
local java_lsar
java_lsar = (a, n) ->
  n = n & 63
  if n == 63
    if a < 0
      return -1
    return 0
  return a // (1 << n)
local java_int
java_int = (value) ->
  if math.type(value) == 'integer'
    return (value + 0x80000000 & 0xFFFFFFFF) - 0x80000000
  if type(value) == 'string'
    ok, code = pcall(utf8.codepoint, value)
    if ok and code != nil
      return code
    return string.byte(value) or 0
  if value != value
    return 0
  if value >= 2147483647
    return 2147483647
  if value <= (-2147483648)
    return -2147483648
  if value < 0
    return (-((-value) // 1)) | 0
  return (value // 1) | 0
local java_long
java_long = (value) ->
  if math.type(value) == 'integer'
    return value
  if type(value) == 'string'
    return java_int(value)
  if value != value
    return 0
  if value >= 9.2233720368547758e18
    return math.maxinteger
  if value <= (-9.2233720368547758e18)
    return math.mininteger
  if value < 0
    return (-((-value) // 1)) | 0
  return (value // 1) | 0
GameInput.__index = GameInput
GameInput.className = 'GameInput'
GameInput.javaClassName = 'org.allbinary.game.input.GameInput'
GameInput._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  if self.gameKeyEventList_pGameInput == nil
    self.gameKeyEventList_pGameInput = nil
  if self.removalGameKeyEventList_pGameInput == nil
    self.removalGameKeyEventList_pGameInput = nil
  if self.isRemoveDuplicateKeyPresses == nil
    self.isRemoveDuplicateKeyPresses = false
  return
GameInput._jinit = (self, gameKeyEventList, removalGameKeyEventList) ->
  GameInput._init_fields(self)
  self.gameKeyEventList_pGameInput = gameKeyEventList
  self.removalGameKeyEventList_pGameInput = removalGameKeyEventList
  self.isRemoveDuplicateKeyPresses = Features.getInstance()\isFeature(InputFeatureFactory.getInstance().REMOVE_DUPLICATE_KEY_PRESSES)
  return self
GameInput.new = (...) ->
  self = setmetatable({}, GameInput)
  GameInput._jinit(self, ...)
  return self
GameInput.add = (gameKeyEvent) =>
  if self.isRemoveDuplicateKeyPresses and self.gameKeyEventList_pGameInput\contains(gameKeyEvent)
    return
  if not rawequal(gameKeyEvent, nil)
    self.gameKeyEventList_pGameInput\add(gameKeyEvent)
  else
    self.logUtil\putF('Danger Passed Null GameKeyEvent', self, self.commonStrings.ADD)
  return
GameInput.addForRemoval = (gameKeyEvent) =>
  self.removalGameKeyEventList_pGameInput\add(gameKeyEvent)
  return
GameInput.isForRemoval = (gameKeyEvent) =>
  return self.removalGameKeyEventList_pGameInput\contains(gameKeyEvent)
GameInput.clear = =>
  self.gameKeyEventList_pGameInput\clear()
  return
GameInput.removeNonAIInputGameKeyEvents = =>
  list = self.gameKeyEventList_pGameInput
  gameKeyEvent = nil
  do
    index = list\size()
    jm_fn_3 = ->
      java_v = (((index - (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
      index = java_v
      return java_v
    while (jm_fn_3)() >= 0
      gameKeyEvent = list.objectArray[index + 1]
      if not rawequal(gameKeyEvent\getSourceId(), 1)
        list\removeAt(index)
  return
GameInput.update = =>
  removeList = self.removalGameKeyEventList_pGameInput
  list = self.gameKeyEventList_pGameInput
  size = removeList\size()
  for index = 0, size - 1
    anyType = removeList.objectArray[index + 1]
    do
      index2 = list\size()
      jm_fn_4 = ->
        java_v = (((index2 - (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        index2 = java_v
        return java_v
      while (jm_fn_4)() >= 0
        if rawequal(list.objectArray[index2 + 1], anyType)
          list\removeAt(index2)
  removeList\clear()
  return
GameInput.getRemovalGameKeyEventList = =>
  return self.removalGameKeyEventList_pGameInput
GameInput.getGameKeyEventList = =>
  return self.gameKeyEventList_pGameInput
return GameInput

