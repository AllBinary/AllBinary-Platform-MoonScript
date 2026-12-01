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
-- package org.allbinary.media.graphics.geography.map
GeographicMapDirectionUtil = {}
package.loaded['org.allbinary.media.graphics.geography.map.GeographicMapDirectionUtil'] = GeographicMapDirectionUtil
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
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
Direction = java_lazy('org.allbinary.direction.Direction')
DirectionFactory = java_lazy('org.allbinary.direction.DirectionFactory')
CellPosition = java_lazy('org.allbinary.graphics.CellPosition')
GeographicMapCellPosition = java_lazy('org.allbinary.media.graphics.geography.map.GeographicMapCellPosition')
local java_exception
java_exception = (className, message, cause) ->
  if cause == nil and type(message) == 'table'
    cause = message
    message = tostring(message)
  exception = {className: className, message: message, cause: cause}
  exception.getMessage = =>
    return self.message
  exception.getCause = =>
    return self.cause
  exception.printStackTrace = =>
    print(debug.traceback(tostring(self)))
    return
  jm_fn_3 = (self) ->
    if self.message != nil
      return tostring(self.message)
    return self.className
  return setmetatable(exception, {__tostring: jm_fn_3})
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
GeographicMapDirectionUtil.__index = GeographicMapDirectionUtil
GeographicMapDirectionUtil.className = 'GeographicMapDirectionUtil'
GeographicMapDirectionUtil.javaClassName = 'org.allbinary.media.graphics.geography.map.GeographicMapDirectionUtil'
GeographicMapDirectionUtil._init_fields = =>
  self.MESSAGE = 'Cell Position should have been cached!!!'
  self.ERROR = 'Error: '
  self.EQUAL = ' == '
  return
GeographicMapDirectionUtil.getInstance = ->
  return GeographicMapDirectionUtil.instance_f
GeographicMapDirectionUtil._jinit = (self) ->
  GeographicMapDirectionUtil._init_fields(self)
  return self
GeographicMapDirectionUtil.new = (...) ->
  self = setmetatable({}, GeographicMapDirectionUtil)
  GeographicMapDirectionUtil._jinit(self, ...)
  return self
GeographicMapDirectionUtil.getDirectionFromCellPositionToAdjacentCellPosition = (fromGeographicMapCellPosition, toGeographicMapCellPosition) =>
  fromColumn = fromGeographicMapCellPosition\getColumn()
  fromRow = fromGeographicMapCellPosition\getRow()
  goColumn = toGeographicMapCellPosition\getColumn()
  goRow = toGeographicMapCellPosition\getRow()
  directionFactory = DirectionFactory.getInstance()
  if rawequal(fromColumn - 1, goColumn)
    return directionFactory.LEFT
  elseif rawequal(fromColumn + 1, goColumn)
    return directionFactory.RIGHT
  elseif rawequal(fromRow - 1, goRow)
    return directionFactory.UP
  elseif rawequal(fromRow + 1, goRow)
    return directionFactory.DOWN
  elseif rawequal(fromGeographicMapCellPosition, toGeographicMapCellPosition)
    return directionFactory.NO_DIRECTION
  elseif rawequal(fromRow, goRow) and rawequal(fromColumn, goColumn)
    error(require('java.lang.Exception').new(self.MESSAGE), 0)
  return directionFactory.NOT_BORDERED_WITH
