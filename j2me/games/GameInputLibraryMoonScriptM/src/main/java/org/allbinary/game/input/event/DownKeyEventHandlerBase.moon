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
-- package org.allbinary.game.input.event
DownKeyEventHandlerBase = {}
package.loaded['org.allbinary.game.input.event.DownKeyEventHandlerBase'] = DownKeyEventHandlerBase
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
PlayerGameInput = java_lazy('org.allbinary.game.input.PlayerGameInput')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
EventListenerInterface = java_lazy('org.allbinary.logic.util.event.EventListenerInterface')
EventStrings = java_lazy('org.allbinary.logic.util.event.EventStrings')
BasicEventHandler = require('org.allbinary.logic.util.event.handler.BasicEventHandler')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
DownKeyEventListenerInterface = java_lazy('org.allbinary.game.input.event.DownKeyEventListenerInterface')
GameKeyEvent = java_lazy('org.allbinary.game.input.event.GameKeyEvent')
local java_is_interface
java_is_interface = (interface, name, depth) ->
  interface = java_real(interface)
  if type(interface) != 'table' or depth > 32
    return false
  if rawget(interface, 'className') == name
    return true
  interfaces = rawget(interface, 'java_interfaces')
  if interfaces != nil
    for _, each in pairs(interfaces())
      if java_is_interface(each, name, depth + 1)
        return true
  parent = getmetatable(interface)
  return parent != nil and parent.__index != interface and java_is_interface(parent.__index, name, depth + 1)
local java_class_matches
java_class_matches = (class_jm, name) ->
  while type(class_jm) == 'table'
    class_jm = java_real(class_jm)
    if rawget(class_jm, 'className') == name
      return true
    implements = rawget(class_jm, 'java_implements')
    if implements != nil and string.find(implements, ' ' .. name .. ' ', 1, true)
      return true
    interfaces = rawget(class_jm, 'java_interfaces')
    if interfaces != nil
      for _, each in pairs(interfaces())
        if java_is_interface(each, name, 0)
          return true
    parent = getmetatable(class_jm)
    if parent != nil
      class_jm = parent.__index
    else
      index = rawget(class_jm, '__index')
      if index != class_jm
        class_jm = index
      else
        class_jm = nil
  return false
java_type_matches = setmetatable({}, {__mode: 'k'})
local java_is
java_is = (object, name) ->
  if type(object) != 'table'
    return false
  class_jm = getmetatable(object)
  if type(class_jm) != 'table'
    return false
  matches = java_type_matches[class_jm]
  if matches and matches[name]
    return true
  if not java_class_matches(class_jm, name)
    return false
  if not matches
    matches = {}
    java_type_matches[class_jm] = matches
  matches[name] = true
  return true
local java_super_init
java_super_init = (base, self, ...) ->
  init = rawget(base, '_jinit')
  if init != nil
    return init(self, ...)
  if base.new != nil
    object = base.new(...)
    if type(object) == 'table'
      for key, value in pairs(object)
        if rawget(self, key) == nil
          self[key] = value
  return
local java_overload
java_overload = (class_jm, name, count, test) ->
  parent = getmetatable(class_jm)
  base = parent and parent.__index
  if type(base) != 'table' or base == class_jm
    return
  override = rawget(class_jm, name)
  mangled = name .. '_j' .. count
  typed = (self, ...) ->
    if test == nil or test(...)
      return override(self, ...)
    inherited = base[mangled]
    if inherited == nil
      plain = base[name]
      if plain != nil and plain != base[name .. '__jdispatcher']
        inherited = plain
    if inherited == nil or inherited == override
      return override(self, ...)
    return inherited(self, ...)
  class_jm[mangled] = typed
  dispatcher = (self, ...) ->
    if select('#', ...) == count
      return typed(self, ...)
    inherited = base[name]
    if inherited == nil
      return override(self, ...)
    return inherited(self, ...)
  class_jm[name] = dispatcher
  class_jm[name .. '__jdispatcher'] = dispatcher
  return
