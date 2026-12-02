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
RTSPlayerGameInput.__index = RTSPlayerGameInput
RTSPlayerGameInput.className = 'RTSPlayerGameInput'
RTSPlayerGameInput.javaClassName = 'org.allbinary.game.input.RTSPlayerGameInput'
setmetatable(RTSPlayerGameInput, {__index: PlayerGameInput})
RTSPlayerGameInput._init_fields = =>
  self.inputProcessorArray = java_new_array(nil, InputFactory.getInstance().MAX)
  self.removeInputProcessorArray = java_new_array(nil, InputFactory.getInstance().MAX)
  if self.inputList == nil
    self.inputList = nil
  self.isSingleKeyProcessing = Features.getInstance()\isFeature(InputFeatureFactory.getInstance().SINGLE_KEY_REPEAT_PRESS) or Features.getInstance()\isFeature(InputFeatureFactory.getInstance().SINGLE_KEY_PRESS)
  if self.gameCanvas == nil
    self.gameCanvas = nil
  self.motionGestureInputList = BasicArrayListD.new()
  if self.scrollPlayerGameInput == nil
    self.scrollPlayerGameInput = nil
  if self.selectedRTSLayerPlayerGameInput == nil
    self.selectedRTSLayerPlayerGameInput = nil
  if self.towerInfoPaintable == nil
    self.towerInfoPaintable = nil
  if self.rtsPlayerLayerInterface == nil
    self.rtsPlayerLayerInterface = nil
  if self.layerPositionFinderInterface == nil
    self.layerPositionFinderInterface = nil
  self.selectedRtsFormInput = NullRTSFormInputFactory.getInstance()
  return
RTSPlayerGameInput._jinit = (self, gameCanvas, inputList, playerInputId, towerInfoPaintable, rtsPlayerLayerInterface, layerPositionFinderInterface, selectRTSLayerVisitorFactoryInterface) ->
  java_super_init(PlayerGameInput, self, inputList, BasicArrayListD.new(), playerInputId)
  RTSPlayerGameInput._init_fields(self)
  self\initInputProcessors()
  self.gameCanvas = gameCanvas
  self.inputList = inputList
  self.towerInfoPaintable = towerInfoPaintable
  self.rtsPlayerLayerInterface = rtsPlayerLayerInterface
  self.selectedRTSLayerPlayerGameInput = SelectedRTSLayersPlayerGameInput.new(self\getRTSLayerInfoPaintable(), self\getRtsPlayerLayerInterface(), self.inputList, playerInputId, selectRTSLayerVisitorFactoryInterface)
  if not rawequal(self.rtsPlayerLayerInterface, NullRTSLayer.NULL_RTS_LAYER)
    self\setSelectedRtsFormInput(self.rtsPlayerLayerInterface\getRTSFormInput())
  geographicMapCompositeInterface = self.gameCanvas\getLayerManager()
  geographicMapInterface = geographicMapCompositeInterface\getGeographicMapInterface()[1]
  self.scrollPlayerGameInput = ScrollMapPlayerGameInput.new(geographicMapInterface, self.inputList, playerInputId)
  self.layerPositionFinderInterface = layerPositionFinderInterface
  return self
RTSPlayerGameInput.new = (...) ->
  self = setmetatable({}, RTSPlayerGameInput)
  RTSPlayerGameInput._jinit(self, ...)
  return self
RTSPlayerGameInput.setAllBinaryGameLayerManager = (allBinaryGameLayerManager) =>
  self.selectedRTSLayerPlayerGameInput\setAllBinaryGameLayerManager(allBinaryGameLayerManager)
  if not rawequal(self.selectedRtsFormInput, NullRTSFormInputFactory.getInstance())
    self.selectedRtsFormInput\setAllBinaryGameLayerManager(allBinaryGameLayerManager)
  return
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryGameLayerManager'))
  java_overload(RTSPlayerGameInput, 'setAllBinaryGameLayerManager', 1, jm_fn_3)
RTSPlayerGameInput.onDisplayChangeEvent = (displayChangeEvent) =>
  jm_fn_4 = ->
    self.logUtil\putF(self.commonStrings.START, self, 'onDisplayChangeEvent')
    self\getRTSLayerInfoPaintable()\update()
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, 'onDisplayChangeEvent', e)
  return
do
  jm_fn_5 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'DisplayChangeEvent'))
  java_overload(RTSPlayerGameInput, 'onDisplayChangeEvent', 1, jm_fn_5)
RTSPlayerGameInput.left = =>
  self.rtsPlayerLayerInterface\getCurrentScrollSelectionForm()\processInputKey(Canvas.LEFT)
  return
java_overload(RTSPlayerGameInput, 'left', 0)
RTSPlayerGameInput.right = =>
  self.rtsPlayerLayerInterface\getCurrentScrollSelectionForm()\processInputKey(Canvas.RIGHT)
  return
java_overload(RTSPlayerGameInput, 'right', 0)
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
java_overload(RTSPlayerGameInput, 'initInputProcessors', 0)
RTSPlayerGameInput.processInput = (layerManager) =>
  jm_fn_6 = ->
    self\processMotionInput(layerManager)
    size = self.inputList\size()
    key = 0
    for index = 0, size - 1
      gameKeyEvent = self.inputList\get(index)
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
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, self.gameInputStrings.PROCESS_INPUT, e)
  return
do
  jm_fn_7 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryLayerManager'))
  java_overload(RTSPlayerGameInput, 'processInput', 1, jm_fn_7)
RTSPlayerGameInput.processMotionInput = (layerManager) =>
  return
do
  jm_fn_8 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryLayerManager'))
  java_overload(RTSPlayerGameInput, 'processMotionInput', 1, jm_fn_8)
