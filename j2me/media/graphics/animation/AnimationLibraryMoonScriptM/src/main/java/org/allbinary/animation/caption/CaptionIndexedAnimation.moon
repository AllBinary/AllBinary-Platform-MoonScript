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
-- package org.allbinary.animation.caption
CaptionIndexedAnimation = {}
package.loaded['org.allbinary.animation.caption.CaptionIndexedAnimation'] = CaptionIndexedAnimation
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
Player = java_lazy('javax.microedition.media.Player')
Animation = java_lazy('org.allbinary.animation.Animation')
AnimationBehavior = java_lazy('org.allbinary.animation.AnimationBehavior')
AnimationEventHandler = java_lazy('org.allbinary.animation.AnimationEventHandler')
IndexedAnimation = require('org.allbinary.animation.IndexedAnimation')
PrimitiveIntUtil = java_lazy('org.allbinary.logic.math.PrimitiveIntUtil')
AllBinaryEventObject = java_lazy('org.allbinary.logic.util.event.AllBinaryEventObject')
GameTickTimeDelayHelperFactory = java_lazy('org.allbinary.time.GameTickTimeDelayHelperFactory')
TimeDelayHelper = java_lazy('org.allbinary.time.TimeDelayHelper')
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
CaptionIndexedAnimation.__index = CaptionIndexedAnimation
CaptionIndexedAnimation.className = 'CaptionIndexedAnimation'
CaptionIndexedAnimation.javaClassName = 'org.allbinary.animation.caption.CaptionIndexedAnimation'
setmetatable(CaptionIndexedAnimation, {__index: IndexedAnimation})
CaptionIndexedAnimation._init_fields = =>
  if self.animationInterface_pCaptionIndexedAnimation == nil
    self.animationInterface_pCaptionIndexedAnimation = nil
  if self.movieIndexedAnimationInterface_pCaptionIndexedAnimation == nil
    self.movieIndexedAnimationInterface_pCaptionIndexedAnimation = nil
  if self.captionDx_pCaptionIndexedAnimation == nil
    self.captionDx_pCaptionIndexedAnimation = 0
  if self.captionDy_pCaptionIndexedAnimation == nil
    self.captionDy_pCaptionIndexedAnimation = 0
  if self.dx_pCaptionIndexedAnimation == nil
    self.dx_pCaptionIndexedAnimation = 0
  if self.dy_pCaptionIndexedAnimation == nil
    self.dy_pCaptionIndexedAnimation = 0
  if self.time_pCaptionIndexedAnimation == nil
    self.time_pCaptionIndexedAnimation = 0
  if self.END_EVENT_pCaptionIndexedAnimation == nil
    self.END_EVENT_pCaptionIndexedAnimation = nil
  if self.timeDelayHelper_pCaptionIndexedAnimation == nil
    self.timeDelayHelper_pCaptionIndexedAnimation = nil
  if self.player_pCaptionIndexedAnimation == nil
    self.player_pCaptionIndexedAnimation = nil
  return
CaptionIndexedAnimation._jinit = (self, animationInterface, movieIndexedAnimationInterface, player, captionDx, captionDy, dx, dy, time, animationBehavior) ->
  java_super_init(IndexedAnimation, self, animationBehavior)
  CaptionIndexedAnimation._init_fields(self)
  self.animationInterface_pCaptionIndexedAnimation = animationInterface
  self.movieIndexedAnimationInterface_pCaptionIndexedAnimation = movieIndexedAnimationInterface
  self.captionDx_pCaptionIndexedAnimation = captionDx
  self.captionDy_pCaptionIndexedAnimation = captionDy
  self.dx_pCaptionIndexedAnimation = dx
  self.dy_pCaptionIndexedAnimation = dy
  self.time_pCaptionIndexedAnimation = time
  self.END_EVENT_pCaptionIndexedAnimation = AllBinaryEventObject.new(self)
  timePerFrame = java_idiv(self.time_pCaptionIndexedAnimation, self\getSize())
  self.timeDelayHelper_pCaptionIndexedAnimation = TimeDelayHelper.new(timePerFrame)
  self.player_pCaptionIndexedAnimation = player
  self.player_pCaptionIndexedAnimation\start()
  return self
CaptionIndexedAnimation.new = (...) ->
  self = setmetatable({}, CaptionIndexedAnimation)
  CaptionIndexedAnimation._jinit(self, ...)
  return self
