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
HumanRTSPlayerGameInput = {}
package.loaded['org.allbinary.game.input.HumanRTSPlayerGameInput'] = HumanRTSPlayerGameInput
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
Graphics = java_lazy('javax.microedition.lcdui.Graphics')
RTSFormInput = java_lazy('org.allbinary.game.input.form.RTSFormInput')
MultiSelectPaintable = java_lazy('org.allbinary.game.layer.MultiSelectPaintable')
RTSGameStrings = java_lazy('org.allbinary.game.layer.RTSGameStrings')
RTSLayer = java_lazy('org.allbinary.game.layer.RTSLayer')
RTSLayerInfoPaintable = java_lazy('org.allbinary.game.layer.RTSLayerInfoPaintable')
RTSPlayerLayerInterface = java_lazy('org.allbinary.game.layer.RTSPlayerLayerInterface')
GameStateFactory = java_lazy('org.allbinary.game.state.GameStateFactory')
EndLevelNoBuildingSelectedTouchButtonsBuilder = java_lazy('org.allbinary.input.motion.button.EndLevelNoBuildingSelectedTouchButtonsBuilder')
EndLevelTouchButtonsBuilder = java_lazy('org.allbinary.input.motion.button.EndLevelTouchButtonsBuilder')
NoBuildingSelectedTouchButtonsBuilder = java_lazy('org.allbinary.input.motion.button.NoBuildingSelectedTouchButtonsBuilder')
RTSTouchButtonsBuilder = java_lazy('org.allbinary.input.motion.button.RTSTouchButtonsBuilder')
SelectBuildingSound = java_lazy('org.allbinary.media.audio.SelectBuildingSound')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
BooleanFactory = java_lazy('org.allbinary.logic.java.bool.BooleanFactory')
AllBinaryGameCanvas = java_lazy('org.allbinary.game.displayable.canvas.AllBinaryGameCanvas')
AllBinaryGameLayerManager = java_lazy('org.allbinary.game.layer.AllBinaryGameLayerManager')
GameNotificationEvent = java_lazy('org.allbinary.game.layer.hud.event.GameNotificationEvent')
GameNotificationEventHandler = java_lazy('org.allbinary.game.layer.hud.event.GameNotificationEventHandler')
CollidableDestroyableDamageableLayer = java_lazy('org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer')
GPoint = java_lazy('org.allbinary.graphics.GPoint')
PointFactory = java_lazy('org.allbinary.graphics.PointFactory')
BasicColorFactory = java_lazy('org.allbinary.graphics.color.BasicColorFactory')
ScrollSelectionForm = java_lazy('org.allbinary.graphics.form.ScrollSelectionForm')
ABCustomItem = java_lazy('org.allbinary.graphics.form.item.ABCustomItem')
NullInitUpdatePaintable = java_lazy('org.allbinary.graphics.paint.NullInitUpdatePaintable')
TouchButtonsBuilderFactory = java_lazy('org.allbinary.input.motion.button.TouchButtonsBuilderFactory')
MotionGestureInput = java_lazy('org.allbinary.input.motion.gesture.MotionGestureInput')
TouchMotionGestureFactory = java_lazy('org.allbinary.input.motion.gesture.TouchMotionGestureFactory')
BaseMotionGestureEventListener = java_lazy('org.allbinary.input.motion.gesture.observer.BaseMotionGestureEventListener')
BasicMotionGesturesHandler = java_lazy('org.allbinary.input.motion.gesture.observer.BasicMotionGesturesHandler')
MotionGestureEvent = java_lazy('org.allbinary.input.motion.gesture.observer.MotionGestureEvent')
AllBinaryLayerManager = java_lazy('org.allbinary.layer.AllBinaryLayerManager')
SmallIntegerSingletonFactory = java_lazy('org.allbinary.logic.math.SmallIntegerSingletonFactory')
CommonLabels = java_lazy('org.allbinary.string.CommonLabels')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
RectangleCollisionUtil = java_lazy('org.allbinary.math.RectangleCollisionUtil')
ErrorSound = java_lazy('org.allbinary.media.audio.ErrorSound')
BasicGeographicMap = java_lazy('org.allbinary.media.graphics.geography.map.BasicGeographicMap')
GeographicMapCellPosition = java_lazy('org.allbinary.media.graphics.geography.map.GeographicMapCellPosition')
GeographicMapCompositeInterface = java_lazy('org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface')
ViewPositionBase = java_lazy('org.allbinary.view.ViewPositionBase')
RTSPlayerGameInput = require('org.allbinary.game.input.RTSPlayerGameInput')
LayerPositionFinderInterface = java_lazy('org.allbinary.game.input.LayerPositionFinderInterface')
SelectRTSLayerVisitorFactoryInterface = java_lazy('org.allbinary.game.input.SelectRTSLayerVisitorFactoryInterface')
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
HumanRTSPlayerGameInput.__index = HumanRTSPlayerGameInput
HumanRTSPlayerGameInput.className = 'HumanRTSPlayerGameInput'
HumanRTSPlayerGameInput.javaClassName = 'org.allbinary.game.input.HumanRTSPlayerGameInput'
setmetatable(HumanRTSPlayerGameInput, {__index: RTSPlayerGameInput})
HumanRTSPlayerGameInput.java_implements = ' BaseMotionGestureEventListener '
HumanRTSPlayerGameInput.java_interfaces = ->
  return {BaseMotionGestureEventListener}
