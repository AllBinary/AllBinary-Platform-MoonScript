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
RTSPlayerGameInput = {}
package.loaded['org.allbinary.game.input.RTSPlayerGameInput'] = RTSPlayerGameInput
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
Graphics = java_lazy('javax.microedition.lcdui.Graphics')
RTSFormInput = java_lazy('org.allbinary.game.input.form.RTSFormInput')
RTSLayer = java_lazy('org.allbinary.game.layer.RTSLayer')
RTSLayerInfoPaintable = java_lazy('org.allbinary.game.layer.RTSLayerInfoPaintable')
RTSPlayerLayerInterface = java_lazy('org.allbinary.game.layer.RTSPlayerLayerInterface')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
Features = java_lazy('org.allbinary.game.configuration.feature.Features')
InputFeatureFactory = java_lazy('org.allbinary.game.configuration.feature.InputFeatureFactory')
AllBinaryGameCanvas = java_lazy('org.allbinary.game.displayable.canvas.AllBinaryGameCanvas')
GameKeyEvent = java_lazy('org.allbinary.game.input.event.GameKeyEvent')
NullRTSFormInputFactory = java_lazy('org.allbinary.game.input.form.NullRTSFormInputFactory')
AllBinaryGameLayerManager = java_lazy('org.allbinary.game.layer.AllBinaryGameLayerManager')
AllBinaryTiledLayer = java_lazy('org.allbinary.game.layer.AllBinaryTiledLayer')
NullRTSLayer = java_lazy('org.allbinary.game.layer.NullRTSLayer')
CollidableDestroyableDamageableLayer = java_lazy('org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer')
GPoint = java_lazy('org.allbinary.graphics.GPoint')
BasicColorFactory = java_lazy('org.allbinary.graphics.color.BasicColorFactory')
DisplayChangeEvent = java_lazy('org.allbinary.graphics.displayable.event.DisplayChangeEvent')
MotionGestureEvent = java_lazy('org.allbinary.input.motion.gesture.observer.MotionGestureEvent')
AllBinaryLayer = java_lazy('org.allbinary.layer.AllBinaryLayer')
AllBinaryLayerManager = java_lazy('org.allbinary.layer.AllBinaryLayerManager')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
SecondaryPlayerQueueFactory = java_lazy('org.allbinary.media.audio.SecondaryPlayerQueueFactory')
SelectSound = java_lazy('org.allbinary.media.audio.SelectSound')
BasicGeographicMap = java_lazy('org.allbinary.media.graphics.geography.map.BasicGeographicMap')
GeographicMapCellPosition = java_lazy('org.allbinary.media.graphics.geography.map.GeographicMapCellPosition')
GeographicMapCompositeInterface = java_lazy('org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface')
SimpleGeographicMapCellPositionFactory = java_lazy('org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory')
CommonLabels = java_lazy('org.allbinary.string.CommonLabels')
PlayerGameInput = require('org.allbinary.game.input.PlayerGameInput')
GameInputProcessor = java_lazy('org.allbinary.game.input.GameInputProcessor')
GameInputProcessorUtil = java_lazy('org.allbinary.game.input.GameInputProcessorUtil')
InputFactory = java_lazy('org.allbinary.game.input.InputFactory')
LayerPositionFinderInterface = java_lazy('org.allbinary.game.input.LayerPositionFinderInterface')
RTSPlayerFireGameInputProcessor = java_lazy('org.allbinary.game.input.RTSPlayerFireGameInputProcessor')
RTSPlayerLeftGameInputProcessor = java_lazy('org.allbinary.game.input.RTSPlayerLeftGameInputProcessor')
RTSPlayerRightGameInputProcessor = java_lazy('org.allbinary.game.input.RTSPlayerRightGameInputProcessor')
ScrollMapPlayerGameInput = java_lazy('org.allbinary.game.input.ScrollMapPlayerGameInput')
SelectRTSLayerVisitorFactoryInterface = java_lazy('org.allbinary.game.input.SelectRTSLayerVisitorFactoryInterface')
SelectedRTSLayersPlayerGameInput = java_lazy('org.allbinary.game.input.SelectedRTSLayersPlayerGameInput')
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
RTSPlayerGameInput.__index = RTSPlayerGameInput
RTSPlayerGameInput.className = 'RTSPlayerGameInput'
RTSPlayerGameInput.javaClassName = 'org.allbinary.game.input.RTSPlayerGameInput'
setmetatable(RTSPlayerGameInput, {__index: PlayerGameInput})
RTSPlayerGameInput._init_fields = =>
  self.inputProcessorArray = java_new_array(nil, InputFactory.getInstance().MAX)
  self.removeInputProcessorArray = java_new_array(nil, InputFactory.getInstance().MAX)
  if self.inputList_pRTSPlayerGameInput == nil
    self.inputList_pRTSPlayerGameInput = nil
  self.isSingleKeyProcessing_pRTSPlayerGameInput = Features.getInstance()\isFeature(InputFeatureFactory.getInstance().SINGLE_KEY_REPEAT_PRESS) or Features.getInstance()\isFeature(InputFeatureFactory.getInstance().SINGLE_KEY_PRESS)
  if self.gameCanvas_pRTSPlayerGameInput == nil
    self.gameCanvas_pRTSPlayerGameInput = nil
  self.motionGestureInputList_pRTSPlayerGameInput = BasicArrayListD.new()
  if self.scrollPlayerGameInput_pRTSPlayerGameInput == nil
    self.scrollPlayerGameInput_pRTSPlayerGameInput = nil
  if self.selectedRTSLayerPlayerGameInput_pRTSPlayerGameInput == nil
    self.selectedRTSLayerPlayerGameInput_pRTSPlayerGameInput = nil
  if self.towerInfoPaintable_pRTSPlayerGameInput == nil
    self.towerInfoPaintable_pRTSPlayerGameInput = nil
  if self.rtsPlayerLayerInterface_pRTSPlayerGameInput == nil
    self.rtsPlayerLayerInterface_pRTSPlayerGameInput = nil
  if self.layerPositionFinderInterface_pRTSPlayerGameInput == nil
    self.layerPositionFinderInterface_pRTSPlayerGameInput = nil
  self.selectedRtsFormInput_pRTSPlayerGameInput = NullRTSFormInputFactory.getInstance()
  return
