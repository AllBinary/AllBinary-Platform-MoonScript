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
BasicTouchButtonCellPositionFactory = {}
package.loaded['org.allbinary.input.motion.button.BasicTouchButtonCellPositionFactory'] = BasicTouchButtonCellPositionFactory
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
CellPosition = java_lazy('org.allbinary.graphics.CellPosition')
CellPositionFactory = java_lazy('org.allbinary.graphics.CellPositionFactory')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
TouchButtonLocationHelper = java_lazy('org.allbinary.input.motion.button.TouchButtonLocationHelper')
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
BasicTouchButtonCellPositionFactory.__index = BasicTouchButtonCellPositionFactory
BasicTouchButtonCellPositionFactory.className = 'BasicTouchButtonCellPositionFactory'
BasicTouchButtonCellPositionFactory.javaClassName = 'org.allbinary.input.motion.button.BasicTouchButtonCellPositionFactory'
BasicTouchButtonCellPositionFactory._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings_pBasicTouchButtonCellPositionFactory = CommonStrings.getInstance()
  if self.TOP_RIGHT == nil
    self.TOP_RIGHT = nil
  if self.TOP_LEFT == nil
    self.TOP_LEFT = nil
  if self.SECOND_FROM_TOP_LEFT == nil
    self.SECOND_FROM_TOP_LEFT = nil
  if self.SECOND_FROM_TOP_RIGHT == nil
    self.SECOND_FROM_TOP_RIGHT = nil
  if self.TOP_SECOND_FROM_LEFT == nil
    self.TOP_SECOND_FROM_LEFT = nil
  if self.TOP_SECOND_FROM_RIGHT == nil
    self.TOP_SECOND_FROM_RIGHT = nil
  if self.BOTTOM_RIGHT == nil
    self.BOTTOM_RIGHT = nil
  if self.BOTTOM_SECOND_FROM_RIGHT == nil
    self.BOTTOM_SECOND_FROM_RIGHT = nil
  if self.SECOND_FROM_BOTTOM_RIGHT == nil
    self.SECOND_FROM_BOTTOM_RIGHT = nil
  if self.THIRD_FROM_BOTTOM_RIGHT == nil
    self.THIRD_FROM_BOTTOM_RIGHT = nil
  if self.FOURTH_FROM_BOTTOM_RIGHT == nil
    self.FOURTH_FROM_BOTTOM_RIGHT = nil
  if self.SECOND_FROM_BOTTOM_SECOND_FROM_RIGHT == nil
    self.SECOND_FROM_BOTTOM_SECOND_FROM_RIGHT = nil
  if self.SECOND_FROM_BOTTOM_THIRD_FROM_RIGHT == nil
    self.SECOND_FROM_BOTTOM_THIRD_FROM_RIGHT = nil
  if self.SECOND_FROM_BOTTOM_FOURTH_FROM_RIGHT == nil
    self.SECOND_FROM_BOTTOM_FOURTH_FROM_RIGHT = nil
  if self.BOTTOM_THIRD_FROM_RIGHT == nil
    self.BOTTOM_THIRD_FROM_RIGHT = nil
  if self.BOTTOM_FOURTH_FROM_RIGHT == nil
    self.BOTTOM_FOURTH_FROM_RIGHT = nil
  if self.BOTTOM_SECOND_FROM_LEFT == nil
    self.BOTTOM_SECOND_FROM_LEFT = nil
  if self.SECOND_FROM_BOTTOM_LEFT == nil
    self.SECOND_FROM_BOTTOM_LEFT = nil
  if self.THIRD_FROM_BOTTOM_LEFT == nil
    self.THIRD_FROM_BOTTOM_LEFT = nil
  if self.BOTTOM_LEFT == nil
    self.BOTTOM_LEFT = nil
  if self.SECOND_FROM_BOTTOM_SECOND_FROM_LEFT == nil
    self.SECOND_FROM_BOTTOM_SECOND_FROM_LEFT = nil
  return
