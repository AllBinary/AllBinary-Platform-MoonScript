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
-- package org.allbinary.game.input
SelectedRTSLayersPlayerGameInput = {}
package.loaded['org.allbinary.game.input.SelectedRTSLayersPlayerGameInput'] = SelectedRTSLayersPlayerGameInput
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
Canvas = java_lazy('javax.microedition.lcdui.Canvas')
RTSGameStrings = java_lazy('org.allbinary.game.layer.RTSGameStrings')
RTSLayer = java_lazy('org.allbinary.game.layer.RTSLayer')
RTSLayerInfoPaintable = java_lazy('org.allbinary.game.layer.RTSLayerInfoPaintable')
RTSPlayerLayerInterface = java_lazy('org.allbinary.game.layer.RTSPlayerLayerInterface')
Capital = java_lazy('org.allbinary.game.layer.capital.Capital')
DowngradeSound = java_lazy('org.allbinary.media.audio.DowngradeSound')
UpgradeSound = java_lazy('org.allbinary.media.audio.UpgradeSound')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
BasicArrayListUtil = java_lazy('org.allbinary.util.BasicArrayListUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
BooleanFactory = java_lazy('org.allbinary.logic.java.bool.BooleanFactory')
Features = java_lazy('org.allbinary.game.configuration.feature.Features')
InputFeatureFactory = java_lazy('org.allbinary.game.configuration.feature.InputFeatureFactory')
GameKeyEvent = java_lazy('org.allbinary.game.input.event.GameKeyEvent')
AllBinaryGameLayerManager = java_lazy('org.allbinary.game.layer.AllBinaryGameLayerManager')
GameNotificationEvent = java_lazy('org.allbinary.game.layer.hud.event.GameNotificationEvent')
GameNotificationEventHandler = java_lazy('org.allbinary.game.layer.hud.event.GameNotificationEventHandler')
CollidableDestroyableDamageableLayer = java_lazy('org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer')
BasicColorFactory = java_lazy('org.allbinary.graphics.color.BasicColorFactory')
AllBinaryLayerManager = java_lazy('org.allbinary.layer.AllBinaryLayerManager')
Visitor = java_lazy('org.allbinary.logic.util.visitor.Visitor')
SmallIntegerSingletonFactory = java_lazy('org.allbinary.logic.math.SmallIntegerSingletonFactory')
ErrorSound = java_lazy('org.allbinary.media.audio.ErrorSound')
BasicGeographicMap = java_lazy('org.allbinary.media.graphics.geography.map.BasicGeographicMap')
GeographicMapCompositeInterface = java_lazy('org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface')
PlayerGameInput = require('org.allbinary.game.input.PlayerGameInput')
GameInputProcessor = java_lazy('org.allbinary.game.input.GameInputProcessor')
GameInputProcessorUtil = java_lazy('org.allbinary.game.input.GameInputProcessorUtil')
InputFactory = java_lazy('org.allbinary.game.input.InputFactory')
RTSPlayerGameInput = java_lazy('org.allbinary.game.input.RTSPlayerGameInput')
SelectRTSLayerVisitorFactoryInterface = java_lazy('org.allbinary.game.input.SelectRTSLayerVisitorFactoryInterface')
SelectedRTSLayersPlayerDowngradeGameInputProcessor = java_lazy('org.allbinary.game.input.SelectedRTSLayersPlayerDowngradeGameInputProcessor')
SelectedRTSLayersPlayerUpgradeGameInputProcessor = java_lazy('org.allbinary.game.input.SelectedRTSLayersPlayerUpgradeGameInputProcessor')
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
SelectedRTSLayersPlayerGameInput.__index = SelectedRTSLayersPlayerGameInput
SelectedRTSLayersPlayerGameInput.className = 'SelectedRTSLayersPlayerGameInput'
SelectedRTSLayersPlayerGameInput.javaClassName = 'org.allbinary.game.input.SelectedRTSLayersPlayerGameInput'
setmetatable(SelectedRTSLayersPlayerGameInput, {__index: PlayerGameInput})
SelectedRTSLayersPlayerGameInput._init_fields = =>
  self.inputProcessorArray = java_new_array(nil, InputFactory.getInstance().MAX)
  if self.list == nil
    self.list = nil
  self.isSingleKeyProcessing = Features.getInstance()\isFeature(InputFeatureFactory.getInstance().SINGLE_KEY_REPEAT_PRESS) or Features.getInstance()\isFeature(InputFeatureFactory.getInstance().SINGLE_KEY_PRESS)
  self.selectedRTSLayersList = BasicArrayListD.new()
  self.preSelectedRTSLayersList = BasicArrayListD.new()
  self.paintSelectedRTSLayersList = BasicArrayListUtil.getInstance()\getImmutableInstance()
  if self.rtsPlayerLayerInterface == nil
    self.rtsPlayerLayerInterface = nil
  if self.selectRTSLayerVisitorInterface == nil
    self.selectRTSLayerVisitorInterface = nil
  if self.upgradeGameNotificationEvent == nil
    self.upgradeGameNotificationEvent = nil
  if self.noMoneyGameNotificationEvent == nil
    self.noMoneyGameNotificationEvent = nil
  if self.downgradeGameNotificationEvent == nil
    self.downgradeGameNotificationEvent = nil
  return
SelectedRTSLayersPlayerGameInput._jinit = (self, towerInfoPaintable, rtsPlayerLayerInterface, list, playerInputId, selectRTSLayerVisitorFactoryInterface) ->
  java_super_init(PlayerGameInput, self, list, BasicArrayListD.new(), playerInputId)
  SelectedRTSLayersPlayerGameInput._init_fields(self)
  self\initInputProcessors()
  self.rtsPlayerLayerInterface = rtsPlayerLayerInterface
  self.list = list
  self.selectRTSLayerVisitorInterface = selectRTSLayerVisitorFactoryInterface\create(self)
  smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance()
  basicColorFactory = BasicColorFactory.getInstance()
  self.upgradeGameNotificationEvent = GameNotificationEvent.new(self, RTSGameStrings.getInstance().UPGRADE, smallIntegerSingletonFactory\getAt(2), basicColorFactory.PINK, BooleanFactory.getInstance().FALSE)
  self.noMoneyGameNotificationEvent = GameNotificationEvent.new(self, RTSGameStrings.getInstance().NO_MONEY, smallIntegerSingletonFactory\getAt(2), basicColorFactory.PINK, BooleanFactory.getInstance().FALSE)
  self.downgradeGameNotificationEvent = GameNotificationEvent.new(self, RTSGameStrings.getInstance().DOWNGRADE, smallIntegerSingletonFactory\getAt(2), basicColorFactory.PINK, BooleanFactory.getInstance().FALSE)
  return self
SelectedRTSLayersPlayerGameInput.new = (...) ->
  self = setmetatable({}, SelectedRTSLayersPlayerGameInput)
  SelectedRTSLayersPlayerGameInput._jinit(self, ...)
  return self
SelectedRTSLayersPlayerGameInput.setAllBinaryGameLayerManager = (allBinaryGameLayerManager) =>
  geographicMapCompositeInterface = allBinaryGameLayerManager
  geographicMapInterface = geographicMapCompositeInterface\getGeographicMapInterface()[1]
  self.upgradeGameNotificationEvent\setBasicColorP(geographicMapInterface\getForegroundBasicColor())
  self.noMoneyGameNotificationEvent\setBasicColorP(geographicMapInterface\getForegroundBasicColor())
  self.downgradeGameNotificationEvent\setBasicColorP(geographicMapInterface\getForegroundBasicColor())
  return
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryGameLayerManager'))
  java_overload(SelectedRTSLayersPlayerGameInput, 'setAllBinaryGameLayerManager', 1, jm_fn_3)
SelectedRTSLayersPlayerGameInput.isSelected = (rtsLayer) =>
  if self.selectedRTSLayersList\contains(rtsLayer)
    return true
  else
    return false
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'RTSLayer'))
  java_overload(SelectedRTSLayersPlayerGameInput, 'isSelected', 1, jm_fn_4)
