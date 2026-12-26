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
  if select('#', ...) > 0
    for index = 1, size
      array[index] = java_new_array(default, ...)
  else
    for index = 1, size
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
SelectedRTSLayersPlayerGameInput.__index = SelectedRTSLayersPlayerGameInput
SelectedRTSLayersPlayerGameInput.className = 'SelectedRTSLayersPlayerGameInput'
SelectedRTSLayersPlayerGameInput.javaClassName = 'org.allbinary.game.input.SelectedRTSLayersPlayerGameInput'
setmetatable(SelectedRTSLayersPlayerGameInput, {__index: PlayerGameInput})
SelectedRTSLayersPlayerGameInput._init_fields = =>
  self.inputProcessorArray = java_new_array(nil, InputFactory.getInstance().MAX)
  if self.list_pSelectedRTSLayersPlayerGameInput == nil
    self.list_pSelectedRTSLayersPlayerGameInput = nil
  self.isSingleKeyProcessing = Features.getInstance()\isFeature(InputFeatureFactory.getInstance().SINGLE_KEY_REPEAT_PRESS) or Features.getInstance()\isFeature(InputFeatureFactory.getInstance().SINGLE_KEY_PRESS)
  self.selectedRTSLayersList_pSelectedRTSLayersPlayerGameInput = BasicArrayListD.new()
  self.preSelectedRTSLayersList_pSelectedRTSLayersPlayerGameInput = BasicArrayListD.new()
  self.paintSelectedRTSLayersList_pSelectedRTSLayersPlayerGameInput = BasicArrayListUtil.getInstance()\getImmutableInstance()
  if self.rtsPlayerLayerInterface_pSelectedRTSLayersPlayerGameInput == nil
    self.rtsPlayerLayerInterface_pSelectedRTSLayersPlayerGameInput = nil
  if self.selectRTSLayerVisitorInterface_pSelectedRTSLayersPlayerGameInput == nil
    self.selectRTSLayerVisitorInterface_pSelectedRTSLayersPlayerGameInput = nil
  if self.upgradeGameNotificationEvent_pSelectedRTSLayersPlayerGameInput == nil
    self.upgradeGameNotificationEvent_pSelectedRTSLayersPlayerGameInput = nil
  if self.noMoneyGameNotificationEvent_pSelectedRTSLayersPlayerGameInput == nil
    self.noMoneyGameNotificationEvent_pSelectedRTSLayersPlayerGameInput = nil
  if self.downgradeGameNotificationEvent_pSelectedRTSLayersPlayerGameInput == nil
    self.downgradeGameNotificationEvent_pSelectedRTSLayersPlayerGameInput = nil
  return
SelectedRTSLayersPlayerGameInput._jinit = (self, towerInfoPaintable, rtsPlayerLayerInterface, list, playerInputId, selectRTSLayerVisitorFactoryInterface) ->
  java_super_init(PlayerGameInput, self, list, BasicArrayListD.new(), playerInputId)
  SelectedRTSLayersPlayerGameInput._init_fields(self)
  self\initInputProcessors()
  self.rtsPlayerLayerInterface_pSelectedRTSLayersPlayerGameInput = rtsPlayerLayerInterface
  self.list_pSelectedRTSLayersPlayerGameInput = list
  self.selectRTSLayerVisitorInterface_pSelectedRTSLayersPlayerGameInput = selectRTSLayerVisitorFactoryInterface\create(self)
  smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance()
  basicColorFactory = BasicColorFactory.getInstance()
  self.upgradeGameNotificationEvent_pSelectedRTSLayersPlayerGameInput = GameNotificationEvent.new(self, RTSGameStrings.getInstance().UPGRADE, smallIntegerSingletonFactory\getAt(2), basicColorFactory.PINK, BooleanFactory.getInstance().FALSE)
  self.noMoneyGameNotificationEvent_pSelectedRTSLayersPlayerGameInput = GameNotificationEvent.new(self, RTSGameStrings.getInstance().NO_MONEY, smallIntegerSingletonFactory\getAt(2), basicColorFactory.PINK, BooleanFactory.getInstance().FALSE)
  self.downgradeGameNotificationEvent_pSelectedRTSLayersPlayerGameInput = GameNotificationEvent.new(self, RTSGameStrings.getInstance().DOWNGRADE, smallIntegerSingletonFactory\getAt(2), basicColorFactory.PINK, BooleanFactory.getInstance().FALSE)
  return self
SelectedRTSLayersPlayerGameInput.new = (...) ->
  self = setmetatable({}, SelectedRTSLayersPlayerGameInput)
  SelectedRTSLayersPlayerGameInput._jinit(self, ...)
  return self