local java_super
java_super = (class_jm, name, count) ->
  mangled = name .. '_j' .. count
  current = class_jm
  while type(current) == 'table'
    method = rawget(current, mangled)
    if method != nil
      return method
    method = rawget(current, name)
    if method != nil and method != rawget(current, name .. '__jdispatcher')
      return method
    parent = getmetatable(current)
    index = parent and parent.__index
    if index == current
      index = nil
    current = index
  return class_jm[name]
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
DownKeyEventHandlerBase.__index = DownKeyEventHandlerBase
DownKeyEventHandlerBase.className = 'DownKeyEventHandlerBase'
DownKeyEventHandlerBase.javaClassName = 'org.allbinary.game.input.event.DownKeyEventHandlerBase'
setmetatable(DownKeyEventHandlerBase, {__index: BasicEventHandler})
DownKeyEventHandlerBase._init_fields = =>
  self.list = BasicArrayListD.new()
  return
DownKeyEventHandlerBase._jinit = (self) ->
  java_super_init(BasicEventHandler, self)
  DownKeyEventHandlerBase._init_fields(self)
  return self
DownKeyEventHandlerBase.new = (...) ->
  self = setmetatable({}, DownKeyEventHandlerBase)
  DownKeyEventHandlerBase._jinit(self, ...)
  return self
DownKeyEventHandlerBase.addListener = (playerGameInput) =>
  if not (self.list\contains(playerGameInput))
    self.list\add(playerGameInput)
  return
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'PlayerGameInput'))
  java_overload(DownKeyEventHandlerBase, 'addListener', 1, jm_fn_3)
DownKeyEventHandlerBase.removeAllListeners = =>
  self.list\clear()
  java_super(BasicEventHandler, 'removeAllListeners', 0)(self)
  return
java_overload(DownKeyEventHandlerBase, 'removeAllListeners', 0)
DownKeyEventHandlerBase.removeListenerSingleThreaded = (eventListenerInterface) =>
  self.list\remove(eventListenerInterface)
  java_super(BasicEventHandler, 'removeListenerSingleThreaded', 1)(self, eventListenerInterface)
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'EventListenerInterface'))
  java_overload(DownKeyEventHandlerBase, 'removeListenerSingleThreaded', 1, jm_fn_4)
DownKeyEventHandlerBase.removeListener = (eventListenerInterface) =>
  self.list\remove(eventListenerInterface)
  java_super(BasicEventHandler, 'removeListener', 1)(self, eventListenerInterface)
  return
do
  jm_fn_5 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'EventListenerInterface'))
  java_overload(DownKeyEventHandlerBase, 'removeListener', 1, jm_fn_5)
DownKeyEventHandlerBase.fireEventI = (eventObject) =>
  do
    index = self.list\size()
    jm_fn_6 = ->
      index = index - 1
      return index
    while (jm_fn_6)() >= 0
      jm_fn_7 = ->
        playerGameInput = self.list.objectArray[index + 1]
        playerGameInput\onDownKey(eventObject)
        return
      try_ok, try_error, try_value = pcall(jm_fn_7)
      if not try_ok
        e = try_error
        if type(e) != 'table'
          e = require('java.lang.RuntimeException').new(tostring(e))
        self.logUtil\put(self.commonStrings.EXCEPTION, self, EventStrings.getInstance().FIRE_EVENT, e)
  index = 0
  eventListenerInterface = nil
  while index < self.eventListenerInterfaceList\size()
    jm_fn_8 = ->
      eventListenerInterface = self.eventListenerInterfaceList\get(index)
      self\processI(eventObject, eventListenerInterface)
      return
    try_ok, try_error, try_value = pcall(jm_fn_8)
    if not try_ok
      e = try_error
      if type(e) != 'table'
        e = require('java.lang.RuntimeException').new(tostring(e))
      self.logUtil\put(self.commonStrings.EXCEPTION, self, EventStrings.getInstance().FIRE_EVENT, e)
    index = index + 1
  return
