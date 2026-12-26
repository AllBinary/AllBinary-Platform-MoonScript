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
InputFactory = java_lazy('org.allbinary.game.input.InputFactory')
InputToGameKeyMapping = java_lazy('org.allbinary.game.input.mapping.InputToGameKeyMapping')
NullUtil = java_lazy('org.allbinary.logic.NullUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
CommonLabels = java_lazy('org.allbinary.string.CommonLabels')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
TouchButtonInput = java_lazy('org.allbinary.input.motion.button.TouchButtonInput')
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
  self.initialized_pBasicTouchInputFactory = false
  self.list_pBasicTouchInputFactory = BasicArrayListD.new()
  return
BasicTouchInputFactory.getInstance = ->
  if rawequal(BasicTouchInputFactory.instance_f, NullUtil.getInstance().NULL_OBJECT)
    BasicTouchInputFactory.instance_f = BasicTouchInputFactory.new()
  return BasicTouchInputFactory.instance_f
BasicTouchInputFactory._jinit = (self) ->
  BasicTouchInputFactory._init_fields(self)
  MAX = InputFactory.getInstance().MAX
  self.SPECIAL_BUTTON_SEVEN_TESTING_ONLY = TouchButtonInput.new((((MAX - 41) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), 'Button 7 - Testing Only May Cross Over Key Values')
  self.SPECIAL_BUTTON_EIGHT_TESTING_ONLY = TouchButtonInput.new((((MAX - 42) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), 'Button 8 - Testing Only May Cross Over Key Values')
  self.SPECIAL_BUTTON_SIX = TouchButtonInput.new((((MAX - 30) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), 'Button 6')
  self.SPECIAL_BUTTON_FIVE = TouchButtonInput.new((((MAX - 31) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), 'Button 5')
  self.SPECIAL_BUTTON_FOUR = TouchButtonInput.new((((MAX - 32) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), 'Button 4')
  self.SPECIAL_BUTTON_THREE = TouchButtonInput.new((((MAX - 33) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), 'Button 3')
  self.SPECIAL_BUTTON_TWO = TouchButtonInput.new((((MAX - 34) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), 'Button 2')
  self.SPECIAL_BUTTON_ONE = TouchButtonInput.new((((MAX - 35) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), 'Button 1')
  self.UP = TouchButtonInput.new((((MAX - 36) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), 'Up Button')
  self.LEFT = TouchButtonInput.new((((MAX - 37) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), 'Left Button')
  self.RIGHT = TouchButtonInput.new((((MAX - 38) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), 'Right Button')
  self.DOWN = TouchButtonInput.new((((MAX - 39) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), 'Down Button')
  self.NONE = TouchButtonInput.new((((MAX - 40) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), 'No Button')
  return self
BasicTouchInputFactory.new = (...) ->
  self = setmetatable({}, BasicTouchInputFactory)
  BasicTouchInputFactory._jinit(self, ...)
  return self
BasicTouchInputFactory.init = (inputToGameKeyMapping) =>
  if not (self.initialized_pBasicTouchInputFactory)
    self.initialized_pBasicTouchInputFactory = true
    self.list_pBasicTouchInputFactory\add(self.UP)
    self.list_pBasicTouchInputFactory\add(self.LEFT)
    self.list_pBasicTouchInputFactory\add(self.RIGHT)
    self.list_pBasicTouchInputFactory\add(self.DOWN)
    self.list_pBasicTouchInputFactory\add(self.SPECIAL_BUTTON_TWO)
    self.list_pBasicTouchInputFactory\add(self.SPECIAL_BUTTON_FOUR)
    self.list_pBasicTouchInputFactory\add(self.SPECIAL_BUTTON_THREE)
    self.list_pBasicTouchInputFactory\add(self.SPECIAL_BUTTON_ONE)
    self.list_pBasicTouchInputFactory\add(self.SPECIAL_BUTTON_FIVE)
    self.list_pBasicTouchInputFactory\add(self.SPECIAL_BUTTON_SIX)
    self.list_pBasicTouchInputFactory\add(self.SPECIAL_BUTTON_SIX)
    self.list_pBasicTouchInputFactory\add(self.SPECIAL_BUTTON_SEVEN_TESTING_ONLY)
    self.list_pBasicTouchInputFactory\add(self.SPECIAL_BUTTON_EIGHT_TESTING_ONLY)
    self\updateAllFromList(self.list_pBasicTouchInputFactory, inputToGameKeyMapping)
  return
BasicTouchInputFactory.updateAll = (inputToGameKeyMapping) =>
  self\updateAllFromList(self.list_pBasicTouchInputFactory, inputToGameKeyMapping)
  return
BasicTouchInputFactory.updateAllFromList = (list, inputToGameKeyMapping) =>
  self.logUtil\putF(require('allbinary_java').to_string(StringMaker.new()\append(CommonLabels.getInstance().START_LABEL)\appendint(list\size())), self, 'updateAll')
  touchButtonInput = nil
  for index = list\size() - 1, 0, -1
    touchButtonInput = list.objectArray[index + 1]
    touchButtonInput\update(inputToGameKeyMapping)
  return
BasicTouchInputFactory.getList = =>
  return self.list_pBasicTouchInputFactory
BasicTouchInputFactory.instance_f = NullUtil.getInstance().NULL_OBJECT
return BasicTouchInputFactory

