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
-- package org.allbinary.animation
VectorAnimation = {}
package.loaded['org.allbinary.animation.VectorAnimation'] = VectorAnimation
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
NullImage = java_lazy('javax.microedition.lcdui.NullImage')
BasicColor = java_lazy('org.allbinary.graphics.color.BasicColor')
NullUtil = java_lazy('org.allbinary.logic.NullUtil')
PrimitiveIntUtil = java_lazy('org.allbinary.logic.math.PrimitiveIntUtil')
CircularIndexUtil = java_lazy('org.allbinary.util.CircularIndexUtil')
IndexedAnimation = require('org.allbinary.animation.IndexedAnimation')
VectorAnimationInterface = require('org.allbinary.animation.VectorAnimationInterface')
AnimationBehavior = java_lazy('org.allbinary.animation.AnimationBehavior')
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
VectorAnimation.__index = VectorAnimation
VectorAnimation.className = 'VectorAnimation'
VectorAnimation.javaClassName = 'org.allbinary.animation.VectorAnimation'
setmetatable(VectorAnimation, {__index: IndexedAnimation})
VectorAnimation.java_implements = ' VectorAnimationInterface '
VectorAnimation.java_interfaces = ->
  return {VectorAnimationInterface}
VectorAnimation._init_fields = =>
  self.currentPoints_pVectorAnimation = NullUtil.getInstance().NULL_INT_ARRAY_ARRAY_ARRAY
  self.circularIndexUtil_pVectorAnimation = CircularIndexUtil.createInstance(0)
  return