GeographicMapDirectionUtil.getEightDirectionFromCellPositionToAdjacentCellPosition = (fromGeographicMapCellPosition, toGeographicMapCellPosition) =>
  fromColumn = fromGeographicMapCellPosition\getColumn()
  fromRow = fromGeographicMapCellPosition\getRow()
  goColumn = toGeographicMapCellPosition\getColumn()
  goRow = toGeographicMapCellPosition\getRow()
  directionFactory = DirectionFactory.getInstance()
  if rawequal(fromRow, goRow)
    if rawequal(fromColumn - 1, goColumn)
      return directionFactory.LEFT
    elseif rawequal(fromColumn + 1, goColumn)
      return directionFactory.RIGHT
  elseif rawequal(fromRow - 1, goRow)
    if rawequal(fromColumn, goColumn)
      return directionFactory.UP
    if rawequal(fromColumn - 1, goColumn)
      return directionFactory.UP_LEFT
    elseif rawequal(fromColumn + 1, goColumn)
      return directionFactory.UP_RIGHT
  elseif rawequal(fromRow + 1, goRow)
    if rawequal(fromColumn, goColumn)
      return directionFactory.DOWN
    if rawequal(fromColumn - 1, goColumn)
      return directionFactory.DOWN_LEFT
    elseif rawequal(fromColumn + 1, goColumn)
      return directionFactory.DOWN_RIGHT
  elseif rawequal(fromGeographicMapCellPosition, toGeographicMapCellPosition)
    return directionFactory.NO_DIRECTION
  elseif rawequal(fromRow, goRow) and rawequal(fromColumn, goColumn)
    error(require('java.lang.Exception').new(self.MESSAGE), 0)
  return directionFactory.NOT_BORDERED_WITH
GeographicMapDirectionUtil.getDirectionFromCellPositionToCellPosition = (fromGeographicMapCellPosition, toGeographicMapCellPosition) =>
  fromColumn = fromGeographicMapCellPosition\getColumn()
  fromRow = fromGeographicMapCellPosition\getRow()
  goColumn = toGeographicMapCellPosition\getColumn()
  goRow = toGeographicMapCellPosition\getRow()
  directionFactory = DirectionFactory.getInstance()
  if fromColumn > goColumn
    return directionFactory.LEFT
  elseif fromColumn < goColumn
    return directionFactory.RIGHT
  elseif fromRow > goRow
    return directionFactory.UP
  elseif fromRow < goRow
    return directionFactory.DOWN
  stringMaker = StringMaker.new()
  string_ = tostring(stringMaker\append(CellPosition.toStringCellPosition(fromGeographicMapCellPosition))\append(' == ')\append(CellPosition.toStringCellPosition(toGeographicMapCellPosition)))
  stringMaker\delete(0, stringMaker\length())
  error(require('java.lang.Exception').new(tostring(stringMaker\append('Error: ')\append(string_))), 0)
  return
GeographicMapDirectionUtil.getEightDirectionFromCellPositionToCellPosition = (fromGeographicMapCellPosition, toGeographicMapCellPosition) =>
  fromColumn = fromGeographicMapCellPosition\getColumn()
  fromRow = fromGeographicMapCellPosition\getRow()
  goColumn = toGeographicMapCellPosition\getColumn()
  goRow = toGeographicMapCellPosition\getRow()
  directionFactory = DirectionFactory.getInstance()
  if rawequal(fromGeographicMapCellPosition, toGeographicMapCellPosition)
    return directionFactory.NO_DIRECTION
  elseif rawequal(fromRow, goRow)
    if fromColumn > goColumn
      return directionFactory.LEFT
    elseif fromColumn < goColumn
      return directionFactory.RIGHT
  elseif fromRow > goRow
    if fromColumn > goColumn
      return directionFactory.UP_LEFT
    elseif fromColumn < goColumn
      return directionFactory.UP_RIGHT
    elseif rawequal(fromColumn, goColumn)
      return directionFactory.UP
  elseif fromRow < goRow
    if fromColumn > goColumn
      return directionFactory.DOWN_LEFT
    elseif fromColumn < goColumn
      return directionFactory.DOWN_RIGHT
    elseif rawequal(fromColumn, goColumn)
      return directionFactory.DOWN
  stringBuffer = StringMaker.new()
  stringBuffer\append(self.ERROR)
  stringBuffer\append(CellPosition.toStringCellPosition(fromGeographicMapCellPosition))
  stringBuffer\append(self.EQUAL)
  stringBuffer\append(CellPosition.toStringCellPosition(toGeographicMapCellPosition))
  error(require('java.lang.Exception').new(tostring(stringBuffer)), 0)
  return
GeographicMapDirectionUtil.instance_f = GeographicMapDirectionUtil.new()
return GeographicMapDirectionUtil

