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
BasicGeographicMapUtil = {}
package.loaded['org.allbinary.media.graphics.geography.map.BasicGeographicMapUtil'] = BasicGeographicMapUtil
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
Layer = java_lazy('org.allbinary.layer.Layer')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
BasicGeographicMap = java_lazy('org.allbinary.media.graphics.geography.map.BasicGeographicMap')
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
local java_new_array
java_new_array = (default, size, ...) ->
  array = {n: size}
  for index = 1, size
    if select('#', ...) > 0
      array[index] = java_new_array(default, ...)
    else
      array[index] = default
  return array
local java_typed_array
java_typed_array = (code, array) ->
  array.jt = code
  return array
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
BasicGeographicMapUtil.__index = BasicGeographicMapUtil
BasicGeographicMapUtil.className = 'BasicGeographicMapUtil'
BasicGeographicMapUtil.javaClassName = 'org.allbinary.media.graphics.geography.map.BasicGeographicMapUtil'
BasicGeographicMapUtil._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  return
BasicGeographicMapUtil._jinit = (self) ->
  BasicGeographicMapUtil._init_fields(self)
  return self
BasicGeographicMapUtil.new = ->
  return BasicGeographicMapUtil._jinit(setmetatable({}, BasicGeographicMapUtil))
BasicGeographicMapUtil.getInstance = ->
  return BasicGeographicMapUtil.instance_f
BasicGeographicMapUtil.getBorderingRow = (direction, oldGeographicMapCellPosition) =>
  LOCATION_CHANGE = 1
  do
    switch_value = direction
    if switch_value == 0
      return oldGeographicMapCellPosition\getRow()
    elseif switch_value == 1
      return oldGeographicMapCellPosition\getRow()
    elseif switch_value == 2
      return oldGeographicMapCellPosition\getRow() + LOCATION_CHANGE
    elseif switch_value == 3
      return oldGeographicMapCellPosition\getRow() - LOCATION_CHANGE
    else
      error(require('java.lang.Exception').new('Only Four Directions'), 0)
  return
BasicGeographicMapUtil.getBorderingColumn = (direction, oldGeographicMapCellPosition) =>
  LOCATION_CHANGE = 1
  do
    switch_value = direction
    if switch_value == 0
      return oldGeographicMapCellPosition\getColumn() - LOCATION_CHANGE
    elseif switch_value == 1
      return oldGeographicMapCellPosition\getColumn() + LOCATION_CHANGE
    elseif switch_value == 2
      return oldGeographicMapCellPosition\getColumn()
    elseif switch_value == 3
      return oldGeographicMapCellPosition\getColumn()
    else
      error(require('java.lang.Exception').new('Only Four Directions'), 0)
  return
BasicGeographicMapUtil.isSameCellPosition = (fromGeographicMapCellPosition, toGeographicMapCellPosition) =>
  fromColumn = fromGeographicMapCellPosition\getColumn()
  fromRow = fromGeographicMapCellPosition\getRow()
  goColumn = toGeographicMapCellPosition\getColumn()
  goRow = toGeographicMapCellPosition\getRow()
  if rawequal(fromColumn, goColumn) and rawequal(fromRow, goRow)
    return true
  else
    return false
  return
BasicGeographicMapUtil.createAllBinaryTiledLayerArray = (geographicMapInterfaceArray) =>
  tiledLayerArray = java_new_array(nil, (geographicMapInterfaceArray.n or (#geographicMapInterfaceArray)))
  return self\getAllBinaryTiledLayerArray(geographicMapInterfaceArray, tiledLayerArray, 0)
BasicGeographicMapUtil.getAllBinaryTiledLayerArray = (geographicMapInterfaceArray, tiledLayerArray, startIndex) =>
  geographicMapInterface = nil
  size = (geographicMapInterfaceArray.n or (#geographicMapInterfaceArray))
  count = 0
  do
    index = size + startIndex
    jm_fn_4 = ->
      index = index - 1
      return index
    while (jm_fn_4)() >= startIndex
      geographicMapInterface = geographicMapInterfaceArray[index + 1]
      jm_fn_5 = ->
        value = count
        count = value + 1
        return value
      tiledLayerArray[(jm_fn_5)() + 1] = geographicMapInterface\getAllBinaryTiledLayer()
  return tiledLayerArray
BasicGeographicMapUtil.move = (geographicMapInterfaceArray, dx, dy) =>
  geographicMapInterface = nil
  size = (geographicMapInterfaceArray.n or (#geographicMapInterfaceArray))
  do
    index = size
    jm_fn_6 = ->
      index = index - 1
      return index
    while (jm_fn_6)() >= 0
      geographicMapInterface = geographicMapInterfaceArray[index + 1]
      geographicMapInterface\getAllBinaryTiledLayer()\moveDXY(dx, dy)
  return
BasicGeographicMapUtil.setPosition = (geographicMapInterfaceArray, x, y) =>
  geographicMapInterface = nil
  size = (geographicMapInterfaceArray.n or (#geographicMapInterfaceArray))
  do
    index = size
    jm_fn_7 = ->
      index = index - 1
      return index
    while (jm_fn_7)() >= 0
      geographicMapInterface = geographicMapInterfaceArray[index + 1]
      geographicMapInterface\getAllBinaryTiledLayer()\setPosition(x, y, geographicMapInterface\getAllBinaryTiledLayer()\getZP())
  return
BasicGeographicMapUtil.instance_f = BasicGeographicMapUtil.new()
return BasicGeographicMapUtil