RTSPlayerGameInput._jinit = (self, gameCanvas, inputList, playerInputId, towerInfoPaintable, rtsPlayerLayerInterface, layerPositionFinderInterface, selectRTSLayerVisitorFactoryInterface) ->
  java_super_init(PlayerGameInput, self, inputList, BasicArrayListD.new(), playerInputId)
  RTSPlayerGameInput._init_fields(self)
  self\initInputProcessors()
  self.gameCanvas_pRTSPlayerGameInput = gameCanvas
  self.inputList_pRTSPlayerGameInput = inputList
  self.towerInfoPaintable_pRTSPlayerGameInput = towerInfoPaintable
  self.rtsPlayerLayerInterface_pRTSPlayerGameInput = rtsPlayerLayerInterface
  self.selectedRTSLayerPlayerGameInput_pRTSPlayerGameInput = SelectedRTSLayersPlayerGameInput.new(self\getRTSLayerInfoPaintable(), self\getRtsPlayerLayerInterface(), self.inputList_pRTSPlayerGameInput, playerInputId, selectRTSLayerVisitorFactoryInterface)
  if not rawequal(self.rtsPlayerLayerInterface_pRTSPlayerGameInput, NullRTSLayer.NULL_RTS_LAYER)
    self\setSelectedRtsFormInput(self.rtsPlayerLayerInterface_pRTSPlayerGameInput\getRTSFormInput())
  geographicMapCompositeInterface = self.gameCanvas_pRTSPlayerGameInput\getLayerManager()
  geographicMapInterface = geographicMapCompositeInterface\getGeographicMapInterface()[1]
  self.scrollPlayerGameInput_pRTSPlayerGameInput = ScrollMapPlayerGameInput.new(geographicMapInterface, self.inputList_pRTSPlayerGameInput, playerInputId)
  self.layerPositionFinderInterface_pRTSPlayerGameInput = layerPositionFinderInterface
  return self
RTSPlayerGameInput.new = (...) ->
  self = setmetatable({}, RTSPlayerGameInput)
  RTSPlayerGameInput._jinit(self, ...)
  return self
