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
-- package org.allbinary.logic.util.event.handler
BasicEventHandler = {}
package.loaded['org.allbinary.logic.util.event.handler.BasicEventHandler'] = BasicEventHandler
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
JsType = java_lazy('jsinterop.annotations.JsType')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
AllBinaryEventObject = java_lazy('org.allbinary.logic.util.event.AllBinaryEventObject')
EventListenerInterface = java_lazy('org.allbinary.logic.util.event.EventListenerInterface')
EventStrings = java_lazy('org.allbinary.logic.util.event.EventStrings')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
JsMethod = java_lazy('jsinterop.annotations.JsMethod')
JsConstructor = java_lazy('jsinterop.annotations.JsConstructor')
JsProperty = java_lazy('jsinterop.annotations.JsProperty')
BasicEventHandlerInterface = require('org.allbinary.logic.util.event.handler.BasicEventHandlerInterface')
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
BasicEventHandler.__index = BasicEventHandler
BasicEventHandler.className = 'BasicEventHandler'
BasicEventHandler.javaClassName = 'org.allbinary.logic.util.event.handler.BasicEventHandler'
BasicEventHandler.java_implements = ' BasicEventHandlerInterface '
BasicEventHandler.java_interfaces = ->
  return {BasicEventHandlerInterface}
BasicEventHandler._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  self.eventStrings = EventStrings.getInstance()
  if self.eventListenerInterfaceList == nil
    self.eventListenerInterfaceList = nil
  return
BasicEventHandler._jinit = (self) ->
  BasicEventHandler._init_fields(self)
  self.eventListenerInterfaceList = BasicArrayListD.new()
  return self
BasicEventHandler.new = (...) ->
  self = setmetatable({}, BasicEventHandler)
  BasicEventHandler._jinit(self, ...)
  return self
BasicEventHandler.removeAllListeners = =>
  self.eventListenerInterfaceList = BasicArrayListD.new()
  return
BasicEventHandler.addListeners = (vector) =>
  eventListenerInterface = nil
  size = vector\size()
  for index = 0, size - 1
    eventListenerInterface = vector\get(index)
    self\addListenerInterface(eventListenerInterface)
  return
BasicEventHandler.removeListeners = (vector) =>
  eventListenerInterface = nil
  size = vector\size()
  for index = 0, size - 1
    eventListenerInterface = vector\get(index)
    self\removeListener(eventListenerInterface)
  return
BasicEventHandler.addListenerSingleThreaded = (eventListenerInterface) =>
  if not (self.eventListenerInterfaceList\contains(eventListenerInterface))
    self.eventListenerInterfaceList\add(eventListenerInterface)
  return
BasicEventHandler.addListenerInterface = (eventListenerInterface) =>
  if not (self.eventListenerInterfaceList\contains(eventListenerInterface))
    self.eventListenerInterfaceList\add(eventListenerInterface)
  return
BasicEventHandler.removeListenerSingleThreaded = (eventListenerInterface) =>
  self.eventListenerInterfaceList\remove(eventListenerInterface)
  return
BasicEventHandler.removeListener = (eventListenerInterface) =>
  self.eventListenerInterfaceList\remove(eventListenerInterface)
  return
BasicEventHandler.fireEvent = (eventObject) =>
  eventListenerInterface = nil
  index = 0
  while index < self.eventListenerInterfaceList\size()
    jm_fn_3 = ->
      eventListenerInterface = self.eventListenerInterfaceList\get(index)
      self\process(eventObject, eventListenerInterface)
      return
    try_ok, try_error, try_value = pcall(jm_fn_3)
    if not try_ok
      e = try_error
      if type(e) != 'table'
        e = require('java.lang.RuntimeException').new(tostring(e))
      self.logUtil\put(self.commonStrings.EXCEPTION, self, self.eventStrings.FIRE_EVENT, e)
    index = index + 1
  return
BasicEventHandler.process = (eventObject, eventListenerInterface) =>
  eventListenerInterface\onEvent(eventObject)
  return
BasicEventHandler.getEventListenerInterfaceListP = =>
  return self.eventListenerInterfaceList
BasicEventHandler.toString = =>
  stringBuffer = StringMaker.new()
  stringBuffer\append(self.eventStrings.TOTAL_LISTENERS)
  stringBuffer\appendint(self.eventListenerInterfaceList\size())
  eventListenerInterface = nil
  index = 0
  while index < self.eventListenerInterfaceList\size()
    jm_fn_4 = ->
      eventListenerInterface = self.eventListenerInterfaceList\get(index)
      stringBuffer\append(self.eventStrings.LISTENER_LABEL)
      stringBuffer\append(tostring(eventListenerInterface))
      return
    try_ok, try_error, try_value = pcall(jm_fn_4)
    if not try_ok
      e = try_error
      if type(e) != 'table'
        e = require('java.lang.RuntimeException').new(tostring(e))
      self.logUtil\put(self.commonStrings.EXCEPTION, self, self.commonStrings.TOSTRING, e)
    index = index + 1
  return tostring(stringBuffer)
BasicEventHandler.__tostring = (self) ->
  return self\toString()
return BasicEventHandler

