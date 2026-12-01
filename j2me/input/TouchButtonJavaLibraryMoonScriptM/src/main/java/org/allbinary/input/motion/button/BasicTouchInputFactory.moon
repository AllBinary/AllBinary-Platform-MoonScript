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
-- package org.allbinary.input.motion.button
BasicTouchInputFactory = {}
package.loaded['org.allbinary.input.motion.button.BasicTouchInputFactory'] = BasicTouchInputFactory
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
InputFactory = java_lazy('org.allbinary.game.input.InputFactory')
InputToGameKeyMapping = java_lazy('org.allbinary.game.input.mapping.InputToGameKeyMapping')
NullUtil = java_lazy('org.allbinary.logic.NullUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
CommonLabels = java_lazy('org.allbinary.string.CommonLabels')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
TouchButtonInput = java_lazy('org.allbinary.input.motion.button.TouchButtonInput')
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
BasicTouchInputFactory.__index = BasicTouchInputFactory
BasicTouchInputFactory.className = 'BasicTouchInputFactory'
BasicTouchInputFactory.javaClassName = 'org.allbinary.input.motion.button.BasicTouchInputFactory'
BasicTouchInputFactory._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  if self.SPECIAL_BUTTON_SEVEN_TESTING_ONLY == nil
    self.SPECIAL_BUTTON_SEVEN_TESTING_ONLY = nil
  if self.SPECIAL_BUTTON_EIGHT_TESTING_ONLY == nil
    self.SPECIAL_BUTTON_EIGHT_TESTING_ONLY = nil
  if self.SPECIAL_BUTTON_SIX == nil
    self.SPECIAL_BUTTON_SIX = nil
  if self.SPECIAL_BUTTON_FIVE == nil
    self.SPECIAL_BUTTON_FIVE = nil
  if self.SPECIAL_BUTTON_FOUR == nil
    self.SPECIAL_BUTTON_FOUR = nil
  if self.SPECIAL_BUTTON_THREE == nil
    self.SPECIAL_BUTTON_THREE = nil
  if self.SPECIAL_BUTTON_TWO == nil
    self.SPECIAL_BUTTON_TWO = nil
  if self.SPECIAL_BUTTON_ONE == nil
    self.SPECIAL_BUTTON_ONE = nil
  if self.UP == nil
    self.UP = nil
  if self.LEFT == nil
    self.LEFT = nil
  if self.RIGHT == nil
    self.RIGHT = nil
  if self.DOWN == nil
    self.DOWN = nil
  if self.NONE == nil
    self.NONE = nil
  self.initialized = false
  self.list = BasicArrayListD.new()
  return
BasicTouchInputFactory.getInstance = ->
  if rawequal(BasicTouchInputFactory.instance_f, NullUtil.getInstance().NULL_OBJECT)
    BasicTouchInputFactory.instance_f = BasicTouchInputFactory.new()
  return BasicTouchInputFactory.instance_f
BasicTouchInputFactory._jinit = (self) ->
  BasicTouchInputFactory._init_fields(self)
  MAX = InputFactory.getInstance().MAX
  self.SPECIAL_BUTTON_SEVEN_TESTING_ONLY = TouchButtonInput.new(MAX - 41, 'Button 7 - Testing Only May Cross Over Key Values')
  self.SPECIAL_BUTTON_EIGHT_TESTING_ONLY = TouchButtonInput.new(MAX - 42, 'Button 8 - Testing Only May Cross Over Key Values')
  self.SPECIAL_BUTTON_SIX = TouchButtonInput.new(MAX - 30, 'Button 6')
  self.SPECIAL_BUTTON_FIVE = TouchButtonInput.new(MAX - 31, 'Button 5')
  self.SPECIAL_BUTTON_FOUR = TouchButtonInput.new(MAX - 32, 'Button 4')
  self.SPECIAL_BUTTON_THREE = TouchButtonInput.new(MAX - 33, 'Button 3')
  self.SPECIAL_BUTTON_TWO = TouchButtonInput.new(MAX - 34, 'Button 2')
  self.SPECIAL_BUTTON_ONE = TouchButtonInput.new(MAX - 35, 'Button 1')
  self.UP = TouchButtonInput.new(MAX - 36, 'Up Button')
  self.LEFT = TouchButtonInput.new(MAX - 37, 'Left Button')
  self.RIGHT = TouchButtonInput.new(MAX - 38, 'Right Button')
  self.DOWN = TouchButtonInput.new(MAX - 39, 'Down Button')
  self.NONE = TouchButtonInput.new(MAX - 40, 'No Button')
  return self
BasicTouchInputFactory.new = (...) ->
  self = setmetatable({}, BasicTouchInputFactory)
  BasicTouchInputFactory._jinit(self, ...)
  return self
BasicTouchInputFactory.init = (inputToGameKeyMapping) =>
  if not (self.initialized)
    self.initialized = true
    self.list\add(self.UP)
    self.list\add(self.LEFT)
    self.list\add(self.RIGHT)
    self.list\add(self.DOWN)
    self.list\add(self.SPECIAL_BUTTON_TWO)
    self.list\add(self.SPECIAL_BUTTON_FOUR)
    self.list\add(self.SPECIAL_BUTTON_THREE)
    self.list\add(self.SPECIAL_BUTTON_ONE)
    self.list\add(self.SPECIAL_BUTTON_FIVE)
    self.list\add(self.SPECIAL_BUTTON_SIX)
    self.list\add(self.SPECIAL_BUTTON_SIX)
    self.list\add(self.SPECIAL_BUTTON_SEVEN_TESTING_ONLY)
    self.list\add(self.SPECIAL_BUTTON_EIGHT_TESTING_ONLY)
    self\updateAllFromList(self.list, inputToGameKeyMapping)
  return
BasicTouchInputFactory.updateAll = (inputToGameKeyMapping) =>
  self\updateAllFromList(self.list, inputToGameKeyMapping)
  return
BasicTouchInputFactory.updateAllFromList = (list, inputToGameKeyMapping) =>
  self.logUtil\putF(tostring(StringMaker.new()\append(CommonLabels.getInstance().START_LABEL)\appendint(list\size())), self, 'updateAll')
  touchButtonInput = nil
  for index = list\size() - 1, 0, -1
    touchButtonInput = list.objectArray[index + 1]
    touchButtonInput\update(inputToGameKeyMapping)
  return
BasicTouchInputFactory.getList = =>
  return self.list
BasicTouchInputFactory.instance_f = NullUtil.getInstance().NULL_OBJECT
return BasicTouchInputFactory

