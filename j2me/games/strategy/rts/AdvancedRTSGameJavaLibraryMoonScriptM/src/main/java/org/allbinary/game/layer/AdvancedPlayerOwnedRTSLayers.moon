-- 
-- AllBinary Open License Version 1
-- Copyright (c) 2006 AllBinary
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
-- package org.allbinary.game.layer
AdvancedPlayerOwnedRTSLayers = {}
package.loaded['org.allbinary.game.layer.AdvancedPlayerOwnedRTSLayers'] = AdvancedPlayerOwnedRTSLayers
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
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
PlayerOwnedRTSLayers = require('org.allbinary.game.layer.PlayerOwnedRTSLayers')
AllBinaryGameLayer = java_lazy('org.allbinary.game.layer.AllBinaryGameLayer')
RTSLayer = java_lazy('org.allbinary.game.layer.RTSLayer')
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
AdvancedPlayerOwnedRTSLayers.__index = AdvancedPlayerOwnedRTSLayers
AdvancedPlayerOwnedRTSLayers.className = 'AdvancedPlayerOwnedRTSLayers'
AdvancedPlayerOwnedRTSLayers.javaClassName = 'org.allbinary.game.layer.AdvancedPlayerOwnedRTSLayers'
setmetatable(AdvancedPlayerOwnedRTSLayers, {__index: PlayerOwnedRTSLayers})
AdvancedPlayerOwnedRTSLayers._init_fields = =>
  self.unitsList = BasicArrayListD.new()
  self.waypointsList = BasicArrayListD.new()
  self.buildingList = BasicArrayListD.new()
  self.baseList = BasicArrayListD.new()
  self.garrisonList = BasicArrayListD.new()
  self.houseList = BasicArrayListD.new()
  self.labList = BasicArrayListD.new()
  self.factoryList = BasicArrayListD.new()
  return
AdvancedPlayerOwnedRTSLayers._jinit = (self) ->
  java_super_init(PlayerOwnedRTSLayers, self)
  AdvancedPlayerOwnedRTSLayers._init_fields(self)
  return self
AdvancedPlayerOwnedRTSLayers.new = ->
  return AdvancedPlayerOwnedRTSLayers._jinit(setmetatable({}, AdvancedPlayerOwnedRTSLayers))
AdvancedPlayerOwnedRTSLayers.addUnit = (rtsLayer) =>
  self.unitsList\add(rtsLayer)
  self.rtsLayerList\add(rtsLayer)
  return
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'RTSLayer'))
  java_overload(AdvancedPlayerOwnedRTSLayers, 'addUnit', 1, jm_fn_3)
AdvancedPlayerOwnedRTSLayers.addWaypoint = (rtsLayer) =>
  self.waypointsList\add(rtsLayer)
  self.rtsLayerList\add(rtsLayer)
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'RTSLayer'))
  java_overload(AdvancedPlayerOwnedRTSLayers, 'addWaypoint', 1, jm_fn_4)
AdvancedPlayerOwnedRTSLayers.addBase = (rtsLayer) =>
  self.baseList\add(rtsLayer)
  self.buildingList\add(rtsLayer)
  self.rtsLayerList\add(rtsLayer)
  return
do
  jm_fn_5 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'RTSLayer'))
  java_overload(AdvancedPlayerOwnedRTSLayers, 'addBase', 1, jm_fn_5)
AdvancedPlayerOwnedRTSLayers.addGarrison = (rtsLayer) =>
  self.garrisonList\add(rtsLayer)
  self.buildingList\add(rtsLayer)
  self.rtsLayerList\add(rtsLayer)
  return
do
  jm_fn_6 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'RTSLayer'))
  java_overload(AdvancedPlayerOwnedRTSLayers, 'addGarrison', 1, jm_fn_6)
AdvancedPlayerOwnedRTSLayers.addHouse = (rtsLayer) =>
  self.houseList\add(rtsLayer)
  self.buildingList\add(rtsLayer)
  self.rtsLayerList\add(rtsLayer)
  return
do
  jm_fn_7 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'RTSLayer'))
  java_overload(AdvancedPlayerOwnedRTSLayers, 'addHouse', 1, jm_fn_7)
AdvancedPlayerOwnedRTSLayers.addLab = (rtsLayer) =>
  self.labList\add(rtsLayer)
  self.buildingList\add(rtsLayer)
  self.rtsLayerList\add(rtsLayer)
  return
do
  jm_fn_8 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'RTSLayer'))
  java_overload(AdvancedPlayerOwnedRTSLayers, 'addLab', 1, jm_fn_8)
AdvancedPlayerOwnedRTSLayers.addFactory = (rtsLayer) =>
  self.factoryList\add(rtsLayer)
  self.buildingList\add(rtsLayer)
  self.rtsLayerList\add(rtsLayer)
  return
