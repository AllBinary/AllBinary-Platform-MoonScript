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
AdvancedPlayerOwnedRTSLayers.__index = AdvancedPlayerOwnedRTSLayers
AdvancedPlayerOwnedRTSLayers.className = 'AdvancedPlayerOwnedRTSLayers'
AdvancedPlayerOwnedRTSLayers.javaClassName = 'org.allbinary.game.layer.AdvancedPlayerOwnedRTSLayers'
setmetatable(AdvancedPlayerOwnedRTSLayers, {__index: PlayerOwnedRTSLayers})
AdvancedPlayerOwnedRTSLayers._init_fields = =>
  self.unitsList_pAdvancedPlayerOwnedRTSLayers = BasicArrayListD.new()
  self.waypointsList_pAdvancedPlayerOwnedRTSLayers = BasicArrayListD.new()
  self.buildingList_pAdvancedPlayerOwnedRTSLayers = BasicArrayListD.new()
  self.baseList_pAdvancedPlayerOwnedRTSLayers = BasicArrayListD.new()
  self.garrisonList_pAdvancedPlayerOwnedRTSLayers = BasicArrayListD.new()
  self.houseList_pAdvancedPlayerOwnedRTSLayers = BasicArrayListD.new()
  self.labList_pAdvancedPlayerOwnedRTSLayers = BasicArrayListD.new()
  self.factoryList_pAdvancedPlayerOwnedRTSLayers = BasicArrayListD.new()
  return
AdvancedPlayerOwnedRTSLayers._jinit = (self) ->
  java_super_init(PlayerOwnedRTSLayers, self)
  AdvancedPlayerOwnedRTSLayers._init_fields(self)
  return self
AdvancedPlayerOwnedRTSLayers.new = ->
  return AdvancedPlayerOwnedRTSLayers._jinit(setmetatable({}, AdvancedPlayerOwnedRTSLayers))
AdvancedPlayerOwnedRTSLayers.addUnit = (rtsLayer) =>
  self.unitsList_pAdvancedPlayerOwnedRTSLayers\add(rtsLayer)
  self.rtsLayerList\add(rtsLayer)
  return
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'RTSLayer'))
  java_overload(AdvancedPlayerOwnedRTSLayers, 'addUnit', 1, jm_fn_3, 'ClassOrInterfaceType:RTSLayer')
AdvancedPlayerOwnedRTSLayers.addWaypoint = (rtsLayer) =>
  self.waypointsList_pAdvancedPlayerOwnedRTSLayers\add(rtsLayer)
  self.rtsLayerList\add(rtsLayer)
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'RTSLayer'))
  java_overload(AdvancedPlayerOwnedRTSLayers, 'addWaypoint', 1, jm_fn_4, 'ClassOrInterfaceType:RTSLayer')
AdvancedPlayerOwnedRTSLayers.addBase = (rtsLayer) =>
  self.baseList_pAdvancedPlayerOwnedRTSLayers\add(rtsLayer)
  self.buildingList_pAdvancedPlayerOwnedRTSLayers\add(rtsLayer)
  self.rtsLayerList\add(rtsLayer)
  return
do
  jm_fn_5 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'RTSLayer'))
  java_overload(AdvancedPlayerOwnedRTSLayers, 'addBase', 1, jm_fn_5, 'ClassOrInterfaceType:RTSLayer')
AdvancedPlayerOwnedRTSLayers.addGarrison = (rtsLayer) =>
  self.garrisonList_pAdvancedPlayerOwnedRTSLayers\add(rtsLayer)
  self.buildingList_pAdvancedPlayerOwnedRTSLayers\add(rtsLayer)
  self.rtsLayerList\add(rtsLayer)
  return
do
  jm_fn_6 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'RTSLayer'))
  java_overload(AdvancedPlayerOwnedRTSLayers, 'addGarrison', 1, jm_fn_6, 'ClassOrInterfaceType:RTSLayer')
AdvancedPlayerOwnedRTSLayers.addHouse = (rtsLayer) =>
  self.houseList_pAdvancedPlayerOwnedRTSLayers\add(rtsLayer)
  self.buildingList_pAdvancedPlayerOwnedRTSLayers\add(rtsLayer)
  self.rtsLayerList\add(rtsLayer)
  return
do
  jm_fn_7 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'RTSLayer'))
  java_overload(AdvancedPlayerOwnedRTSLayers, 'addHouse', 1, jm_fn_7, 'ClassOrInterfaceType:RTSLayer')
AdvancedPlayerOwnedRTSLayers.addLab = (rtsLayer) =>
  self.labList_pAdvancedPlayerOwnedRTSLayers\add(rtsLayer)
  self.buildingList_pAdvancedPlayerOwnedRTSLayers\add(rtsLayer)
  self.rtsLayerList\add(rtsLayer)
  return
do
  jm_fn_8 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'RTSLayer'))
  java_overload(AdvancedPlayerOwnedRTSLayers, 'addLab', 1, jm_fn_8, 'ClassOrInterfaceType:RTSLayer')
