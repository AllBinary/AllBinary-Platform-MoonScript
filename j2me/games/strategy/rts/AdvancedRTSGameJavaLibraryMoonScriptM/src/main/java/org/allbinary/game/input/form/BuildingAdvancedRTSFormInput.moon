-- 
-- AllBinary Open License Version 1
-- Copyright (c) 2002 AllBinary
-- 
-- By agreeing to this license you and any business entity you represent are
-- legally bound to the AllBinary Open License Version 1 legal agreement.
-- 
-- You may obtain the AllBinary Open License Version 1 legal agreement from
-- AllBinary or the root directory of AllBinary's AllBinary Platform repository.
-- 
-- Created By: Travis Berthelot
-- Generated Code Do Not Modify
-- package org.allbinary.game.input.form
BuildingAdvancedRTSFormInput = {}
package.loaded['org.allbinary.game.input.form.BuildingAdvancedRTSFormInput'] = BuildingAdvancedRTSFormInput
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
AdvancedPlayerOwnedRTSLayers = java_lazy('org.allbinary.game.layer.AdvancedPlayerOwnedRTSLayers')
AdvancedRTSPlayerLayerInterface = java_lazy('org.allbinary.game.layer.AdvancedRTSPlayerLayerInterface')
RTSLayer = java_lazy('org.allbinary.game.layer.RTSLayer')
RTSLayerEvent = java_lazy('org.allbinary.game.layer.RTSLayerEvent')
RTSPlayerLayerInterface = java_lazy('org.allbinary.game.layer.RTSPlayerLayerInterface')
BuildingEventHandler = java_lazy('org.allbinary.game.layer.building.event.BuildingEventHandler')
LocalPlayerBuildingEventHandler = java_lazy('org.allbinary.game.layer.building.event.LocalPlayerBuildingEventHandler')
WaypointCellPositionHistory = java_lazy('org.allbinary.game.layer.waypoint.WaypointCellPositionHistory')
BooleanFactory = java_lazy('org.allbinary.logic.java.bool.BooleanFactory')
Group = java_lazy('org.allbinary.game.identification.Group')
AllBinaryGameLayerManager = java_lazy('org.allbinary.game.layer.AllBinaryGameLayerManager')
NullPathFindingLayer = java_lazy('org.allbinary.game.layer.NullPathFindingLayer')
GameNotificationEvent = java_lazy('org.allbinary.game.layer.hud.event.GameNotificationEvent')
GameNotificationEventHandler = java_lazy('org.allbinary.game.layer.hud.event.GameNotificationEventHandler')
BasicColorFactory = java_lazy('org.allbinary.graphics.color.BasicColorFactory')
AllBinaryLayerManager = java_lazy('org.allbinary.layer.AllBinaryLayerManager')
SmallIntegerSingletonFactory = java_lazy('org.allbinary.logic.math.SmallIntegerSingletonFactory')
ErrorSound = java_lazy('org.allbinary.media.audio.ErrorSound')
BasicGeographicMap = java_lazy('org.allbinary.media.graphics.geography.map.BasicGeographicMap')
GeographicMapCompositeInterface = java_lazy('org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface')
DropCellPositionHistory = java_lazy('org.allbinary.media.graphics.geography.map.drop.DropCellPositionHistory')
BuildingRTSFormInput = require('org.allbinary.game.input.form.BuildingRTSFormInput')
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
BuildingAdvancedRTSFormInput.__index = BuildingAdvancedRTSFormInput
BuildingAdvancedRTSFormInput.className = 'BuildingAdvancedRTSFormInput'
BuildingAdvancedRTSFormInput.javaClassName = 'org.allbinary.game.input.form.BuildingAdvancedRTSFormInput'
setmetatable(BuildingAdvancedRTSFormInput, {__index: BuildingRTSFormInput})
BuildingAdvancedRTSFormInput._init_fields = =>
  if self.atLeastOneHouseGameNotificationEvent == nil
    self.atLeastOneHouseGameNotificationEvent = nil
  self.BUILD_BUILDING_RTS_LAYER_EVENT_pBuildingAdvancedRTSFormInput = RTSLayerEvent.new(NullPathFindingLayer.NULL_PATH_FINDING_LAYER)
  return
BuildingAdvancedRTSFormInput._jinit = (self, groupInterface, isUnitProducer) ->
  java_super_init(BuildingRTSFormInput, self, groupInterface, isUnitProducer)
  BuildingAdvancedRTSFormInput._init_fields(self)
  basicColorFactory = BasicColorFactory.getInstance()
  self.atLeastOneHouseGameNotificationEvent = GameNotificationEvent.new(self, 'Build At Least One House First', SmallIntegerSingletonFactory.getInstance()\getAt(2), basicColorFactory.WHITE, BooleanFactory.getInstance().FALSE)
  return self
