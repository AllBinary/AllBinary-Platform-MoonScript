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
  local module
  jm_fn_1 = (_, key) ->
    module = module or require(name)
    return module[key]
  jm_fn_2 = (_, key, value) ->
    module = module or require(name)
    module[key] = value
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
java_fmod = math.fmod
local java_div_zero
java_div_zero = ->
  error(require('java.lang.ArithmeticException').new('/ by zero'), 0)
  return
local java_idiv
java_idiv = (a, b) ->
  if b == 0
    java_div_zero()
  q = a // b
  if q < 0 and q * b != a
    q = q + 1
  if q == 0x80000000
    return -0x80000000
  return q | 0
local java_ldiv
java_ldiv = (a, b) ->
  if b == 0
    java_div_zero()
  q = a // b
  if q < 0 and q * b != a
    q = q + 1
  return q | 0
local java_irem
java_irem = (a, b) ->
  if b == 0
    java_div_zero()
  return java_fmod(a, b)
local java_div
java_div = (a, b) ->
  if math.type(a) == 'integer' and math.type(b) == 'integer'
    if b == 0
      java_div_zero()
    q = a // b
    if q < 0 and q * b != a
      q = q + 1
    return q
  return a / b
local java_rem
java_rem = (a, b) ->
  if b == 0 and math.type(a) == 'integer' and math.type(b) == 'integer'
    java_div_zero()
  return java_fmod(a, b)
local java_lsar
java_lsar = (a, n) ->
  n = n & 63
  if n == 63
    if a < 0
      return -1
    return 0
  return a // (1 << n)
local java_int
java_int = (value) ->
  if math.type(value) == 'integer'
    return (value + 0x80000000 & 0xFFFFFFFF) - 0x80000000
  if type(value) == 'string'
    ok, code = pcall(utf8.codepoint, value)
    if ok and code != nil
      return code
    return string.byte(value) or 0
  if value != value
    return 0
  if value >= 2147483647
    return 2147483647
  if value <= (-2147483648)
    return -2147483648
  if value < 0
    return (-((-value) // 1)) | 0
  return (value // 1) | 0
local java_long
java_long = (value) ->
  if math.type(value) == 'integer'
    return value
  if type(value) == 'string'
    return java_int(value)
  if value != value
    return 0
  if value >= 9.2233720368547758e18
    return math.maxinteger
  if value <= (-9.2233720368547758e18)
    return math.mininteger
  if value < 0
    return (-((-value) // 1)) | 0
  return (value // 1) | 0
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
  MyCanvasEventService.listenerList\add((require('allbinary_java').get_class(listener)), listener)
  return
MyCanvasEventService.removeListener = (listener) ->
  MyCanvasEventService.listenerList\remove((require('allbinary_java').get_class(listener)), listener)
  return
MyCanvasEventService.fire = (evt) ->
  listeners = MyCanvasEventService.listenerList\getListenerList()
  for i = 0, (listeners.n or (#listeners)) - 1, 2
    if rawequal(listeners[i + 1], require('allbinary_java').get_class(listeners[i + 1 + 1]))
      if rawequal(((evt\getCommand() < MyCanvasEventService.DELETE and (-1)) or (evt\getCommand() > MyCanvasEventService.DELETE and 1) or 0), 0)
        (listeners[i + 1 + 1])\delete(evt)
      elseif rawequal(((evt\getCommand() < MyCanvasEventService.DUPLICATE and (-1)) or (evt\getCommand() > MyCanvasEventService.DUPLICATE and 1) or 0), 0)
        (listeners[i + 1 + 1])\duplicate(evt)
      elseif rawequal(((evt\getCommand() < MyCanvasEventService.SELECT and (-1)) or (evt\getCommand() > MyCanvasEventService.SELECT and 1) or 0), 0)
        (listeners[i + 1 + 1])\select(evt)
      elseif rawequal(((evt\getCommand() < MyCanvasEventService.ROTATE and (-1)) or (evt\getCommand() > MyCanvasEventService.ROTATE and 1) or 0), 0)
        (listeners[i + 1 + 1])\rotate(evt)
      elseif rawequal(((evt\getCommand() < MyCanvasEventService.EXPLODE and (-1)) or (evt\getCommand() > MyCanvasEventService.EXPLODE and 1) or 0), 0)
        (listeners[i + 1 + 1])\explode(evt)
      elseif rawequal(((evt\getCommand() < MyCanvasEventService.AUTOEXPLODE and (-1)) or (evt\getCommand() > MyCanvasEventService.AUTOEXPLODE and 1) or 0), 0)
        (listeners[i + 1 + 1])\autoExplode(evt)
      elseif rawequal(((evt\getCommand() < MyCanvasEventService.CENTER and (-1)) or (evt\getCommand() > MyCanvasEventService.CENTER and 1) or 0), 0)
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

