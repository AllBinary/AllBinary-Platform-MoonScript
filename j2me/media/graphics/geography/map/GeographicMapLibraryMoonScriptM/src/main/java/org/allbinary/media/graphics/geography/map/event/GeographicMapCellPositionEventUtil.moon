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
-- package org.allbinary.media.graphics.geography.map.event
GeographicMapCellPositionEventUtil = {}
package.loaded['org.allbinary.media.graphics.geography.map.event.GeographicMapCellPositionEventUtil'] = GeographicMapCellPositionEventUtil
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
CellPositionFactory = java_lazy('org.allbinary.graphics.CellPositionFactory')
GeographicMapCellPositionTracking = java_lazy('org.allbinary.media.graphics.geography.map.GeographicMapCellPositionTracking')
GeographicMapCellPositionEvent = java_lazy('org.allbinary.media.graphics.geography.map.event.GeographicMapCellPositionEvent')
GeographicMapCellPositionEventHandler = java_lazy('org.allbinary.media.graphics.geography.map.event.GeographicMapCellPositionEventHandler')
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
GeographicMapCellPositionEventUtil.__index = GeographicMapCellPositionEventUtil
GeographicMapCellPositionEventUtil.className = 'GeographicMapCellPositionEventUtil'
GeographicMapCellPositionEventUtil.javaClassName = 'org.allbinary.media.graphics.geography.map.event.GeographicMapCellPositionEventUtil'
GeographicMapCellPositionEventUtil._init_fields = =>
  if self.geographicMapCellPositionEvent == nil
    self.geographicMapCellPositionEvent = nil
  self.geographicMapCellPositionEventHandler = GeographicMapCellPositionEventHandler.getInstance()
  return
GeographicMapCellPositionEventUtil._jinit = (self, anyType) ->
  GeographicMapCellPositionEventUtil._init_fields(self)
  self.geographicMapCellPositionEvent = GeographicMapCellPositionEvent.new(anyType, CellPositionFactory.getInstance().NONE)
  return self
GeographicMapCellPositionEventUtil.new = (...) ->
  self = setmetatable({}, GeographicMapCellPositionEventUtil)
  GeographicMapCellPositionEventUtil._jinit(self, ...)
  return self
GeographicMapCellPositionEventUtil.update = (geographicMapCellPositionTracking) =>
  self.geographicMapCellPositionEvent\setGeographicMapCellPosition(geographicMapCellPositionTracking\getCurrentGeographicMapCellPosition())
  self.geographicMapCellPositionEventHandler\fireEvent(self.geographicMapCellPositionEvent)
  return
GeographicMapCellPositionEventUtil.remove = (geographicMapCellPositionTracking) =>
  self.geographicMapCellPositionEvent\setGeographicMapCellPosition(geographicMapCellPositionTracking\getCurrentGeographicMapCellPosition())
  self.geographicMapCellPositionEventHandler\fireRemoveEvent(self.geographicMapCellPositionEvent)
  return
return GeographicMapCellPositionEventUtil

