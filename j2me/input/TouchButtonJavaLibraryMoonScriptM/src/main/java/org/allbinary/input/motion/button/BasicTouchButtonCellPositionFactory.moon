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
CellPosition = java_lazy('org.allbinary.graphics.CellPosition')
CellPositionFactory = java_lazy('org.allbinary.graphics.CellPositionFactory')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
TouchButtonLocationHelper = java_lazy('org.allbinary.input.motion.button.TouchButtonLocationHelper')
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
BasicTouchButtonCellPositionFactory.__index = BasicTouchButtonCellPositionFactory
BasicTouchButtonCellPositionFactory.className = 'BasicTouchButtonCellPositionFactory'
BasicTouchButtonCellPositionFactory.javaClassName = 'org.allbinary.input.motion.button.BasicTouchButtonCellPositionFactory'
BasicTouchButtonCellPositionFactory._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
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
  self.logUtil\putF(self.commonStrings.START, self, self.commonStrings.CONSTRUCTOR)
  touchButtonLocationHelper = TouchButtonLocationHelper.new()
  cellPositionFactory = CellPositionFactory.getInstance()
  cellPositionFactory\init(touchButtonLocationHelper\getTotalColumns(), touchButtonLocationHelper\getTotalRows())
  self.TOP_LEFT = cellPositionFactory\getInstanceColRow(0, 0)
  self.TOP_RIGHT = cellPositionFactory\getInstanceColRow(touchButtonLocationHelper\getTotalColumns() - 1, 0)
  self.BOTTOM_LEFT = cellPositionFactory\getInstanceColRow(0, touchButtonLocationHelper\getTotalRows() - 1)
  self.BOTTOM_RIGHT = cellPositionFactory\getInstanceColRow(touchButtonLocationHelper\getTotalColumns() - 1, touchButtonLocationHelper\getTotalRows() - 1)
  self.BOTTOM_SECOND_FROM_RIGHT = cellPositionFactory\getInstanceColRow(touchButtonLocationHelper\getTotalColumns() - 2, touchButtonLocationHelper\getTotalRows() - 1)
  self.SECOND_FROM_BOTTOM_RIGHT = cellPositionFactory\getInstanceColRow(touchButtonLocationHelper\getTotalColumns() - 1, touchButtonLocationHelper\getTotalRows() - 2)
  self.SECOND_FROM_BOTTOM_SECOND_FROM_RIGHT = cellPositionFactory\getInstanceColRow(touchButtonLocationHelper\getTotalColumns() - 2, touchButtonLocationHelper\getTotalRows() - 2)
  self.BOTTOM_SECOND_FROM_LEFT = cellPositionFactory\getInstanceColRow(1, touchButtonLocationHelper\getTotalRows() - 1)
  self.SECOND_FROM_BOTTOM_LEFT = cellPositionFactory\getInstanceColRow(0, touchButtonLocationHelper\getTotalRows() - 2)
  self.SECOND_FROM_BOTTOM_SECOND_FROM_LEFT = cellPositionFactory\getInstanceColRow(1, touchButtonLocationHelper\getTotalRows() - 2)
  if touchButtonLocationHelper\getTotalRows() > 2
    self.SECOND_FROM_TOP_LEFT = cellPositionFactory\getInstanceColRow(0, 1)
    self.SECOND_FROM_TOP_RIGHT = cellPositionFactory\getInstanceColRow(touchButtonLocationHelper\getTotalColumns() - 1, 1)
  else
    self.SECOND_FROM_TOP_LEFT = cellPositionFactory.NONE
    self.SECOND_FROM_TOP_RIGHT = cellPositionFactory.NONE
  if touchButtonLocationHelper\getTotalRows() >= 4
    self.THIRD_FROM_BOTTOM_RIGHT = cellPositionFactory\getInstanceColRow(touchButtonLocationHelper\getTotalColumns() - 1, touchButtonLocationHelper\getTotalRows() - 3)
    self.FOURTH_FROM_BOTTOM_RIGHT = cellPositionFactory\getInstanceColRow(touchButtonLocationHelper\getTotalColumns() - 1, touchButtonLocationHelper\getTotalRows() - 4)
    self.THIRD_FROM_BOTTOM_LEFT = cellPositionFactory\getInstanceColRow(0, touchButtonLocationHelper\getTotalRows() - 3)
  else
    self.THIRD_FROM_BOTTOM_RIGHT = cellPositionFactory.NONE
    self.FOURTH_FROM_BOTTOM_RIGHT = cellPositionFactory.NONE
    self.THIRD_FROM_BOTTOM_LEFT = cellPositionFactory.NONE
  if touchButtonLocationHelper\getTotalColumns() >= 4
    self.SECOND_FROM_BOTTOM_THIRD_FROM_RIGHT = cellPositionFactory\getInstanceColRow(touchButtonLocationHelper\getTotalColumns() - 3, touchButtonLocationHelper\getTotalRows() - 2)
    self.SECOND_FROM_BOTTOM_FOURTH_FROM_RIGHT = cellPositionFactory\getInstanceColRow(touchButtonLocationHelper\getTotalColumns() - 4, touchButtonLocationHelper\getTotalRows() - 2)
    self.BOTTOM_THIRD_FROM_RIGHT = cellPositionFactory\getInstanceColRow(touchButtonLocationHelper\getTotalColumns() - 3, touchButtonLocationHelper\getTotalRows() - 1)
    self.BOTTOM_FOURTH_FROM_RIGHT = cellPositionFactory\getInstanceColRow(touchButtonLocationHelper\getTotalColumns() - 4, touchButtonLocationHelper\getTotalRows() - 1)
    self.TOP_SECOND_FROM_LEFT = cellPositionFactory\getInstanceColRow(1, 0)
    self.TOP_SECOND_FROM_RIGHT = cellPositionFactory\getInstanceColRow(touchButtonLocationHelper\getTotalColumns() - 2, 0)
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

