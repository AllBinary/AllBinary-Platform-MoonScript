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
  jm_fn_1 = (_, key) ->
    return require(name)[key]
  jm_fn_2 = (_, key, value) ->
    require(name)[key] = value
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
local java_idiv
java_idiv = (a, b) ->
  q = a / b
  if q < 0
    return math.ceil(q)
  return math.floor(q)
local java_int
java_int = (value) ->
  if type(value) == 'string'
    ok, code = pcall(utf8.codepoint, value)
    if ok and code != nil
      return code
    return string.byte(value) or 0
  if value < 0
    return math.tointeger(math.ceil(value))
  return math.tointeger(math.floor(value))
GameInput.__index = GameInput
GameInput.className = 'GameInput'
GameInput.javaClassName = 'org.allbinary.game.input.GameInput'
GameInput._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  if self.gameKeyEventList == nil
    self.gameKeyEventList = nil
  if self.removalGameKeyEventList == nil
    self.removalGameKeyEventList = nil
  if self.isRemoveDuplicateKeyPresses == nil
    self.isRemoveDuplicateKeyPresses = false
  return
GameInput._jinit = (self, gameKeyEventList, removalGameKeyEventList) ->
  GameInput._init_fields(self)
  self.gameKeyEventList = gameKeyEventList
  self.removalGameKeyEventList = removalGameKeyEventList
  self.isRemoveDuplicateKeyPresses = Features.getInstance()\isFeature(InputFeatureFactory.getInstance().REMOVE_DUPLICATE_KEY_PRESSES)
  return self
GameInput.new = (...) ->
  self = setmetatable({}, GameInput)
  GameInput._jinit(self, ...)
  return self
GameInput.add = (gameKeyEvent) =>
  if self.isRemoveDuplicateKeyPresses and self.gameKeyEventList\contains(gameKeyEvent)
    return
  if not rawequal(gameKeyEvent, nil)
    self.gameKeyEventList\add(gameKeyEvent)
  else
    self.logUtil\putF('Danger Passed Null GameKeyEvent', self, self.commonStrings.ADD)
  return
GameInput.addForRemoval = (gameKeyEvent) =>
  self.removalGameKeyEventList\add(gameKeyEvent)
  return
GameInput.isForRemoval = (gameKeyEvent) =>
  return self.removalGameKeyEventList\contains(gameKeyEvent)
GameInput.clear = =>
  self.gameKeyEventList\clear()
  return
GameInput.removeNonAIInputGameKeyEvents = =>
  list = self.gameKeyEventList
  gameKeyEvent = nil
  do
    index = list\size()
    jm_fn_3 = ->
      index = index - 1
      return index
    while (jm_fn_3)() >= 0
      gameKeyEvent = list.objectArray[index + 1]
      if not rawequal(gameKeyEvent\getSourceId(), 1)
        list\removeAt(index)
  return
GameInput.update = =>
  removeList = self.removalGameKeyEventList
  list = self.gameKeyEventList
  size = removeList\size()
  for index = 0, size - 1
    anyType = removeList.objectArray[index + 1]
    do
      index2 = list\size()
      jm_fn_4 = ->
        index2 = index2 - 1
        return index2
      while (jm_fn_4)() >= 0
        if rawequal(list.objectArray[index2 + 1], anyType)
          list\removeAt(index2)
  removeList\clear()
  return
GameInput.getRemovalGameKeyEventList = =>
  return self.removalGameKeyEventList
GameInput.getGameKeyEventList = =>
  return self.gameKeyEventList
return GameInput

