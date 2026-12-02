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
-- package org.allbinary.input.motion.button
TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory = {}
package.loaded['org.allbinary.input.motion.button.TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory'] = TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory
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
AnimationBehaviorFactory = java_lazy('org.allbinary.animation.AnimationBehaviorFactory')
NullAnimationFactory = java_lazy('org.allbinary.animation.NullAnimationFactory')
OneRowSpriteIndexedAnimationFactory = java_lazy('org.allbinary.animation.image.sprite.OneRowSpriteIndexedAnimationFactory')
BaseResourceAnimationInterfaceFactoryInterfaceFactory = require('org.allbinary.animation.resource.BaseResourceAnimationInterfaceFactoryInterfaceFactory')
Features = java_lazy('org.allbinary.game.configuration.feature.Features')
ResourceLoadingLevelFactory = java_lazy('org.allbinary.game.resource.ResourceLoadingLevelFactory')
ProgressCanvas = java_lazy('org.allbinary.graphics.canvas.transition.progress.ProgressCanvas')
ProgressCanvasFactory = java_lazy('org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory')
OpenGLFeatureFactory = java_lazy('org.allbinary.graphics.opengles.OpenGLFeatureFactory')
ImageCache = java_lazy('org.allbinary.image.ImageCache')
ImageCacheFactory = java_lazy('org.allbinary.image.ImageCacheFactory')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
OperatingSystemFactory = java_lazy('org.allbinary.logic.system.os.OperatingSystemFactory')
ImageCompleteUtil = java_lazy('org.allbinary.media.image.ImageCompleteUtil')
TouchButtonBlankResource = java_lazy('org.allbinary.input.motion.button.TouchButtonBlankResource')
TouchButtonDownResource = java_lazy('org.allbinary.input.motion.button.TouchButtonDownResource')
TouchButtonGenericActionResource = java_lazy('org.allbinary.input.motion.button.TouchButtonGenericActionResource')
TouchButtonResource = java_lazy('org.allbinary.input.motion.button.TouchButtonResource')
TouchButtonStartResource = java_lazy('org.allbinary.input.motion.button.TouchButtonStartResource')
TouchButtonStrafeLeftResource = java_lazy('org.allbinary.input.motion.button.TouchButtonStrafeLeftResource')
TouchButtonStrafeRightResource = java_lazy('org.allbinary.input.motion.button.TouchButtonStrafeRightResource')
TouchButtonTurnLeftResource = java_lazy('org.allbinary.input.motion.button.TouchButtonTurnLeftResource')
TouchButtonTurnRightResource = java_lazy('org.allbinary.input.motion.button.TouchButtonTurnRightResource')
TouchButtonUpResource = java_lazy('org.allbinary.input.motion.button.TouchButtonUpResource')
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
TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory.__index = TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory
TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory.className = 'TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory'
TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory.javaClassName = 'org.allbinary.input.motion.button.TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory'
setmetatable(TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory, {__index: BaseResourceAnimationInterfaceFactoryInterfaceFactory})
TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory.createFactory = ->
  return TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory.new('TouchButton Animations')
TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory._jinit = (self, name) ->
  java_super_init(BaseResourceAnimationInterfaceFactoryInterfaceFactory, self, name, StdUtil.getInstance()\createHashtable(), StdUtil.getInstance()\createHashtable(), StdUtil.getInstance()\createHashtable())
  return self
TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory.new = (...) ->
  self = setmetatable({}, TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory)
  TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory._jinit(self, ...)
  return self
TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory.init = (level) =>
  self\initImageCache(ImageCacheFactory.getInstance(), level)
  return
do
  jm_fn_3 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory, 'init', 1, jm_fn_3)
TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory.initImageCache = (imageCache, level) =>
  if self\isInitialized()
    return
  portion = 140
  loadingString = tostring(StringMaker.new()\append(tostring(self))\append(' Loading: '))
  index = 0
  progressCanvas = ProgressCanvasFactory.getInstance()
  jm_fn_4 = ->
    value = index
    index = value + 1
    return value
  progressCanvas\addPortion(portion, loadingString, (jm_fn_4)())
  touchButtonBlankResource = TouchButtonBlankResource.getInstance()
  touchButtonGenericActionResource = TouchButtonGenericActionResource.getInstance()
  touchButtonStartResource = TouchButtonStartResource.getInstance()
  touchButtonUpResource = TouchButtonUpResource.getInstance()
  touchButtonDownResource = TouchButtonDownResource.getInstance()
  touchButtonTurnLeftResource = TouchButtonTurnLeftResource.getInstance()
  touchButtonTurnRightResource = TouchButtonTurnRightResource.getInstance()
  touchButtonStrafeLeftResource = TouchButtonStrafeLeftResource.getInstance()
  touchButtonStrafeRightResource = TouchButtonStrafeRightResource.getInstance()
  touchButtonBlankResourceImage = imageCache\getWithKey(touchButtonBlankResource.RESOURCE)
  touchButtonGenericActionResourceImage = imageCache\getWithKey(touchButtonGenericActionResource.RESOURCE)
  touchButtonStartResourceImage = imageCache\getWithKey(touchButtonStartResource.RESOURCE)
  touchButtonUpResourceImage = imageCache\getWithKey(touchButtonUpResource.RESOURCE)
  touchButtonDownResourceImage = imageCache\getWithKey(touchButtonDownResource.RESOURCE)
  touchButtonTurnLeftResourceImage = imageCache\getWithKey(touchButtonTurnLeftResource.RESOURCE)
  touchButtonTurnRightResourceImage = imageCache\getWithKey(touchButtonTurnRightResource.RESOURCE)
  touchButtonStrafeLeftResourceImage = imageCache\getWithKey(touchButtonStrafeLeftResource.RESOURCE)
  touchButtonStrafeRightResourceImage = imageCache\getWithKey(touchButtonStrafeRightResource.RESOURCE)
  nullAnimationFactory = NullAnimationFactory.getFactoryInstance()
  if OperatingSystemFactory.getInstance()\getOperatingSystemInstance()\isOverScan()
    imageCache\getWithKey(TouchButtonStartResource.getInstance().HINT)
  jm_fn_5 = ->
    value = index
    index = value + 1
    return value
  progressCanvas\addPortion(portion, loadingString, (jm_fn_5)())
  imageCompleteUtil = ImageCompleteUtil.getInstance()
  jm_fn_6 = ->
    value = index
    index = value + 1
    return value
  progressCanvas\addPortion(portion, loadingString, (jm_fn_6)())
  imageCompleteUtil\waitForImage(touchButtonBlankResourceImage, touchButtonBlankResource.RESOURCE)
  self\add(touchButtonBlankResource.RESOURCE, OneRowSpriteIndexedAnimationFactory.createFactory(touchButtonBlankResourceImage, AnimationBehaviorFactory.getInstance()))
  self\add(touchButtonBlankResource.HINT, nullAnimationFactory)
  jm_fn_7 = ->
    value = index
    index = value + 1
    return value
  progressCanvas\addPortion(portion, loadingString, (jm_fn_7)())
  imageCompleteUtil\waitForImage(touchButtonGenericActionResourceImage, touchButtonGenericActionResource.RESOURCE)
  self\add(touchButtonGenericActionResource.RESOURCE, OneRowSpriteIndexedAnimationFactory.createFactory(touchButtonGenericActionResourceImage, AnimationBehaviorFactory.getInstance()))
  self\add(touchButtonGenericActionResource.HINT, nullAnimationFactory)
  jm_fn_8 = ->
    value = index
    index = value + 1
    return value
  progressCanvas\addPortion(portion, loadingString, (jm_fn_8)())
  imageCompleteUtil\waitForImage(touchButtonStartResourceImage, touchButtonStartResource.RESOURCE)
  self\add(touchButtonStartResource.RESOURCE, OneRowSpriteIndexedAnimationFactory.createFactory(touchButtonStartResourceImage, AnimationBehaviorFactory.getInstance()))
  jm_fn_9 = ->
    value = index
    index = value + 1
    return value
  progressCanvas\addPortion(portion, loadingString, (jm_fn_9)())
  imageCompleteUtil\waitForImage(touchButtonUpResourceImage, touchButtonUpResource.RESOURCE)
  self\add(touchButtonUpResource.RESOURCE, OneRowSpriteIndexedAnimationFactory.createFactory(touchButtonUpResourceImage, AnimationBehaviorFactory.getInstance()))
  self\add(touchButtonUpResource.HINT, nullAnimationFactory)
  jm_fn_10 = ->
    value = index
    index = value + 1
    return value
  progressCanvas\addPortion(portion, loadingString, (jm_fn_10)())
  imageCompleteUtil\waitForImage(touchButtonDownResourceImage, touchButtonDownResource.RESOURCE)
  self\add(touchButtonDownResource.RESOURCE, OneRowSpriteIndexedAnimationFactory.createFactory(touchButtonDownResourceImage, AnimationBehaviorFactory.getInstance()))
  self\add(touchButtonDownResource.HINT, nullAnimationFactory)
  jm_fn_11 = ->
    value = index
    index = value + 1
    return value
  progressCanvas\addPortion(portion, loadingString, (jm_fn_11)())
  imageCompleteUtil\waitForImage(touchButtonTurnLeftResourceImage, touchButtonTurnLeftResource.RESOURCE)
  self\add(touchButtonTurnLeftResource.RESOURCE, OneRowSpriteIndexedAnimationFactory.createFactory(touchButtonTurnLeftResourceImage, AnimationBehaviorFactory.getInstance()))
  self\add(touchButtonTurnLeftResource.HINT, nullAnimationFactory)
  jm_fn_12 = ->
    value = index
    index = value + 1
    return value
  progressCanvas\addPortion(portion, loadingString, (jm_fn_12)())
  imageCompleteUtil\waitForImage(touchButtonTurnRightResourceImage, touchButtonTurnRightResource.RESOURCE)
  self\add(touchButtonTurnRightResource.RESOURCE, OneRowSpriteIndexedAnimationFactory.createFactory(touchButtonTurnRightResourceImage, AnimationBehaviorFactory.getInstance()))
  self\add(touchButtonTurnRightResource.HINT, nullAnimationFactory)
  jm_fn_13 = ->
    value = index
    index = value + 1
    return value
  progressCanvas\addPortion(portion, loadingString, (jm_fn_13)())
  imageCompleteUtil\waitForImage(touchButtonStrafeLeftResourceImage, touchButtonStrafeLeftResource.RESOURCE)
  self\add(touchButtonStrafeLeftResource.RESOURCE, OneRowSpriteIndexedAnimationFactory.createFactory(touchButtonStrafeLeftResourceImage, AnimationBehaviorFactory.getInstance()))
  self\add(touchButtonStrafeLeftResource.HINT, nullAnimationFactory)
  jm_fn_14 = ->
    value = index
    index = value + 1
    return value
  progressCanvas\addPortion(portion, loadingString, (jm_fn_14)())
  imageCompleteUtil\waitForImage(touchButtonStrafeRightResourceImage, touchButtonStrafeRightResource.RESOURCE)
  self\add(touchButtonStrafeRightResource.RESOURCE, OneRowSpriteIndexedAnimationFactory.createFactory(touchButtonStrafeRightResourceImage, AnimationBehaviorFactory.getInstance()))
  self\add(touchButtonStrafeRightResource.HINT, nullAnimationFactory)
  if OperatingSystemFactory.getInstance()\getOperatingSystemInstance()\isOverScan()
    touchButtonStartHintResource = imageCache\getWithKey(TouchButtonStartResource.getInstance().HINT)
    self\add(touchButtonStartResource.HINT, OneRowSpriteIndexedAnimationFactory.createFactory(touchButtonStartHintResource, AnimationBehaviorFactory.getInstance()))
  else
    self\add(touchButtonStartResource.HINT, nullAnimationFactory)
  java_super(BaseResourceAnimationInterfaceFactoryInterfaceFactory, 'init', 1)(self, level)
  return
do
  jm_fn_15 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ImageCache')) and type(java_a2) == 'number'
  java_overload(TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory, 'initImageCache', 2, jm_fn_15)
TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory.isLoadingLevel = (level) =>
  resourceLoadingLevelFactory = ResourceLoadingLevelFactory.getInstance()
  if rawequal(level, resourceLoadingLevelFactory.LOAD_TOUCH\getLevel())
    return true
  else
    return java_super(BaseResourceAnimationInterfaceFactoryInterfaceFactory, 'isLoadingLevel', 1)(self, level)
  return
do
  jm_fn_16 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory, 'isLoadingLevel', 1, jm_fn_16)
TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory.isFeature = =>
  if not (Features.getInstance()\isDefault(OpenGLFeatureFactory.getInstance().OPENGL))
    return true
  else
    return false
  return
java_overload(TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory, 'isFeature', 0)
return TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory

