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
-- package org.allbinary.animation.image.sprite
SpriteIndexedAnimation = {}
package.loaded['org.allbinary.animation.image.sprite.SpriteIndexedAnimation'] = SpriteIndexedAnimation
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
Image = java_lazy('javax.microedition.lcdui.Image')
Sprite = java_lazy('javax.microedition.lcdui.game.Sprite')
AnimationBehavior = java_lazy('org.allbinary.animation.AnimationBehavior')
IndexedAnimation = require('org.allbinary.animation.IndexedAnimation')
BasicColor = java_lazy('org.allbinary.graphics.color.BasicColor')
BasicColorFactory = java_lazy('org.allbinary.graphics.color.BasicColorFactory')
ColorCompositeInterface = java_lazy('org.allbinary.graphics.color.ColorCompositeInterface')
PrimitiveIntUtil = java_lazy('org.allbinary.logic.math.PrimitiveIntUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
CommonLabels = java_lazy('org.allbinary.string.CommonLabels')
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
SpriteIndexedAnimation.__index = SpriteIndexedAnimation
SpriteIndexedAnimation.className = 'SpriteIndexedAnimation'
SpriteIndexedAnimation.javaClassName = 'org.allbinary.animation.image.sprite.SpriteIndexedAnimation'
setmetatable(SpriteIndexedAnimation, {__index: IndexedAnimation})
SpriteIndexedAnimation.java_implements = ' ColorCompositeInterface '
SpriteIndexedAnimation.java_interfaces = ->
  return {ColorCompositeInterface}
SpriteIndexedAnimation._init_fields = =>
  if self.sprite == nil
    self.sprite = nil
  if self.image == nil
    self.image = nil
  if self.basicColorArray_pSpriteIndexedAnimation == nil
    self.basicColorArray_pSpriteIndexedAnimation = nil
  return
SpriteIndexedAnimation._jinit = (self, sprite, image, basicColorArray, animationBehavior) ->
  java_super_init(IndexedAnimation, self, animationBehavior)
  SpriteIndexedAnimation._init_fields(self)
  self.sprite = sprite
  self.image = image
  self.basicColorArray_pSpriteIndexedAnimation = basicColorArray
  if (not rawequal((self.basicColorArray_pSpriteIndexedAnimation.n or (#self.basicColorArray_pSpriteIndexedAnimation)), 0)) and (not rawequal(self\getSize(), (self.basicColorArray_pSpriteIndexedAnimation.n or (#self.basicColorArray_pSpriteIndexedAnimation))))
    error(require('java.lang.Exception').new(require('allbinary_java').to_string(StringMaker.new()\append(CommonLabels.getInstance().TOTAL_LABEL)\appendint(self\getSize())\append('!=')\appendint((self.basicColorArray_pSpriteIndexedAnimation.n or (#self.basicColorArray_pSpriteIndexedAnimation))))), 0)
  return self
SpriteIndexedAnimation.new = (...) ->
  self = setmetatable({}, SpriteIndexedAnimation)
  SpriteIndexedAnimation._jinit(self, ...)
  return self
SpriteIndexedAnimation.getAnimationSize = =>
  return self\getSize()
java_overload(SpriteIndexedAnimation, 'getAnimationSize', 0, nil, '')
SpriteIndexedAnimation.setBasicColorP = (basicColor) =>
  for index = 0, (self.basicColorArray_pSpriteIndexedAnimation.n or (#self.basicColorArray_pSpriteIndexedAnimation)) - 1
    if rawequal(basicColor, self.basicColorArray_pSpriteIndexedAnimation[index + 1])
      self\setFrame(index)
      break
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'BasicColor'))
  java_overload(SpriteIndexedAnimation, 'setBasicColorP', 1, jm_fn_4, 'ClassOrInterfaceType:BasicColor')
SpriteIndexedAnimation.getBasicColorP = =>
  if (self.basicColorArray_pSpriteIndexedAnimation.n or (#self.basicColorArray_pSpriteIndexedAnimation)) < self\getFrame()
    return self.basicColorArray_pSpriteIndexedAnimation[self\getFrame() + 1]
  else
    return BasicColorFactory.getInstance().WHITE
  return
java_overload(SpriteIndexedAnimation, 'getBasicColorP', 0, nil, '')
SpriteIndexedAnimation.paintFrame = (graphics, frame, x, y) =>
  self\setFrame(frame)
  self.sprite\setPosition(x, y)
  self.sprite\paint(graphics)
  return
do
  jm_fn_5 = (java_a1, java_a2, java_a3, java_a4) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics')) and type(java_a2) == 'number' and type(java_a3) == 'number' and type(java_a4) == 'number'
  java_overload(SpriteIndexedAnimation, 'paintFrame', 4, jm_fn_5, 'ClassOrInterfaceType:Graphics,INT:,INT:,INT:')
SpriteIndexedAnimation.paintXY = (graphics, x, y) =>
  self.sprite\setPosition(x, y)
  self.sprite\paint(graphics)
  return
do
  jm_fn_6 = (java_a1, java_a2, java_a3) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics')) and type(java_a2) == 'number' and type(java_a3) == 'number'
  java_overload(SpriteIndexedAnimation, 'paintXY', 3, jm_fn_6, 'ClassOrInterfaceType:Graphics,INT:,INT:')
SpriteIndexedAnimation.paint = (graphics) =>
  self.sprite\paint(graphics)
  return
do
  jm_fn_7 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(SpriteIndexedAnimation, 'paint', 1, jm_fn_7, 'ClassOrInterfaceType:Graphics')
SpriteIndexedAnimation.nextFrame = =>
  self.sprite\nextFrame()
  return
java_overload(SpriteIndexedAnimation, 'nextFrame', 0, nil, '')
SpriteIndexedAnimation.previousFrame = =>
  self.sprite\prevFrame()
  return
java_overload(SpriteIndexedAnimation, 'previousFrame', 0, nil, '')
SpriteIndexedAnimation.getSize = =>
  return self.sprite\getRawFrameCount()
java_overload(SpriteIndexedAnimation, 'getSize', 0, nil, '')
SpriteIndexedAnimation.setFrame = (frame) =>
  self.sprite\setFrame(frame)
  return
do
  jm_fn_8 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(SpriteIndexedAnimation, 'setFrame', 1, jm_fn_8, 'INT:')
SpriteIndexedAnimation.getFrame = =>
  return self.sprite\getFrame()
java_overload(SpriteIndexedAnimation, 'getFrame', 0, nil, '')
SpriteIndexedAnimation.isLastFrame = =>
  if rawequal(self.sprite\getFrame(), (((self\getSize() - 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
    return true
  else
    return false
  return
java_overload(SpriteIndexedAnimation, 'isLastFrame', 0, nil, '')
SpriteIndexedAnimation.getLastFrame = =>
  return self\getSize()
java_overload(SpriteIndexedAnimation, 'getLastFrame', 0, nil, '')
SpriteIndexedAnimation.setSequence = (sequence) =>
  return
do
  jm_fn_9 = (java_a1) ->
    return true and (java_a1 == nil or (type(java_a1) == 'table' and getmetatable(java_a1) == nil and (java_a1.jt == nil or java_a1.jt == 'I') and (java_a1[1] == nil or math.type(java_a1[1]) == 'integer')))
  java_overload(SpriteIndexedAnimation, 'setSequence', 1, jm_fn_9, 'ArrayType:[INT:')
SpriteIndexedAnimation.getSequence = =>
  return PrimitiveIntUtil.getArrayInstance()
java_overload(SpriteIndexedAnimation, 'getSequence', 0, nil, '')
SpriteIndexedAnimation.close = =>
  return
java_overload(SpriteIndexedAnimation, 'close', 0, nil, '')
SpriteIndexedAnimation.finalize = =>
  return
java_overload(SpriteIndexedAnimation, 'finalize', 0, nil, '')
return SpriteIndexedAnimation

