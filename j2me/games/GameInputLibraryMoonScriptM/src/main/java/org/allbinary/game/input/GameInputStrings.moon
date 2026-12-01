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
GameInputStrings = {}
package.loaded['org.allbinary.game.input.GameInputStrings'] = GameInputStrings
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
GameInputStrings.__index = GameInputStrings
GameInputStrings.className = 'GameInputStrings'
GameInputStrings.javaClassName = 'org.allbinary.game.input.GameInputStrings'
GameInputStrings._init_fields = =>
  self.PROCESS_INPUT = 'processInput'
  self.KEY_PRESSED = 'keyPressed'
  self.KEY_RELEASED = 'keyReleased'
  self.KEY_REPEATED = 'keyRepeated'
  self.ON_PRESS_GAME_KEY = 'onPressGameKeyEvent'
  self.ON_DOWN_GAME_KEY = 'onDownGameKeyEvent'
  self.ON_UP_GAME_KEY = 'onUpGameKeyEvent'
  self.NO_KEY = 'Key Code Not Mapped For Game: '
  self.ADD_KEY_EVENT = 'addGameKeyEvent'
  self.REMOVE_KEY_EVENT = 'removeGameKeyEvent'
  self.STRAFE_LEFT = 'strafeLeft'
  self.STRAFE_RIGHT = 'strafeRight'
  self.PROCESS_MOTION_INPUT = 'processMotionInput'
  self.UDPATE_CURRENT_TOUCH_INPUT_FACTORY = 'updateCurrentTouchInputFactory'
  self.ENABLE_PLAYER_GAME_INPUTS = 'Enabling PlayerGameInputs: '
  self.ENABLE_PLAYER_GAME_INPUT = 'Enabling PlayerGameInput: '
  return
GameInputStrings._jinit = (self) ->
  GameInputStrings._init_fields(self)
  return self
GameInputStrings.new = ->
  return GameInputStrings._jinit(setmetatable({}, GameInputStrings))
GameInputStrings.getInstance = ->
  return GameInputStrings.instance_f
GameInputStrings.instance_f = GameInputStrings.new()
return GameInputStrings

