-- 
-- AllBinary Open License Version 1
-- Copyright (c) 2003 AllBinary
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
-- package org.allbinary.game.input.form
BuildingRTSFormInput = {}
package.loaded['org.allbinary.game.input.form.BuildingRTSFormInput'] = BuildingRTSFormInput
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
RTSPlayerGameInput = java_lazy('org.allbinary.game.input.RTSPlayerGameInput')
DemoLockedWithCostLayerInterfaceFactoryInterface = java_lazy('org.allbinary.game.layer.DemoLockedWithCostLayerInterfaceFactoryInterface')
GeographicMapCellPositionAreaBase = java_lazy('org.allbinary.game.layer.GeographicMapCellPositionAreaBase')
RTSGameStrings = java_lazy('org.allbinary.game.layer.RTSGameStrings')
RTSLayer = java_lazy('org.allbinary.game.layer.RTSLayer')
RTSPlayerLayerInterface = java_lazy('org.allbinary.game.layer.RTSPlayerLayerInterface')
Capital = java_lazy('org.allbinary.game.layer.capital.Capital')
LayerInterfaceFactoryImageItem = java_lazy('org.allbinary.game.layer.item.LayerInterfaceFactoryImageItem')
ABCustomItem = java_lazy('org.allbinary.graphics.form.item.ABCustomItem')
BuildingSound = java_lazy('org.allbinary.media.audio.BuildingSound')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
BooleanFactory = java_lazy('org.allbinary.logic.java.bool.BooleanFactory')
LockedFeatureNotificationUtil = java_lazy('org.allbinary.logic.system.security.licensing.LockedFeatureNotificationUtil')
LockedUtil = java_lazy('org.allbinary.logic.system.security.licensing.LockedUtil')
Group = java_lazy('org.allbinary.game.identification.Group')
AllBinaryGameLayerManager = java_lazy('org.allbinary.game.layer.AllBinaryGameLayerManager')
GameNotificationEvent = java_lazy('org.allbinary.game.layer.hud.event.GameNotificationEvent')
GameNotificationEventHandler = java_lazy('org.allbinary.game.layer.hud.event.GameNotificationEventHandler')
CollidableDestroyableDamageableLayer = java_lazy('org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer')
GPoint = java_lazy('org.allbinary.graphics.GPoint')
BasicColorFactory = java_lazy('org.allbinary.graphics.color.BasicColorFactory')
AllBinaryLayerManager = java_lazy('org.allbinary.layer.AllBinaryLayerManager')
SmallIntegerSingletonFactory = java_lazy('org.allbinary.logic.math.SmallIntegerSingletonFactory')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
ErrorSound = java_lazy('org.allbinary.media.audio.ErrorSound')
BasicGeographicMap = java_lazy('org.allbinary.media.graphics.geography.map.BasicGeographicMap')
GeographicMapCellPosition = java_lazy('org.allbinary.media.graphics.geography.map.GeographicMapCellPosition')
GeographicMapCellType = java_lazy('org.allbinary.media.graphics.geography.map.GeographicMapCellType')
GeographicMapCompositeInterface = java_lazy('org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface')
SimpleGeographicMapCellPositionFactory = java_lazy('org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory')
DropCellPositionHistory = java_lazy('org.allbinary.media.graphics.geography.map.drop.DropCellPositionHistory')
RaceTrackGeographicMapCellTypeFactory = java_lazy('org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMapCellTypeFactory')
RTSFormInput = require('org.allbinary.game.input.form.RTSFormInput')
local java_exception
java_exception = (className, message, cause) ->
  if cause == nil and type(message) == 'table'
    cause = message
    message = tostring(message)
  exception = {className: className, message: message, cause: cause}
  exception.getMessage = =>
    return self.message
  exception.getCause = =>
    return self.cause
  exception.printStackTrace = =>
    print(debug.traceback(tostring(self)))
    return
  jm_fn_3 = (self) ->
    if self.message != nil
      return tostring(self.message)
    return self.className
  return setmetatable(exception, {__tostring: jm_fn_3})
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
BuildingRTSFormInput.__index = BuildingRTSFormInput
BuildingRTSFormInput.className = 'BuildingRTSFormInput'
BuildingRTSFormInput.javaClassName = 'org.allbinary.game.input.form.BuildingRTSFormInput'
setmetatable(BuildingRTSFormInput, {__index: RTSFormInput})
BuildingRTSFormInput._init_fields = =>
  if self.isUnitProducer_pBuildingRTSFormInput == nil
    self.isUnitProducer_pBuildingRTSFormInput = false
  if self.buildOnPathGameNotificationEvent_pBuildingRTSFormInput == nil
    self.buildOnPathGameNotificationEvent_pBuildingRTSFormInput = nil
  if self.spotTakenGameNotificationEvent_pBuildingRTSFormInput == nil
    self.spotTakenGameNotificationEvent_pBuildingRTSFormInput = nil
  if self.selectBuildSpotGameNotificationEvent_pBuildingRTSFormInput == nil
    self.selectBuildSpotGameNotificationEvent_pBuildingRTSFormInput = nil
  if self.roadCollisionGameNotificationEvent_pBuildingRTSFormInput == nil
    self.roadCollisionGameNotificationEvent_pBuildingRTSFormInput = nil
  if self.noMoneyGameNotificationEvent_pBuildingRTSFormInput == nil
    self.noMoneyGameNotificationEvent_pBuildingRTSFormInput = nil
  if self.buildingCollisionGameNotificationEvent_pBuildingRTSFormInput == nil
    self.buildingCollisionGameNotificationEvent_pBuildingRTSFormInput = nil
  if self.structureToCloseCollisionGameNotificationEvent_pBuildingRTSFormInput == nil
    self.structureToCloseCollisionGameNotificationEvent_pBuildingRTSFormInput = nil
  if self.buildingGameNotificationEvent_pBuildingRTSFormInput == nil
    self.buildingGameNotificationEvent_pBuildingRTSFormInput = nil
  if self.mapEdgeGameNotificationEvent_pBuildingRTSFormInput == nil
    self.mapEdgeGameNotificationEvent_pBuildingRTSFormInput = nil
  self.dropCellPositionHistory_pBuildingRTSFormInput = DropCellPositionHistory.getInstance()
  return