RTSPlayerGameInput.setAllBinaryGameLayerManager = (allBinaryGameLayerManager) =>
  self.selectedRTSLayerPlayerGameInput_pRTSPlayerGameInput\setAllBinaryGameLayerManager(allBinaryGameLayerManager)
  if not rawequal(self.selectedRtsFormInput_pRTSPlayerGameInput, NullRTSFormInputFactory.getInstance())
    self.selectedRtsFormInput_pRTSPlayerGameInput\setAllBinaryGameLayerManager(allBinaryGameLayerManager)
  return
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryGameLayerManager'))
  java_overload(RTSPlayerGameInput, 'setAllBinaryGameLayerManager', 1, jm_fn_3, 'ClassOrInterfaceType:AllBinaryGameLayerManager')
RTSPlayerGameInput.onDisplayChangeEvent = (displayChangeEvent) =>
  jm_fn_4 = ->
    self.logUtil\putF(self.commonStrings.START, self, 'onDisplayChangeEvent')
    self\getRTSLayerInfoPaintable()\update()
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put(self.commonStrings.EXCEPTION, self, 'onDisplayChangeEvent', e)
  if not try_ok
    error(try_error, 0)
  return
do
  jm_fn_5 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'DisplayChangeEvent'))
  java_overload(RTSPlayerGameInput, 'onDisplayChangeEvent', 1, jm_fn_5, 'ClassOrInterfaceType:DisplayChangeEvent')
RTSPlayerGameInput.left = =>
  self.rtsPlayerLayerInterface_pRTSPlayerGameInput\getCurrentScrollSelectionForm()\processInputKey(Canvas.LEFT)
  return
java_overload(RTSPlayerGameInput, 'left', 0, nil, '')
RTSPlayerGameInput.right = =>
  self.rtsPlayerLayerInterface_pRTSPlayerGameInput\getCurrentScrollSelectionForm()\processInputKey(Canvas.RIGHT)
  return
java_overload(RTSPlayerGameInput, 'right', 0, nil, '')
RTSPlayerGameInput.initInputProcessors = =>
  self.inputProcessorArray[Canvas.LEFT + 1] = RTSPlayerLeftGameInputProcessor.new(self)
  self.inputProcessorArray[Canvas.KEY_NUM0 + 1] = self.inputProcessorArray[Canvas.LEFT + 1]
  self.inputProcessorArray[Canvas.RIGHT + 1] = RTSPlayerRightGameInputProcessor.new(self)
  self.inputProcessorArray[Canvas.KEY_POUND + 1] = self.inputProcessorArray[Canvas.RIGHT + 1]
  self.removeInputProcessorArray[Canvas.KEY_NUM1 + 1] = RTSPlayerFireGameInputProcessor.new(self)
  self.removeInputProcessorArray[Canvas.KEY_NUM3 + 1] = self.removeInputProcessorArray[Canvas.KEY_NUM1 + 1]
  self.removeInputProcessorArray[Canvas.KEY_NUM3 + 1] = self.removeInputProcessorArray[Canvas.KEY_NUM1 + 1]
  self.removeInputProcessorArray[Canvas.LEFT + 1] = self.removeInputProcessorArray[Canvas.KEY_NUM1 + 1]
  self.removeInputProcessorArray[Canvas.RIGHT + 1] = self.removeInputProcessorArray[Canvas.KEY_NUM1 + 1]
  self.removeInputProcessorArray[Canvas.KEY_NUM0 + 1] = self.removeInputProcessorArray[Canvas.KEY_NUM1 + 1]
  self.removeInputProcessorArray[Canvas.KEY_POUND + 1] = self.removeInputProcessorArray[Canvas.KEY_NUM1 + 1]
  GameInputProcessorUtil.init(self.inputProcessorArray)
  GameInputProcessorUtil.init(self.removeInputProcessorArray)
  return
