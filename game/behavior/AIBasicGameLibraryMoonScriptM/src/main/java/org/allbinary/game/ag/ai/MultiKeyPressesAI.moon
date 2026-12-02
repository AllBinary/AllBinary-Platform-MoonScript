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
-- package org.allbinary.game.ag.ai
MultiKeyPressesAI = {}
package.loaded['org.allbinary.game.ag.ai.MultiKeyPressesAI'] = MultiKeyPressesAI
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
GameInput = java_lazy('org.allbinary.game.input.GameInput')
AllBinaryLayer = java_lazy('org.allbinary.layer.AllBinaryLayer')
AllBinaryLayerManager = java_lazy('org.allbinary.layer.AllBinaryLayerManager')
GameTickTimeDelayHelper = java_lazy('org.allbinary.time.GameTickTimeDelayHelper')
GameTickTimeDelayHelperFactory = java_lazy('org.allbinary.time.GameTickTimeDelayHelperFactory')
TimeDelayHelper = java_lazy('org.allbinary.time.TimeDelayHelper')
ABHashtable = java_lazy('org.allbinary.util.ABHashtable')
KeyPressesAI = require('org.allbinary.game.ag.ai.KeyPressesAI')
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
MultiKeyPressesAI.__index = MultiKeyPressesAI
MultiKeyPressesAI.className = 'MultiKeyPressesAI'
MultiKeyPressesAI.javaClassName = 'org.allbinary.game.ag.ai.MultiKeyPressesAI'
setmetatable(MultiKeyPressesAI, {__index: KeyPressesAI})
MultiKeyPressesAI._init_fields = =>
  self.toggleTimeHelper = TimeDelayHelper.new(600)
  self.gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance()
  return
MultiKeyPressesAI._jinit = (self, hashtable, ownerLayerInterface, gameInput) ->
  java_super_init(KeyPressesAI, self, hashtable, ownerLayerInterface, gameInput)
  MultiKeyPressesAI._init_fields(self)
  self\update()
  return self
MultiKeyPressesAI.new = (...) ->
  self = setmetatable({}, MultiKeyPressesAI)
  MultiKeyPressesAI._jinit(self, ...)
  return self
MultiKeyPressesAI.processAI = (allBinaryLayerManager) =>
  return
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryLayerManager'))
  java_overload(MultiKeyPressesAI, 'processAI', 1, jm_fn_3)
MultiKeyPressesAI.update = =>
  gameInput = self\getGameInput()
  keys = self.keys
  size = (keys.n or (#keys))
  if self\isOn()
    for index = 0, size - 1
      key = require('allbinary_java').number_value(keys[index + 1], 'intValue')
      if not rawequal(key, -1)
        gameInput\add(self.gameKeyEventFactory\getInstanceForKey(self, key))
  else
    for index = 0, size - 1
      key = require('allbinary_java').number_value(keys[index + 1], 'intValue')
      if not rawequal(key, -1)
        gameInput\addForRemoval(self.gameKeyEventFactory\getInstanceForKey(self, key))
  return
java_overload(MultiKeyPressesAI, 'update', 0)
MultiKeyPressesAI.toggle = =>
  if self.toggleTimeHelper\isTime(self.gameTickTimeDelayHelper.startTime)
    java_super(KeyPressesAI, 'toggle', 0)(self)
    self\update()
  return
java_overload(MultiKeyPressesAI, 'toggle', 0)
MultiKeyPressesAI.disable = =>
  if self.toggleTimeHelper\isTime(self.gameTickTimeDelayHelper.startTime)
    java_super(KeyPressesAI, 'disable', 0)(self)
    self\update()
  return
java_overload(MultiKeyPressesAI, 'disable', 0)
MultiKeyPressesAI.enable = =>
  if self.toggleTimeHelper\isTime(self.gameTickTimeDelayHelper.startTime)
    java_super(KeyPressesAI, 'enable', 0)(self)
    self\update()
  return
java_overload(MultiKeyPressesAI, 'enable', 0)
return MultiKeyPressesAI

