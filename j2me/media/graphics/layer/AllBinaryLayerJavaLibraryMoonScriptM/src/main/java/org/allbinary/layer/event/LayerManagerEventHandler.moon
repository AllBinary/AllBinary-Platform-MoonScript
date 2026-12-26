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
  proxy = getmetatable(base)
  if type(proxy) == 'table' and rawget(proxy, '__jmodule')
    base = require(proxy.__jmodule)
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
java_overload = (class_jm, name, count, test, signature) ->
  parent = getmetatable(class_jm)
  base = parent and parent.__index
  if type(base) != 'table' or base == class_jm
    return
  override = rawget(class_jm, name)
  mangled = name .. '_j' .. count
  signatureKey = mangled .. '__jsignature'
  resolved = nil
  local resolve
  resolve = ->
    inherited = base[mangled]
    if inherited == nil
      plain = base[name]
      if plain != nil and plain != base[name .. '__jdispatcher']
        inherited = plain
    if inherited == nil or inherited == override
      return false
    if signature != nil
      current = base
      while type(current) == 'table'
        if rawget(current, mangled) != nil
          if rawget(current, signatureKey) == signature
            return false
          break
        up = getmetatable(current)
        up = up and up.__index
        if up == current
          up = nil
        current = up
    return inherited
  typed = (self, ...) ->
    if resolved == nil
      resolved = resolve()
    if resolved == false or test == nil or test(...)
      return override(self, ...)
    return resolved(self, ...)
  class_jm[mangled] = typed
  if signature != nil
    class_jm[signatureKey] = signature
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
java_super_found = setmetatable({}, {__mode: 'k'})
local java_super
java_super = (class_jm, name, count) ->
  byName = java_super_found[class_jm]
  byCount = byName and byName[name]
  found = byCount and byCount[count]
  if found != nil
    return found
  mangled = name .. '_j' .. count
  current = class_jm
  while type(current) == 'table'
    method = rawget(current, mangled)
    if method == nil
      method = rawget(current, name)
      if method != nil and method == rawget(current, name .. '__jdispatcher')
        method = nil
    if method != nil
      found = method
      break
    parent = getmetatable(current)
    index = parent and parent.__index
    if index == current
      index = nil
    current = index
  if found == nil
    return class_jm[name]
  if byName == nil
    byName = {}
    java_super_found[class_jm] = byName
  if byCount == nil
    byCount = {}
    byName[name] = byCount
  byCount[count] = found
  return found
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
LayerManagerEventHandler.__index = LayerManagerEventHandler
LayerManagerEventHandler.className = 'LayerManagerEventHandler'
LayerManagerEventHandler.javaClassName = 'org.allbinary.layer.event.LayerManagerEventHandler'
setmetatable(LayerManagerEventHandler, {__index: BasicEventHandler})
LayerManagerEventHandler._init_fields = =>
  self.list_pLayerManagerEventHandler = BasicArrayListD.new()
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
  if not (self.list_pLayerManagerEventHandler\contains(layerManagerEventListener))
    self.list_pLayerManagerEventHandler\add(layerManagerEventListener)
  return
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'LayerManagerEventListener'))
  java_overload(LayerManagerEventHandler, 'addListener', 1, jm_fn_3, 'ClassOrInterfaceType:LayerManagerEventListener')
LayerManagerEventHandler.removeAllListeners = =>
  self.list_pLayerManagerEventHandler\clear()
  java_super(BasicEventHandler, 'removeAllListeners', 0)(self)
  return
java_overload(LayerManagerEventHandler, 'removeAllListeners', 0, nil, '')
LayerManagerEventHandler.removeListener = (eventListenerInterface) =>
  self.list_pLayerManagerEventHandler\remove(eventListenerInterface)
  java_super(BasicEventHandler, 'removeListener', 1)(self, eventListenerInterface)
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'EventListenerInterface'))
  java_overload(LayerManagerEventHandler, 'removeListener', 1, jm_fn_4, 'ClassOrInterfaceType:EventListenerInterface')
LayerManagerEventHandler.fireEvent = (eventObject) =>
  do
    index = self.list_pLayerManagerEventHandler\size()
    jm_fn_5 = ->
      java_v = (((index - (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
      index = java_v
      return java_v
    while (jm_fn_5)() >= 0
      jm_fn_6 = ->
        layerManagerEventListener = self.list_pLayerManagerEventHandler.objectArray[index + 1]
        layerManagerEventListener\onCreateLayerManagerEvent(eventObject)
        return
      try_ok, try_error, try_value = pcall(jm_fn_6)
      if not try_ok
        try_error = require('allbinary_java').throwable(try_error)
        if require('allbinary_java').catches(try_error, 'Exception')
          try_ok = true
          e = try_error
          self.logUtil\put(self.commonStrings.EXCEPTION, self, EventStrings.getInstance().FIRE_EVENT, e)
      if not try_ok
        error(try_error, 0)
  java_super(BasicEventHandler, 'fireEvent', 1)(self, eventObject)
  return
do
  jm_fn_7 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryEventObject'))
  java_overload(LayerManagerEventHandler, 'fireEvent', 1, jm_fn_7, 'ClassOrInterfaceType:AllBinaryEventObject')
LayerManagerEventHandler.fireDeleteEvent = (eventObject) =>
  do
    index = self.list_pLayerManagerEventHandler\size()
    jm_fn_8 = ->
      java_v = (((index - (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
      index = java_v
      return java_v
    while (jm_fn_8)() >= 0
      jm_fn_9 = ->
        layerManagerEventListener = self.list_pLayerManagerEventHandler.objectArray[index + 1]
        layerManagerEventListener\onDeleteLayerManagerEvent(eventObject)
        return
      try_ok, try_error, try_value = pcall(jm_fn_9)
      if not try_ok
        try_error = require('allbinary_java').throwable(try_error)
        if require('allbinary_java').catches(try_error, 'Exception')
          try_ok = true
          e = try_error
          self.logUtil\put(self.commonStrings.EXCEPTION, self, EventStrings.getInstance().FIRE_EVENT, e)
      if not try_ok
        error(try_error, 0)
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
      try_error = require('allbinary_java').throwable(try_error)
      if require('allbinary_java').catches(try_error, 'Exception')
        try_ok = true
        e = try_error
        self.logUtil\put(self.commonStrings.EXCEPTION, self, EventStrings.getInstance().FIRE_EVENT, e)
    if not try_ok
      error(try_error, 0)
    listenerIndex = (((listenerIndex + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  return
do
  jm_fn_11 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryEventObject'))
  java_overload(LayerManagerEventHandler, 'fireDeleteEvent', 1, jm_fn_11, 'ClassOrInterfaceType:AllBinaryEventObject')
LayerManagerEventHandler.process = (eventObject, eventListenerInterface) =>
  layerManagerEventListenerInterface = (eventListenerInterface)
  layerManagerEventListenerInterface\onCreateLayerManagerEvent(eventObject)
  return
do
  jm_fn_12 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryEventObject')) and (java_a2 == nil or java_is(java_a2, 'EventListenerInterface'))
  java_overload(LayerManagerEventHandler, 'process', 2, jm_fn_12, 'ClassOrInterfaceType:AllBinaryEventObject,ClassOrInterfaceType:EventListenerInterface')
LayerManagerEventHandler.instance_f = LayerManagerEventHandler.new()
return LayerManagerEventHandler