java_overload(RTSPlayerGameInput, 'initInputProcessors', 0, nil, '')
RTSPlayerGameInput.processInput = (layerManager) =>
  jm_fn_6 = ->
    self\processMotionInput(layerManager)
    size = self.inputList_pRTSPlayerGameInput\size()
    key = 0
    for index = 0, size - 1
      gameKeyEvent = self.inputList_pRTSPlayerGameInput\get(index)
      key = gameKeyEvent\getKey()
      self\getScrollPlayerGameInput()\processInputKey(key)
      self\getSelectedBuildingPlayerGameInput()\processInputKey(key)
      self.inputProcessorArray[key + 1]\processEvent(layerManager, gameKeyEvent)
      self.removeInputProcessorArray[key + 1]\processEvent(layerManager, gameKeyEvent)
    if self\isIsSingleKeyProcessing()
      self\clear()
    else
      self\update()
    return
  try_ok, try_error, try_value = pcall(jm_fn_6)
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
  jm_fn_7 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryLayerManager'))
  java_overload(RTSPlayerGameInput, 'processInput', 1, jm_fn_7, 'ClassOrInterfaceType:AllBinaryLayerManager')
RTSPlayerGameInput.processMotionInput = (layerManager) =>
  return
do
  jm_fn_8 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryLayerManager'))
  java_overload(RTSPlayerGameInput, 'processMotionInput', 1, jm_fn_8, 'ClassOrInterfaceType:AllBinaryLayerManager')
