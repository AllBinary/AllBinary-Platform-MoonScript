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
-- package org.allbinary.graphics.j2me.workarea.tools.event
MyGraphicItemEventService = {}
package.loaded['org.allbinary.graphics.j2me.workarea.tools.event.MyGraphicItemEventService'] = MyGraphicItemEventService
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
EventListener = java_lazy('java.util.EventListener')
EventListenerList = java_lazy('javax.swing.event.EventListenerList')
MyGraphicItemEvent = java_lazy('org.allbinary.graphics.j2me.workarea.tools.event.MyGraphicItemEvent')
MyGraphicItemEventListener = java_lazy('org.allbinary.graphics.j2me.workarea.tools.event.MyGraphicItemEventListener')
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
MyGraphicItemEventService.__index = MyGraphicItemEventService
MyGraphicItemEventService.className = 'MyGraphicItemEventService'
MyGraphicItemEventService.javaClassName = 'org.allbinary.graphics.j2me.workarea.tools.event.MyGraphicItemEventService'
MyGraphicItemEventService._jinit = (self) ->
  return self
MyGraphicItemEventService.new = (...) ->
  self = setmetatable({}, MyGraphicItemEventService)
  MyGraphicItemEventService._jinit(self, ...)
  return self
MyGraphicItemEventService.addListener = (listener) ->
  MyGraphicItemEventService.listenerList\add((getmetatable(listener)), listener)
  return
MyGraphicItemEventService.removeListener = (listener) ->
  MyGraphicItemEventService.listenerList\remove((getmetatable(listener)), listener)
  return
MyGraphicItemEventService.fire = (evt) ->
  listeners = MyGraphicItemEventService.listenerList\getListenerList()
  for i = 0, (listeners.n or (#listeners)) - 1, 2
    if rawequal(listeners[i + 1], getmetatable(listeners[i + 1 + 1]))
      if rawequal(evt\getCommand()\compareTo(MyGraphicItemEventService.SELECT), 0)
        (listeners[i + 1 + 1])\highlight(evt)
      elseif rawequal(evt\getCommand()\compareTo(MyGraphicItemEventService.DESELECT), 0)
        (listeners[i + 1 + 1])\deselect(evt)
      elseif rawequal(evt\getCommand()\compareTo(MyGraphicItemEventService.DELETE), 0)
        (listeners[i + 1 + 1])\delete(evt)
      elseif rawequal(evt\getCommand()\compareTo(MyGraphicItemEventService.DUPLICATE), 0)
        (listeners[i + 1 + 1])\duplicate(evt)
      elseif rawequal(evt\getCommand()\compareTo(MyGraphicItemEventService.ROTATE), 0)
        (listeners[i + 1 + 1])\rotate(evt)
  return
MyGraphicItemEventService.listenerList = EventListenerList.new()
MyGraphicItemEventService.DELETE = 'delete'
MyGraphicItemEventService.DESELECT = 'deselect'
MyGraphicItemEventService.SELECT = 'select'
MyGraphicItemEventService.DUPLICATE = 'duplicate'
MyGraphicItemEventService.ROTATE = 'rotate'
return MyGraphicItemEventService