RTSPlayerGameInput.select = (motionGestureEvent) =>
  point = motionGestureEvent\getCurrentPoint()
  geographicMapCompositeInterface = self.gameCanvas\getLayerManager()
  geographicMapInterface = geographicMapCompositeInterface\getGeographicMapInterface()[1]
  allBinaryTiledLayer = geographicMapInterface\getAllBinaryTiledLayer()
  x = point\getX() + allBinaryTiledLayer\getXP()
  y = point\getY() + allBinaryTiledLayer\getYP()
  geographicMapCellPosition = geographicMapInterface\getCellPositionAtXYNoThrow(x, y)
  if not rawequal(geographicMapCellPosition, SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)
    SecondaryPlayerQueueFactory.getInstance()\add(SelectSound.getInstance())
    layer = self.layerPositionFinderInterface\getLayerInterface(geographicMapCellPosition)
    if rawequal(layer, AllBinaryLayer.NULL_ALLBINARY_LAYER)
      layer = CollidableDestroyableDamageableLayer.getNullInstance()
    else
      geographicMapCellPosition = geographicMapInterface\getCellPositionAtXY(layer\getXP(), layer\getYP())
    foundRTSLayer = layer
    self\setSelectedRTSLayer(foundRTSLayer, geographicMapCellPosition)
  else
    commonLabels = CommonLabels.getInstance()
    self.logUtil\putF(tostring(StringMaker.new()\append('Off Of Map -')\append(commonLabels.WIDTH_LABEL)\appendint(java_int(allBinaryTiledLayer\getWidth()))\append(commonLabels.HEIGHT_LABEL)\appendint(java_int(allBinaryTiledLayer\getHeight()))), self, 'select')
  return
do
  jm_fn_9 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'MotionGestureEvent'))
  java_overload(RTSPlayerGameInput, 'select', 1, jm_fn_9)
RTSPlayerGameInput.setSelectedRTSLayer = (rtsLayer, geographicMapCellPosition) =>
  self\getSelectedBuildingPlayerGameInput()\setSelectedRTSLayer(rtsLayer)
  return
do
  jm_fn_10 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or java_is(java_a1, 'CollidableDestroyableDamageableLayer')) and (java_a2 == nil or java_is(java_a2, 'GeographicMapCellPosition'))
  java_overload(RTSPlayerGameInput, 'setSelectedRTSLayer', 2, jm_fn_10)
RTSPlayerGameInput.paint = (graphics) =>
  geographicMapCellPosition = self\getSelectedRtsFormInput()\getSelectedGeographicCellPosition()
  geographicMapCompositeInterface = self.gameCanvas\getLayerManager()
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
      graphics\drawRect(rtsLayer\getXP() - allBinaryTiledLayer\getXP(), rtsLayer\getYP() - allBinaryTiledLayer\getYP(), width, height)
  elseif not rawequal(geographicMapCellPosition, SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)
    point = geographicMapCellPosition\getPoint()
    width = allBinaryTiledLayer\getCellWidth()
    height = allBinaryTiledLayer\getCellHeight()
    graphics\drawRect(point\getX() - allBinaryTiledLayer\getXP(), point\getY() - allBinaryTiledLayer\getYP(), width, height)
  return
do
  jm_fn_11 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(RTSPlayerGameInput, 'paint', 1, jm_fn_11)
RTSPlayerGameInput.updatePaintable = =>
  return
java_overload(RTSPlayerGameInput, 'updatePaintable', 0)
RTSPlayerGameInput.getSelectedBuildingPlayerGameInput = =>
  return self.selectedRTSLayerPlayerGameInput
java_overload(RTSPlayerGameInput, 'getSelectedBuildingPlayerGameInput', 0)
RTSPlayerGameInput.getSelectedRtsFormInput = =>
  return self.selectedRtsFormInput
java_overload(RTSPlayerGameInput, 'getSelectedRtsFormInput', 0)
RTSPlayerGameInput.setSelectedRtsFormInput = (selectedRtsFormInput) =>
  self.logUtil\putF(tostring(StringMaker.new()\append('RTSFormInput: ')\append(StringUtil.getInstance()\toString(selectedRtsFormInput))), self, 'setSelectedRtsFormInput')
  self.selectedRtsFormInput = selectedRtsFormInput
  return
do
  jm_fn_12 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'RTSFormInput'))
  java_overload(RTSPlayerGameInput, 'setSelectedRtsFormInput', 1, jm_fn_12)
RTSPlayerGameInput.getRtsPlayerLayerInterface = =>
  return self.rtsPlayerLayerInterface
java_overload(RTSPlayerGameInput, 'getRtsPlayerLayerInterface', 0)
RTSPlayerGameInput.getRTSLayerInfoPaintable = =>
  return self.towerInfoPaintable
java_overload(RTSPlayerGameInput, 'getRTSLayerInfoPaintable', 0)
RTSPlayerGameInput.getMotionGestureInputList = =>
  return self.motionGestureInputList
java_overload(RTSPlayerGameInput, 'getMotionGestureInputList', 0)
RTSPlayerGameInput.getGameCanvas = =>
  return self.gameCanvas
java_overload(RTSPlayerGameInput, 'getGameCanvas', 0)
RTSPlayerGameInput.isIsSingleKeyProcessing = =>
  return self.isSingleKeyProcessing
java_overload(RTSPlayerGameInput, 'isIsSingleKeyProcessing', 0)
RTSPlayerGameInput.getScrollPlayerGameInput = =>
  return self.scrollPlayerGameInput
java_overload(RTSPlayerGameInput, 'getScrollPlayerGameInput', 0)
return RTSPlayerGameInput