RTSPlayerGameInput.select = (motionGestureEvent) =>
  point = motionGestureEvent\getCurrentPoint()
  geographicMapCompositeInterface = self.gameCanvas_pRTSPlayerGameInput\getLayerManager()
  geographicMapInterface = geographicMapCompositeInterface\getGeographicMapInterface()[1]
  allBinaryTiledLayer = geographicMapInterface\getAllBinaryTiledLayer()
  x = (((point\getX() + allBinaryTiledLayer\getXP()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  y = (((point\getY() + allBinaryTiledLayer\getYP()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  geographicMapCellPosition = geographicMapInterface\getCellPositionAtXYNoThrow(x, y)
  if not rawequal(geographicMapCellPosition, SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)
    SecondaryPlayerQueueFactory.getInstance()\add(SelectSound.getInstance())
    layer = self.layerPositionFinderInterface_pRTSPlayerGameInput\getLayerInterface(geographicMapCellPosition)
    if rawequal(layer, AllBinaryLayer.NULL_ALLBINARY_LAYER)
      layer = CollidableDestroyableDamageableLayer.getNullInstance()
    else
      geographicMapCellPosition = geographicMapInterface\getCellPositionAtXY(layer\getXP(), layer\getYP())
    foundRTSLayer = layer
    self\setSelectedRTSLayer(foundRTSLayer, geographicMapCellPosition)
  else
    commonLabels = CommonLabels.getInstance()
    self.logUtil\putF(require('allbinary_java').to_string(StringMaker.new()\append('Off Of Map -')\append(commonLabels.WIDTH_LABEL)\appendint(allBinaryTiledLayer\getWidth())\append(commonLabels.HEIGHT_LABEL)\appendint(allBinaryTiledLayer\getHeight())), self, 'select')
  return
do
  jm_fn_9 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'MotionGestureEvent'))
  java_overload(RTSPlayerGameInput, 'select', 1, jm_fn_9, 'ClassOrInterfaceType:MotionGestureEvent')
RTSPlayerGameInput.setSelectedRTSLayer = (rtsLayer, geographicMapCellPosition) =>
  self\getSelectedBuildingPlayerGameInput()\setSelectedRTSLayer(rtsLayer)
  return
do
  jm_fn_10 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or java_is(java_a1, 'CollidableDestroyableDamageableLayer')) and (java_a2 == nil or java_is(java_a2, 'GeographicMapCellPosition'))
  java_overload(RTSPlayerGameInput, 'setSelectedRTSLayer', 2, jm_fn_10, 'ClassOrInterfaceType:CollidableDestroyableDamageableLayer,ClassOrInterfaceType:GeographicMapCellPosition')
RTSPlayerGameInput.paint = (graphics) =>
  geographicMapCellPosition = self\getSelectedRtsFormInput()\getSelectedGeographicCellPosition()
  geographicMapCompositeInterface = self.gameCanvas_pRTSPlayerGameInput\getLayerManager()
  geographicMapInterface = geographicMapCompositeInterface\getGeographicMapInterface()[1]
  allBinaryTiledLayer = geographicMapInterface\getAllBinaryTiledLayer()
  graphics\setColor(require('allbinary_java').number_value(BasicColorFactory.getInstance().GREEN, 'intValue'))
  list = self\getSelectedBuildingPlayerGameInput()\getPaintSelectedRTSLayersList()
  width = 0
  height = 0
  if list\size() > 0
    for index = list\size() - 1, 0, -1
      rtsLayer = list\get(index)
      width = rtsLayer\getWidth()
      height = rtsLayer\getHeight()
      graphics\drawRect((((rtsLayer\getXP() - allBinaryTiledLayer\getXP()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((rtsLayer\getYP() - allBinaryTiledLayer\getYP()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), width, height)
  elseif not rawequal(geographicMapCellPosition, SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)
    point = geographicMapCellPosition\getPoint()
    width = allBinaryTiledLayer\getCellWidth()
    height = allBinaryTiledLayer\getCellHeight()
    graphics\drawRect((((point\getX() - allBinaryTiledLayer\getXP()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((point\getY() - allBinaryTiledLayer\getYP()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), width, height)
  return
do
  jm_fn_11 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(RTSPlayerGameInput, 'paint', 1, jm_fn_11, 'ClassOrInterfaceType:Graphics')
RTSPlayerGameInput.updatePaintable = =>
  return
java_overload(RTSPlayerGameInput, 'updatePaintable', 0, nil, '')
RTSPlayerGameInput.getSelectedBuildingPlayerGameInput = =>
  return self.selectedRTSLayerPlayerGameInput_pRTSPlayerGameInput
java_overload(RTSPlayerGameInput, 'getSelectedBuildingPlayerGameInput', 0, nil, '')
RTSPlayerGameInput.getSelectedRtsFormInput = =>
  return self.selectedRtsFormInput_pRTSPlayerGameInput
java_overload(RTSPlayerGameInput, 'getSelectedRtsFormInput', 0, nil, '')
RTSPlayerGameInput.setSelectedRtsFormInput = (selectedRtsFormInput) =>
  self.logUtil\putF(require('allbinary_java').to_string(StringMaker.new()\append('RTSFormInput: ')\append(StringUtil.getInstance()\toString(selectedRtsFormInput))), self, 'setSelectedRtsFormInput')
  self.selectedRtsFormInput_pRTSPlayerGameInput = selectedRtsFormInput
  return
do
  jm_fn_12 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'RTSFormInput'))
  java_overload(RTSPlayerGameInput, 'setSelectedRtsFormInput', 1, jm_fn_12, 'ClassOrInterfaceType:RTSFormInput')
RTSPlayerGameInput.getRtsPlayerLayerInterface = =>
  return self.rtsPlayerLayerInterface_pRTSPlayerGameInput
java_overload(RTSPlayerGameInput, 'getRtsPlayerLayerInterface', 0, nil, '')
RTSPlayerGameInput.getRTSLayerInfoPaintable = =>
  return self.towerInfoPaintable_pRTSPlayerGameInput
java_overload(RTSPlayerGameInput, 'getRTSLayerInfoPaintable', 0, nil, '')
RTSPlayerGameInput.getMotionGestureInputList = =>
  return self.motionGestureInputList_pRTSPlayerGameInput
java_overload(RTSPlayerGameInput, 'getMotionGestureInputList', 0, nil, '')
RTSPlayerGameInput.getGameCanvas = =>
  return self.gameCanvas_pRTSPlayerGameInput
java_overload(RTSPlayerGameInput, 'getGameCanvas', 0, nil, '')
RTSPlayerGameInput.isIsSingleKeyProcessing = =>
  return self.isSingleKeyProcessing_pRTSPlayerGameInput
java_overload(RTSPlayerGameInput, 'isIsSingleKeyProcessing', 0, nil, '')
RTSPlayerGameInput.getScrollPlayerGameInput = =>
  return self.scrollPlayerGameInput_pRTSPlayerGameInput
java_overload(RTSPlayerGameInput, 'getScrollPlayerGameInput', 0, nil, '')
return RTSPlayerGameInput

