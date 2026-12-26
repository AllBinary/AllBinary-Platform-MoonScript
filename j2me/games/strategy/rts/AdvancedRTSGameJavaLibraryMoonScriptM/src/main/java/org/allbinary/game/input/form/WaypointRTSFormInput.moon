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
-- package org.allbinary.game.input.form
WaypointRTSFormInput = {}
package.loaded['org.allbinary.game.input.form.WaypointRTSFormInput'] = WaypointRTSFormInput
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
RTSPlayerGameInput = java_lazy('org.allbinary.game.input.RTSPlayerGameInput')
AdvancedRTSGameLayer = java_lazy('org.allbinary.game.layer.AdvancedRTSGameLayer')
AdvancedRTSPlayerLayerInterface = java_lazy('org.allbinary.game.layer.AdvancedRTSPlayerLayerInterface')
RTSGameStrings = java_lazy('org.allbinary.game.layer.RTSGameStrings')
RTSLayer = java_lazy('org.allbinary.game.layer.RTSLayer')
RTSLayerEvent = java_lazy('org.allbinary.game.layer.RTSLayerEvent')
RTSLayerUtil = java_lazy('org.allbinary.game.layer.RTSLayerUtil')
RTSPlayerLayerInterface = java_lazy('org.allbinary.game.layer.RTSPlayerLayerInterface')
Capital = java_lazy('org.allbinary.game.layer.capital.Capital')
WaypointCellPositionHistory = java_lazy('org.allbinary.game.layer.waypoint.WaypointCellPositionHistory')
WaypointLayer = java_lazy('org.allbinary.game.layer.waypoint.WaypointLayer')
WaypointEventHandlerFactory = java_lazy('org.allbinary.game.layer.waypoint.event.WaypointEventHandlerFactory')
ABCustomItem = java_lazy('org.allbinary.graphics.form.item.ABCustomItem')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BooleanFactory = java_lazy('org.allbinary.logic.java.bool.BooleanFactory')
Group = java_lazy('org.allbinary.game.identification.Group')
AllBinaryGameLayerManager = java_lazy('org.allbinary.game.layer.AllBinaryGameLayerManager')
AllBinaryTiledLayer = java_lazy('org.allbinary.game.layer.AllBinaryTiledLayer')
GeographicMapCellPositionAreaBase = java_lazy('org.allbinary.game.layer.GeographicMapCellPositionAreaBase')
NullPathFindingLayer = java_lazy('org.allbinary.game.layer.NullPathFindingLayer')
NullRTSLayer = java_lazy('org.allbinary.game.layer.NullRTSLayer')
PathFindingLayerInterface = java_lazy('org.allbinary.game.layer.PathFindingLayerInterface')
GameNotificationEvent = java_lazy('org.allbinary.game.layer.hud.event.GameNotificationEvent')
GameNotificationEventHandler = java_lazy('org.allbinary.game.layer.hud.event.GameNotificationEventHandler')
CollidableDestroyableDamageableLayer = java_lazy('org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer')
GPoint = java_lazy('org.allbinary.graphics.GPoint')
BasicColorFactory = java_lazy('org.allbinary.graphics.color.BasicColorFactory')
AllBinaryLayerManager = java_lazy('org.allbinary.layer.AllBinaryLayerManager')
Layer = java_lazy('org.allbinary.layer.Layer')
SmallIntegerSingletonFactory = java_lazy('org.allbinary.logic.math.SmallIntegerSingletonFactory')
ErrorSound = java_lazy('org.allbinary.media.audio.ErrorSound')
BasicGeographicMap = java_lazy('org.allbinary.media.graphics.geography.map.BasicGeographicMap')
GeographicMapCellPosition = java_lazy('org.allbinary.media.graphics.geography.map.GeographicMapCellPosition')
GeographicMapCellType = java_lazy('org.allbinary.media.graphics.geography.map.GeographicMapCellType')
GeographicMapCompositeInterface = java_lazy('org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface')
DropCellPositionHistory = java_lazy('org.allbinary.media.graphics.geography.map.drop.DropCellPositionHistory')
RaceTrackGeographicMapCellTypeFactory = java_lazy('org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMapCellTypeFactory')
RTSFormInput = require('org.allbinary.game.input.form.RTSFormInput')
PrimaryWaypointHelper = java_lazy('org.allbinary.game.input.form.PrimaryWaypointHelper')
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
WaypointRTSFormInput.__index = WaypointRTSFormInput
WaypointRTSFormInput.className = 'WaypointRTSFormInput'
WaypointRTSFormInput.javaClassName = 'org.allbinary.game.input.form.WaypointRTSFormInput'
setmetatable(WaypointRTSFormInput, {__index: RTSFormInput})
WaypointRTSFormInput._init_fields = =>
  self.WAYPOINT_EVENT_pWaypointRTSFormInput = RTSLayerEvent.new(NullRTSLayer.NULL_RTS_LAYER)
  if self.dragToSpotGameNotificationEvent == nil
    self.dragToSpotGameNotificationEvent = nil
  if self.spotTakenGameNotificationEvent == nil
    self.spotTakenGameNotificationEvent = nil
  if self.buildingCollisionGameNotificationEvent == nil
    self.buildingCollisionGameNotificationEvent = nil
  if self.roadCollisionGameNotificationEvent == nil
    self.roadCollisionGameNotificationEvent = nil
  if self.newWaypointGameNotificationEvent == nil
    self.newWaypointGameNotificationEvent = nil
  if self.noMoneyGameNotificationEvent == nil
    self.noMoneyGameNotificationEvent = nil
  if self.isPrimaryWaypointCreator_pWaypointRTSFormInput == nil
    self.isPrimaryWaypointCreator_pWaypointRTSFormInput = false
  self.stickyAssociatedRtsLayer_pWaypointRTSFormInput = NullPathFindingLayer.NULL_PATH_FINDING_LAYER
  return