do
  jm_fn_9 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'RTSLayer'))
  java_overload(AdvancedPlayerOwnedRTSLayers, 'addFactory', 1, jm_fn_9)
AdvancedPlayerOwnedRTSLayers.removeUnit = (gameLayer) =>
  self.unitsList\remove(gameLayer)
  self.rtsLayerList\remove(gameLayer)
  return
do
  jm_fn_10 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryGameLayer'))
  java_overload(AdvancedPlayerOwnedRTSLayers, 'removeUnit', 1, jm_fn_10)
AdvancedPlayerOwnedRTSLayers.removeWaypoint = (gameLayer) =>
  self.waypointsList\remove(gameLayer)
  self.rtsLayerList\remove(gameLayer)
  return
do
  jm_fn_11 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryGameLayer'))
  java_overload(AdvancedPlayerOwnedRTSLayers, 'removeWaypoint', 1, jm_fn_11)
AdvancedPlayerOwnedRTSLayers.getUnitsList = =>
  return self.unitsList
java_overload(AdvancedPlayerOwnedRTSLayers, 'getUnitsList', 0)
AdvancedPlayerOwnedRTSLayers.getWaypointsList = =>
  return self.waypointsList
java_overload(AdvancedPlayerOwnedRTSLayers, 'getWaypointsList', 0)
AdvancedPlayerOwnedRTSLayers.getBaseList = =>
  return self.baseList
java_overload(AdvancedPlayerOwnedRTSLayers, 'getBaseList', 0)
AdvancedPlayerOwnedRTSLayers.getGarrisonList = =>
  return self.garrisonList
java_overload(AdvancedPlayerOwnedRTSLayers, 'getGarrisonList', 0)
AdvancedPlayerOwnedRTSLayers.getHouseList = =>
  return self.houseList
java_overload(AdvancedPlayerOwnedRTSLayers, 'getHouseList', 0)
AdvancedPlayerOwnedRTSLayers.getLabList = =>
  return self.labList
java_overload(AdvancedPlayerOwnedRTSLayers, 'getLabList', 0)
AdvancedPlayerOwnedRTSLayers.getFactoryList = =>
  return self.factoryList
java_overload(AdvancedPlayerOwnedRTSLayers, 'getFactoryList', 0)
AdvancedPlayerOwnedRTSLayers.getTotalBuildings = =>
  return self.baseList\size() + self.garrisonList\size() + self.houseList\size() + self.labList\size() + self.factoryList\size()
java_overload(AdvancedPlayerOwnedRTSLayers, 'getTotalBuildings', 0)
AdvancedPlayerOwnedRTSLayers.removeBuilding = (layerInterface) =>
  self.buildingList\add(layerInterface)
  if self\getBaseList()\remove(layerInterface)
    self.rtsLayerList\remove(layerInterface)
  elseif self\getFactoryList()\remove(layerInterface)
    self.rtsLayerList\remove(layerInterface)
  elseif self\getGarrisonList()\remove(layerInterface)
    self.rtsLayerList\remove(layerInterface)
  elseif self\getLabList()\remove(layerInterface)
    self.rtsLayerList\remove(layerInterface)
  elseif self\getHouseList()\remove(layerInterface)
    self.rtsLayerList\remove(layerInterface)
  return
do
  jm_fn_12 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryGameLayer'))
  java_overload(AdvancedPlayerOwnedRTSLayers, 'removeBuilding', 1, jm_fn_12)
AdvancedPlayerOwnedRTSLayers.toString = =>
  stringBuffer = StringMaker.new()
  stringBuffer\append(tostring(PlayerOwnedRTSLayers))
  stringBuffer\append(' Bases: ')
  stringBuffer\appendint(self\getBaseList()\size())
  stringBuffer\append(' Factory: ')
  stringBuffer\appendint(self\getFactoryList()\size())
  stringBuffer\append(' Garrison: ')
  stringBuffer\appendint(self\getGarrisonList()\size())
  stringBuffer\append(' Labs: ')
  stringBuffer\appendint(self\getLabList()\size())
  stringBuffer\append(' Houses: ')
  stringBuffer\appendint(self\getHouseList()\size())
  stringBuffer\append(' Waypoints: ')
  stringBuffer\appendint(self\getWaypointsList()\size())
  stringBuffer\append(' Units: ')
  stringBuffer\appendint(self\getUnitsList()\size())
  return tostring(stringBuffer)
java_overload(AdvancedPlayerOwnedRTSLayers, 'toString', 0)
AdvancedPlayerOwnedRTSLayers.__tostring = (self) ->
  return self\toString()
AdvancedPlayerOwnedRTSLayers.getBuildingList = =>
  return self.buildingList
java_overload(AdvancedPlayerOwnedRTSLayers, 'getBuildingList', 0)
return AdvancedPlayerOwnedRTSLayers

