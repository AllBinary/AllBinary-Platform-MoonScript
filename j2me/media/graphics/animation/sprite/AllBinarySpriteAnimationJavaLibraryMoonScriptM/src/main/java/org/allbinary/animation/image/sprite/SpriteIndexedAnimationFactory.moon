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
SpriteIndexedAnimationFactory = {}
package.loaded['org.allbinary.animation.image.sprite.SpriteIndexedAnimationFactory'] = SpriteIndexedAnimationFactory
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
Image = java_lazy('javax.microedition.lcdui.Image')
Sprite = java_lazy('javax.microedition.lcdui.game.Sprite')
AndroidUtil = java_lazy('org.allbinary.AndroidUtil')
Animation = java_lazy('org.allbinary.animation.Animation')
AnimationBehaviorFactory = java_lazy('org.allbinary.animation.AnimationBehaviorFactory')
ProceduralAnimationInterfaceFactoryInterface = java_lazy('org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface')
BaseImageAnimationFactory = require('org.allbinary.animation.image.BaseImageAnimationFactory')
BasicColor = java_lazy('org.allbinary.graphics.color.BasicColor')
BasicColorUtil = java_lazy('org.allbinary.graphics.color.BasicColorUtil')
AnimationFactorySpriteScaleUtil = java_lazy('org.allbinary.image.sprite.AnimationFactorySpriteScaleUtil')
PrimitiveIntUtil = java_lazy('org.allbinary.logic.math.PrimitiveIntUtil')
AdjustedSpriteIndexedAnimation = java_lazy('org.allbinary.animation.image.sprite.AdjustedSpriteIndexedAnimation')
SpriteIndexedAnimation = java_lazy('org.allbinary.animation.image.sprite.SpriteIndexedAnimation')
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
SpriteIndexedAnimationFactory.__index = SpriteIndexedAnimationFactory
SpriteIndexedAnimationFactory.className = 'SpriteIndexedAnimationFactory'
SpriteIndexedAnimationFactory.javaClassName = 'org.allbinary.animation.image.sprite.SpriteIndexedAnimationFactory'
setmetatable(SpriteIndexedAnimationFactory, {__index: BaseImageAnimationFactory})
SpriteIndexedAnimationFactory.java_implements = ' ProceduralAnimationInterfaceFactoryInterface '
SpriteIndexedAnimationFactory.java_interfaces = ->
  return {ProceduralAnimationInterfaceFactoryInterface}
SpriteIndexedAnimationFactory._init_fields = =>
  self.animationFactorySpriteScaleUtil = AnimationFactorySpriteScaleUtil.getInstance()
  self.basicColorArray = BasicColorUtil.getInstance().ZERO_ARRAY
  return
SpriteIndexedAnimationFactory.createCWHDXY = (image, basicColorArray, width, height, dx, dy, animationBehaviorFactory) ->
  return SpriteIndexedAnimationFactory.new(image, basicColorArray, PrimitiveIntUtil.getArrayInstance(), width, height, dx, dy, animationBehaviorFactory)
SpriteIndexedAnimationFactory.createCWH = (image, basicColorArray, width, height, animationBehaviorFactory) ->
  spriteIndexedAnimationFactory = SpriteIndexedAnimationFactory.new(image, basicColorArray, PrimitiveIntUtil.getArrayInstance(), width, height, 0, 0, animationBehaviorFactory)
  spriteIndexedAnimationFactory\initHWH()
  return spriteIndexedAnimationFactory
SpriteIndexedAnimationFactory.createWH = (image, width, height, animationBehaviorFactory) ->
  return SpriteIndexedAnimationFactory.new(image, BasicColorUtil.getInstance().ZERO_ARRAY, PrimitiveIntUtil.getArrayInstance(), width, height, 0, 0, animationBehaviorFactory)
SpriteIndexedAnimationFactory._jinit = (self, image, basicColorArray, sequenceArray, width, height, dx, dy, animationBehaviorFactory) ->
  java_super_init(BaseImageAnimationFactory, self, image, sequenceArray, width, height, dx, dy, animationBehaviorFactory)
  SpriteIndexedAnimationFactory._init_fields(self)
  self.basicColorArray = basicColorArray
  return self
SpriteIndexedAnimationFactory.new = (...) ->
  self = setmetatable({}, SpriteIndexedAnimationFactory)
  SpriteIndexedAnimationFactory._jinit(self, ...)
  return self
SpriteIndexedAnimationFactory.initHWH = =>
  self.animationFactoryInitializationVisitor.dx = -((self.animationFactoryInitializationVisitor.width) // (1 << (2)))
  self.animationFactoryInitializationVisitor.dy = -((self.animationFactoryInitializationVisitor.height) // (1 << (2)))
  if AndroidUtil.isAndroid()
    self.animationFactoryInitializationVisitor.dx = self.animationFactoryInitializationVisitor.dx + (3)
  return
java_overload(SpriteIndexedAnimationFactory, 'initHWH', 0)
SpriteIndexedAnimationFactory.getInstance = (instanceId) =>
  sprite = self.animationFactorySpriteScaleUtil\createImage(self\getImage(), self.animationFactoryInitializationVisitor.width, self.animationFactoryInitializationVisitor.height, self.scaleProperties.scaleWidth, self.scaleProperties.scaleHeight)
  if (not rawequal(self.animationFactoryInitializationVisitor.dx, 0)) or (not rawequal(self.animationFactoryInitializationVisitor.dy, 0))
    return AdjustedSpriteIndexedAnimation.new(sprite, self\getImage(), self.basicColorArray, self.animationFactoryInitializationVisitor.dx, self.animationFactoryInitializationVisitor.dy, self.animationBehaviorFactory\getOrCreateInstance())
  else
    return SpriteIndexedAnimation.new(sprite, self\getImage(), self.basicColorArray, self.animationBehaviorFactory\getOrCreateInstance())
  return
do
  jm_fn_3 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(SpriteIndexedAnimationFactory, 'getInstance', 1, jm_fn_3)
SpriteIndexedAnimationFactory.getInstanceAnimation = (animationInterface) =>
  return self\getInstance(0)
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Animation'))
  java_overload(SpriteIndexedAnimationFactory, 'getInstanceAnimation', 1, jm_fn_4)
return SpriteIndexedAnimationFactory

