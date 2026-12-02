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
-- package org.allbinary.layer
AllBinaryLayerManager = {}
package.loaded['org.allbinary.layer.AllBinaryLayerManager'] = AllBinaryLayerManager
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
LayerManagerEvent = java_lazy('org.allbinary.layer.event.LayerManagerEvent')
LayerManagerEventHandler = java_lazy('org.allbinary.layer.event.LayerManagerEventHandler')
LayerManager = require('org.allbinary.layer.LayerManager')
AllBinaryLayer = java_lazy('org.allbinary.layer.AllBinaryLayer')
LayerManagerNoDebug = java_lazy('org.allbinary.layer.LayerManagerNoDebug')
LayerProcessor = java_lazy('org.allbinary.layer.LayerProcessor')
local java_new_array
java_new_array = (default, size, ...) ->
  array = {n: size}
  for index = 1, size
    if select('#', ...) > 0
      array[index] = java_new_array(default, ...)
    else
      array[index] = default
  return array
local java_typed_array
java_typed_array = (code, array) ->
  array.jt = code
  return array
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
AllBinaryLayerManager.__index = AllBinaryLayerManager
AllBinaryLayerManager.className = 'AllBinaryLayerManager'
AllBinaryLayerManager.javaClassName = 'org.allbinary.layer.AllBinaryLayerManager'
setmetatable(AllBinaryLayerManager, {__index: LayerManager})
AllBinaryLayerManager._init_fields = =>
  self.layerManagerEventHandler = LayerManagerEventHandler.getInstance()
  self.createLayerManagerEvent = LayerManagerEvent.new(self, self.layerManagerEventHandler.CREATE)
  self.deleteLayerManagerEvent = LayerManagerEvent.new(self, self.layerManagerEventHandler.DELETE)
  self.basicLayerProcessorArray = java_new_array(nil, 0)
  return
AllBinaryLayerManager._jinit = (self) ->
  java_super_init(LayerManager, self, LayerManagerNoDebug.getInstance())
  AllBinaryLayerManager._init_fields(self)
  return self
AllBinaryLayerManager.new = (...) ->
  self = setmetatable({}, AllBinaryLayerManager)
  AllBinaryLayerManager._jinit(self, ...)
  return self
AllBinaryLayerManager.getLayerProcessorArray = =>
  return self.basicLayerProcessorArray
java_overload(AllBinaryLayerManager, 'getLayerProcessorArray', 0)
AllBinaryLayerManager.setLayerProcessorArray = (layerProcessorArray) =>
  self.basicLayerProcessorArray = layerProcessorArray
  return
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or (type(java_a1) == 'table' and getmetatable(java_a1) == nil and java_a1.jt == nil and (java_a1[1] == nil or type(java_a1[1]) == 'table')))
  java_overload(AllBinaryLayerManager, 'setLayerProcessorArray', 1, jm_fn_3)
AllBinaryLayerManager.log = =>
  size = (self.basicLayerProcessorArray.n or (#self.basicLayerProcessorArray))
  for index = 0, size - 1
    layerProcessorInterface = self.basicLayerProcessorArray[index + 1]
  return
java_overload(AllBinaryLayerManager, 'log', 0)
AllBinaryLayerManager.append = (layerInterface) =>
  if not (self\contains(layerInterface))
    self\appendProcessors(layerInterface)
    java_super(LayerManager, 'append', 1)(self, layerInterface)
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryLayer'))
  java_overload(AllBinaryLayerManager, 'append', 1, jm_fn_4)
AllBinaryLayerManager.appendAt = (layerInterface, index) =>
  if not (self\contains(layerInterface))
    self\appendProcessors(layerInterface)
    java_super(LayerManager, 'appendAt', 2)(self, layerInterface, index)
  return
do
  jm_fn_5 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryLayer')) and type(java_a2) == 'number'
  java_overload(AllBinaryLayerManager, 'appendAt', 2, jm_fn_5)
AllBinaryLayerManager.appendProcessors = (layerInterface) =>
  self.createLayerManagerEvent\setLayerInterface(layerInterface)
  self.layerManagerEventHandler\fireEvent(self.createLayerManagerEvent)
  layerProcessorInterface = nil
  do
    index = (self.basicLayerProcessorArray.n or (#self.basicLayerProcessorArray))
    jm_fn_6 = ->
      index = index - 1
      return index
    while (jm_fn_6)() >= 0
      layerProcessorInterface = self.basicLayerProcessorArray[index + 1]
      if layerProcessorInterface\isProcessorLayer(layerInterface)
        layerProcessorInterface\getLayerManager()\append(layerInterface)
  return
do
  jm_fn_7 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryLayer'))
  java_overload(AllBinaryLayerManager, 'appendProcessors', 1, jm_fn_7)
AllBinaryLayerManager.remove = (layerInterface) =>
  self.deleteLayerManagerEvent\setLayerInterface(layerInterface)
  self.layerManagerEventHandler\fireDeleteEvent(self.deleteLayerManagerEvent)
  layerProcessorInterface = nil
  do
    index = (self.basicLayerProcessorArray.n or (#self.basicLayerProcessorArray))
    jm_fn_8 = ->
      index = index - 1
      return index
    while (jm_fn_8)() >= 0
      layerProcessorInterface = self.basicLayerProcessorArray[index + 1]
      layerProcessorInterface\getLayerManager()\remove(layerInterface)
  java_super(LayerManager, 'remove', 1)(self, layerInterface)
  return
do
  jm_fn_9 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryLayer'))
  java_overload(AllBinaryLayerManager, 'remove', 1, jm_fn_9)
AllBinaryLayerManager.process = =>
  layerProcessorInterface = nil
  size = (self.basicLayerProcessorArray.n or (#self.basicLayerProcessorArray))
  for index = 0, size - 1
    layerProcessorInterface = self.basicLayerProcessorArray[index + 1]
    layerProcessorInterface\process(self)
  return
java_overload(AllBinaryLayerManager, 'process', 0)
AllBinaryLayerManager.cleanup = =>
  layerProcessorInterface = nil
  size = (self.basicLayerProcessorArray.n or (#self.basicLayerProcessorArray))
  for index = 0, size - 1
    layerProcessorInterface = self.basicLayerProcessorArray[index + 1]
    layerProcessorInterface\getLayerManager()\cleanup()
  java_super(LayerManager, 'cleanup', 0)(self)
  return
java_overload(AllBinaryLayerManager, 'cleanup', 0)
return AllBinaryLayerManager