BuildingRTSFormInput._jinit = (self, groupInterface, isUnitProducer) ->
  java_super_init(RTSFormInput, self, groupInterface)
  BuildingRTSFormInput._init_fields(self)
  self.isUnitProducer_pBuildingRTSFormInput = isUnitProducer
  smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance()
  basicColorFactory = BasicColorFactory.getInstance()
  self.buildOnPathGameNotificationEvent_pBuildingRTSFormInput = GameNotificationEvent.new(self, RTSGameStrings.getInstance().BUILD_ON_PATH, smallIntegerSingletonFactory\getAt(2), basicColorFactory.PINK, BooleanFactory.getInstance().FALSE)
  self.spotTakenGameNotificationEvent_pBuildingRTSFormInput = GameNotificationEvent.new(self, RTSGameStrings.getInstance().SPOT_TAKEN, smallIntegerSingletonFactory\getAt(2), basicColorFactory.PINK, BooleanFactory.getInstance().FALSE)
  self.selectBuildSpotGameNotificationEvent_pBuildingRTSFormInput = GameNotificationEvent.new(self, RTSGameStrings.getInstance().SELECT_BUILD_SPOT, smallIntegerSingletonFactory\getAt(2), basicColorFactory.PINK, BooleanFactory.getInstance().FALSE)
  self.roadCollisionGameNotificationEvent_pBuildingRTSFormInput = GameNotificationEvent.new(self, RTSGameStrings.getInstance().ROAD_COLLISION, smallIntegerSingletonFactory\getAt(2), basicColorFactory.PINK, BooleanFactory.getInstance().FALSE)
  self.noMoneyGameNotificationEvent_pBuildingRTSFormInput = GameNotificationEvent.new(self, RTSGameStrings.getInstance().NO_MONEY, smallIntegerSingletonFactory\getAt(2), basicColorFactory.PINK, BooleanFactory.getInstance().FALSE)
  self.buildingCollisionGameNotificationEvent_pBuildingRTSFormInput = GameNotificationEvent.new(self, RTSGameStrings.getInstance().BUILDING_COLLISION, smallIntegerSingletonFactory\getAt(2), basicColorFactory.PINK, BooleanFactory.getInstance().FALSE)
  self.structureToCloseCollisionGameNotificationEvent_pBuildingRTSFormInput = GameNotificationEvent.new(self, RTSGameStrings.getInstance().STRUCTURE_TO_CLOSE, smallIntegerSingletonFactory\getAt(2), basicColorFactory.PINK, BooleanFactory.getInstance().FALSE)
  self.buildingGameNotificationEvent_pBuildingRTSFormInput = GameNotificationEvent.new(self, RTSGameStrings.getInstance().BUILDING, smallIntegerSingletonFactory\getAt(2), basicColorFactory.PINK, BooleanFactory.getInstance().FALSE)
  self.mapEdgeGameNotificationEvent_pBuildingRTSFormInput = GameNotificationEvent.new(self, RTSGameStrings.getInstance().MAP_EDGE, smallIntegerSingletonFactory\getAt(2), basicColorFactory.PINK, BooleanFactory.getInstance().FALSE)
  return self
