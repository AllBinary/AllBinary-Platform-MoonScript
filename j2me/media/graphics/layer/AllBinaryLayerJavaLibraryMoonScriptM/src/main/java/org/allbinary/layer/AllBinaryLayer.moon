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
AllBinaryLayer.__index = AllBinaryLayer
AllBinaryLayer.className = 'AllBinaryLayer'
AllBinaryLayer.javaClassName = 'org.allbinary.layer.AllBinaryLayer'
setmetatable(AllBinaryLayer, {__index: Layer})
AllBinaryLayer.java_implements = ' LayerInterface '
AllBinaryLayer.java_interfaces = ->
  return {LayerInterface}
AllBinaryLayer._init_fields = =>
  self.viewPositionEvent = ViewPositionEvent.new(self)
  if self.halfWidth_pAllBinaryLayer == nil
    self.halfWidth_pAllBinaryLayer = 0
  if self.halfHeight_pAllBinaryLayer == nil
    self.halfHeight_pAllBinaryLayer = 0
  if self.name_f_pAllBinaryLayer == nil
    self.name_f_pAllBinaryLayer = nil
  self.viewPosition_pAllBinaryLayer = ViewPositionBase.NULL_VIEW_POSITION
  return
AllBinaryLayer._jinit = (self, name, rectangle, viewPosition) ->
  java_super_init(Layer, self, rectangle\getWidth(), rectangle\getHeight())
  AllBinaryLayer._init_fields(self)
  localName = nil
  localName = require('allbinary_java').to_string(StringMaker.new()\append(name)\append(CommonSeps.getInstance().COLON)\append(string.format('%x', (TsUtil.getInstance()\hashCode(self)) & 0xFFFFFFFF)))
  self.name_f_pAllBinaryLayer = localName
  point = rectangle\getPoint()
  self\setPosition(point\getX(), point\getY(), point\getZ())
  self\setHalfWidth((((self\getWidth()) // (1 << ((1) & 31)))))
  self\setHalfHeight((((self\getHeight()) // (1 << ((1) & 31)))))
  self.viewPosition_pAllBinaryLayer = viewPosition
  self.viewPosition_pAllBinaryLayer\setAllbinaryLayer(self)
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
  java_overload(AllBinaryLayer, 'setPosition', 3, jm_fn_3, 'INT:,INT:,INT:')
AllBinaryLayer.moveDXYZ = (dx, dy, dz) =>
  java_super(Layer, 'moveDXYZ', 3)(self, dx, dy, dz)
  return
do
  jm_fn_4 = (java_a1, java_a2, java_a3) ->
    return true and type(java_a1) == 'number' and type(java_a2) == 'number' and type(java_a3) == 'number'
  java_overload(AllBinaryLayer, 'moveDXYZ', 3, jm_fn_4, 'INT:,INT:,INT:')
AllBinaryLayer.getXP = =>
  return java_super(Layer, 'getXP', 0)(self)
java_overload(AllBinaryLayer, 'getXP', 0, nil, '')
AllBinaryLayer.getYP = =>
  return java_super(Layer, 'getYP', 0)(self)
java_overload(AllBinaryLayer, 'getYP', 0, nil, '')
AllBinaryLayer.getZP = =>
  return java_super(Layer, 'getZP', 0)(self)
java_overload(AllBinaryLayer, 'getZP', 0, nil, '')
AllBinaryLayer.getWidth = =>
  return java_super(Layer, 'getWidth', 0)(self)
java_overload(AllBinaryLayer, 'getWidth', 0, nil, '')
AllBinaryLayer.getHeight = =>
  return java_super(Layer, 'getHeight', 0)(self)
java_overload(AllBinaryLayer, 'getHeight', 0, nil, '')
AllBinaryLayer.setVisible = (visible) =>
  java_super(Layer, 'setVisible', 1)(self, visible)
  return
do
  jm_fn_5 = (java_a1) ->
    return true and type(java_a1) == 'boolean'
  java_overload(AllBinaryLayer, 'setVisible', 1, jm_fn_5, 'BOOLEAN:')
AllBinaryLayer.isVisible = =>
  return java_super(Layer, 'isVisible', 0)(self)
java_overload(AllBinaryLayer, 'isVisible', 0, nil, '')
AllBinaryLayer.paint = (graphics) =>
  java_super(Layer, 'paint', 1)(self, graphics)
  return
do
  jm_fn_6 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(AllBinaryLayer, 'paint', 1, jm_fn_6, 'ClassOrInterfaceType:Graphics')
AllBinaryLayer.onChangeEvent = (layerManagerEvent) =>
  return
do
  jm_fn_7 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ViewPositionEvent'))
  java_overload(AllBinaryLayer, 'onChangeEvent', 1, jm_fn_7, 'ClassOrInterfaceType:ViewPositionEvent')
AllBinaryLayer.paintThreed = (graphics) =>
  return
do
  jm_fn_8 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(AllBinaryLayer, 'paintThreed', 1, jm_fn_8, 'ClassOrInterfaceType:Graphics')
AllBinaryLayer.release = =>
  return
java_overload(AllBinaryLayer, 'release', 0, nil, '')
AllBinaryLayer.getX2 = =>
  return (((self\getXP() + self\getWidth()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
java_overload(AllBinaryLayer, 'getX2', 0, nil, '')
AllBinaryLayer.getY2 = =>
  return (((self\getYP() + self\getHeight()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
java_overload(AllBinaryLayer, 'getY2', 0, nil, '')
AllBinaryLayer.getZ2 = =>
  return ((((self\getZP() + self\getDepth())) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
java_overload(AllBinaryLayer, 'getZ2', 0, nil, '')
AllBinaryLayer.getName = =>
  return self.name_f_pAllBinaryLayer
java_overload(AllBinaryLayer, 'getName', 0, nil, '')
AllBinaryLayer.setHalfWidth = (halfWidth) =>
  self.halfWidth_pAllBinaryLayer = halfWidth
  return
do
  jm_fn_9 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(AllBinaryLayer, 'setHalfWidth', 1, jm_fn_9, 'INT:')
AllBinaryLayer.getHalfWidth = =>
  return self.halfWidth_pAllBinaryLayer
java_overload(AllBinaryLayer, 'getHalfWidth', 0, nil, '')
AllBinaryLayer.setHalfHeight = (halfHeight) =>
  self.halfHeight_pAllBinaryLayer = halfHeight
  return
do
  jm_fn_10 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(AllBinaryLayer, 'setHalfHeight', 1, jm_fn_10, 'INT:')
AllBinaryLayer.getHalfHeight = =>
  return self.halfHeight_pAllBinaryLayer
java_overload(AllBinaryLayer, 'getHalfHeight', 0, nil, '')
AllBinaryLayer.getHalfDepth = =>
  return java_idiv((((self\getDepth()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), 2)
java_overload(AllBinaryLayer, 'getHalfDepth', 0, nil, '')
AllBinaryLayer.getViewPosition = =>
  return self.viewPosition_pAllBinaryLayer
java_overload(AllBinaryLayer, 'getViewPosition', 0, nil, '')
AllBinaryLayer.setViewPosition = (viewPosition) =>
  self.viewPosition_pAllBinaryLayer = viewPosition
  return
do
  jm_fn_11 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ViewPositionBase'))
  java_overload(AllBinaryLayer, 'setViewPosition', 1, jm_fn_11, 'ClassOrInterfaceType:ViewPositionBase')
AllBinaryLayer.getGroupInterface = =>
  return BasicGroupFactory.getInstance().NONE_ARRAY
java_overload(AllBinaryLayer, 'getGroupInterface', 0, nil, '')
AllBinaryLayer.implmentsTickableInterface = =>
  return false
java_overload(AllBinaryLayer, 'implmentsTickableInterface', 0, nil, '')
AllBinaryLayer.implmentsGameInputInterface = =>
  return false
java_overload(AllBinaryLayer, 'implmentsGameInputInterface', 0, nil, '')
AllBinaryLayer.implmentsArtificialIntelligenceCompositeInterface = =>
  return false
java_overload(AllBinaryLayer, 'implmentsArtificialIntelligenceCompositeInterface', 0, nil, '')
AllBinaryLayer.implmentsCollidableInterface = =>
  return false
java_overload(AllBinaryLayer, 'implmentsCollidableInterface', 0, nil, '')
AllBinaryLayer.implementsThreedInterface = =>
  return OpenGLFeatureUtil.getInstance()\isAnyThreed()
java_overload(AllBinaryLayer, 'implementsThreedInterface', 0, nil, '')
AllBinaryLayer.getType = =>
  return -(1)
java_overload(AllBinaryLayer, 'getType', 0, nil, '')
AllBinaryLayer.getMultiPlayerType = =>
  return -(1)
java_overload(AllBinaryLayer, 'getMultiPlayerType', 0, nil, '')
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
  java_overload(AllBinaryLayer, 'toStringAppend', 1, jm_fn_12, 'ClassOrInterfaceType:StringMaker')
AllBinaryLayer.toString = =>
  stringBuffer = StringMaker.new()
  self\toStringAppend(stringBuffer)
  return require('allbinary_java').to_string(stringBuffer)
java_overload(AllBinaryLayer, 'toString', 0, nil, '')
AllBinaryLayer.__tostring = (self) ->
  return self\toString()
AllBinaryLayer.NULL_ALLBINARY_LAYER = AllBinaryLayer.new(StringUtil.getInstance().EMPTY_STRING, RectangleFactory.SINGLETON, ViewPositionBase.NULL_VIEW_POSITION)
AllBinaryLayer.TYPE = 'Type: '
return AllBinaryLayer

