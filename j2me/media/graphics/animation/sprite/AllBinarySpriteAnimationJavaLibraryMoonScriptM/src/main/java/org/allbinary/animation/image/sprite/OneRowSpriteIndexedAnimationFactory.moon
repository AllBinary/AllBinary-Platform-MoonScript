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
OneRowSpriteIndexedAnimationFactory = {}
package.loaded['org.allbinary.animation.image.sprite.OneRowSpriteIndexedAnimationFactory'] = OneRowSpriteIndexedAnimationFactory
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
Animation = java_lazy('org.allbinary.animation.Animation')
AnimationBehaviorFactory = java_lazy('org.allbinary.animation.AnimationBehaviorFactory')
BaseImageAnimationFactory = require('org.allbinary.animation.image.BaseImageAnimationFactory')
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
OneRowSpriteIndexedAnimationFactory.__index = OneRowSpriteIndexedAnimationFactory
OneRowSpriteIndexedAnimationFactory.className = 'OneRowSpriteIndexedAnimationFactory'
OneRowSpriteIndexedAnimationFactory.javaClassName = 'org.allbinary.animation.image.sprite.OneRowSpriteIndexedAnimationFactory'
setmetatable(OneRowSpriteIndexedAnimationFactory, {__index: BaseImageAnimationFactory})
OneRowSpriteIndexedAnimationFactory._init_fields = =>
  self.animationFactorySpriteScaleUtil = AnimationFactorySpriteScaleUtil.getInstance()
  return
OneRowSpriteIndexedAnimationFactory.createFactoryDX = (image, dx, animationBehaviorFactory) ->
  oneRowSpriteIndexedAnimationFactory = OneRowSpriteIndexedAnimationFactory.new(image, PrimitiveIntUtil.getArrayInstance(), image\getHeight(), image\getHeight(), 0, 0, animationBehaviorFactory)
  oneRowSpriteIndexedAnimationFactory\initW(dx)
  return oneRowSpriteIndexedAnimationFactory
OneRowSpriteIndexedAnimationFactory.createFactoryDXY = (image, dx, dy, animationBehaviorFactory) ->
  oneRowSpriteIndexedAnimationFactory = OneRowSpriteIndexedAnimationFactory.new(image, PrimitiveIntUtil.getArrayInstance(), image\getHeight(), image\getHeight(), 0, 0, animationBehaviorFactory)
  oneRowSpriteIndexedAnimationFactory\init(dx, dy)
  return oneRowSpriteIndexedAnimationFactory
OneRowSpriteIndexedAnimationFactory.createFactoryWH = (image, width, height, animationBehaviorFactory) ->
  return OneRowSpriteIndexedAnimationFactory.new(image, PrimitiveIntUtil.getArrayInstance(), width, height, 0, 0, animationBehaviorFactory)
OneRowSpriteIndexedAnimationFactory.createFactory = (image, animationBehaviorFactory) ->
  return OneRowSpriteIndexedAnimationFactory.new(image, PrimitiveIntUtil.getArrayInstance(), image\getHeight(), image\getHeight(), 0, 0, animationBehaviorFactory)
OneRowSpriteIndexedAnimationFactory._jinit = (self, image, sequenceArray, width, height, dx, dy, animationBehaviorFactory) ->
  java_super_init(BaseImageAnimationFactory, self, image, sequenceArray, width, height, dx, dy, animationBehaviorFactory)
  OneRowSpriteIndexedAnimationFactory._init_fields(self)
  return self
OneRowSpriteIndexedAnimationFactory.new = (...) ->
  self = setmetatable({}, OneRowSpriteIndexedAnimationFactory)
  OneRowSpriteIndexedAnimationFactory._jinit(self, ...)
  return self
OneRowSpriteIndexedAnimationFactory.init = (dx, dy) =>
  self.animationFactoryInitializationVisitor.dx = dx
  self.animationFactoryInitializationVisitor.dy = dy
  return
do
  jm_fn_3 = (java_a1, java_a2) ->
    return true and type(java_a1) == 'number' and type(java_a2) == 'number'
  java_overload(OneRowSpriteIndexedAnimationFactory, 'init', 2, jm_fn_3)
OneRowSpriteIndexedAnimationFactory.initW = (dx) =>
  self\init(dx, 0)
  self.animationFactoryInitializationVisitor.dx = self.animationFactoryInitializationVisitor.dx + (-((self.animationFactoryInitializationVisitor.width) // (1 << (2))))
  return
do
  jm_fn_4 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(OneRowSpriteIndexedAnimationFactory, 'initW', 1, jm_fn_4)
OneRowSpriteIndexedAnimationFactory.getInstance = (instanceId) =>
  sprite = self.animationFactorySpriteScaleUtil\createImage(self\getImage(), self.animationFactoryInitializationVisitor.width, self.animationFactoryInitializationVisitor.height, self.scaleProperties.scaleWidth, self.scaleProperties.scaleHeight)
  if (not rawequal(self.animationFactoryInitializationVisitor.dx, 0)) or (not rawequal(self.animationFactoryInitializationVisitor.dy, 0))
    return AdjustedSpriteIndexedAnimation.new(sprite, self\getImage(), BasicColorUtil.getInstance().ZERO_ARRAY, self.animationFactoryInitializationVisitor.dx, self.animationFactoryInitializationVisitor.dy, self.animationBehaviorFactory\getOrCreateInstance())
  else
    return SpriteIndexedAnimation.new(sprite, self\getImage(), BasicColorUtil.getInstance().ZERO_ARRAY, self.animationBehaviorFactory\getOrCreateInstance())
  return
do
  jm_fn_5 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(OneRowSpriteIndexedAnimationFactory, 'getInstance', 1, jm_fn_5)
return OneRowSpriteIndexedAnimationFactory

