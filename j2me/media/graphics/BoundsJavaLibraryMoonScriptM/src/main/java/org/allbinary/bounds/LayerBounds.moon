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
-- package org.allbinary.bounds
LayerBounds = {}
package.loaded['org.allbinary.bounds.LayerBounds'] = LayerBounds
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
BoundsChangeEvent = java_lazy('org.allbinary.bounds.event.BoundsChangeEvent')
BoundsChangeEventListener = java_lazy('org.allbinary.bounds.event.BoundsChangeEventListener')
Rectangle = java_lazy('org.allbinary.graphics.Rectangle')
ForcedLogUtil = java_lazy('org.allbinary.logic.communication.log.ForcedLogUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
AllBinaryEventObject = java_lazy('org.allbinary.logic.util.event.AllBinaryEventObject')
EventStrings = java_lazy('org.allbinary.logic.util.event.EventStrings')
BoundsVisitorInterface = java_lazy('org.allbinary.bounds.BoundsVisitorInterface')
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
LayerBounds.__index = LayerBounds
LayerBounds.className = 'LayerBounds'
LayerBounds.javaClassName = 'org.allbinary.bounds.LayerBounds'
LayerBounds.java_implements = ' BoundsChangeEventListener '
LayerBounds.java_interfaces = ->
  return {BoundsChangeEventListener}
LayerBounds._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  if self.rectangle == nil
    self.rectangle = nil
  return
LayerBounds._jinit = (self, rectangle) ->
  LayerBounds._init_fields(self)
  self.rectangle = rectangle
  return self
LayerBounds.new = (...) ->
  self = setmetatable({}, LayerBounds)
  LayerBounds._jinit(self, ...)
  return self
LayerBounds.getRectangleP = =>
  return self.rectangle
LayerBounds.visit = (boundsVisitorInterface) =>
  return
LayerBounds.onEvent = (eventObject) =>
  ForcedLogUtil.log(EventStrings.getInstance().PERFORMANCE_MESSAGE, self)
  return
LayerBounds.onBoundsChangeEvent = (boundsChangeEvent) =>
  self.rectangle = boundsChangeEvent\getRectangle()
  return
return LayerBounds