BuildingRTSFormInput.new = (...) ->
  self = setmetatable({}, BuildingRTSFormInput)
  BuildingRTSFormInput._jinit(self, ...)
  return self
BuildingRTSFormInput.setAllBinaryGameLayerManager = (allBinaryGameLayerManager) =>
  java_super(RTSFormInput, 'setAllBinaryGameLayerManager', 1)(self, allBinaryGameLayerManager)
  geographicMapCompositeInterface = allBinaryGameLayerManager
  geographicMapInterface = geographicMapCompositeInterface\getGeographicMapInterface()[1]
  self.buildOnPathGameNotificationEvent_pBuildingRTSFormInput\setBasicColorP(geographicMapInterface\getForegroundBasicColor())
  self.spotTakenGameNotificationEvent_pBuildingRTSFormInput\setBasicColorP(geographicMapInterface\getForegroundBasicColor())
  self.selectBuildSpotGameNotificationEvent_pBuildingRTSFormInput\setBasicColorP(geographicMapInterface\getForegroundBasicColor())
  self.roadCollisionGameNotificationEvent_pBuildingRTSFormInput\setBasicColorP(geographicMapInterface\getForegroundBasicColor())
  self.noMoneyGameNotificationEvent_pBuildingRTSFormInput\setBasicColorP(geographicMapInterface\getForegroundBasicColor())
  self.buildingCollisionGameNotificationEvent_pBuildingRTSFormInput\setBasicColorP(geographicMapInterface\getForegroundBasicColor())
  self.structureToCloseCollisionGameNotificationEvent_pBuildingRTSFormInput\setBasicColorP(geographicMapInterface\getForegroundBasicColor())
  self.buildingGameNotificationEvent_pBuildingRTSFormInput\setBasicColorP(geographicMapInterface\getForegroundBasicColor())
  self.mapEdgeGameNotificationEvent_pBuildingRTSFormInput\setBasicColorP(geographicMapInterface\getForegroundBasicColor())
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryGameLayerManager'))
  java_overload(BuildingRTSFormInput, 'setAllBinaryGameLayerManager', 1, jm_fn_4, 'ClassOrInterfaceType:AllBinaryGameLayerManager')
BuildingRTSFormInput.processGameSpecific = (associatedRtsLayer, rtsPlayerLayerInterface, layerManager, item, itemIndex) =>
  java_super(RTSFormInput, 'process', 1)(self, layerManager)
  self\buildFromMotionInput(rtsPlayerLayerInterface, layerManager, item, itemIndex)
  return
do
  jm_fn_5 = (java_a1, java_a2, java_a3, java_a4, java_a5) ->
    return true and (java_a1 == nil or java_is(java_a1, 'CollidableDestroyableDamageableLayer')) and (java_a2 == nil or java_is(java_a2, 'RTSPlayerLayerInterface')) and (java_a3 == nil or java_is(java_a3, 'AllBinaryLayerManager')) and (java_a4 == nil or java_is(java_a4, 'ABCustomItem')) and type(java_a5) == 'number'
  java_overload(BuildingRTSFormInput, 'processGameSpecific', 5, jm_fn_5, 'ClassOrInterfaceType:CollidableDestroyableDamageableLayer,ClassOrInterfaceType:RTSPlayerLayerInterface,ClassOrInterfaceType:AllBinaryLayerManager,ClassOrInterfaceType:ABCustomItem,INT:')
BuildingRTSFormInput.isPositionBlocked = =>
  return self.dropCellPositionHistory_pBuildingRTSFormInput\isCellPositionWithDrop(self\getSelectedGeographicCellPosition())