AdvancedPlayerOwnedRTSLayers.addFactory = (rtsLayer) =>
  self.factoryList_pAdvancedPlayerOwnedRTSLayers\add(rtsLayer)
  self.buildingList_pAdvancedPlayerOwnedRTSLayers\add(rtsLayer)
  self.rtsLayerList\add(rtsLayer)
  return
do
  jm_fn_9 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'RTSLayer'))
  java_overload(AdvancedPlayerOwnedRTSLayers, 'addFactory', 1, jm_fn_9, 'ClassOrInterfaceType:RTSLayer')
AdvancedPlayerOwnedRTSLayers.removeUnit = (gameLayer) =>
  self.unitsList_pAdvancedPlayerOwnedRTSLayers\remove(gameLayer)
  self.rtsLayerList\remove(gameLayer)
  return
do
  jm_fn_10 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryGameLayer'))
  java_overload(AdvancedPlayerOwnedRTSLayers, 'removeUnit', 1, jm_fn_10, 'ClassOrInterfaceType:AllBinaryGameLayer')
AdvancedPlayerOwnedRTSLayers.removeWaypoint = (gameLayer) =>
  self.waypointsList_pAdvancedPlayerOwnedRTSLayers\remove(gameLayer)
  self.rtsLayerList\remove(gameLayer)
  return
do
  jm_fn_11 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryGameLayer'))
  java_overload(AdvancedPlayerOwnedRTSLayers, 'removeWaypoint', 1, jm_fn_11, 'ClassOrInterfaceType:AllBinaryGameLayer')
AdvancedPlayerOwnedRTSLayers.getUnitsList = =>
  return self.unitsList_pAdvancedPlayerOwnedRTSLayers
java_overload(AdvancedPlayerOwnedRTSLayers, 'getUnitsList', 0, nil, '')
AdvancedPlayerOwnedRTSLayers.getWaypointsList = =>
  return self.waypointsList_pAdvancedPlayerOwnedRTSLayers
java_overload(AdvancedPlayerOwnedRTSLayers, 'getWaypointsList', 0, nil, '')
AdvancedPlayerOwnedRTSLayers.getBaseList = =>
  return self.baseList_pAdvancedPlayerOwnedRTSLayers
java_overload(AdvancedPlayerOwnedRTSLayers, 'getBaseList', 0, nil, '')
AdvancedPlayerOwnedRTSLayers.getGarrisonList = =>
  return self.garrisonList_pAdvancedPlayerOwnedRTSLayers
java_overload(AdvancedPlayerOwnedRTSLayers, 'getGarrisonList', 0, nil, '')
AdvancedPlayerOwnedRTSLayers.getHouseList = =>
  return self.houseList_pAdvancedPlayerOwnedRTSLayers
java_overload(AdvancedPlayerOwnedRTSLayers, 'getHouseList', 0, nil, '')
AdvancedPlayerOwnedRTSLayers.getLabList = =>
  return self.labList_pAdvancedPlayerOwnedRTSLayers
java_overload(AdvancedPlayerOwnedRTSLayers, 'getLabList', 0, nil, '')
AdvancedPlayerOwnedRTSLayers.getFactoryList = =>
  return self.factoryList_pAdvancedPlayerOwnedRTSLayers
java_overload(AdvancedPlayerOwnedRTSLayers, 'getFactoryList', 0, nil, '')
AdvancedPlayerOwnedRTSLayers.getTotalBuildings = =>
  return (((self.baseList_pAdvancedPlayerOwnedRTSLayers\size() + self.garrisonList_pAdvancedPlayerOwnedRTSLayers\size() + self.houseList_pAdvancedPlayerOwnedRTSLayers\size() + self.labList_pAdvancedPlayerOwnedRTSLayers\size() + self.factoryList_pAdvancedPlayerOwnedRTSLayers\size()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
java_overload(AdvancedPlayerOwnedRTSLayers, 'getTotalBuildings', 0, nil, '')
AdvancedPlayerOwnedRTSLayers.removeBuilding = (layerInterface) =>
  self.buildingList_pAdvancedPlayerOwnedRTSLayers\add(layerInterface)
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
  java_overload(AdvancedPlayerOwnedRTSLayers, 'removeBuilding', 1, jm_fn_12, 'ClassOrInterfaceType:AllBinaryGameLayer')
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
  return require('allbinary_java').to_string(stringBuffer)
java_overload(AdvancedPlayerOwnedRTSLayers, 'toString', 0, nil, '')
AdvancedPlayerOwnedRTSLayers.__tostring = (self) ->
  return self\toString()
AdvancedPlayerOwnedRTSLayers.getBuildingList = =>
  return self.buildingList_pAdvancedPlayerOwnedRTSLayers
java_overload(AdvancedPlayerOwnedRTSLayers, 'getBuildingList', 0, nil, '')
return AdvancedPlayerOwnedRTSLayers