do
  jm_fn_9 = (java_a1) ->
    return true and (java_a1 == nil or math.type(java_a1) == 'integer')
  java_overload(DownKeyEventHandlerBase, 'fireEventI', 1, jm_fn_9)
DownKeyEventHandlerBase.fireEventForGameKeyEvent = (eventObject) =>
  size = self.list\size()
  do
    index = size
    jm_fn_10 = ->
      index = index - 1
      return index
    while (jm_fn_10)() >= 0
      jm_fn_11 = ->
        playerGameInput = self.list.objectArray[index + 1]
        playerGameInput\onDownKeyEvent(eventObject)
        return
      try_ok, try_error, try_value = pcall(jm_fn_11)
      if not try_ok
        e = try_error
        if type(e) != 'table'
          e = require('java.lang.RuntimeException').new(tostring(e))
        self.logUtil\put(self.commonStrings.EXCEPTION, self, EventStrings.getInstance().FIRE_EVENT, e)
  index = 0
  eventListenerInterface = nil
  while index < self.eventListenerInterfaceList\size()
    jm_fn_12 = ->
      eventListenerInterface = self.eventListenerInterfaceList\get(index)
      self\processEvent(eventObject, eventListenerInterface)
      return
    try_ok, try_error, try_value = pcall(jm_fn_12)
    if not try_ok
      e = try_error
      if type(e) != 'table'
        e = require('java.lang.RuntimeException').new(tostring(e))
      self.logUtil\put(self.commonStrings.EXCEPTION, self, EventStrings.getInstance().FIRE_EVENT, e)
    index = index + 1
  return
do
  jm_fn_13 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'GameKeyEvent'))
  java_overload(DownKeyEventHandlerBase, 'fireEventForGameKeyEvent', 1, jm_fn_13)
DownKeyEventHandlerBase.processI = (eventObject, eventListenerInterface) =>
  downKeyEventListenerInterface = eventListenerInterface
  downKeyEventListenerInterface\onDownKey(eventObject)
  return
do
  jm_fn_14 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or math.type(java_a1) == 'integer') and (java_a2 == nil or java_is(java_a2, 'EventListenerInterface'))
  java_overload(DownKeyEventHandlerBase, 'processI', 2, jm_fn_14)
DownKeyEventHandlerBase.processEvent = (eventObject, eventListenerInterface) =>
  downKeyEventListenerInterface = eventListenerInterface
  downKeyEventListenerInterface\onDownKeyEvent(eventObject)
  return
do
  jm_fn_15 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or java_is(java_a1, 'GameKeyEvent')) and (java_a2 == nil or java_is(java_a2, 'EventListenerInterface'))
  java_overload(DownKeyEventHandlerBase, 'processEvent', 2, jm_fn_15)
DownKeyEventHandlerBase.toString = =>
  stringBuffer = StringMaker.new()
  stringBuffer\append(tostring(BasicEventHandler))
  stringBuffer\append(DownKeyEventHandlerBase.TOTAL_LISTENERS)
  stringBuffer\appendint(self.list\size())
  eventListenerInterface = nil
  for index = 0, self.list\size() - 1
    jm_fn_16 = ->
      eventListenerInterface = self.list\get(index)
      stringBuffer\append(DownKeyEventHandlerBase.LISTENER_LABEL)
      stringBuffer\append(tostring(eventListenerInterface))
      return
    try_ok, try_error, try_value = pcall(jm_fn_16)
    if not try_ok
      e = try_error
      if type(e) != 'table'
        e = require('java.lang.RuntimeException').new(tostring(e))
      self.logUtil\put(self.commonStrings.EXCEPTION, self, self.commonStrings.TOSTRING, e)
  return tostring(stringBuffer)
java_overload(DownKeyEventHandlerBase, 'toString', 0)
DownKeyEventHandlerBase.__tostring = (self) ->
  return self\toString()
DownKeyEventHandlerBase.TOTAL_LISTENERS = ' Total PlayerGameInput Listeners: '
DownKeyEventHandlerBase.LISTENER_LABEL = ' PlayerGameInput Listener: '
return DownKeyEventHandlerBase

