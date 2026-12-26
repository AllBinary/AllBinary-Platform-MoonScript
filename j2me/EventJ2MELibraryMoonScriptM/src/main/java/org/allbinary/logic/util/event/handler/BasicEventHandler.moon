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
BasicEventHandler.__index = BasicEventHandler
BasicEventHandler.className = 'BasicEventHandler'
BasicEventHandler.javaClassName = 'org.allbinary.logic.util.event.handler.BasicEventHandler'
BasicEventHandler.java_implements = ' BasicEventHandlerInterface '
BasicEventHandler.java_interfaces = ->
  return {BasicEventHandlerInterface}
BasicEventHandler._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  self.eventStrings_pBasicEventHandler = EventStrings.getInstance()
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
      try_error = require('allbinary_java').throwable(try_error)
      if require('allbinary_java').catches(try_error, 'Exception')
        try_ok = true
        e = try_error
        self.logUtil\put(self.commonStrings.EXCEPTION, self, self.eventStrings_pBasicEventHandler.FIRE_EVENT, e)
    if not try_ok
      error(try_error, 0)
    index = (((index + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  return
BasicEventHandler.process = (eventObject, eventListenerInterface) =>
  eventListenerInterface\onEvent(eventObject)
  return
BasicEventHandler.getEventListenerInterfaceListP = =>
  return self.eventListenerInterfaceList
BasicEventHandler.toString = =>
  stringBuffer = StringMaker.new()
  stringBuffer\append(self.eventStrings_pBasicEventHandler.TOTAL_LISTENERS)
  stringBuffer\appendint(self.eventListenerInterfaceList\size())
  eventListenerInterface = nil
  index = 0
  while index < self.eventListenerInterfaceList\size()
    jm_fn_4 = ->
      eventListenerInterface = self.eventListenerInterfaceList\get(index)
      stringBuffer\append(self.eventStrings_pBasicEventHandler.LISTENER_LABEL)
      stringBuffer\append(require('allbinary_java').to_string(eventListenerInterface))
      return
    try_ok, try_error, try_value = pcall(jm_fn_4)
    if not try_ok
      try_error = require('allbinary_java').throwable(try_error)
      if require('allbinary_java').catches(try_error, 'Exception')
        try_ok = true
        e = try_error
        self.logUtil\put(self.commonStrings.EXCEPTION, self, self.commonStrings.TOSTRING, e)
    if not try_ok
      error(try_error, 0)
    index = (((index + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  return require('allbinary_java').to_string(stringBuffer)
BasicEventHandler.__tostring = (self) ->
  return self\toString()
return BasicEventHandler