HumanRTSPlayerGameInput._init_fields = =>
  self.isDragging_pHumanRTSPlayerGameInput = false
  self.gameStateFactory = GameStateFactory.getInstance()
  self.rectangleCollisionUtil_pHumanRTSPlayerGameInput = RectangleCollisionUtil.getInstance()
  self.touchMotionGestureFactory_pHumanRTSPlayerGameInput = TouchMotionGestureFactory.getInstance()
  self.PRESSED_pHumanRTSPlayerGameInput = self.touchMotionGestureFactory_pHumanRTSPlayerGameInput.PRESSED
  self.RELEASED_pHumanRTSPlayerGameInput = self.touchMotionGestureFactory_pHumanRTSPlayerGameInput.RELEASED
  if self.touchButtonsBuilderFactory_pHumanRTSPlayerGameInput == nil
    self.touchButtonsBuilderFactory_pHumanRTSPlayerGameInput = nil
  if self.notYoursGameNotificationEvent_pHumanRTSPlayerGameInput == nil
    self.notYoursGameNotificationEvent_pHumanRTSPlayerGameInput = nil
  self.selectedRtsLayer_pHumanRTSPlayerGameInput = CollidableDestroyableDamageableLayer.getNullInstance()
  self.startPoint_pHumanRTSPlayerGameInput = PointFactory.getInstance().ZERO_ZERO
  self.endPoint_pHumanRTSPlayerGameInput = PointFactory.getInstance().ZERO_ZERO
  self.POSSIBLE = 'Possible: '
  self.AT = 'At: '
  self.METHOD = 'makeSelection'
  self.ADDING = 'Adding: '
  self.SPACE = CommonSeps.getInstance().SPACE
  self.multiSelectPaintable_pHumanRTSPlayerGameInput = MultiSelectPaintable.new()
  return
HumanRTSPlayerGameInput._jinit = (self, gameCanvas, inputList, playerInputId, towerInfoPaintable, rtsPlayerLayerInterface, layerPositionFinderInterface, selectRTSLayerVisitorFactoryInterface, touchButtonsBuilderFactory) ->
  java_super_init(RTSPlayerGameInput, self, gameCanvas, inputList, playerInputId, towerInfoPaintable, rtsPlayerLayerInterface, layerPositionFinderInterface, selectRTSLayerVisitorFactoryInterface)
  HumanRTSPlayerGameInput._init_fields(self)
  self.touchButtonsBuilderFactory_pHumanRTSPlayerGameInput = touchButtonsBuilderFactory
  basicColorFactory = BasicColorFactory.getInstance()
  self.notYoursGameNotificationEvent_pHumanRTSPlayerGameInput = GameNotificationEvent.new(self, RTSGameStrings.getInstance().NOT_YOURS, SmallIntegerSingletonFactory.getInstance()\getAt(2), basicColorFactory.PINK, BooleanFactory.getInstance().FALSE)
  BasicMotionGesturesHandler.getInstance()\addListenerInterface(self)
  return self
