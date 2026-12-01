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
TouchButtonLocationHelper = {}
package.loaded['org.allbinary.input.motion.button.TouchButtonLocationHelper'] = TouchButtonLocationHelper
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
DisplayInfoSingleton = java_lazy('org.allbinary.graphics.displayable.DisplayInfoSingleton')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
CommonButtons = java_lazy('org.allbinary.input.motion.button.CommonButtons')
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
TouchButtonLocationHelper.__index = TouchButtonLocationHelper
TouchButtonLocationHelper.className = 'TouchButtonLocationHelper'
TouchButtonLocationHelper.javaClassName = 'org.allbinary.input.motion.button.TouchButtonLocationHelper'
TouchButtonLocationHelper._init_fields = =>
  if self.totalColumns == nil
    self.totalColumns = 0
  if self.totalRows == nil
    self.totalRows = 0
  if self.columnsRemainder == nil
    self.columnsRemainder = 0
  if self.rowsRemainder == nil
    self.rowsRemainder = 0
  if self.columnsRemainderHalf == nil
    self.columnsRemainderHalf = 0
  if self.rowsRemainderHalf == nil
    self.rowsRemainderHalf = 0
  return
TouchButtonLocationHelper._jinit = (self) ->
  TouchButtonLocationHelper._init_fields(self)
  buttonSize = CommonButtons.getInstance().STANDARD_BUTTON_SIZE
  displayInfo = DisplayInfoSingleton.getInstance()
  self.totalColumns = math.floor((displayInfo\getLastWidth() + 0.0) / (buttonSize + 0.0) + 0.5)
  self.totalRows = math.floor((displayInfo\getLastHeight() + 0.0) / (buttonSize + 0.0) + 0.5)
  self.columnsRemainder = displayInfo\getLastWidth() % buttonSize
  self.columnsRemainderHalf = (((self.columnsRemainder) // (1 << (1))))
  self.rowsRemainder = displayInfo\getLastHeight() % buttonSize
  self.rowsRemainderHalf = (((self.rowsRemainder) // (1 << (1))))
  return self
TouchButtonLocationHelper.new = (...) ->
  self = setmetatable({}, TouchButtonLocationHelper)
  TouchButtonLocationHelper._jinit(self, ...)
  return self
TouchButtonLocationHelper.getTotalColumns = =>
  return self.totalColumns
TouchButtonLocationHelper.getTotalRows = =>
  return self.totalRows
TouchButtonLocationHelper.getColumnsRemainder = =>
  return self.columnsRemainder
TouchButtonLocationHelper.getRowsRemainder = =>
  return self.rowsRemainder
TouchButtonLocationHelper.getColumnsRemainderHalf = =>
  return self.columnsRemainderHalf
TouchButtonLocationHelper.getRowsRemainderHalf = =>
  return self.rowsRemainderHalf
TouchButtonLocationHelper.toString = =>
  stringBuffer = StringMaker.new()
  stringBuffer\append('totalColumns: ')
  stringBuffer\appendint(self.totalColumns)
  stringBuffer\append(' totalRows: ')
  stringBuffer\appendint(self.totalRows)
  stringBuffer\append(' columnsRemainder: ')
  stringBuffer\appendint(self.columnsRemainder)
  stringBuffer\append(' rowsRemainder: ')
  stringBuffer\appendint(self.rowsRemainder)
  stringBuffer\append(' columnsRemainderHalf: ')
  stringBuffer\appendint(self.columnsRemainderHalf)
  stringBuffer\append(' rowsRemainderHalf: ')
  stringBuffer\appendint(self.rowsRemainderHalf)
  return tostring(stringBuffer)
TouchButtonLocationHelper.__tostring = (self) ->
  return self\toString()
return TouchButtonLocationHelper