java_overload(BuildingRTSFormInput, 'isPositionBlocked', 0, nil, '')
BuildingRTSFormInput.isDemoLocked = (item) =>
  factoryItem = item
  layerInterfaceFactoryInterface = factoryItem\getLayerInterfaceFactoryInterface()
  if LockedUtil.getInstance()\isLocked() and layerInterfaceFactoryInterface\isDemoLocked()
    return true
  else
    return false
  return
do
  jm_fn_6 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ABCustomItem'))
  java_overload(BuildingRTSFormInput, 'isDemoLocked', 1, jm_fn_6, 'ClassOrInterfaceType:ABCustomItem')
BuildingRTSFormInput.buildFromMotionInput = (rtsPlayerLayerInterface, layerManager, item, itemIndex) =>
  commonStrings = CommonStrings.getInstance()
  self.logUtil\putF(commonStrings.START, self, 'buildFromMotionInput')
  if rawequal(layerManager, nil)
    error(require('java.lang.RuntimeException').new(), 0)
  geographicMapCompositeInterface = layerManager
  geographicMapInterface = geographicMapCompositeInterface\getGeographicMapInterface()[1]
  if self\isDemoLocked(item)
    rtsPlayerLayerInterface\add(ErrorSound.getInstance())
    LockedFeatureNotificationUtil.getInstance()\fireWithColor(geographicMapInterface\getForegroundBasicColor())
    return
  geographicMapCellPosition = self\getSelectedGeographicCellPosition()
  if not rawequal(geographicMapCellPosition, SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)
    if not (self\isPositionBlocked())
      geographicMapCellType = geographicMapInterface\getCellTypeAt(geographicMapCellPosition)
      raceTrackGeographicMapCellTypeFactory = geographicMapInterface\getGeographicMapCellTypeFactory()
      if not (raceTrackGeographicMapCellTypeFactory\isPath(geographicMapCellType))
        if rawequal(self.newUnconstructedRTSLayerInterfaceArray[itemIndex + 1], CollidableDestroyableDamageableLayer.getNullInstance())
          self.newUnconstructedRTSLayerInterfaceArray[itemIndex + 1] = self\getInstance(layerManager, item, geographicMapCellPosition)
        else
          positionedLayer = self.newUnconstructedRTSLayerInterfaceArray[itemIndex + 1]
          cellPoint = geographicMapCellPosition\getPoint()
          positionedLayer\setPosition(cellPoint\getX(), cellPoint\getY(), cellPoint\getZ())
          positionedLayer.geographicMapCellPositionAreaBase\update(geographicMapInterface)
        rtsLayer = self.newUnconstructedRTSLayerInterfaceArray[itemIndex + 1]
        self\attemptBuild(rtsPlayerLayerInterface, layerManager, rtsLayer, itemIndex)
      else
        rtsPlayerLayerInterface\add(ErrorSound.getInstance())
        if not (rtsPlayerLayerInterface\implmentsArtificialIntelligenceCompositeInterface())
          GameNotificationEventHandler.getInstance()\fireEvent(self.buildOnPathGameNotificationEvent_pBuildingRTSFormInput)
    else
      rtsPlayerLayerInterface\add(ErrorSound.getInstance())
      if not (rtsPlayerLayerInterface\implmentsArtificialIntelligenceCompositeInterface())
        GameNotificationEventHandler.getInstance()\fireEvent(self.spotTakenGameNotificationEvent_pBuildingRTSFormInput)
  else
    rtsPlayerLayerInterface\add(ErrorSound.getInstance())
    if not (rtsPlayerLayerInterface\implmentsArtificialIntelligenceCompositeInterface())
      GameNotificationEventHandler.getInstance()\fireEvent(self.selectBuildSpotGameNotificationEvent_pBuildingRTSFormInput)
  return
do
  jm_fn_7 = (java_a1, java_a2, java_a3, java_a4) ->
    return true and (java_a1 == nil or java_is(java_a1, 'RTSPlayerLayerInterface')) and (java_a2 == nil or java_is(java_a2, 'AllBinaryLayerManager')) and (java_a3 == nil or java_is(java_a3, 'ABCustomItem')) and type(java_a4) == 'number'
  java_overload(BuildingRTSFormInput, 'buildFromMotionInput', 4, jm_fn_7, 'ClassOrInterfaceType:RTSPlayerLayerInterface,ClassOrInterfaceType:AllBinaryLayerManager,ClassOrInterfaceType:ABCustomItem,INT:')