SelectedRTSLayersPlayerGameInput.setAllBinaryGameLayerManager = (allBinaryGameLayerManager) =>
  geographicMapCompositeInterface = allBinaryGameLayerManager
  geographicMapInterface = geographicMapCompositeInterface\getGeographicMapInterface()[1]
  self.upgradeGameNotificationEvent_pSelectedRTSLayersPlayerGameInput\setBasicColorP(geographicMapInterface\getForegroundBasicColor())
  self.noMoneyGameNotificationEvent_pSelectedRTSLayersPlayerGameInput\setBasicColorP(geographicMapInterface\getForegroundBasicColor())
  self.downgradeGameNotificationEvent_pSelectedRTSLayersPlayerGameInput\setBasicColorP(geographicMapInterface\getForegroundBasicColor())
  return
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryGameLayerManager'))
  java_overload(SelectedRTSLayersPlayerGameInput, 'setAllBinaryGameLayerManager', 1, jm_fn_3, 'ClassOrInterfaceType:AllBinaryGameLayerManager')
SelectedRTSLayersPlayerGameInput.isSelected = (rtsLayer) =>
  if self.selectedRTSLayersList_pSelectedRTSLayersPlayerGameInput\contains(rtsLayer)
    return true
  else
    return false
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'RTSLayer'))
  java_overload(SelectedRTSLayersPlayerGameInput, 'isSelected', 1, jm_fn_4, 'ClassOrInterfaceType:RTSLayer')
SelectedRTSLayersPlayerGameInput.upgrade = =>
  anyChanged = false
  for index = self.selectedRTSLayersList_pSelectedRTSLayersPlayerGameInput\size() - 1, 0, -1
    rtsLayer = self.selectedRTSLayersList_pSelectedRTSLayersPlayerGameInput\get(index)
    if rtsLayer\isUpgradeable()
      capital = self.rtsPlayerLayerInterface_pSelectedRTSLayersPlayerGameInput\getCapital()
      upgradeCost = rtsLayer\getUpgradeCost()
      if upgradeCost <= capital\getTotalMoney()
        anyChanged = true
        self.rtsPlayerLayerInterface_pSelectedRTSLayersPlayerGameInput\add(UpgradeSound.getInstance())
        rtsLayer\upgrade()
        capital\removeMoney(upgradeCost)
        if not (self.rtsPlayerLayerInterface_pSelectedRTSLayersPlayerGameInput\implmentsArtificialIntelligenceCompositeInterface())
          GameNotificationEventHandler.getInstance()\fireEvent(self.upgradeGameNotificationEvent_pSelectedRTSLayersPlayerGameInput)
      else
        self.rtsPlayerLayerInterface_pSelectedRTSLayersPlayerGameInput\add(ErrorSound.getInstance())
        if not (self.rtsPlayerLayerInterface_pSelectedRTSLayersPlayerGameInput\implmentsArtificialIntelligenceCompositeInterface())
          GameNotificationEventHandler.getInstance()\fireEvent(self.noMoneyGameNotificationEvent_pSelectedRTSLayersPlayerGameInput)
  if anyChanged
    rtsPlayerGameInput = (self.rtsPlayerLayerInterface_pSelectedRTSLayersPlayerGameInput\getPlayerGameInput())
    rtsPlayerGameInput\updatePaintable()
  return