VectorAnimation.createVectorAnimation = (currentPoints2, basicColor, animationBehavior) ->
  currentPoints = java_new_array(0, 1, (currentPoints2.n or (#currentPoints2)), 2)
  size = (currentPoints2.n or (#currentPoints2))
  for index = 0, size - 1
    currentPoints[1][index + 1][1] = currentPoints2[index + 1][1]
    currentPoints[1][index + 1][2] = currentPoints2[index + 1][2]
  return VectorAnimation.new(currentPoints, basicColor, animationBehavior)
VectorAnimation._jinit = (self, currentPoints, basicColor, animationBehavior) ->
  java_super_init(IndexedAnimation, self, animationBehavior)
  VectorAnimation._init_fields(self)
  self\setPoints(currentPoints)
  self\setBasicColorP(basicColor)
  return self
VectorAnimation.new = (...) ->
  self = setmetatable({}, VectorAnimation)
  VectorAnimation._jinit(self, ...)
  return self
VectorAnimation.setBasicColorP = (basicColor) =>
  changed = false
  if rawequal(self\getBasicColorP(), nil) or (not rawequal(require('allbinary_java').number_value(self\getBasicColorP(), 'intValue'), require('allbinary_java').number_value(basicColor, 'intValue')))
    changed = true
  java_super(IndexedAnimation, 'setBasicColorP', 1)(self, basicColor)
  if changed
    self\updateModifiers()
  return
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'BasicColor'))
  java_overload(VectorAnimation, 'setBasicColorP', 1, jm_fn_3, 'ClassOrInterfaceType:BasicColor')
VectorAnimation.changeBasicColor = (basicColor) =>
  changed = false
  if rawequal(self\getChangeBasicColor(), nil) or (not rawequal(require('allbinary_java').number_value(self\getChangeBasicColor(), 'intValue'), require('allbinary_java').number_value(basicColor, 'intValue')))
    changed = true
  java_super(IndexedAnimation, 'changeBasicColor', 1)(self, basicColor)
  if changed
    self\updateModifiers()
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'BasicColor'))
  java_overload(VectorAnimation, 'changeBasicColor', 1, jm_fn_4, 'ClassOrInterfaceType:BasicColor')
VectorAnimation.setAlpha = (alpha) =>
  changed = false
  if not rawequal(self.alphaP, alpha)
    changed = true
  java_super(IndexedAnimation, 'setAlpha', 1)(self, alpha)
  if changed
    self\updateModifiers()
  return
do
  jm_fn_5 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(VectorAnimation, 'setAlpha', 1, jm_fn_5, 'INT:')
VectorAnimation.setScale = (scaleX, scaleY) =>
  scaleX = scaleX + 0.0
  scaleY = scaleY + 0.0
  return
do
  jm_fn_6 = (java_a1, java_a2) ->
    return true and type(java_a1) == 'number' and type(java_a2) == 'number'
  java_overload(VectorAnimation, 'setScale', 2, jm_fn_6, 'FLOAT:,FLOAT:')
VectorAnimation.setMaxScale = (maxScaleX, maxScaleY) =>
  maxScaleX = maxScaleX + 0.0
  maxScaleY = maxScaleY + 0.0
  return
do
  jm_fn_7 = (java_a1, java_a2) ->
    return true and type(java_a1) == 'number' and type(java_a2) == 'number'
  java_overload(VectorAnimation, 'setMaxScale', 2, jm_fn_7, 'FLOAT:,FLOAT:')
VectorAnimation.updateModifiers = =>
  return
java_overload(VectorAnimation, 'updateModifiers', 0, nil, '')
VectorAnimation.getAnimationSize = =>
  return self\getSize()
java_overload(VectorAnimation, 'getAnimationSize', 0, nil, '')
VectorAnimation.getSize = =>
  return (self.currentPoints_pVectorAnimation.n or (#self.currentPoints_pVectorAnimation))
java_overload(VectorAnimation, 'getSize', 0, nil, '')
VectorAnimation.setSequence = (sequence) =>
  return
do
  jm_fn_8 = (java_a1) ->
    return true and (java_a1 == nil or (type(java_a1) == 'table' and getmetatable(java_a1) == nil and (java_a1.jt == nil or java_a1.jt == 'I') and (java_a1[1] == nil or math.type(java_a1[1]) == 'integer')))
  java_overload(VectorAnimation, 'setSequence', 1, jm_fn_8, 'ArrayType:[INT:')
VectorAnimation.getSequence = =>
  return PrimitiveIntUtil.getArrayInstance()
java_overload(VectorAnimation, 'getSequence', 0, nil, '')
VectorAnimation.nextFrame = =>
  self.circularIndexUtil_pVectorAnimation\next()
  return
java_overload(VectorAnimation, 'nextFrame', 0, nil, '')
VectorAnimation.previousFrame = =>
  self.circularIndexUtil_pVectorAnimation\previous()
  return
java_overload(VectorAnimation, 'previousFrame', 0, nil, '')
VectorAnimation.paintVectors = (graphics, x, y) =>
  jm_fn_9 = ->
    nextPointX = 0
    nextPointY = 0
    nextPoint = nil
    point = nil
    currentPointsFrame = self.currentPoints_pVectorAnimation[self.circularIndexUtil_pVectorAnimation\getIndex() + 1]
    size = (currentPointsFrame.n or (#currentPointsFrame))
    index = size - 2
    while true
      index = index - 1
      if not (index >= 0)
        break
      nextPoint = currentPointsFrame[index + 1]
      point = currentPointsFrame[index + 1 + 1]
      nextPointX = nextPoint[1]
      nextPointY = nextPoint[2]
      if not rawequal(nextPointX, 1000)
        graphics\drawLine((((point[1] + x) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((point[2] + y) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((nextPointX + x) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((nextPointY + y) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
      else
        index = index - (1)
    return
  try_ok, try_error, try_value = pcall(jm_fn_9)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put(self.commonStrings.EXCEPTION, self, 'paintVectors', e)
  if not try_ok
    error(try_error, 0)
  return
do
  jm_fn_10 = (java_a1, java_a2, java_a3) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics')) and type(java_a2) == 'number' and type(java_a3) == 'number'
  java_overload(VectorAnimation, 'paintVectors', 3, jm_fn_10, 'ClassOrInterfaceType:Graphics,INT:,INT:')
VectorAnimation.paintXY = (graphics, x, y) =>
  self.basicSetColorUtil\setBasicColorP(graphics, self.basicColor)
  self\paintVectors(graphics, x, y)
  return
do
  jm_fn_11 = (java_a1, java_a2, java_a3) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics')) and type(java_a2) == 'number' and type(java_a3) == 'number'
  java_overload(VectorAnimation, 'paintXY', 3, jm_fn_11, 'ClassOrInterfaceType:Graphics,INT:,INT:')
VectorAnimation.getFrame = =>
  return self.circularIndexUtil_pVectorAnimation\getIndex()
java_overload(VectorAnimation, 'getFrame', 0, nil, '')
VectorAnimation.setFrame = (index) =>
  self.circularIndexUtil_pVectorAnimation\setIndex(index)
  return
do
  jm_fn_12 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(VectorAnimation, 'setFrame', 1, jm_fn_12, 'INT:')
VectorAnimation.getPoints = (frame) =>
  return self.currentPoints_pVectorAnimation[frame + 1]
do
  jm_fn_13 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(VectorAnimation, 'getPoints', 1, jm_fn_13, 'INT:')
VectorAnimation.setPoints = (currentPoints) =>
  self.currentPoints_pVectorAnimation = currentPoints
  self.circularIndexUtil_pVectorAnimation = CircularIndexUtil.createInstance((currentPoints.n or (#currentPoints)))
  return
do
  jm_fn_14 = (java_a1) ->
    return true and (java_a1 == nil or (type(java_a1) == 'table' and getmetatable(java_a1) == nil and java_a1.jt == nil and (java_a1[1] == nil or type(java_a1[1]) == 'table')))
  java_overload(VectorAnimation, 'setPoints', 1, jm_fn_14, 'ArrayType:[ArrayType:')
VectorAnimation.getBasicColorP = =>
  return java_super(IndexedAnimation, 'getBasicColorP', 0)(self)
java_overload(VectorAnimation, 'getBasicColorP', 0, nil, '')
return VectorAnimation