SelectedRTSLayersPlayerGameInput.upgrade = =>
  anyChanged = false
  for index = self.selectedRTSLayersList\size() - 1, 0, -1
    rtsLayer = self.selectedRTSLayersList\get(index)
    if rtsLayer\isUpgradeable()
      capital = self.rtsPlayerLayerInterface\getCapital()
      upgradeCost = rtsLayer\getUpgradeCost()
      if upgradeCost <= capital\getTotalMoney()
        anyChanged = true
        self.rtsPlayerLayerInterface\add(UpgradeSound.getInstance())
        rtsLayer\upgrade()
        capital\removeMoney(upgradeCost)
        if not (self.rtsPlayerLayerInterface\implmentsArtificialIntelligenceCompositeInterface())
          GameNotificationEventHandler.getInstance()\fireEvent(self.upgradeGameNotificationEvent)
      else
        self.rtsPlayerLayerInterface\add(ErrorSound.getInstance())
        if not (self.rtsPlayerLayerInterface\implmentsArtificialIntelligenceCompositeInterface())
          GameNotificationEventHandler.getInstance()\fireEvent(self.noMoneyGameNotificationEvent)
  if anyChanged
    rtsPlayerGameInput = (self.rtsPlayerLayerInterface\getPlayerGameInput())
    rtsPlayerGameInput\updatePaintable()
  return
java_overload(SelectedRTSLayersPlayerGameInput, 'upgrade', 0)
SelectedRTSLayersPlayerGameInput.downgrade = =>
  anyChanged = false
  do
    index = self.selectedRTSLayersList\size()
    jm_fn_5 = ->
      index = index - 1
      return index
    while (jm_fn_5)() >= 0
      rtsLayer = self.selectedRTSLayersList\get(index)
      if rtsLayer\isDowngradeable()
        anyChanged = true
        self.rtsPlayerLayerInterface\add(DowngradeSound.getInstance())
        downgradeCost = rtsLayer\getDowngradeCost()
        rtsLayer\downgrade()
        capital = self.rtsPlayerLayerInterface\getCapital()
        capital\addMoney(downgradeCost)
        if not (self.rtsPlayerLayerInterface\implmentsArtificialIntelligenceCompositeInterface())
          GameNotificationEventHandler.getInstance()\fireEvent(self.downgradeGameNotificationEvent)
  if anyChanged
    rtsPlayerGameInput = (self.rtsPlayerLayerInterface\getPlayerGameInput())
    rtsPlayerGameInput\updatePaintable()
  return
java_overload(SelectedRTSLayersPlayerGameInput, 'downgrade', 0)
SelectedRTSLayersPlayerGameInput.initInputProcessors = =>
  self.inputProcessorArray[Canvas.KEY_NUM1 + 1] = SelectedRTSLayersPlayerUpgradeGameInputProcessor.new(self)
  self.inputProcessorArray[Canvas.KEY_NUM3 + 1] = SelectedRTSLayersPlayerDowngradeGameInputProcessor.new(self)
  GameInputProcessorUtil.init(self.inputProcessorArray)
  return
java_overload(SelectedRTSLayersPlayerGameInput, 'initInputProcessors', 0)
SelectedRTSLayersPlayerGameInput.processInputKey = (key) =>
  if not rawequal(self.selectedRTSLayersList, nil)
    self.inputProcessorArray[key + 1]\processEvent(AllBinaryGameLayerManager.getNullInstance(), GameKeyEvent.NONE)
  return
do
  jm_fn_6 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(SelectedRTSLayersPlayerGameInput, 'processInputKey', 1, jm_fn_6)
SelectedRTSLayersPlayerGameInput.processInput = (layerManager) =>
  jm_fn_7 = ->
    size = self.list\size()
    key = 0
    for index = 0, size - 1
      gameKeyEvent = self.list\get(index)
      key = gameKeyEvent\getKey()
      self\processInputKey(key)
    if self.isSingleKeyProcessing
      self\clear()
    else
      self\update()
    return
  try_ok, try_error, try_value = pcall(jm_fn_7)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, self.gameInputStrings.PROCESS_INPUT, e)
  return
do
  jm_fn_8 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryLayerManager'))
  java_overload(SelectedRTSLayersPlayerGameInput, 'processInput', 1, jm_fn_8)
SelectedRTSLayersPlayerGameInput.getSelectedBasicArrayList = =>
  return self.selectedRTSLayersList
java_overload(SelectedRTSLayersPlayerGameInput, 'getSelectedBasicArrayList', 0)
SelectedRTSLayersPlayerGameInput.addSelectedRTSLayer = (selectedLayer) =>
  self.paintSelectedRTSLayersList = BasicArrayListUtil.getInstance()\getImmutableInstance()
  if rawequal(selectedLayer, CollidableDestroyableDamageableLayer.getNullInstance())
    self\deselectAll()
    self.selectedRTSLayersList\clear()
  else
    if not (self.selectedRTSLayersList\contains(selectedLayer))
      self.selectedRTSLayersList\add(selectedLayer)
  self.paintSelectedRTSLayersList = self.selectedRTSLayersList
  return
do
  jm_fn_9 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'RTSLayer'))
  java_overload(SelectedRTSLayersPlayerGameInput, 'addSelectedRTSLayer', 1, jm_fn_9)