BasicTouchButtonCellPositionFactory._jinit = (self) ->
  BasicTouchButtonCellPositionFactory._init_fields(self)
  self.logUtil\putF(self.commonStrings_pBasicTouchButtonCellPositionFactory.START, self, self.commonStrings_pBasicTouchButtonCellPositionFactory.CONSTRUCTOR)
  touchButtonLocationHelper = TouchButtonLocationHelper.new()
  cellPositionFactory = CellPositionFactory.getInstance()
  cellPositionFactory\init(touchButtonLocationHelper\getTotalColumns(), touchButtonLocationHelper\getTotalRows())
  self.TOP_LEFT = cellPositionFactory\getInstanceColRow(0, 0)
  self.TOP_RIGHT = cellPositionFactory\getInstanceColRow((((touchButtonLocationHelper\getTotalColumns() - 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), 0)
  self.BOTTOM_LEFT = cellPositionFactory\getInstanceColRow(0, (((touchButtonLocationHelper\getTotalRows() - 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
  self.BOTTOM_RIGHT = cellPositionFactory\getInstanceColRow((((touchButtonLocationHelper\getTotalColumns() - 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((touchButtonLocationHelper\getTotalRows() - 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
  self.BOTTOM_SECOND_FROM_RIGHT = cellPositionFactory\getInstanceColRow((((touchButtonLocationHelper\getTotalColumns() - 2) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((touchButtonLocationHelper\getTotalRows() - 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
  self.SECOND_FROM_BOTTOM_RIGHT = cellPositionFactory\getInstanceColRow((((touchButtonLocationHelper\getTotalColumns() - 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((touchButtonLocationHelper\getTotalRows() - 2) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
  self.SECOND_FROM_BOTTOM_SECOND_FROM_RIGHT = cellPositionFactory\getInstanceColRow((((touchButtonLocationHelper\getTotalColumns() - 2) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((touchButtonLocationHelper\getTotalRows() - 2) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
  self.BOTTOM_SECOND_FROM_LEFT = cellPositionFactory\getInstanceColRow(1, (((touchButtonLocationHelper\getTotalRows() - 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
  self.SECOND_FROM_BOTTOM_LEFT = cellPositionFactory\getInstanceColRow(0, (((touchButtonLocationHelper\getTotalRows() - 2) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
  self.SECOND_FROM_BOTTOM_SECOND_FROM_LEFT = cellPositionFactory\getInstanceColRow(1, (((touchButtonLocationHelper\getTotalRows() - 2) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
  if touchButtonLocationHelper\getTotalRows() > 2
    self.SECOND_FROM_TOP_LEFT = cellPositionFactory\getInstanceColRow(0, 1)
    self.SECOND_FROM_TOP_RIGHT = cellPositionFactory\getInstanceColRow((((touchButtonLocationHelper\getTotalColumns() - 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), 1)
  else
    self.SECOND_FROM_TOP_LEFT = cellPositionFactory.NONE
    self.SECOND_FROM_TOP_RIGHT = cellPositionFactory.NONE
  if touchButtonLocationHelper\getTotalRows() >= 4
    self.THIRD_FROM_BOTTOM_RIGHT = cellPositionFactory\getInstanceColRow((((touchButtonLocationHelper\getTotalColumns() - 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((touchButtonLocationHelper\getTotalRows() - 3) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
    self.FOURTH_FROM_BOTTOM_RIGHT = cellPositionFactory\getInstanceColRow((((touchButtonLocationHelper\getTotalColumns() - 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((touchButtonLocationHelper\getTotalRows() - 4) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
    self.THIRD_FROM_BOTTOM_LEFT = cellPositionFactory\getInstanceColRow(0, (((touchButtonLocationHelper\getTotalRows() - 3) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
  else
    self.THIRD_FROM_BOTTOM_RIGHT = cellPositionFactory.NONE
    self.FOURTH_FROM_BOTTOM_RIGHT = cellPositionFactory.NONE
    self.THIRD_FROM_BOTTOM_LEFT = cellPositionFactory.NONE
  if touchButtonLocationHelper\getTotalColumns() >= 4
    self.SECOND_FROM_BOTTOM_THIRD_FROM_RIGHT = cellPositionFactory\getInstanceColRow((((touchButtonLocationHelper\getTotalColumns() - 3) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((touchButtonLocationHelper\getTotalRows() - 2) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
    self.SECOND_FROM_BOTTOM_FOURTH_FROM_RIGHT = cellPositionFactory\getInstanceColRow((((touchButtonLocationHelper\getTotalColumns() - 4) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((touchButtonLocationHelper\getTotalRows() - 2) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
    self.BOTTOM_THIRD_FROM_RIGHT = cellPositionFactory\getInstanceColRow((((touchButtonLocationHelper\getTotalColumns() - 3) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((touchButtonLocationHelper\getTotalRows() - 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
    self.BOTTOM_FOURTH_FROM_RIGHT = cellPositionFactory\getInstanceColRow((((touchButtonLocationHelper\getTotalColumns() - 4) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((touchButtonLocationHelper\getTotalRows() - 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
    self.TOP_SECOND_FROM_LEFT = cellPositionFactory\getInstanceColRow(1, 0)
    self.TOP_SECOND_FROM_RIGHT = cellPositionFactory\getInstanceColRow((((touchButtonLocationHelper\getTotalColumns() - 2) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), 0)
  else
    self.SECOND_FROM_BOTTOM_THIRD_FROM_RIGHT = cellPositionFactory.NONE
    self.SECOND_FROM_BOTTOM_FOURTH_FROM_RIGHT = cellPositionFactory.NONE
    self.BOTTOM_THIRD_FROM_RIGHT = cellPositionFactory.NONE
    self.BOTTOM_FOURTH_FROM_RIGHT = cellPositionFactory.NONE
    self.TOP_SECOND_FROM_LEFT = cellPositionFactory.NONE
    self.TOP_SECOND_FROM_RIGHT = cellPositionFactory.NONE
  return self
BasicTouchButtonCellPositionFactory.new = (...) ->
  self = setmetatable({}, BasicTouchButtonCellPositionFactory)
  BasicTouchButtonCellPositionFactory._jinit(self, ...)
  return self
return BasicTouchButtonCellPositionFactory

