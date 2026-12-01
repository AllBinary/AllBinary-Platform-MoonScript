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
-- package org.allbinary.game.ag.ai.scroller
TerrainPatrolAI = {}
package.loaded['org.allbinary.game.ag.ai.scroller.TerrainPatrolAI'] = TerrainPatrolAI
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
BasicTerrainInfo = java_lazy('org.allbinary.game.terrain.BasicTerrainInfo')
TerrainEvent = java_lazy('org.allbinary.game.terrain.TerrainEvent')
TerrainEventCircularStaticPool = java_lazy('org.allbinary.game.terrain.TerrainEventCircularStaticPool')
TerrainEventHandler = java_lazy('org.allbinary.game.terrain.TerrainEventHandler')
TerrainEventListener = java_lazy('org.allbinary.game.terrain.TerrainEventListener')
AllBinaryLayer = java_lazy('org.allbinary.layer.AllBinaryLayer')
Angle = java_lazy('org.allbinary.math.Angle')
AngleFactory = java_lazy('org.allbinary.math.AngleFactory')
ABHashtable = java_lazy('org.allbinary.util.ABHashtable')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
PacePatrolAI = require('org.allbinary.game.ag.ai.scroller.PacePatrolAI')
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
TerrainPatrolAI.__index = TerrainPatrolAI
TerrainPatrolAI.className = 'TerrainPatrolAI'
TerrainPatrolAI.javaClassName = 'org.allbinary.game.ag.ai.scroller.TerrainPatrolAI'
setmetatable(TerrainPatrolAI, {__index: PacePatrolAI})
TerrainPatrolAI._init_fields = =>
  self.terrainEventListener = TerrainEventListener.new()
  self.DOWN = AngleFactory.getInstance().DOWN
  self.CLIFF = BasicTerrainInfo.new(self.DOWN)
  return
TerrainPatrolAI._jinit = (self, hashtable, ownerLayerInterface, gameInput) ->
  java_super_init(PacePatrolAI, self, hashtable, ownerLayerInterface, gameInput)
  TerrainPatrolAI._init_fields(self)
  TerrainEventHandler.getInstance(ownerLayerInterface)\addListener(self.terrainEventListener)
  self.terrainEventListener\onTerrainEvent(TerrainEventCircularStaticPool.getInstance()\getNext(self.CLIFF))
  return self
TerrainPatrolAI.new = (...) ->
  self = setmetatable({}, TerrainPatrolAI)
  TerrainPatrolAI._jinit(self, ...)
  return self
TerrainPatrolAI.update = =>
  java_super(PacePatrolAI, 'update', 0)(self)
  self\changeDirectionIfCliffReached()
  return
java_overload(TerrainPatrolAI, 'update', 0)
TerrainPatrolAI.changeDirectionIfCliffReached = =>
  list = self.terrainEventListener\getList()
  size = list\size()
  for index = 0, size - 1
    terrainEvent = list\removeAt(index)
    basicTerrainInfo = terrainEvent\getBasicTerrainInfo()
    angle = basicTerrainInfo\getAngle()
    if rawequal(angle, self.DOWN)
      self\nextDirection()
      if not (self.isFollowLimitedByTerrain)
        self.logUtil\putF('Following Limited', self, 'onTerrainEvent')
        self.isFollowLimitedByTerrain = true
  return
java_overload(TerrainPatrolAI, 'changeDirectionIfCliffReached', 0)
return TerrainPatrolAI