BuildingAdvancedRTSFormInput.new = (...) ->
  self = setmetatable({}, BuildingAdvancedRTSFormInput)
  BuildingAdvancedRTSFormInput._jinit(self, ...)
  return self
BuildingAdvancedRTSFormInput.setAllBinaryGameLayerManager = (allBinaryGameLayerManager) =>
  java_super(BuildingRTSFormInput, 'setAllBinaryGameLayerManager', 1)(self, allBinaryGameLayerManager)
  geographicMapCompositeInterface = allBinaryGameLayerManager
  geographicMapInterface = geographicMapCompositeInterface\getGeographicMapInterface()[1]
  self.atLeastOneHouseGameNotificationEvent\setBasicColorP(geographicMapInterface\getForegroundBasicColor())
  return
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryGameLayerManager'))
  java_overload(BuildingAdvancedRTSFormInput, 'setAllBinaryGameLayerManager', 1, jm_fn_3, 'ClassOrInterfaceType:AllBinaryGameLayerManager')
BuildingAdvancedRTSFormInput.isPositionBlocked = =>
  if DropCellPositionHistory.getInstance()\isCellPositionWithDrop(self\getSelectedGeographicCellPosition()) or WaypointCellPositionHistory.getInstance()\isCellPositionWithDrop(self\getSelectedGeographicCellPosition())
    return true
  else
    return false
  return
java_overload(BuildingAdvancedRTSFormInput, 'isPositionBlocked', 0, nil, '')
BuildingAdvancedRTSFormInput.isBuildAttemptValid = (rtsPlayerLayerInterface, layerInterface) =>
  advancedRTSPlayerLayerInterface = rtsPlayerLayerInterface
  advancedPlayerOwnedRTSLayers = advancedRTSPlayerLayerInterface\getAdvancedPlayerOwnedRTSLayers()
  totalHouses = advancedPlayerOwnedRTSLayers\getHouseList()\size()
  if totalHouses < 1 and ((string.find(layerInterface\getName(), ' House', 1, true) or 0) - 1) < 0
    rtsPlayerLayerInterface\add(ErrorSound.getInstance())
    if not (rtsPlayerLayerInterface\implmentsArtificialIntelligenceCompositeInterface())
      GameNotificationEventHandler.getInstance()\fireEvent(self.atLeastOneHouseGameNotificationEvent)
    return false
  return java_super(BuildingRTSFormInput, 'isBuildAttemptValid', 2)(self, rtsPlayerLayerInterface, layerInterface)
do
  jm_fn_4 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or java_is(java_a1, 'RTSPlayerLayerInterface')) and (java_a2 == nil or java_is(java_a2, 'RTSLayer'))
  java_overload(BuildingAdvancedRTSFormInput, 'isBuildAttemptValid', 2, jm_fn_4, 'ClassOrInterfaceType:RTSPlayerLayerInterface,ClassOrInterfaceType:RTSLayer')
BuildingAdvancedRTSFormInput.add = (rtsPlayerLayerInterface, layerManager, layerInterface) =>
  self.BUILD_BUILDING_RTS_LAYER_EVENT_pBuildingAdvancedRTSFormInput\setRtsLayer(layerInterface)
  BuildingEventHandler.getInstance()\fireEvent(self.BUILD_BUILDING_RTS_LAYER_EVENT_pBuildingAdvancedRTSFormInput)
  if (rtsPlayerLayerInterface)\isLocalPlayer()
    LocalPlayerBuildingEventHandler.getInstance()\fireEvent(self.BUILD_BUILDING_RTS_LAYER_EVENT_pBuildingAdvancedRTSFormInput)
  java_super(BuildingRTSFormInput, 'add', 3)(self, rtsPlayerLayerInterface, layerManager, layerInterface)
  return
do
  jm_fn_5 = (java_a1, java_a2, java_a3) ->
    return true and (java_a1 == nil or java_is(java_a1, 'RTSPlayerLayerInterface')) and (java_a2 == nil or java_is(java_a2, 'AllBinaryLayerManager')) and (java_a3 == nil or java_is(java_a3, 'RTSLayer'))
  java_overload(BuildingAdvancedRTSFormInput, 'add', 3, jm_fn_5, 'ClassOrInterfaceType:RTSPlayerLayerInterface,ClassOrInterfaceType:AllBinaryLayerManager,ClassOrInterfaceType:RTSLayer')
return BuildingAdvancedRTSFormInput