java_overload(SelectedRTSLayersPlayerGameInput, 'upgrade', 0, nil, '')
SelectedRTSLayersPlayerGameInput.downgrade = =>
  anyChanged = false
  do
    index = self.selectedRTSLayersList_pSelectedRTSLayersPlayerGameInput\size()
    jm_fn_5 = ->
      java_v = (((index - (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
      index = java_v
      return java_v
    while (jm_fn_5)() >= 0
      rtsLayer = self.selectedRTSLayersList_pSelectedRTSLayersPlayerGameInput\get(index)
      if rtsLayer\isDowngradeable()
        anyChanged = true
        self.rtsPlayerLayerInterface_pSelectedRTSLayersPlayerGameInput\add(DowngradeSound.getInstance())
        downgradeCost = rtsLayer\getDowngradeCost()
        rtsLayer\downgrade()
        capital = self.rtsPlayerLayerInterface_pSelectedRTSLayersPlayerGameInput\getCapital()
        capital\addMoney(downgradeCost)
        if not (self.rtsPlayerLayerInterface_pSelectedRTSLayersPlayerGameInput\implmentsArtificialIntelligenceCompositeInterface())
          GameNotificationEventHandler.getInstance()\fireEvent(self.downgradeGameNotificationEvent_pSelectedRTSLayersPlayerGameInput)
  if anyChanged
    rtsPlayerGameInput = (self.rtsPlayerLayerInterface_pSelectedRTSLayersPlayerGameInput\getPlayerGameInput())
    rtsPlayerGameInput\updatePaintable()
  return
java_overload(SelectedRTSLayersPlayerGameInput, 'downgrade', 0, nil, '')
SelectedRTSLayersPlayerGameInput.initInputProcessors = =>
  self.inputProcessorArray[Canvas.KEY_NUM1 + 1] = SelectedRTSLayersPlayerUpgradeGameInputProcessor.new(self)
  self.inputProcessorArray[Canvas.KEY_NUM3 + 1] = SelectedRTSLayersPlayerDowngradeGameInputProcessor.new(self)
  GameInputProcessorUtil.init(self.inputProcessorArray)
  return
java_overload(SelectedRTSLayersPlayerGameInput, 'initInputProcessors', 0, nil, '')
SelectedRTSLayersPlayerGameInput.processInputKey = (key) =>
  if not rawequal(self.selectedRTSLayersList_pSelectedRTSLayersPlayerGameInput, nil)
    self.inputProcessorArray[key + 1]\processEvent(AllBinaryGameLayerManager.getNullInstance(), GameKeyEvent.NONE)
  return
do
  jm_fn_6 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(SelectedRTSLayersPlayerGameInput, 'processInputKey', 1, jm_fn_6, 'INT:')
SelectedRTSLayersPlayerGameInput.processInput = (layerManager) =>
  jm_fn_7 = ->
    size = self.list_pSelectedRTSLayersPlayerGameInput\size()
    key = 0
    for index = 0, size - 1
      gameKeyEvent = self.list_pSelectedRTSLayersPlayerGameInput\get(index)
      key = gameKeyEvent\getKey()
      self\processInputKey(key)
    if self.isSingleKeyProcessing
      self\clear()
    else
      self\update()
    return
  try_ok, try_error, try_value = pcall(jm_fn_7)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put(self.commonStrings.EXCEPTION, self, self.gameInputStrings.PROCESS_INPUT, e)
  if not try_ok
    error(try_error, 0)
  return
do
  jm_fn_8 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryLayerManager'))
  java_overload(SelectedRTSLayersPlayerGameInput, 'processInput', 1, jm_fn_8, 'ClassOrInterfaceType:AllBinaryLayerManager')
SelectedRTSLayersPlayerGameInput.getSelectedBasicArrayList = =>
  return self.selectedRTSLayersList_pSelectedRTSLayersPlayerGameInput
java_overload(SelectedRTSLayersPlayerGameInput, 'getSelectedBasicArrayList', 0, nil, '')
SelectedRTSLayersPlayerGameInput.addSelectedRTSLayer = (selectedLayer) =>
  self.paintSelectedRTSLayersList_pSelectedRTSLayersPlayerGameInput = BasicArrayListUtil.getInstance()\getImmutableInstance()
  if rawequal(selectedLayer, CollidableDestroyableDamageableLayer.getNullInstance())
    self\deselectAll()
    self.selectedRTSLayersList_pSelectedRTSLayersPlayerGameInput\clear()
  else
    if not (self.selectedRTSLayersList_pSelectedRTSLayersPlayerGameInput\contains(selectedLayer))
      self.selectedRTSLayersList_pSelectedRTSLayersPlayerGameInput\add(selectedLayer)
  self.paintSelectedRTSLayersList_pSelectedRTSLayersPlayerGameInput = self.selectedRTSLayersList_pSelectedRTSLayersPlayerGameInput
  return
do
  jm_fn_9 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'RTSLayer'))
  java_overload(SelectedRTSLayersPlayerGameInput, 'addSelectedRTSLayer', 1, jm_fn_9, 'ClassOrInterfaceType:RTSLayer')
SelectedRTSLayersPlayerGameInput.setSelectedRTSLayer = (selectedLayer) =>
  stringBuffer = StringMaker.new()
  stringBuffer\append('Selected Layer: ')
  if not rawequal(selectedLayer, nil)
    stringBuffer\append(selectedLayer\getName())
  self.logUtil\putF(require('allbinary_java').to_string(stringBuffer), self, 'setSelectedRTSLayer')
  self.paintSelectedRTSLayersList_pSelectedRTSLayersPlayerGameInput = BasicArrayListUtil.getInstance()\getImmutableInstance()
  self.selectRTSLayerVisitorInterface_pSelectedRTSLayersPlayerGameInput\visit(selectedLayer)
  self\deselectAll()
  if self.selectedRTSLayersList_pSelectedRTSLayersPlayerGameInput\size() > 0
    self\getPreSelectedRTSLayersList()\clear()
    tempList = self\getPreSelectedRTSLayersList()
    self.preSelectedRTSLayersList_pSelectedRTSLayersPlayerGameInput = self.selectedRTSLayersList_pSelectedRTSLayersPlayerGameInput
    self.selectedRTSLayersList_pSelectedRTSLayersPlayerGameInput = tempList
    self.logUtil\putF(require('allbinary_java').to_string(StringMaker.new()\append('Preselected: ')\append(require('allbinary_java').to_string(self.preSelectedRTSLayersList_pSelectedRTSLayersPlayerGameInput))), self, 'setSelectedRTSLayer')
  if not rawequal(selectedLayer, CollidableDestroyableDamageableLayer.getNullInstance())
    self.selectedRTSLayersList_pSelectedRTSLayersPlayerGameInput\add(selectedLayer)
  self.paintSelectedRTSLayersList_pSelectedRTSLayersPlayerGameInput = self.selectedRTSLayersList_pSelectedRTSLayersPlayerGameInput
  return
do
  jm_fn_10 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'CollidableDestroyableDamageableLayer'))
  java_overload(SelectedRTSLayersPlayerGameInput, 'setSelectedRTSLayer', 1, jm_fn_10, 'ClassOrInterfaceType:CollidableDestroyableDamageableLayer')