WaypointRTSFormInput._jinit = (self, groupInterface, isPrimaryWaypointCreator) ->
  java_super_init(RTSFormInput, self, groupInterface)
  WaypointRTSFormInput._init_fields(self)
  self.isPrimaryWaypointCreator_pWaypointRTSFormInput = isPrimaryWaypointCreator
  smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance()
  basicColorFactory = BasicColorFactory.getInstance()
  self.dragToSpotGameNotificationEvent = GameNotificationEvent.new(self, RTSGameStrings.getInstance().DRAG_TO_SPOT, smallIntegerSingletonFactory\getAt(2), basicColorFactory.WHITE, BooleanFactory.getInstance().FALSE)
  self.spotTakenGameNotificationEvent = GameNotificationEvent.new(self, RTSGameStrings.getInstance().SPOT_TAKEN, smallIntegerSingletonFactory\getAt(2), basicColorFactory.WHITE, BooleanFactory.getInstance().FALSE)
  self.buildingCollisionGameNotificationEvent = GameNotificationEvent.new(self, RTSGameStrings.getInstance().BUILDING_COLLISION, smallIntegerSingletonFactory\getAt(2), basicColorFactory.WHITE, BooleanFactory.getInstance().FALSE)
  self.roadCollisionGameNotificationEvent = GameNotificationEvent.new(self, RTSGameStrings.getInstance().ROAD_COLLISION, smallIntegerSingletonFactory\getAt(2), basicColorFactory.WHITE, BooleanFactory.getInstance().FALSE)
  self.newWaypointGameNotificationEvent = GameNotificationEvent.new(self, RTSGameStrings.getInstance().NEW_WAYPOINT, smallIntegerSingletonFactory\getAt(2), basicColorFactory.WHITE, BooleanFactory.getInstance().FALSE)
  self.noMoneyGameNotificationEvent = GameNotificationEvent.new(self, RTSGameStrings.getInstance().NO_MONEY, smallIntegerSingletonFactory\getAt(2), basicColorFactory.WHITE, BooleanFactory.getInstance().FALSE)
  return self
WaypointRTSFormInput.new = (...) ->
  self = setmetatable({}, WaypointRTSFormInput)
  WaypointRTSFormInput._jinit(self, ...)
  return self