HumanRTSPlayerGameInput.new = (...) ->
  self = setmetatable({}, HumanRTSPlayerGameInput)
  HumanRTSPlayerGameInput._jinit(self, ...)
  return self
HumanRTSPlayerGameInput.setAllBinaryGameLayerManager = (allBinaryGameLayerManager) =>
  geographicMapCompositeInterface = allBinaryGameLayerManager
  geographicMapInterface = geographicMapCompositeInterface\getGeographicMapInterface()[1]
  self.notYoursGameNotificationEvent_pHumanRTSPlayerGameInput\setBasicColorP(geographicMapInterface\getForegroundBasicColor())
  return
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryGameLayerManager'))
  java_overload(HumanRTSPlayerGameInput, 'setAllBinaryGameLayerManager', 1, jm_fn_3, 'ClassOrInterfaceType:AllBinaryGameLayerManager')
HumanRTSPlayerGameInput.processDraggingMotionInput = (layerManager) =>
  motionGestureEvent = self\getMotionGestureInputList()\get(self\getMotionGestureInputList()\size() - 1)
  motionGestureInput = motionGestureEvent\getMotionGesture()
  rtsFormInput = self\getSelectedRtsFormInput()
  if rawequal(motionGestureInput, self.PRESSED_pHumanRTSPlayerGameInput)
    point = motionGestureEvent\getCurrentPoint()
    if self\getRtsPlayerLayerInterface()\getCurrentScrollSelectionForm()\isInForm(point)
      self.isDragging_pHumanRTSPlayerGameInput = rtsFormInput\processSticky(self\getSelectedRtsLayer(), self\getRtsPlayerLayerInterface(), layerManager, point)
  elseif rawequal(motionGestureInput, self.RELEASED_pHumanRTSPlayerGameInput)
    point = motionGestureEvent\getCurrentPoint()
    if self\getRtsPlayerLayerInterface()\getCurrentScrollSelectionForm()\isInForm(point)
      rtsFormInput\processAtPoint(self\getSelectedRtsLayer(), self\getRtsPlayerLayerInterface(), layerManager, point)
    elseif rtsFormInput\isStickyItemSelected()
      previousRtsFormInput = rtsFormInput
      self\select(motionGestureEvent)
      self\getSelectedBuildingPlayerGameInput()\selectAllPreselected()
      previousRtsFormInput\processAtPoint(self\getSelectedRtsLayer(), self\getRtsPlayerLayerInterface(), layerManager, point)
      self\getSelectedBuildingPlayerGameInput()\deselectAllPreselected()
    else
      self\select(motionGestureEvent)
    rtsFormInput\setStickyItemSelected(false)
    rtsFormInput\setSelectedStickyItem(ABCustomItem.getNullInstance())
    rtsFormInput\setSelectedStickyItemIndex(-(1))
    return true
  return false
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryLayerManager'))
  java_overload(HumanRTSPlayerGameInput, 'processDraggingMotionInput', 1, jm_fn_4, 'ClassOrInterfaceType:AllBinaryLayerManager')
