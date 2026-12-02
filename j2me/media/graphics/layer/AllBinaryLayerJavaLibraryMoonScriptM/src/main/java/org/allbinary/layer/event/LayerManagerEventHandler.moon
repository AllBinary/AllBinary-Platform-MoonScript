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
-- package org.allbinary.layer.event
LayerManagerEventHandler = {}
package.loaded['org.allbinary.layer.event.LayerManagerEventHandler'] = LayerManagerEventHandler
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
AllBinaryEventObject = java_lazy('org.allbinary.logic.util.event.AllBinaryEventObject')
EventListenerInterface = java_lazy('org.allbinary.logic.util.event.EventListenerInterface')
EventStrings = java_lazy('org.allbinary.logic.util.event.EventStrings')
BasicEventHandler = require('org.allbinary.logic.util.event.handler.BasicEventHandler')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
LayerManagerEvent = java_lazy('org.allbinary.layer.event.LayerManagerEvent')
LayerManagerEventListener = java_lazy('org.allbinary.layer.event.LayerManagerEventListener')
LayerManagerEventListenerInterface = java_lazy('org.allbinary.layer.event.LayerManagerEventListenerInterface')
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
LayerManagerEventHandler.__index = LayerManagerEventHandler
LayerManagerEventHandler.className = 'LayerManagerEventHandler'
LayerManagerEventHandler.javaClassName = 'org.allbinary.layer.event.LayerManagerEventHandler'
setmetatable(LayerManagerEventHandler, {__index: BasicEventHandler})
LayerManagerEventHandler._init_fields = =>
  self.list = BasicArrayListD.new()
  self.CREATE = 'Create'
  self.DELETE = 'Delete'
  return
LayerManagerEventHandler.getInstance = ->
  return LayerManagerEventHandler.instance_f
LayerManagerEventHandler._jinit = (self) ->
  java_super_init(BasicEventHandler, self)
  LayerManagerEventHandler._init_fields(self)
  return self
LayerManagerEventHandler.new = (...) ->
  self = setmetatable({}, LayerManagerEventHandler)
  LayerManagerEventHandler._jinit(self, ...)
  return self
LayerManagerEventHandler.addListener = (layerManagerEventListener) =>
  if not (self.list\contains(layerManagerEventListener))
    self.list\add(layerManagerEventListener)
  return
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'LayerManagerEventListener'))
  java_overload(LayerManagerEventHandler, 'addListener', 1, jm_fn_3)
LayerManagerEventHandler.removeAllListeners = =>
  self.list\clear()
  java_super(BasicEventHandler, 'removeAllListeners', 0)(self)
  return
java_overload(LayerManagerEventHandler, 'removeAllListeners', 0)
LayerManagerEventHandler.removeListener = (eventListenerInterface) =>
  self.list\remove(eventListenerInterface)
  java_super(BasicEventHandler, 'removeListener', 1)(self, eventListenerInterface)
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'EventListenerInterface'))
  java_overload(LayerManagerEventHandler, 'removeListener', 1, jm_fn_4)
LayerManagerEventHandler.fireEvent = (eventObject) =>
  do
    index = self.list\size()
    jm_fn_5 = ->
      index = index - 1
      return index
    while (jm_fn_5)() >= 0
      jm_fn_6 = ->
        layerManagerEventListener = self.list.objectArray[index + 1]
        layerManagerEventListener\onCreateLayerManagerEvent(eventObject)
        return
      try_ok, try_error, try_value = pcall(jm_fn_6)
      if not try_ok
        e = try_error
        if type(e) != 'table'
          e = require('java.lang.RuntimeException').new(tostring(e))
        self.logUtil\put(self.commonStrings.EXCEPTION, self, EventStrings.getInstance().FIRE_EVENT, e)
  java_super(BasicEventHandler, 'fireEvent', 1)(self, eventObject)
  return
do
  jm_fn_7 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryEventObject'))
  java_overload(LayerManagerEventHandler, 'fireEvent', 1, jm_fn_7)
LayerManagerEventHandler.fireDeleteEvent = (eventObject) =>
  do
    index = self.list\size()
    jm_fn_8 = ->
      index = index - 1
      return index
    while (jm_fn_8)() >= 0
      jm_fn_9 = ->
        layerManagerEventListener = self.list.objectArray[index + 1]
        layerManagerEventListener\onDeleteLayerManagerEvent(eventObject)
        return
      try_ok, try_error, try_value = pcall(jm_fn_9)
      if not try_ok
        e = try_error
        if type(e) != 'table'
          e = require('java.lang.RuntimeException').new(tostring(e))
        self.logUtil\put(self.commonStrings.EXCEPTION, self, EventStrings.getInstance().FIRE_EVENT, e)
  eventListenerInterfaceList = self.eventListenerInterfaceList
  eventListenerInterface = nil
  layerManagerEventListenerInterface = nil
  listenerIndex = 0
  while listenerIndex < eventListenerInterfaceList\size()
    jm_fn_10 = ->
      eventListenerInterface = eventListenerInterfaceList.objectArray[listenerIndex + 1]
      layerManagerEventListenerInterface = (eventListenerInterface)
      layerManagerEventListenerInterface\onDeleteLayerManagerEvent(eventObject)
      return
    try_ok, try_error, try_value = pcall(jm_fn_10)
    if not try_ok
      e = try_error
      if type(e) != 'table'
        e = require('java.lang.RuntimeException').new(tostring(e))
      self.logUtil\put(self.commonStrings.EXCEPTION, self, EventStrings.getInstance().FIRE_EVENT, e)
    listenerIndex = listenerIndex + 1
  return
do
  jm_fn_11 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryEventObject'))
  java_overload(LayerManagerEventHandler, 'fireDeleteEvent', 1, jm_fn_11)
LayerManagerEventHandler.process = (eventObject, eventListenerInterface) =>
  layerManagerEventListenerInterface = (eventListenerInterface)
  layerManagerEventListenerInterface\onCreateLayerManagerEvent(eventObject)
  return
do
  jm_fn_12 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryEventObject')) and (java_a2 == nil or java_is(java_a2, 'EventListenerInterface'))
  java_overload(LayerManagerEventHandler, 'process', 2, jm_fn_12)
LayerManagerEventHandler.instance_f = LayerManagerEventHandler.new()
return LayerManagerEventHandler

