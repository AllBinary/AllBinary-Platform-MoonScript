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
-- package org.allbinary.layer
AllBinaryLayer = {}
package.loaded['org.allbinary.layer.AllBinaryLayer'] = AllBinaryLayer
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
Graphics = java_lazy('javax.microedition.lcdui.Graphics')
BasicGroupFactory = java_lazy('org.allbinary.game.identification.BasicGroupFactory')
Group = java_lazy('org.allbinary.game.identification.Group')
GPoint = java_lazy('org.allbinary.graphics.GPoint')
Rectangle = java_lazy('org.allbinary.graphics.Rectangle')
RectangleFactory = java_lazy('org.allbinary.graphics.RectangleFactory')
OpenGLFeatureUtil = java_lazy('org.allbinary.graphics.opengles.OpenGLFeatureUtil')
TsUtil = java_lazy('org.allbinary.TsUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
PositionStrings = java_lazy('org.allbinary.math.PositionStrings')
CommonLabels = java_lazy('org.allbinary.string.CommonLabels')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
ViewPositionBase = java_lazy('org.allbinary.view.ViewPositionBase')
ViewPositionEvent = java_lazy('org.allbinary.view.event.ViewPositionEvent')
Layer = require('org.allbinary.layer.Layer')
LayerInterface = require('org.allbinary.layer.LayerInterface')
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
local java_super
java_super = (class_jm, name, count) ->
  mangled = name .. '_j' .. count
  current = class_jm
  while type(current) == 'table'
    method = rawget(current, mangled)
    if method != nil
      return method
    method = rawget(current, name)
    if method != nil and method != rawget(current, name .. '__jdispatcher')
      return method
    parent = getmetatable(current)
    index = parent and parent.__index
    if index == current
      index = nil
    current = index
  return class_jm[name]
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
AllBinaryLayer.__index = AllBinaryLayer
AllBinaryLayer.className = 'AllBinaryLayer'
AllBinaryLayer.javaClassName = 'org.allbinary.layer.AllBinaryLayer'
setmetatable(AllBinaryLayer, {__index: Layer})
AllBinaryLayer.java_implements = ' LayerInterface '
AllBinaryLayer.java_interfaces = ->
  return {LayerInterface}
AllBinaryLayer._init_fields = =>
  self.viewPositionEvent = ViewPositionEvent.new(self)
  if self.halfWidth == nil
    self.halfWidth = 0
  if self.halfHeight == nil
    self.halfHeight = 0
  if self.name_f == nil
    self.name_f = nil
  self.viewPosition = ViewPositionBase.NULL_VIEW_POSITION
  return
AllBinaryLayer._jinit = (self, name, rectangle, viewPosition) ->
  java_super_init(Layer, self, rectangle\getWidth(), rectangle\getHeight())
  AllBinaryLayer._init_fields(self)
  localName = nil
  localName = tostring(StringMaker.new()\append(name)\append(CommonSeps.getInstance().COLON)\append(string.format('%x', TsUtil.getInstance()\hashCode(self))))
  self.name_f = localName
  point = rectangle\getPoint()
  self\setPosition(point\getX(), point\getY(), point\getZ())
  self\setHalfWidth((((self\getWidth()) // (1 << (1)))))
  self\setHalfHeight((((self\getHeight()) // (1 << (1)))))
  self.viewPosition = viewPosition
  self.viewPosition\setAllbinaryLayer(self)
  return self
AllBinaryLayer.new = (...) ->
  self = setmetatable({}, AllBinaryLayer)
  AllBinaryLayer._jinit(self, ...)
  return self
AllBinaryLayer.setPosition = (x, y, z) =>
  java_super(Layer, 'setPosition', 3)(self, x, y, z)
  return
do
  jm_fn_3 = (java_a1, java_a2, java_a3) ->
    return true and type(java_a1) == 'number' and type(java_a2) == 'number' and type(java_a3) == 'number'
  java_overload(AllBinaryLayer, 'setPosition', 3, jm_fn_3)
AllBinaryLayer.moveDXYZ = (dx, dy, dz) =>
  java_super(Layer, 'moveDXYZ', 3)(self, dx, dy, dz)
  return
do
  jm_fn_4 = (java_a1, java_a2, java_a3) ->
    return true and type(java_a1) == 'number' and type(java_a2) == 'number' and type(java_a3) == 'number'
  java_overload(AllBinaryLayer, 'moveDXYZ', 3, jm_fn_4)
AllBinaryLayer.getXP = =>
  return java_super(Layer, 'getXP', 0)(self)
java_overload(AllBinaryLayer, 'getXP', 0)
AllBinaryLayer.getYP = =>
  return java_super(Layer, 'getYP', 0)(self)
java_overload(AllBinaryLayer, 'getYP', 0)
AllBinaryLayer.getZP = =>
  return java_super(Layer, 'getZP', 0)(self)
java_overload(AllBinaryLayer, 'getZP', 0)
AllBinaryLayer.getWidth = =>
  return java_super(Layer, 'getWidth', 0)(self)
java_overload(AllBinaryLayer, 'getWidth', 0)
AllBinaryLayer.getHeight = =>
  return java_super(Layer, 'getHeight', 0)(self)
java_overload(AllBinaryLayer, 'getHeight', 0)
AllBinaryLayer.setVisible = (visible) =>
  java_super(Layer, 'setVisible', 1)(self, visible)
  return
do
  jm_fn_5 = (java_a1) ->
    return true and type(java_a1) == 'boolean'
  java_overload(AllBinaryLayer, 'setVisible', 1, jm_fn_5)
AllBinaryLayer.isVisible = =>
  return java_super(Layer, 'isVisible', 0)(self)
java_overload(AllBinaryLayer, 'isVisible', 0)
AllBinaryLayer.paint = (graphics) =>
  java_super(Layer, 'paint', 1)(self, graphics)
  return
do
  jm_fn_6 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(AllBinaryLayer, 'paint', 1, jm_fn_6)
AllBinaryLayer.onChangeEvent = (layerManagerEvent) =>
  return
do
  jm_fn_7 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ViewPositionEvent'))
  java_overload(AllBinaryLayer, 'onChangeEvent', 1, jm_fn_7)
AllBinaryLayer.paintThreed = (graphics) =>
  return
do
  jm_fn_8 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(AllBinaryLayer, 'paintThreed', 1, jm_fn_8)
AllBinaryLayer.getX2 = =>
  return self\getXP() + self\getWidth()
java_overload(AllBinaryLayer, 'getX2', 0)
AllBinaryLayer.getY2 = =>
  return self\getYP() + self\getHeight()
java_overload(AllBinaryLayer, 'getY2', 0)
AllBinaryLayer.getZ2 = =>
  return java_int((self\getZP() + self\getDepth()))
java_overload(AllBinaryLayer, 'getZ2', 0)
AllBinaryLayer.getName = =>
  return self.name_f
java_overload(AllBinaryLayer, 'getName', 0)
AllBinaryLayer.setHalfWidth = (halfWidth) =>
  self.halfWidth = halfWidth
  return
do
  jm_fn_9 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(AllBinaryLayer, 'setHalfWidth', 1, jm_fn_9)
AllBinaryLayer.getHalfWidth = =>
  return self.halfWidth
java_overload(AllBinaryLayer, 'getHalfWidth', 0)
AllBinaryLayer.setHalfHeight = (halfHeight) =>
  self.halfHeight = halfHeight
  return
do
  jm_fn_10 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(AllBinaryLayer, 'setHalfHeight', 1, jm_fn_10)
AllBinaryLayer.getHalfHeight = =>
  return self.halfHeight
java_overload(AllBinaryLayer, 'getHalfHeight', 0)
AllBinaryLayer.getHalfDepth = =>
  return java_idiv(java_int(self\getDepth()), 2)
java_overload(AllBinaryLayer, 'getHalfDepth', 0)
AllBinaryLayer.getViewPosition = =>
  return self.viewPosition
java_overload(AllBinaryLayer, 'getViewPosition', 0)
AllBinaryLayer.setViewPosition = (viewPosition) =>
  self.viewPosition = viewPosition
  return
do
  jm_fn_11 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ViewPositionBase'))
  java_overload(AllBinaryLayer, 'setViewPosition', 1, jm_fn_11)
AllBinaryLayer.getGroupInterface = =>
  return BasicGroupFactory.getInstance().NONE_ARRAY
java_overload(AllBinaryLayer, 'getGroupInterface', 0)
AllBinaryLayer.implmentsTickableInterface = =>
  return false
java_overload(AllBinaryLayer, 'implmentsTickableInterface', 0)
AllBinaryLayer.implmentsGameInputInterface = =>
  return false
java_overload(AllBinaryLayer, 'implmentsGameInputInterface', 0)
AllBinaryLayer.implmentsArtificialIntelligenceCompositeInterface = =>
  return false
java_overload(AllBinaryLayer, 'implmentsArtificialIntelligenceCompositeInterface', 0)
AllBinaryLayer.implmentsCollidableInterface = =>
  return false
java_overload(AllBinaryLayer, 'implmentsCollidableInterface', 0)
AllBinaryLayer.implementsThreedInterface = =>
  return OpenGLFeatureUtil.getInstance()\isAnyThreed()
java_overload(AllBinaryLayer, 'implementsThreedInterface', 0)
AllBinaryLayer.getType = =>
  return -1
java_overload(AllBinaryLayer, 'getType', 0)
AllBinaryLayer.getMultiPlayerType = =>
  return -1
java_overload(AllBinaryLayer, 'getMultiPlayerType', 0)
AllBinaryLayer.toStringAppend = (stringBuffer) =>
  commonSeps = CommonSeps.getInstance()
  positionStrings = PositionStrings.getInstance()
  commonLabels = CommonLabels.getInstance()
  stringBuffer\append(self\getName())
  stringBuffer\append(commonSeps.COLON)
  stringBuffer\append(AllBinaryLayer.TYPE)
  stringBuffer\appendint(self\getType())
  stringBuffer\append(commonSeps.SPACE)
  stringBuffer\append(positionStrings.X_LABEL)
  stringBuffer\appendint(self\getXP())
  stringBuffer\append(commonSeps.SPACE)
  stringBuffer\append(positionStrings.Y_LABEL)
  stringBuffer\appendint(self\getYP())
  stringBuffer\append(commonSeps.SPACE)
  stringBuffer\append(positionStrings.Z_LABEL)
  stringBuffer\appendint(self\getZP())
  stringBuffer\append(commonSeps.SPACE)
  stringBuffer\append(commonLabels.WIDTH_LABEL)
  stringBuffer\appendint(self\getWidth())
  stringBuffer\append(commonSeps.SPACE)
  stringBuffer\append(commonLabels.HEIGHT_LABEL)
  stringBuffer\appendint(self\getHeight())
  return
do
  jm_fn_12 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'StringMaker'))
  java_overload(AllBinaryLayer, 'toStringAppend', 1, jm_fn_12)
AllBinaryLayer.toString = =>
  stringBuffer = StringMaker.new()
  self\toStringAppend(stringBuffer)
  return tostring(stringBuffer)
java_overload(AllBinaryLayer, 'toString', 0)
AllBinaryLayer.__tostring = (self) ->
  return self\toString()
AllBinaryLayer.NULL_ALLBINARY_LAYER = AllBinaryLayer.new(StringUtil.getInstance().EMPTY_STRING, RectangleFactory.SINGLETON, ViewPositionBase.NULL_VIEW_POSITION)
AllBinaryLayer.TYPE = 'Type: '
return AllBinaryLayer