WaypointRTSFormInput.setAllBinaryGameLayerManager = (allBinaryGameLayerManager) =>
  java_super(RTSFormInput, 'setAllBinaryGameLayerManager', 1)(self, allBinaryGameLayerManager)
  geographicMapCompositeInterface = allBinaryGameLayerManager
  geographicMapInterface = geographicMapCompositeInterface\getGeographicMapInterface()[1]
  self.dragToSpotGameNotificationEvent\setBasicColorP(geographicMapInterface\getForegroundBasicColor())
  self.spotTakenGameNotificationEvent\setBasicColorP(geographicMapInterface\getForegroundBasicColor())
  self.buildingCollisionGameNotificationEvent\setBasicColorP(geographicMapInterface\getForegroundBasicColor())
  self.roadCollisionGameNotificationEvent\setBasicColorP(geographicMapInterface\getForegroundBasicColor())
  self.newWaypointGameNotificationEvent\setBasicColorP(geographicMapInterface\getForegroundBasicColor())
  self.noMoneyGameNotificationEvent\setBasicColorP(geographicMapInterface\getForegroundBasicColor())
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryGameLayerManager'))
  java_overload(WaypointRTSFormInput, 'setAllBinaryGameLayerManager', 1, jm_fn_4, 'ClassOrInterfaceType:AllBinaryGameLayerManager')
