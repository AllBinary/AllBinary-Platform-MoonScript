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
-- package org.allbinary.graphics.j2me.workarea.canvas.event
MyCanvasEventService = {}
package.loaded['org.allbinary.graphics.j2me.workarea.canvas.event.MyCanvasEventService'] = MyCanvasEventService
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
MyCanvasEvent = java_lazy('org.allbinary.graphics.j2me.workarea.canvas.event.MyCanvasEvent')
MyCanvasEventListener = java_lazy('org.allbinary.graphics.j2me.workarea.canvas.event.MyCanvasEventListener')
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
MyCanvasEventService.__index = MyCanvasEventService
MyCanvasEventService.className = 'MyCanvasEventService'
MyCanvasEventService.javaClassName = 'org.allbinary.graphics.j2me.workarea.canvas.event.MyCanvasEventService'
MyCanvasEventService._jinit = (self) ->
  return self
MyCanvasEventService.new = (...) ->
  self = setmetatable({}, MyCanvasEventService)
  MyCanvasEventService._jinit(self, ...)
  return self
MyCanvasEventService.addListener = (listener) ->
  MyCanvasEventService.listenerList\add((getmetatable(listener)), listener)
  return
MyCanvasEventService.removeListener = (listener) ->
  MyCanvasEventService.listenerList\remove((getmetatable(listener)), listener)
  return
MyCanvasEventService.fire = (evt) ->
  listeners = MyCanvasEventService.listenerList\getListenerList()
  for i = 0, (listeners.n or (#listeners)) - 1, 2
    if rawequal(listeners[i + 1], getmetatable(listeners[i + 1 + 1]))
      if rawequal(evt\getCommand()\compareTo(MyCanvasEventService.DELETE), 0)
        (listeners[i + 1 + 1])\delete(evt)
      elseif rawequal(evt\getCommand()\compareTo(MyCanvasEventService.DUPLICATE), 0)
        (listeners[i + 1 + 1])\duplicate(evt)
      elseif rawequal(evt\getCommand()\compareTo(MyCanvasEventService.SELECT), 0)
        (listeners[i + 1 + 1])\select(evt)
      elseif rawequal(evt\getCommand()\compareTo(MyCanvasEventService.ROTATE), 0)
        (listeners[i + 1 + 1])\rotate(evt)
      elseif rawequal(evt\getCommand()\compareTo(MyCanvasEventService.EXPLODE), 0)
        (listeners[i + 1 + 1])\explode(evt)
      elseif rawequal(evt\getCommand()\compareTo(MyCanvasEventService.AUTOEXPLODE), 0)
        (listeners[i + 1 + 1])\autoExplode(evt)
      elseif rawequal(evt\getCommand()\compareTo(MyCanvasEventService.CENTER), 0)
        (listeners[i + 1 + 1])\center(evt)
  return
MyCanvasEventService.listenerList = EventListenerList.new()
MyCanvasEventService.DELETE = 'delete'
MyCanvasEventService.DUPLICATE = 'duplicate'
MyCanvasEventService.SELECT = 'select'
MyCanvasEventService.ROTATE = 'rotate'
MyCanvasEventService.EXPLODE = 'explode'
MyCanvasEventService.AUTOEXPLODE = 'autoExplode'
MyCanvasEventService.CENTER = 'center'
return MyCanvasEventService

