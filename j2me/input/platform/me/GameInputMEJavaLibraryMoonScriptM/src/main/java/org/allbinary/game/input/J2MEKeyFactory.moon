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
J2MEKeyFactory = {}
package.loaded['org.allbinary.game.input.J2MEKeyFactory'] = J2MEKeyFactory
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
GameKey = java_lazy('org.allbinary.game.input.GameKey')
GameKeyFactory = java_lazy('org.allbinary.game.input.GameKeyFactory')
Input = java_lazy('org.allbinary.game.input.Input')
InputFactory = java_lazy('org.allbinary.game.input.InputFactory')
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
J2MEKeyFactory.__index = J2MEKeyFactory
J2MEKeyFactory.className = 'J2MEKeyFactory'
J2MEKeyFactory.javaClassName = 'org.allbinary.game.input.J2MEKeyFactory'
J2MEKeyFactory._init_fields = =>
  self.gameKeyFactory = GameKeyFactory.getInstance()
  return
J2MEKeyFactory.getInstance = ->
  return J2MEKeyFactory.instance_f
J2MEKeyFactory._jinit = (self) ->
  J2MEKeyFactory._init_fields(self)
  return self
J2MEKeyFactory.new = (...) ->
  self = setmetatable({}, J2MEKeyFactory)
  J2MEKeyFactory._jinit(self, ...)
  return self
J2MEKeyFactory.init = =>
  gameKeyArray = {self.gameKeyFactory.DOWN, self.gameKeyFactory.FIRE, self.gameKeyFactory.GAME_A, self.gameKeyFactory.GAME_B, self.gameKeyFactory.GAME_C, self.gameKeyFactory.GAME_D, self.gameKeyFactory.KEY_NUM0, self.gameKeyFactory.KEY_NUM1, self.gameKeyFactory.KEY_NUM2, self.gameKeyFactory.KEY_NUM3, self.gameKeyFactory.KEY_NUM4, self.gameKeyFactory.KEY_NUM5, self.gameKeyFactory.KEY_NUM6, self.gameKeyFactory.KEY_NUM7, self.gameKeyFactory.KEY_NUM8, self.gameKeyFactory.KEY_NUM9, self.gameKeyFactory.KEY_POUND, self.gameKeyFactory.KEY_STAR, self.gameKeyFactory.LEFT, self.gameKeyFactory.LEVEL_DOWN, self.gameKeyFactory.LEVEL_UP, self.gameKeyFactory.NONE, self.gameKeyFactory.RIGHT, self.gameKeyFactory.UP}
  inputFactory = InputFactory.getInstance()
  do
    index = (gameKeyArray.n or (#gameKeyArray))
    jm_fn_3 = ->
      index = index - 1
      return index
    while (jm_fn_3)() >= 0
      inputFactory\add(gameKeyArray[index + 1]\getId(), gameKeyArray[index + 1])
  return
J2MEKeyFactory.isSubmission = (input) =>
  if rawequal(input, self.gameKeyFactory.FIRE)
    return true
  return false
J2MEKeyFactory.isDelete = (input) =>
  if rawequal(input, self.gameKeyFactory.GAME_D)
    return true
  return false
J2MEKeyFactory.isBackSpace = (input) =>
  return false
J2MEKeyFactory.isUp = (input) =>
  if rawequal(input, self.gameKeyFactory.UP)
    return true
  return false
J2MEKeyFactory.isDown = (input) =>
  if rawequal(input, self.gameKeyFactory.DOWN)
    return true
  return false
J2MEKeyFactory.isLeft = (input) =>
  if rawequal(input, self.gameKeyFactory.LEFT)
    return true
  return false
J2MEKeyFactory.isRight = (input) =>
  if rawequal(input, self.gameKeyFactory.RIGHT)
    return true
  return false
J2MEKeyFactory.isEnter = (input) =>
  if rawequal(input, self.gameKeyFactory.FIRE)
    return true
  return false
J2MEKeyFactory.instance_f = J2MEKeyFactory.new()
return J2MEKeyFactory

