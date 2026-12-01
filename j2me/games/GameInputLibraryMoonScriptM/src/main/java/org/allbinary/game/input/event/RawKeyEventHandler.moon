-- 
-- AllBinary Open License Version 1
-- Copyright (c) 2022 AllBinary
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
-- package org.allbinary.game.input.event
RawKeyEventHandler = {}
package.loaded['org.allbinary.game.input.event.RawKeyEventHandler'] = RawKeyEventHandler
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
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
EventStrings = java_lazy('org.allbinary.logic.util.event.EventStrings')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
RawKeyEventListener = java_lazy('org.allbinary.game.input.event.RawKeyEventListener')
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
RawKeyEventHandler.__index = RawKeyEventHandler
RawKeyEventHandler.className = 'RawKeyEventHandler'
RawKeyEventHandler.javaClassName = 'org.allbinary.game.input.event.RawKeyEventHandler'
RawKeyEventHandler._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  if self.eventListenerInterfaceList == nil
    self.eventListenerInterfaceList = nil
  return
RawKeyEventHandler.getInstance = ->
  return RawKeyEventHandler.instance_f
RawKeyEventHandler._jinit = (self) ->
  RawKeyEventHandler._init_fields(self)
  self.eventListenerInterfaceList = BasicArrayListD.new()
  return self
RawKeyEventHandler.new = (...) ->
  self = setmetatable({}, RawKeyEventHandler)
  RawKeyEventHandler._jinit(self, ...)
  return self
RawKeyEventHandler.removeAllListeners = =>
  self.eventListenerInterfaceList = BasicArrayListD.new()
  return
RawKeyEventHandler.addListeners = (vector) =>
  eventListenerInterface = nil
  size = vector\size()
  for index = 0, size - 1
    eventListenerInterface = vector\get(index)
    self\addListener(eventListenerInterface)
  return
RawKeyEventHandler.addListenerSingleThreaded = (eventListenerInterface) =>
  if not (self.eventListenerInterfaceList\contains(eventListenerInterface))
    self.eventListenerInterfaceList\add(eventListenerInterface)
  return
RawKeyEventHandler.addListener = (eventListenerInterface) =>
  if not (self.eventListenerInterfaceList\contains(eventListenerInterface))
    self.eventListenerInterfaceList\add(eventListenerInterface)
  return
RawKeyEventHandler.removeListenerSingleThreaded = (eventListenerInterface) =>
  self.eventListenerInterfaceList\remove(eventListenerInterface)
  return
RawKeyEventHandler.removeListener = (eventListenerInterface) =>
  self.eventListenerInterfaceList\remove(eventListenerInterface)
  return
RawKeyEventHandler.fireEvent = (keyCode, deviceId, repeated) =>
  eventListenerInterface = nil
  index = 0
  while index < self.eventListenerInterfaceList\size()
    jm_fn_3 = ->
      eventListenerInterface = self.eventListenerInterfaceList\get(index)
      self\process(keyCode, deviceId, repeated, eventListenerInterface)
      return
    try_ok, try_error, try_value = pcall(jm_fn_3)
    if not try_ok
      e = try_error
      if type(e) != 'table'
        e = require('java.lang.RuntimeException').new(tostring(e))
      commonStrings = CommonStrings.getInstance()
      self.logUtil\put(commonStrings.EXCEPTION, self, EventStrings.getInstance().FIRE_EVENT, e)
    index = index + 1
  return
RawKeyEventHandler.process = (keyCode, deviceId, repeated, eventListenerInterface) =>
  eventListenerInterface\onEventRaw(keyCode, deviceId, repeated)
  return
RawKeyEventHandler.getEventListenerInterfaceListP = =>
  return self.eventListenerInterfaceList
RawKeyEventHandler.toString = =>
  stringBuffer = StringMaker.new()
  stringBuffer\append(RawKeyEventHandler.TOTAL_LISTENERS)
  stringBuffer\appendint(self.eventListenerInterfaceList\size())
  eventListenerInterface = nil
  index = 0
  while index < self.eventListenerInterfaceList\size()
    jm_fn_4 = ->
      eventListenerInterface = self.eventListenerInterfaceList\get(index)
      stringBuffer\append(RawKeyEventHandler.LISTENER_LABEL)
      stringBuffer\append(tostring(eventListenerInterface))
      return
    try_ok, try_error, try_value = pcall(jm_fn_4)
    if not try_ok
      e = try_error
      if type(e) != 'table'
        e = require('java.lang.RuntimeException').new(tostring(e))
      commonStrings = CommonStrings.getInstance()
      self.logUtil\put(commonStrings.EXCEPTION, self, commonStrings.TOSTRING, e)
    index = index + 1
  return tostring(stringBuffer)
RawKeyEventHandler.__tostring = (self) ->
  return self\toString()
RawKeyEventHandler.instance_f = RawKeyEventHandler.new()
RawKeyEventHandler.TOTAL_LISTENERS = 'Total Listeners: '
RawKeyEventHandler.LISTENER_LABEL = ' Listener: '
return RawKeyEventHandler

