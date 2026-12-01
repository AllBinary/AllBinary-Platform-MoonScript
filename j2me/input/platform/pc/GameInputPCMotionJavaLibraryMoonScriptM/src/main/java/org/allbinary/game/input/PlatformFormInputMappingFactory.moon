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
PlatformFormInputMappingFactory = {}
package.loaded['org.allbinary.game.input.PlatformFormInputMappingFactory'] = PlatformFormInputMappingFactory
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
InputToGameKeyMapping = java_lazy('org.allbinary.game.input.mapping.InputToGameKeyMapping')
BasicTouchInputFactory = java_lazy('org.allbinary.input.motion.button.BasicTouchInputFactory')
NullUtil = java_lazy('org.allbinary.logic.NullUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
GameKeyFactory = java_lazy('org.allbinary.game.input.GameKeyFactory')
PCKeyFactory = java_lazy('org.allbinary.game.input.PCKeyFactory')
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
PlatformFormInputMappingFactory.__index = PlatformFormInputMappingFactory
PlatformFormInputMappingFactory.className = 'PlatformFormInputMappingFactory'
PlatformFormInputMappingFactory.javaClassName = 'org.allbinary.game.input.PlatformFormInputMappingFactory'
PlatformFormInputMappingFactory._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.inputToGameKeyMapping = InputToGameKeyMapping.getNullInstance()
  return
PlatformFormInputMappingFactory._jinit = (self) ->
  PlatformFormInputMappingFactory._init_fields(self)
  return self
PlatformFormInputMappingFactory.new = ->
  return PlatformFormInputMappingFactory._jinit(setmetatable({}, PlatformFormInputMappingFactory))
PlatformFormInputMappingFactory.getInstance = ->
  if rawequal(PlatformFormInputMappingFactory.instance_f, NullUtil.getInstance().NULL_OBJECT)
    PlatformFormInputMappingFactory.instance_f = PlatformFormInputMappingFactory.new()
  return PlatformFormInputMappingFactory.instance_f
PlatformFormInputMappingFactory.getOrCreate = =>
  jm_fn_3 = ->
    if rawequal(self.inputToGameKeyMapping, InputToGameKeyMapping.getNullInstance())
      pcKeyFactory = PCKeyFactory.getInstance()
      inputToGameKeyMapping = InputToGameKeyMapping.new()
      gameKeyFactory = GameKeyFactory.getInstance()
      basicTouchInputFactory = BasicTouchInputFactory.getInstance()
      inputToGameKeyMapping\add(gameKeyFactory.UP, pcKeyFactory.DPAD_UP)
      inputToGameKeyMapping\add(gameKeyFactory.DOWN, pcKeyFactory.DPAD_DOWN)
      inputToGameKeyMapping\add(gameKeyFactory.LEFT, pcKeyFactory.DPAD_LEFT)
      inputToGameKeyMapping\add(gameKeyFactory.RIGHT, pcKeyFactory.DPAD_RIGHT)
      inputToGameKeyMapping\add(gameKeyFactory.KEY_NUM1, pcKeyFactory.ENTER)
      inputToGameKeyMapping\add(gameKeyFactory.UP, basicTouchInputFactory.UP)
      inputToGameKeyMapping\add(gameKeyFactory.LEFT, basicTouchInputFactory.LEFT)
      inputToGameKeyMapping\add(gameKeyFactory.RIGHT, basicTouchInputFactory.RIGHT)
      inputToGameKeyMapping\add(gameKeyFactory.DOWN, basicTouchInputFactory.DOWN)
      self.inputToGameKeyMapping = inputToGameKeyMapping
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    commonStrings = CommonStrings.getInstance()
    self.logUtil\put(commonStrings.EXCEPTION, self, commonStrings.GET_INSTANCE, e)
  return self.inputToGameKeyMapping
PlatformFormInputMappingFactory.instance_f = NullUtil.getInstance().NULL_OBJECT
return PlatformFormInputMappingFactory