CaptionIndexedAnimation.nextFrame = =>
  if self.timeDelayHelper_pCaptionIndexedAnimation\isTime(GameTickTimeDelayHelperFactory.getInstance().startTime)
    self.movieIndexedAnimationInterface_pCaptionIndexedAnimation\nextFrame()
  if self\isLastFrame()
    AnimationEventHandler.getInstance()\fireEvent(self.END_EVENT_pCaptionIndexedAnimation)
  return
java_overload(CaptionIndexedAnimation, 'nextFrame', 0, nil, '')
CaptionIndexedAnimation.isLastFrame = =>
  if rawequal(self.movieIndexedAnimationInterface_pCaptionIndexedAnimation\getFrame(), (((self\getSize() - 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
    return true
  else
    return false
  return
java_overload(CaptionIndexedAnimation, 'isLastFrame', 0, nil, '')
CaptionIndexedAnimation.previousFrame = =>
  self.movieIndexedAnimationInterface_pCaptionIndexedAnimation\previousFrame()
  return
java_overload(CaptionIndexedAnimation, 'previousFrame', 0, nil, '')
CaptionIndexedAnimation.setFrame = (index) =>
  self.movieIndexedAnimationInterface_pCaptionIndexedAnimation\setFrame(index)
  return
do
  jm_fn_3 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(CaptionIndexedAnimation, 'setFrame', 1, jm_fn_3, 'INT:')
CaptionIndexedAnimation.getFrame = =>
  return self.movieIndexedAnimationInterface_pCaptionIndexedAnimation\getFrame()
java_overload(CaptionIndexedAnimation, 'getFrame', 0, nil, '')
CaptionIndexedAnimation.getSize = =>
  return self.movieIndexedAnimationInterface_pCaptionIndexedAnimation\getSize()
java_overload(CaptionIndexedAnimation, 'getSize', 0, nil, '')
CaptionIndexedAnimation.setSequence = (sequence) =>
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or (type(java_a1) == 'table' and getmetatable(java_a1) == nil and (java_a1.jt == nil or java_a1.jt == 'I') and (java_a1[1] == nil or math.type(java_a1[1]) == 'integer')))
  java_overload(CaptionIndexedAnimation, 'setSequence', 1, jm_fn_4, 'ArrayType:[INT:')
CaptionIndexedAnimation.getSequence = =>
  return PrimitiveIntUtil.getArrayInstance()
java_overload(CaptionIndexedAnimation, 'getSequence', 0, nil, '')
CaptionIndexedAnimation.paintXY = (graphics, x, y) =>
  self.animationInterface_pCaptionIndexedAnimation\paintXY(graphics, (((x + self.captionDx_pCaptionIndexedAnimation) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((y + self.captionDy_pCaptionIndexedAnimation) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
  self.movieIndexedAnimationInterface_pCaptionIndexedAnimation\paintXY(graphics, (((x + self.captionDx_pCaptionIndexedAnimation + self.dx_pCaptionIndexedAnimation) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((y + self.captionDy_pCaptionIndexedAnimation + self.dy_pCaptionIndexedAnimation) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
  return
do
  jm_fn_5 = (java_a1, java_a2, java_a3) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics')) and type(java_a2) == 'number' and type(java_a3) == 'number'
  java_overload(CaptionIndexedAnimation, 'paintXY', 3, jm_fn_5, 'ClassOrInterfaceType:Graphics,INT:,INT:')
CaptionIndexedAnimation.paintThreedXYZ = (graphics, x, y, z) =>
  self.animationInterface_pCaptionIndexedAnimation\paintThreedXYZ(graphics, (((x + self.captionDx_pCaptionIndexedAnimation) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((y + self.captionDy_pCaptionIndexedAnimation) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), z)
  self.movieIndexedAnimationInterface_pCaptionIndexedAnimation\paintThreedXYZ(graphics, (((x + self.captionDx_pCaptionIndexedAnimation + self.dx_pCaptionIndexedAnimation) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((y + self.captionDy_pCaptionIndexedAnimation + self.dy_pCaptionIndexedAnimation) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), z)
  return
do
  jm_fn_6 = (java_a1, java_a2, java_a3, java_a4) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics')) and type(java_a2) == 'number' and type(java_a3) == 'number' and type(java_a4) == 'number'
  java_overload(CaptionIndexedAnimation, 'paintThreedXYZ', 4, jm_fn_6, 'ClassOrInterfaceType:Graphics,INT:,INT:,INT:')
return CaptionIndexedAnimation