SelectedRTSLayersPlayerGameInput.setSelectedRTSLayer = (selectedLayer) =>
  stringBuffer = StringMaker.new()
  stringBuffer\append('Selected Layer: ')
  if not rawequal(selectedLayer, nil)
    stringBuffer\append(selectedLayer\getName())
  self.logUtil\putF(tostring(stringBuffer), self, 'setSelectedRTSLayer')
  self.paintSelectedRTSLayersList = BasicArrayListUtil.getInstance()\getImmutableInstance()
  self.selectRTSLayerVisitorInterface\visit(selectedLayer)
  self\deselectAll()
  if self.selectedRTSLayersList\size() > 0
    self\getPreSelectedRTSLayersList()\clear()
    tempList = self\getPreSelectedRTSLayersList()
    self.preSelectedRTSLayersList = self.selectedRTSLayersList
    self.selectedRTSLayersList = tempList
    self.logUtil\putF(tostring(StringMaker.new()\append('Preselected: ')\append(tostring(self.preSelectedRTSLayersList))), self, 'setSelectedRTSLayer')
  if not rawequal(selectedLayer, CollidableDestroyableDamageableLayer.getNullInstance())
    self.selectedRTSLayersList\add(selectedLayer)
  self.paintSelectedRTSLayersList = self.selectedRTSLayersList
  return
do
  jm_fn_10 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'CollidableDestroyableDamageableLayer'))
  java_overload(SelectedRTSLayersPlayerGameInput, 'setSelectedRTSLayer', 1, jm_fn_10)
SelectedRTSLayersPlayerGameInput.getLastSelectedRtsLayer = =>
  if self\isAnyRTSLayerSelected()
    return self.selectedRTSLayersList\get(self.selectedRTSLayersList\size() - 1)
  else
    return CollidableDestroyableDamageableLayer.getNullInstance()
  return
java_overload(SelectedRTSLayersPlayerGameInput, 'getLastSelectedRtsLayer', 0)
SelectedRTSLayersPlayerGameInput.selectAllPreselected = =>
  stringBuffer = StringMaker.new()
  stringBuffer\append('Select all Preselected: ')
  stringBuffer\append(tostring(self.preSelectedRTSLayersList))
  self.logUtil\putF(tostring(stringBuffer), self, 'selectAllPreselected')
  for index = self.preSelectedRTSLayersList\size() - 1, 0, -1
    rtsLayer = self.preSelectedRTSLayersList\get(index)
    rtsLayer\select()
  return
java_overload(SelectedRTSLayersPlayerGameInput, 'selectAllPreselected', 0)
SelectedRTSLayersPlayerGameInput.deselectAllPreselected = =>
  stringBuffer = StringMaker.new()
  stringBuffer\append('Deselect all Preselected: ')
  stringBuffer\append(tostring(self.preSelectedRTSLayersList))
  self.logUtil\putF(tostring(stringBuffer), self, 'deselectAllPreselected')
  for index = self.preSelectedRTSLayersList\size() - 1, 0, -1
    rtsLayer = self.preSelectedRTSLayersList\get(index)
    rtsLayer\deselect()
  self.preSelectedRTSLayersList\clear()
  return
java_overload(SelectedRTSLayersPlayerGameInput, 'deselectAllPreselected', 0)
SelectedRTSLayersPlayerGameInput.deselectAll = =>
  for index = self.selectedRTSLayersList\size() - 1, 0, -1
    rtsLayer = self.selectedRTSLayersList\get(index)
    rtsLayer\deselect()
  return
java_overload(SelectedRTSLayersPlayerGameInput, 'deselectAll', 0)
SelectedRTSLayersPlayerGameInput.isAnyRTSLayerSelected = =>
  if rawequal(self.selectedRTSLayersList\size(), 0)
    return false
  return true
java_overload(SelectedRTSLayersPlayerGameInput, 'isAnyRTSLayerSelected', 0)
SelectedRTSLayersPlayerGameInput.getPaintSelectedRTSLayersList = =>
  return self.paintSelectedRTSLayersList
java_overload(SelectedRTSLayersPlayerGameInput, 'getPaintSelectedRTSLayersList', 0)
SelectedRTSLayersPlayerGameInput.getPreSelectedRTSLayersList = =>
  return self.preSelectedRTSLayersList
java_overload(SelectedRTSLayersPlayerGameInput, 'getPreSelectedRTSLayersList', 0)
return SelectedRTSLayersPlayerGameInput