SelectedRTSLayersPlayerGameInput.getLastSelectedRtsLayer = =>
  if self\isAnyRTSLayerSelected()
    return self.selectedRTSLayersList_pSelectedRTSLayersPlayerGameInput\get(self.selectedRTSLayersList_pSelectedRTSLayersPlayerGameInput\size() - 1)
  else
    return CollidableDestroyableDamageableLayer.getNullInstance()
  return
java_overload(SelectedRTSLayersPlayerGameInput, 'getLastSelectedRtsLayer', 0, nil, '')
SelectedRTSLayersPlayerGameInput.selectAllPreselected = =>
  stringBuffer = StringMaker.new()
  stringBuffer\append('Select all Preselected: ')
  stringBuffer\append(require('allbinary_java').to_string(self.preSelectedRTSLayersList_pSelectedRTSLayersPlayerGameInput))
  self.logUtil\putF(require('allbinary_java').to_string(stringBuffer), self, 'selectAllPreselected')
  for index = self.preSelectedRTSLayersList_pSelectedRTSLayersPlayerGameInput\size() - 1, 0, -1
    rtsLayer = self.preSelectedRTSLayersList_pSelectedRTSLayersPlayerGameInput\get(index)
    rtsLayer\select()
  return
java_overload(SelectedRTSLayersPlayerGameInput, 'selectAllPreselected', 0, nil, '')
SelectedRTSLayersPlayerGameInput.deselectAllPreselected = =>
  stringBuffer = StringMaker.new()
  stringBuffer\append('Deselect all Preselected: ')
  stringBuffer\append(require('allbinary_java').to_string(self.preSelectedRTSLayersList_pSelectedRTSLayersPlayerGameInput))
  self.logUtil\putF(require('allbinary_java').to_string(stringBuffer), self, 'deselectAllPreselected')
  for index = self.preSelectedRTSLayersList_pSelectedRTSLayersPlayerGameInput\size() - 1, 0, -1
    rtsLayer = self.preSelectedRTSLayersList_pSelectedRTSLayersPlayerGameInput\get(index)
    rtsLayer\deselect()
  self.preSelectedRTSLayersList_pSelectedRTSLayersPlayerGameInput\clear()
  return
java_overload(SelectedRTSLayersPlayerGameInput, 'deselectAllPreselected', 0, nil, '')
SelectedRTSLayersPlayerGameInput.deselectAll = =>
  for index = self.selectedRTSLayersList_pSelectedRTSLayersPlayerGameInput\size() - 1, 0, -1
    rtsLayer = self.selectedRTSLayersList_pSelectedRTSLayersPlayerGameInput\get(index)
    rtsLayer\deselect()
  return
java_overload(SelectedRTSLayersPlayerGameInput, 'deselectAll', 0, nil, '')
SelectedRTSLayersPlayerGameInput.isAnyRTSLayerSelected = =>
  if rawequal(self.selectedRTSLayersList_pSelectedRTSLayersPlayerGameInput\size(), 0)
    return false
  return true
java_overload(SelectedRTSLayersPlayerGameInput, 'isAnyRTSLayerSelected', 0, nil, '')
SelectedRTSLayersPlayerGameInput.getPaintSelectedRTSLayersList = =>
  return self.paintSelectedRTSLayersList_pSelectedRTSLayersPlayerGameInput
java_overload(SelectedRTSLayersPlayerGameInput, 'getPaintSelectedRTSLayersList', 0, nil, '')
SelectedRTSLayersPlayerGameInput.getPreSelectedRTSLayersList = =>
  return self.preSelectedRTSLayersList_pSelectedRTSLayersPlayerGameInput
java_overload(SelectedRTSLayersPlayerGameInput, 'getPreSelectedRTSLayersList', 0, nil, '')
return SelectedRTSLayersPlayerGameInput

