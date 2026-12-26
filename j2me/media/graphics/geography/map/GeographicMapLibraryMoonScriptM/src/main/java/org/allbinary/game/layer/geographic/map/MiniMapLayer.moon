-- 
-- AllBinary Open License Version 1
-- Copyright (c) 2011 AllBinary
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
-- package org.allbinary.game.layer.geographic.map
MiniMapLayer = {}
package.loaded['org.allbinary.game.layer.geographic.map.MiniMapLayer'] = MiniMapLayer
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
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
ForcedLogUtil = java_lazy('org.allbinary.logic.communication.log.ForcedLogUtil')
CircleFilledAnimation = java_lazy('org.allbinary.animation.vector.CircleFilledAnimation')
AllBinaryTiledLayer = java_lazy('org.allbinary.game.layer.AllBinaryTiledLayer')
GPoint = java_lazy('org.allbinary.graphics.GPoint')
PointFactory = java_lazy('org.allbinary.graphics.PointFactory')
Rectangle = java_lazy('org.allbinary.graphics.Rectangle')
BasicColor = java_lazy('org.allbinary.graphics.color.BasicColor')
BasicColorFactory = java_lazy('org.allbinary.graphics.color.BasicColorFactory')
ColorCompositeInterface = java_lazy('org.allbinary.graphics.color.ColorCompositeInterface')
AllBinaryLayer = require('org.allbinary.layer.AllBinaryLayer')
AllBinaryEventObject = java_lazy('org.allbinary.logic.util.event.AllBinaryEventObject')
EventStrings = java_lazy('org.allbinary.logic.util.event.EventStrings')
BasicGeographicMap = java_lazy('org.allbinary.media.graphics.geography.map.BasicGeographicMap')
BasicGeographicMapCellPositionFactory = java_lazy('org.allbinary.media.graphics.geography.map.BasicGeographicMapCellPositionFactory')
GeographicMapCellPosition = java_lazy('org.allbinary.media.graphics.geography.map.GeographicMapCellPosition')
GeographicMapCellPositionEvent = java_lazy('org.allbinary.media.graphics.geography.map.event.GeographicMapCellPositionEvent')
GeographicMapCellPositionEventHandler = java_lazy('org.allbinary.media.graphics.geography.map.event.GeographicMapCellPositionEventHandler')
GeographicMapCellPositionEventListenerInterface = java_lazy('org.allbinary.media.graphics.geography.map.event.GeographicMapCellPositionEventListenerInterface')
ViewPositionBase = java_lazy('org.allbinary.view.ViewPositionBase')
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
MiniMapLayer.__index = MiniMapLayer
MiniMapLayer.className = 'MiniMapLayer'
MiniMapLayer.javaClassName = 'org.allbinary.game.layer.geographic.map.MiniMapLayer'
setmetatable(MiniMapLayer, {__index: AllBinaryLayer})
MiniMapLayer.java_implements = ' GeographicMapCellPositionEventListenerInterface '
MiniMapLayer.java_interfaces = ->
  return {GeographicMapCellPositionEventListenerInterface}
MiniMapLayer._init_fields = =>
  if self.allBinaryTiledLayer == nil
    self.allBinaryTiledLayer = nil
  if self.geographicMapCellPositionFactory_pMiniMapLayer == nil
    self.geographicMapCellPositionFactory_pMiniMapLayer = nil
  if self.list_pMiniMapLayer == nil
    self.list_pMiniMapLayer = nil
  if self.basicColorList_pMiniMapLayer == nil
    self.basicColorList_pMiniMapLayer = nil
  if self.positionList_pMiniMapLayer == nil
    self.positionList_pMiniMapLayer = nil
  if self.animationInterface_pMiniMapLayer == nil
    self.animationInterface_pMiniMapLayer = nil
  return
MiniMapLayer._jinit = (self, geographicMapInterface, viewPosition) ->
  java_super_init(AllBinaryLayer, self, StringUtil.getInstance().EMPTY_STRING, Rectangle.new(PointFactory.getInstance()\createXY(0, viewPosition\getY()), geographicMapInterface\getAllBinaryTiledLayer()\getWidth(), geographicMapInterface\getAllBinaryTiledLayer()\getHeight()), viewPosition)
  MiniMapLayer._init_fields(self)
  self.allBinaryTiledLayer = geographicMapInterface\getAllBinaryTiledLayer()
  self.geographicMapCellPositionFactory_pMiniMapLayer = geographicMapInterface\getGeographicMapCellPositionFactory()
  self.animationInterface_pMiniMapLayer = CircleFilledAnimation.new(self.allBinaryTiledLayer\getCellWidth(), self.allBinaryTiledLayer\getCellHeight(), BasicColorFactory.getInstance().WHITE)
  self.list_pMiniMapLayer = BasicArrayListD.new()
  self.basicColorList_pMiniMapLayer = BasicArrayListD.new()
  self.positionList_pMiniMapLayer = BasicArrayListD.new()
  GeographicMapCellPositionEventHandler.getInstance()\addListener(self)
  self\init()
  return self