HumanRTSPlayerGameInput.makeSelection = =>
  rtsLayerList = self\getRtsPlayerLayerInterface()\getPlayerOwnedRTSLayers().rtsLayerList
  rectX1 = self.startPoint_pHumanRTSPlayerGameInput\getX()
  rectY1 = self.startPoint_pHumanRTSPlayerGameInput\getY()
  rectX2 = self.endPoint_pHumanRTSPlayerGameInput\getX()
  rectY2 = self.endPoint_pHumanRTSPlayerGameInput\getY()
  if rectX1 > rectX2
    rectX2 = rectX1
    rectX1 = self.endPoint_pHumanRTSPlayerGameInput\getX()
  if rectY1 > rectY2
    rectY2 = rectY1
    rectY1 = self.endPoint_pHumanRTSPlayerGameInput\getY()
  stringBuffer = StringMaker.new()
  stringBuffer\append(self.AT)
  stringBuffer\appendint(rectX1)
  stringBuffer\append(self.SPACE)
  stringBuffer\appendint(rectY1)
  stringBuffer\append(self.SPACE)
  stringBuffer\appendint(rectX2)
  stringBuffer\append(self.SPACE)
  stringBuffer\appendint(rectY2)
  self.logUtil\putF(require('allbinary_java').to_string(stringBuffer), self, self.METHOD)
  rtsLayer = nil
  for index = rtsLayerList\size() - 1, 0, -1
    rtsLayer = rtsLayerList\get(index)
    stringBuffer\delete(0, stringBuffer\length())
    viewPosition = rtsLayer\getViewPosition()
    stringBuffer\append(self.POSSIBLE)
    stringBuffer\append(rtsLayer\getName())
    stringBuffer\append(self.SPACE)
    stringBuffer\append(self.AT)
    stringBuffer\appendint(((((viewPosition\getX() + rtsLayer\getHalfWidth()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)))
    stringBuffer\append(self.SPACE)
    stringBuffer\appendint(((((viewPosition\getY() + rtsLayer\getHalfHeight()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)))
    self.logUtil\putF(require('allbinary_java').to_string(stringBuffer), self, self.METHOD)
    if self.rectangleCollisionUtil_pHumanRTSPlayerGameInput\isInside(rectX1, rectY1, rectX2, rectY2, (((viewPosition\getX() + rtsLayer\getHalfWidth()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((viewPosition\getY() + rtsLayer\getHalfHeight()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
      self.logUtil\putF(require('allbinary_java').to_string(StringMaker.new()\append(self.ADDING)\append(rtsLayer\getName())), self, self.METHOD)
      rtsLayer\select()
      self\getSelectedBuildingPlayerGameInput()\addSelectedRTSLayer(rtsLayer)
  gameLayer = self\getSelectedBuildingPlayerGameInput()\getLastSelectedRtsLayer()
  if not rawequal(gameLayer, CollidableDestroyableDamageableLayer.getNullInstance())
    lastRTSLayer = gameLayer
    if not rawequal(lastRTSLayer\getScrollSelectionForm(), ScrollSelectionForm.getNullScrollSelectionForm())
      self\updateForm(lastRTSLayer\getScrollSelectionForm(), lastRTSLayer\getRTSFormInput())
      self\setSelectedRtsLayer(lastRTSLayer)
  self\updatePaintable()
  return
java_overload(HumanRTSPlayerGameInput, 'makeSelection', 0, nil, '')
HumanRTSPlayerGameInput.processSelectionBoxMotionInput = (layerManager) =>
  for index = self\getMotionGestureInputList()\size() - 1, 0, -1
    motionGestureEvent = self\getMotionGestureInputList()\get(index)
    motionGestureInput = motionGestureEvent\getMotionGesture()
    point = motionGestureEvent\getCurrentPoint()
    if rawequal(motionGestureInput, self.touchMotionGestureFactory_pHumanRTSPlayerGameInput.PRESSED)
      self.startPoint_pHumanRTSPlayerGameInput = point
      self.endPoint_pHumanRTSPlayerGameInput = point
    elseif rawequal(motionGestureInput, self.touchMotionGestureFactory_pHumanRTSPlayerGameInput.RELEASED)
      self.endPoint_pHumanRTSPlayerGameInput = point
      self\makeSelection()
      self.startPoint_pHumanRTSPlayerGameInput = PointFactory.getInstance().ZERO_ZERO
      self.endPoint_pHumanRTSPlayerGameInput = PointFactory.getInstance().ZERO_ZERO
    else
      self.endPoint_pHumanRTSPlayerGameInput = point
  return
do
  jm_fn_5 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryLayerManager'))
  java_overload(HumanRTSPlayerGameInput, 'processSelectionBoxMotionInput', 1, jm_fn_5, 'ClassOrInterfaceType:AllBinaryLayerManager')
HumanRTSPlayerGameInput.processMotionInput = (layerManager) =>
  if self\getMotionGestureInputList()\size() > 0
    endDrag = self\processDraggingMotionInput(layerManager)
    if not (self.isDragging_pHumanRTSPlayerGameInput)
      self\processSelectionBoxMotionInput(layerManager)
    if endDrag
      self.isDragging_pHumanRTSPlayerGameInput = false
  self\getMotionGestureInputList()\clear()
  return
do
  jm_fn_6 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryLayerManager'))
  java_overload(HumanRTSPlayerGameInput, 'processMotionInput', 1, jm_fn_6, 'ClassOrInterfaceType:AllBinaryLayerManager')
HumanRTSPlayerGameInput.setSelectedRtsFormInput = (selectedRtsFormInput) =>
  logUtil = LogUtil.getInstance()
  self.logUtil\putF(require('allbinary_java').to_string(StringMaker.new()\append(CommonLabels.getInstance().START)\append(StringUtil.getInstance()\toString(selectedRtsFormInput))), self, 'setSelectedRtsFormInput')
  java_super(RTSPlayerGameInput, 'setSelectedRtsFormInput', 1)(self, selectedRtsFormInput)
  self\setSelectedRtsLayer(CollidableDestroyableDamageableLayer.getNullInstance())
  return
do
  jm_fn_7 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'RTSFormInput'))
  java_overload(HumanRTSPlayerGameInput, 'setSelectedRtsFormInput', 1, jm_fn_7, 'ClassOrInterfaceType:RTSFormInput')
HumanRTSPlayerGameInput.updateFormForLayer = (rtsLayer) =>
  scrollSelectionForm = rtsLayer\getScrollSelectionForm()
  if (not rawequal(scrollSelectionForm, ScrollSelectionForm.getNullScrollSelectionForm())) and rawequal(self\getRtsPlayerLayerInterface()\getGroupInterface()[1], rtsLayer\getGroupInterface()[1])
    self\updateForm(scrollSelectionForm, rtsLayer\getRTSFormInput())
    self\getSelectedBuildingPlayerGameInput()\setSelectedRTSLayer(CollidableDestroyableDamageableLayer.getNullInstance())
    self\setSelectedRtsLayer(rtsLayer)
  else
    self\getRtsPlayerLayerInterface()\setCurrentScrollSelectionForm(self\getRtsPlayerLayerInterface()\getBuildingScrollSelectionForm())
    self\setSelectedRtsFormInput(self\getRtsPlayerLayerInterface()\getRTSFormInput())
    self\getSelectedBuildingPlayerGameInput()\setSelectedRTSLayer(CollidableDestroyableDamageableLayer.getNullInstance())
  return
do
  jm_fn_8 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'RTSLayer'))
  java_overload(HumanRTSPlayerGameInput, 'updateFormForLayer', 1, jm_fn_8, 'ClassOrInterfaceType:RTSLayer')
HumanRTSPlayerGameInput.updateForm = (scrollSelectionForm, rtfFormInput) =>
  self\getRtsPlayerLayerInterface()\setCurrentScrollSelectionForm(scrollSelectionForm)
  self\setSelectedRtsFormInput(rtfFormInput)
  return
do
  jm_fn_9 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ScrollSelectionForm')) and (java_a2 == nil or java_is(java_a2, 'RTSFormInput'))
  java_overload(HumanRTSPlayerGameInput, 'updateForm', 2, jm_fn_9, 'ClassOrInterfaceType:ScrollSelectionForm,ClassOrInterfaceType:RTSFormInput')
HumanRTSPlayerGameInput.setSelectedRTSLayer = (rtSLayer, geographicMapCellPosition) =>
  if (not rawequal(rtSLayer, CollidableDestroyableDamageableLayer.getNullInstance())) and (not rawequal(self\getRtsPlayerLayerInterface()\getGroupInterface()[1], rtSLayer\getGroupInterface()[1]))
    self\getRtsPlayerLayerInterface()\add(ErrorSound.getInstance())
    GameNotificationEventHandler.getInstance()\fireEvent(self.notYoursGameNotificationEvent_pHumanRTSPlayerGameInput)
    return
  gameCanvas = self\getGameCanvas()
  if not rawequal(rtSLayer, CollidableDestroyableDamageableLayer.getNullInstance())
    self\getRtsPlayerLayerInterface()\add(SelectBuildingSound.getInstance())
    rtsLayer = rtSLayer
    rtsLayer\select()
    self\updateFormForLayer(rtsLayer)
    if rawequal(gameCanvas\getGameState(), self.gameStateFactory.PLAYING_GAME_STATE)
      if rtsLayer\isSelfUpgradeable()
        gameCanvas\updateCurrentTouchInputFactory(RTSTouchButtonsBuilder.new())
      else
        gameCanvas\updateCurrentTouchInputFactory(NoBuildingSelectedTouchButtonsBuilder.new())
    else
      endLevelTouchButtonsBuilder = EndLevelTouchButtonsBuilder.new()
      if not rawequal(self.touchButtonsBuilderFactory_pHumanRTSPlayerGameInput, nil)
        endLevelTouchButtonsBuilder\add(self.touchButtonsBuilderFactory_pHumanRTSPlayerGameInput\getInstance())
      gameCanvas\updateCurrentTouchInputFactory(endLevelTouchButtonsBuilder)
  else
    self.logUtil\putF('Set Player Default Form', self, 'setSelectedRTSLayer')
    self\getRtsPlayerLayerInterface()\setCurrentScrollSelectionForm(self\getRtsPlayerLayerInterface()\getBuildingScrollSelectionForm())
    self\setSelectedRtsFormInput(self\getRtsPlayerLayerInterface()\getRTSFormInput())
    self\getSelectedBuildingPlayerGameInput()\setSelectedRTSLayer(CollidableDestroyableDamageableLayer.getNullInstance())
    if rawequal(gameCanvas\getGameState(), self.gameStateFactory.PLAYING_GAME_STATE)
      gameCanvas\updateCurrentTouchInputFactory(NoBuildingSelectedTouchButtonsBuilder.new())
    else
      endLevelNoBuildingSelectedTouchButtonsBuilder = EndLevelNoBuildingSelectedTouchButtonsBuilder.new()
      if not rawequal(self.touchButtonsBuilderFactory_pHumanRTSPlayerGameInput, nil)
        endLevelNoBuildingSelectedTouchButtonsBuilder\add(self.touchButtonsBuilderFactory_pHumanRTSPlayerGameInput\getInstance())
      gameCanvas\updateCurrentTouchInputFactory(endLevelNoBuildingSelectedTouchButtonsBuilder)
  self\getSelectedRtsFormInput()\setSelectedGeographicCellPosition(geographicMapCellPosition)
  self\getSelectedBuildingPlayerGameInput()\setSelectedRTSLayer(rtSLayer)
  self\updatePaintable()
  return
do
  jm_fn_10 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or java_is(java_a1, 'CollidableDestroyableDamageableLayer')) and (java_a2 == nil or java_is(java_a2, 'GeographicMapCellPosition'))
  java_overload(HumanRTSPlayerGameInput, 'setSelectedRTSLayer', 2, jm_fn_10, 'ClassOrInterfaceType:CollidableDestroyableDamageableLayer,ClassOrInterfaceType:GeographicMapCellPosition')
HumanRTSPlayerGameInput.updatePaintable = =>
  list = self\getSelectedBuildingPlayerGameInput()\getSelectedBasicArrayList()
  if list\size() > 1
    geographicMapCompositeInterface = self\getGameCanvas()
    geographicMapInterface = geographicMapCompositeInterface\getGeographicMapInterface()[1]
    self.multiSelectPaintable_pHumanRTSPlayerGameInput\setBasicColorP(geographicMapInterface\getForegroundBasicColor())
    self.multiSelectPaintable_pHumanRTSPlayerGameInput\update(list)
    self\getRTSLayerInfoPaintable()\updateRTSLayerInfoSelection(self.multiSelectPaintable_pHumanRTSPlayerGameInput)
  elseif rawequal(list\size(), 1)
    rtsLayer = list\get(0)
    self\getRTSLayerInfoPaintable()\updateRTSLayerInfoSelection(rtsLayer\createHudPaintable())
  else
    self\getRTSLayerInfoPaintable()\updateRTSLayerInfoInit(NullInitUpdatePaintable.getInstance())
  return
java_overload(HumanRTSPlayerGameInput, 'updatePaintable', 0, nil, '')
HumanRTSPlayerGameInput.paint = (graphics) =>
  java_super(RTSPlayerGameInput, 'paint', 1)(self, graphics)
  if (not rawequal(self.startPoint_pHumanRTSPlayerGameInput, PointFactory.getInstance().ZERO_ZERO)) and (not rawequal(self.endPoint_pHumanRTSPlayerGameInput, PointFactory.getInstance().ZERO_ZERO))
    graphics\setColor(require('allbinary_java').number_value(BasicColorFactory.getInstance().RED, 'intValue'))
    rectX1 = self.startPoint_pHumanRTSPlayerGameInput\getX()
    rectY1 = self.startPoint_pHumanRTSPlayerGameInput\getY()
    rectX2 = self.endPoint_pHumanRTSPlayerGameInput\getX()
    rectY2 = self.endPoint_pHumanRTSPlayerGameInput\getY()
    if rectX1 > rectX2
      rectX2 = rectX1
      rectX1 = self.endPoint_pHumanRTSPlayerGameInput\getX()
    if rectY1 > rectY2
      rectY2 = rectY1
      rectY1 = self.endPoint_pHumanRTSPlayerGameInput\getY()
    graphics\drawRect(rectX1, rectY1, (((rectX2 - rectX1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((rectY2 - rectY1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
  return
do
  jm_fn_11 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(HumanRTSPlayerGameInput, 'paint', 1, jm_fn_11, 'ClassOrInterfaceType:Graphics')
HumanRTSPlayerGameInput.onMotionGestureEvent = (motionGestureEvent) =>
  self\getMotionGestureInputList()\add(motionGestureEvent)
  return
do
  jm_fn_12 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'MotionGestureEvent'))
  java_overload(HumanRTSPlayerGameInput, 'onMotionGestureEvent', 1, jm_fn_12, 'ClassOrInterfaceType:MotionGestureEvent')
HumanRTSPlayerGameInput.onScrolledMotionGestureEvent = (motionGestureEvent) =>
  return
do
  jm_fn_13 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'MotionGestureEvent'))
  java_overload(HumanRTSPlayerGameInput, 'onScrolledMotionGestureEvent', 1, jm_fn_13, 'ClassOrInterfaceType:MotionGestureEvent')
HumanRTSPlayerGameInput.getSelectedRtsLayer = =>
  return self.selectedRtsLayer_pHumanRTSPlayerGameInput
java_overload(HumanRTSPlayerGameInput, 'getSelectedRtsLayer', 0, nil, '')
HumanRTSPlayerGameInput.setSelectedRtsLayer = (selectedRtsLayer) =>
  self.selectedRtsLayer_pHumanRTSPlayerGameInput = selectedRtsLayer
  return
do
  jm_fn_14 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'CollidableDestroyableDamageableLayer'))
  java_overload(HumanRTSPlayerGameInput, 'setSelectedRtsLayer', 1, jm_fn_14, 'ClassOrInterfaceType:CollidableDestroyableDamageableLayer')
return HumanRTSPlayerGameInput