BuildingRTSFormInput.attemptBuild = (rtsPlayerLayerInterface, layerManager, layerInterface, itemIndex) =>
  self.logUtil\putF(require('allbinary_java').to_string(StringMaker.new()\append('Layer: ')\append(StringUtil.getInstance()\toString(layerInterface))), self, 'attemptBuild')
  geographicMapCellPositionArea = layerInterface.geographicMapCellPositionAreaBase
  occupyList = geographicMapCellPositionArea\getOccupyingGeographicMapCellPositionList()
  if not (self\isBuildAttemptValid(rtsPlayerLayerInterface, layerInterface))
    return false
  geographicMapCellType = nil
  for index = occupyList\size() - 1, 0, -1
    geographicMapCompositeInterface = layerManager
    geographicMapInterface = geographicMapCompositeInterface\getGeographicMapInterface()[1]
    geographicMapCellType = geographicMapInterface\getCellTypeAt(occupyList\get(index))
    raceTrackGeographicMapCellTypeFactory = geographicMapInterface\getGeographicMapCellTypeFactory()
    if raceTrackGeographicMapCellTypeFactory\isPath(geographicMapCellType)
      rtsPlayerLayerInterface\add(ErrorSound.getInstance())
      if not (rtsPlayerLayerInterface\implmentsArtificialIntelligenceCompositeInterface())
        GameNotificationEventHandler.getInstance()\fireEvent(self.roadCollisionGameNotificationEvent_pBuildingRTSFormInput)
      return false
  cost = layerInterface\getCost()
  capital = rtsPlayerLayerInterface\getCapital()
  stringBuffer = StringMaker.new()
  stringBuffer\append('Trying to Build: ')
  stringBuffer\append(layerInterface\getName())
  stringBuffer\append(' for: $')
  stringBuffer\appendint(cost)
  stringBuffer\append(' with ')
  stringBuffer\appendint(capital\getTotalMoney())
  self.logUtil\putF(require('allbinary_java').to_string(stringBuffer), self, 'attemptBuild')
  if cost <= capital\getTotalMoney()
    layerInterface\construct(rtsPlayerLayerInterface)
    self.newUnconstructedRTSLayerInterfaceArray[itemIndex + 1] = CollidableDestroyableDamageableLayer.getNullInstance()
    capital\removeMoney(cost)
    self\add(rtsPlayerLayerInterface, layerManager, layerInterface)
    return true
  else
    rtsPlayerLayerInterface\add(ErrorSound.getInstance())
    if not (rtsPlayerLayerInterface\implmentsArtificialIntelligenceCompositeInterface())
      GameNotificationEventHandler.getInstance()\fireEvent(self.noMoneyGameNotificationEvent_pBuildingRTSFormInput)
    return false
  return
do
  jm_fn_8 = (java_a1, java_a2, java_a3, java_a4) ->
    return true and (java_a1 == nil or java_is(java_a1, 'RTSPlayerLayerInterface')) and (java_a2 == nil or java_is(java_a2, 'AllBinaryLayerManager')) and (java_a3 == nil or java_is(java_a3, 'RTSLayer')) and type(java_a4) == 'number'
  java_overload(BuildingRTSFormInput, 'attemptBuild', 4, jm_fn_8, 'ClassOrInterfaceType:RTSPlayerLayerInterface,ClassOrInterfaceType:AllBinaryLayerManager,ClassOrInterfaceType:RTSLayer,INT:')
BuildingRTSFormInput.isBuildAttemptValid = (rtsPlayerLayerInterface, layerInterface) =>
  geographicMapCellPositionArea = layerInterface.geographicMapCellPositionAreaBase
  occupyList = geographicMapCellPositionArea\getOccupyingGeographicMapCellPositionList()
  if self.dropCellPositionHistory_pBuildingRTSFormInput\anyCellPositionWithDrop(occupyList)
    rtsPlayerLayerInterface\add(ErrorSound.getInstance())
    if not (rtsPlayerLayerInterface\implmentsArtificialIntelligenceCompositeInterface())
      GameNotificationEventHandler.getInstance()\fireEvent(self.buildingCollisionGameNotificationEvent_pBuildingRTSFormInput)
    return false
  if self.isUnitProducer_pBuildingRTSFormInput and self.dropCellPositionHistory_pBuildingRTSFormInput\anyCellPositionWithDrop(geographicMapCellPositionArea\getSurroundingGeographicMapCellPositionList())
    rtsPlayerLayerInterface\add(ErrorSound.getInstance())
    if not (rtsPlayerLayerInterface\implmentsArtificialIntelligenceCompositeInterface())
      GameNotificationEventHandler.getInstance()\fireEvent(self.structureToCloseCollisionGameNotificationEvent_pBuildingRTSFormInput)
    return false
  else
    if self\isSurroundingCellsOffMap(layerInterface)
      rtsPlayerLayerInterface\add(ErrorSound.getInstance())
      if not (rtsPlayerLayerInterface\implmentsArtificialIntelligenceCompositeInterface())
        GameNotificationEventHandler.getInstance()\fireEvent(self.mapEdgeGameNotificationEvent_pBuildingRTSFormInput)
      return false
  return true