MiniMapLayer.new = (...) ->
  self = setmetatable({}, MiniMapLayer)
  MiniMapLayer._jinit(self, ...)
  return self
MiniMapLayer.init = =>
  self.allBinaryTiledLayer\setPosition(self.x, self.y, self.z)
  return
java_overload(MiniMapLayer, 'init', 0, nil, '')
MiniMapLayer.onEvent = (eventObject) =>
  ForcedLogUtil.log(EventStrings.getInstance().PERFORMANCE_MESSAGE, self)
  return
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryEventObject'))
  java_overload(MiniMapLayer, 'onEvent', 1, jm_fn_3, 'ClassOrInterfaceType:AllBinaryEventObject')
MiniMapLayer.onRemoveGeographicMapCellPositionEvent = (geographicMapCellPositionEvent) =>
  colorCompositeInterface = geographicMapCellPositionEvent\getSource()
  index = self.list_pMiniMapLayer\indexOf(colorCompositeInterface)
  if index >= 0
    self.list_pMiniMapLayer\removeAt(index)
    self.basicColorList_pMiniMapLayer\removeAt(index)
    self.positionList_pMiniMapLayer\removeAt(index)
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'GeographicMapCellPositionEvent'))
  java_overload(MiniMapLayer, 'onRemoveGeographicMapCellPositionEvent', 1, jm_fn_4, 'ClassOrInterfaceType:GeographicMapCellPositionEvent')
MiniMapLayer.onGeographicMapCellPositionEvent = (geographicMapCellPositionEvent) =>
  colorCompositeInterface = geographicMapCellPositionEvent\getSource()
  layerIndex = -(1)
  size = self.list_pMiniMapLayer\size()
  nextColorCompositeInterface = nil
  for index = 0, size - 1
    nextColorCompositeInterface = self.list_pMiniMapLayer\get(index)
    if rawequal(nextColorCompositeInterface, colorCompositeInterface)
      layerIndex = index
      break
  geographicMapCellPosition = self.geographicMapCellPositionFactory_pMiniMapLayer\getInstance(geographicMapCellPositionEvent\getGeographicMapCellPosition())
  point = geographicMapCellPosition\getPoint()
  if rawequal(layerIndex, -(1))
    self.list_pMiniMapLayer\add(colorCompositeInterface)
    basicColor = colorCompositeInterface\getBasicColorP()
    self.basicColorList_pMiniMapLayer\add(basicColor)
    self.positionList_pMiniMapLayer\add(point)
    layerIndex = self.basicColorList_pMiniMapLayer\size() - 1
  else
    self.positionList_pMiniMapLayer\set(layerIndex, point)
  return
do
  jm_fn_5 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'GeographicMapCellPositionEvent'))
  java_overload(MiniMapLayer, 'onGeographicMapCellPositionEvent', 1, jm_fn_5, 'ClassOrInterfaceType:GeographicMapCellPositionEvent')
MiniMapLayer.paintDots = (graphics) =>
  localPositionList = self.positionList_pMiniMapLayer
  localBasicColorList = self.basicColorList_pMiniMapLayer
  length = localPositionList\size()
  point = nil
  basicColor = nil
  do
    index = length
    jm_fn_6 = ->
      java_v = (((index - (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
      index = java_v
      return java_v
    while (jm_fn_6)() >= 0
      point = localPositionList\get(index)
      basicColor = localBasicColorList\get(index)
      graphics\setColor(require('allbinary_java').number_value(basicColor, 'intValue'))
      self.animationInterface_pMiniMapLayer\setBasicColorP(basicColor)
      self.animationInterface_pMiniMapLayer\paintXY(graphics, (((point\getX() + self.x) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((point\getY() + self.y) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
  return
do
  jm_fn_7 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(MiniMapLayer, 'paintDots', 1, jm_fn_7, 'ClassOrInterfaceType:Graphics')
MiniMapLayer.paint = (graphics) =>
  self.allBinaryTiledLayer\paint(graphics)
  self\paintDots(graphics)
  return
do
  jm_fn_8 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(MiniMapLayer, 'paint', 1, jm_fn_8, 'ClassOrInterfaceType:Graphics')
return MiniMapLayer