WaypointRTSFormInput.processAtPoint = (associatedRtsLayer, rtsPlayerLayerInterface, layerManager, point) =>
  java_super(RTSFormInput, 'process', 1)(self, layerManager)
  if self\isStickyItemSelected() or rawequal(associatedRtsLayer, CollidableDestroyableDamageableLayer.getNullInstance())
    if self\isStickyItemSelected() and rawequal(associatedRtsLayer, CollidableDestroyableDamageableLayer.getNullInstance())
      geographicMapCompositeInterface = layerManager
      geographicMapInterface = geographicMapCompositeInterface\getGeographicMapInterface()[1]
      allBinaryTiledLayer = geographicMapInterface\getAllBinaryTiledLayer()
      x = (((point\getX() + allBinaryTiledLayer\getXP()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
      y = (((point\getY() + allBinaryTiledLayer\getYP()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
      geographicMapCellPosition = geographicMapInterface\getCellPositionAtXY(x, y)
      self\processCellPosition(rtsPlayerLayerInterface, layerManager, geographicMapCellPosition)
    else
      if not (rtsPlayerLayerInterface\implmentsArtificialIntelligenceCompositeInterface())
        GameNotificationEventHandler.getInstance()\fireEvent(self.dragToSpotGameNotificationEvent)
  else
    if not (rtsPlayerLayerInterface\implmentsArtificialIntelligenceCompositeInterface())
      GameNotificationEventHandler.getInstance()\fireEvent(self.spotTakenGameNotificationEvent)
  return
do
  jm_fn_5 = (java_a1, java_a2, java_a3, java_a4) ->
    return true and (java_a1 == nil or java_is(java_a1, 'CollidableDestroyableDamageableLayer')) and (java_a2 == nil or java_is(java_a2, 'RTSPlayerLayerInterface')) and (java_a3 == nil or java_is(java_a3, 'AllBinaryLayerManager')) and (java_a4 == nil or java_is(java_a4, 'GPoint'))
  java_overload(WaypointRTSFormInput, 'processAtPoint', 4, jm_fn_5, 'ClassOrInterfaceType:CollidableDestroyableDamageableLayer,ClassOrInterfaceType:RTSPlayerLayerInterface,ClassOrInterfaceType:AllBinaryLayerManager,ClassOrInterfaceType:GPoint')
WaypointRTSFormInput.processCellPosition = (rtsPlayerLayerInterface, layerManager, geographicMapCellPosition) =>
  itemIndex = self\getSelectedStickyItemIndex()
  if rawequal(self.newUnconstructedRTSLayerInterfaceArray[itemIndex + 1], CollidableDestroyableDamageableLayer.getNullInstance())
    self.newUnconstructedRTSLayerInterfaceArray[itemIndex + 1] = self\getInstance(layerManager, self\getSelectedStickyItem(), geographicMapCellPosition)
  else
    cellPoint = geographicMapCellPosition\getPoint()
    rtsLayer = self.newUnconstructedRTSLayerInterfaceArray[itemIndex + 1]
    rtsLayer\setPosition(cellPoint\getX(), cellPoint\getY(), rtsLayer\getZP())
    geographicMapCompositeInterface = rtsLayer.allBinaryGameLayerManagerP
    geographicMapInterface = geographicMapCompositeInterface\getGeographicMapInterface()[1]
    rtsLayer.geographicMapCellPositionAreaBase\update(geographicMapInterface)
  self\attemptBuild(rtsPlayerLayerInterface, layerManager, self.newUnconstructedRTSLayerInterfaceArray[itemIndex + 1], itemIndex)
  return
do
  jm_fn_6 = (java_a1, java_a2, java_a3) ->
    return true and (java_a1 == nil or java_is(java_a1, 'RTSPlayerLayerInterface')) and (java_a2 == nil or java_is(java_a2, 'AllBinaryLayerManager')) and (java_a3 == nil or java_is(java_a3, 'GeographicMapCellPosition'))
  java_overload(WaypointRTSFormInput, 'processCellPosition', 3, jm_fn_6, 'ClassOrInterfaceType:RTSPlayerLayerInterface,ClassOrInterfaceType:AllBinaryLayerManager,ClassOrInterfaceType:GeographicMapCellPosition')
WaypointRTSFormInput.processStickyGameSpecific = (associatedRtsLayer, rtsPlayerLayerInterface, layerManager, item, index) =>
  self.logUtil\putF('Set Sticking Item: ' .. require('allbinary_java').to_string(item), self, 'processSticky')
  self\setSelectedStickyItem(item)
  self\setSelectedStickyItemIndex(index)
  self\setStickyItemSelected(true)
  self.stickyAssociatedRtsLayer_pWaypointRTSFormInput = associatedRtsLayer
  self\getHashtable()\put(Layer.ID, associatedRtsLayer)
  return
do
  jm_fn_7 = (java_a1, java_a2, java_a3, java_a4, java_a5) ->
    return true and (java_a1 == nil or java_is(java_a1, 'CollidableDestroyableDamageableLayer')) and (java_a2 == nil or java_is(java_a2, 'RTSPlayerLayerInterface')) and (java_a3 == nil or java_is(java_a3, 'AllBinaryLayerManager')) and (java_a4 == nil or java_is(java_a4, 'ABCustomItem')) and type(java_a5) == 'number'
  java_overload(WaypointRTSFormInput, 'processStickyGameSpecific', 5, jm_fn_7, 'ClassOrInterfaceType:CollidableDestroyableDamageableLayer,ClassOrInterfaceType:RTSPlayerLayerInterface,ClassOrInterfaceType:AllBinaryLayerManager,ClassOrInterfaceType:ABCustomItem,INT:')
WaypointRTSFormInput.attemptBuild = (rtsPlayerLayerInterface, layerManager, layerInterface, itemIndex) =>
  self.logUtil\putF('Layer: ' .. require('allbinary_java').to_string(layerInterface), self, 'attemptBuild')
  if rawequal(layerInterface, nil)
    self.logUtil\put('Layer was null', self, 'attemptBuild', require('java.lang.Exception').new())
    return false
  geographicMapCellPositionArea = layerInterface.geographicMapCellPositionAreaBase
  list = geographicMapCellPositionArea\getOccupyingGeographicMapCellPositionList()
  if DropCellPositionHistory.getInstance()\anyCellPositionWithDrop(list) or WaypointCellPositionHistory.getInstance()\anyCellPositionWithDrop(list)
    rtsPlayerLayerInterface\add(ErrorSound.getInstance())
    if not (rtsPlayerLayerInterface\implmentsArtificialIntelligenceCompositeInterface())
      GameNotificationEventHandler.getInstance()\fireEvent(self.buildingCollisionGameNotificationEvent)
    return false
  geographicMapCompositeInterface = layerManager
  geographicMapInterface = geographicMapCompositeInterface\getGeographicMapInterface()[1]
  raceTrackGeographicMapCellTypeFactory = geographicMapInterface\getGeographicMapCellTypeFactory()
  geographicMapCellType = nil
  do
    index = list\size()
    jm_fn_8 = ->
      java_v = (((index - (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
      index = java_v
      return java_v
    while (jm_fn_8)() >= 0
      geographicMapCellType = geographicMapInterface\getCellTypeAt(list\get(index))
      if raceTrackGeographicMapCellTypeFactory\isPath(geographicMapCellType)
        rtsPlayerLayerInterface\add(ErrorSound.getInstance())
        if not (rtsPlayerLayerInterface\implmentsArtificialIntelligenceCompositeInterface())
          GameNotificationEventHandler.getInstance()\fireEvent(self.roadCollisionGameNotificationEvent)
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
    WaypointCellPositionHistory.getInstance()\addList(list, layerInterface)
    geographicMapCellPosition = geographicMapInterface\getCellPositionAtXY(layerInterface\getXP(), layerInterface\getYP())
    waypointLayer = layerInterface
    self\addWayPoint(waypointLayer)
    rtsPlayerGameInput = rtsPlayerLayerInterface\getPlayerGameInput()
    rtsPlayerGameInput\setSelectedRTSLayer(layerInterface, geographicMapCellPosition)
    advancedRTSPlayerLayerInterface = rtsPlayerLayerInterface
    advancedRTSPlayerLayerInterface\getAdvancedPlayerOwnedRTSLayers()\addWaypoint(layerInterface)
    layerManager\append(layerInterface)
    waypointAvancedRTSGameLayer = waypointLayer
    rtsPlayerLayerInterface\add(waypointAvancedRTSGameLayer\getWaypointBehavior()\getWaypoint()\getSound())
    if not (rtsPlayerLayerInterface\implmentsArtificialIntelligenceCompositeInterface())
      GameNotificationEventHandler.getInstance()\fireEvent(self.newWaypointGameNotificationEvent)
    return true
  else
    rtsPlayerLayerInterface\add(ErrorSound.getInstance())
    if not (rtsPlayerLayerInterface\implmentsArtificialIntelligenceCompositeInterface())
      GameNotificationEventHandler.getInstance()\fireEvent(self.noMoneyGameNotificationEvent)
    return false
  return
do
  jm_fn_9 = (java_a1, java_a2, java_a3, java_a4) ->
    return true and (java_a1 == nil or java_is(java_a1, 'RTSPlayerLayerInterface')) and (java_a2 == nil or java_is(java_a2, 'AllBinaryLayerManager')) and (java_a3 == nil or java_is(java_a3, 'RTSLayer')) and type(java_a4) == 'number'
  java_overload(WaypointRTSFormInput, 'attemptBuild', 4, jm_fn_9, 'ClassOrInterfaceType:RTSPlayerLayerInterface,ClassOrInterfaceType:AllBinaryLayerManager,ClassOrInterfaceType:RTSLayer,INT:')
WaypointRTSFormInput.addWayPoint = (layerInterface) =>
  stickyAssociatedAdvandedRtsLayer = self.stickyAssociatedRtsLayer_pWaypointRTSFormInput
  list = stickyAssociatedAdvandedRtsLayer\getWaypointBehavior()\getOwnedWaypointList()
  RTSLayerUtil.getInstance()\destroyAndClear(list)
  list\add(layerInterface)
  if self.isPrimaryWaypointCreator_pWaypointRTSFormInput
    PrimaryWaypointHelper.getInstance()\setWaypointLayer(layerInterface)
  self.WAYPOINT_EVENT_pWaypointRTSFormInput\setRtsLayer(layerInterface)
  WaypointEventHandlerFactory.getInstance(layerInterface\getGroupInterface()[1])\fireEvent(self.WAYPOINT_EVENT_pWaypointRTSFormInput)
  return
do
  jm_fn_10 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'WaypointLayer'))
  java_overload(WaypointRTSFormInput, 'addWayPoint', 1, jm_fn_10, 'ClassOrInterfaceType:WaypointLayer')
return WaypointRTSFormInput