do
  jm_fn_9 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or java_is(java_a1, 'RTSPlayerLayerInterface')) and (java_a2 == nil or java_is(java_a2, 'RTSLayer'))
  java_overload(BuildingRTSFormInput, 'isBuildAttemptValid', 2, jm_fn_9, 'ClassOrInterfaceType:RTSPlayerLayerInterface,ClassOrInterfaceType:RTSLayer')
BuildingRTSFormInput.add = (rtsPlayerLayerInterface, layerManager, layerInterface) =>
  geographicMapCellPositionArea = layerInterface.geographicMapCellPositionAreaBase
  occupyList = geographicMapCellPositionArea\getOccupyingGeographicMapCellPositionList()
  self.dropCellPositionHistory_pBuildingRTSFormInput\addAll(occupyList, layerInterface)
  rtsPlayerGameInput = rtsPlayerLayerInterface\getPlayerGameInput()
  rtsPlayerGameInput\setSelectedRTSLayer(layerInterface, self\getSelectedGeographicCellPosition())
  layerManager\append(layerInterface)
  rtsPlayerLayerInterface\add(BuildingSound.getInstance())
  if not (rtsPlayerLayerInterface\implmentsArtificialIntelligenceCompositeInterface())
    GameNotificationEventHandler.getInstance()\fireEvent(self.buildingGameNotificationEvent_pBuildingRTSFormInput)
  return
do
  jm_fn_10 = (java_a1, java_a2, java_a3) ->
    return true and (java_a1 == nil or java_is(java_a1, 'RTSPlayerLayerInterface')) and (java_a2 == nil or java_is(java_a2, 'AllBinaryLayerManager')) and (java_a3 == nil or java_is(java_a3, 'RTSLayer'))
  java_overload(BuildingRTSFormInput, 'add', 3, jm_fn_10, 'ClassOrInterfaceType:RTSPlayerLayerInterface,ClassOrInterfaceType:AllBinaryLayerManager,ClassOrInterfaceType:RTSLayer')
BuildingRTSFormInput.isSurroundingCellsOffMap = (layerInterface) =>
  geographicMapCellPositionArea = layerInterface.geographicMapCellPositionAreaBase
  occupyList = geographicMapCellPositionArea\getOccupyingGeographicMapCellPositionList()
  surroundList = geographicMapCellPositionArea\getSurroundingGeographicMapCellPositionList()
  occupySize = occupyList\size()
  surroundSize = surroundList\size()
  stringBuffer = StringMaker.new()
  stringBuffer\append('occupySize: ')
  stringBuffer\appendint(occupySize)
  stringBuffer\append(' surroundSize: ')
  stringBuffer\appendint(surroundSize)
  stringBuffer\append(' surroundList: ')
  stringBuffer\append(StringUtil.getInstance()\toString(surroundList))
  self.logUtil\putF(require('allbinary_java').to_string(stringBuffer), self, 'isSurroundingCellsOffMap')
  isSurroundOffMap = false
  if rawequal(occupySize, 1) and (not rawequal(surroundSize, 8))
    isSurroundOffMap = true
  elseif rawequal(occupySize, 4) and (not rawequal(surroundSize, 12))
    isSurroundOffMap = true
  if rawequal(occupySize, 0) or isSurroundOffMap
    return true
  else
    return false
  return
do
  jm_fn_11 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'RTSLayer'))
  java_overload(BuildingRTSFormInput, 'isSurroundingCellsOffMap', 1, jm_fn_11, 'ClassOrInterfaceType:RTSLayer')
return BuildingRTSFormInput

