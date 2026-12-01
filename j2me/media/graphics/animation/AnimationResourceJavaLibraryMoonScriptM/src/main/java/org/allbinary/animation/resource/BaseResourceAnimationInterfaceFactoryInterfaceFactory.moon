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
-- package org.allbinary.animation.resource
BaseResourceAnimationInterfaceFactoryInterfaceFactory = {}
package.loaded['org.allbinary.animation.resource.BaseResourceAnimationInterfaceFactoryInterfaceFactory'] = BaseResourceAnimationInterfaceFactoryInterfaceFactory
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
BasicAnimationInterfaceFactoryInterface = java_lazy('org.allbinary.animation.BasicAnimationInterfaceFactoryInterface')
NullAnimationFactory = java_lazy('org.allbinary.animation.NullAnimationFactory')
ResourceLoadingLevelFactory = java_lazy('org.allbinary.game.resource.ResourceLoadingLevelFactory')
Rectangle = java_lazy('org.allbinary.graphics.Rectangle')
RectangleFactory = java_lazy('org.allbinary.graphics.RectangleFactory')
ImageCache = java_lazy('org.allbinary.image.ImageCache')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
ABHashtable = java_lazy('org.allbinary.util.ABHashtable')
FeatureResourceAnimationInterfaceFactoryInterface = require('org.allbinary.animation.resource.FeatureResourceAnimationInterfaceFactoryInterface')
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
BaseResourceAnimationInterfaceFactoryInterfaceFactory.__index = BaseResourceAnimationInterfaceFactoryInterfaceFactory
BaseResourceAnimationInterfaceFactoryInterfaceFactory.className = 'BaseResourceAnimationInterfaceFactoryInterfaceFactory'
BaseResourceAnimationInterfaceFactoryInterfaceFactory.javaClassName = 'org.allbinary.animation.resource.BaseResourceAnimationInterfaceFactoryInterfaceFactory'
BaseResourceAnimationInterfaceFactoryInterfaceFactory.java_implements = ' FeatureResourceAnimationInterfaceFactoryInterface '
BaseResourceAnimationInterfaceFactoryInterfaceFactory.java_interfaces = ->
  return {FeatureResourceAnimationInterfaceFactoryInterface}
BaseResourceAnimationInterfaceFactoryInterfaceFactory._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  if self.hashtable == nil
    self.hashtable = nil
  if self.rectangleHashtable == nil
    self.rectangleHashtable = nil
  if self.rectangleArrayOfArraysHashtable == nil
    self.rectangleArrayOfArraysHashtable = nil
  if self.name_f == nil
    self.name_f = nil
  if self.initialized == nil
    self.initialized = false
  return
BaseResourceAnimationInterfaceFactoryInterfaceFactory._jinit = (self, name, hashtable, rectangleHashtable, rectangleArrayHashtable) ->
  BaseResourceAnimationInterfaceFactoryInterfaceFactory._init_fields(self)
  self.hashtable = hashtable
  self.rectangleHashtable = rectangleHashtable
  self.rectangleArrayOfArraysHashtable = rectangleArrayHashtable
  self.name_f = name
  return self
BaseResourceAnimationInterfaceFactoryInterfaceFactory.new = (...) ->
  self = setmetatable({}, BaseResourceAnimationInterfaceFactoryInterfaceFactory)
  BaseResourceAnimationInterfaceFactoryInterfaceFactory._jinit(self, ...)
  return self
BaseResourceAnimationInterfaceFactoryInterfaceFactory.getName = =>
  return self.name_f
BaseResourceAnimationInterfaceFactoryInterfaceFactory.init = (level) =>
  commonStrings = CommonStrings.getInstance()
  self.logUtil\putF(tostring(StringMaker.new()\append('Available List of Animations: ')\append(tostring(self.hashtable))), self, commonStrings.INIT)
  self\setInitialized(true)
  return
BaseResourceAnimationInterfaceFactoryInterfaceFactory.initImageCache = (imageCache, level) =>
  return
BaseResourceAnimationInterfaceFactoryInterfaceFactory.add = (resource, animationInterfaceFactoryInterface) =>
  if self.hashtable\containsKey(resource)
    error(require('java.lang.Exception').new(tostring(StringMaker.new()\append('Resource Already Created: ')\append(resource))), 0)
  self.hashtable\put(resource, animationInterfaceFactoryInterface)
  return
BaseResourceAnimationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance = (resource) =>
  basicAnimationInterfaceFactoryInterfaceCanBeNull = self.hashtable\get(resource)
  if rawequal(basicAnimationInterfaceFactoryInterfaceCanBeNull, nil)
    return NullAnimationFactory.NULL_NOT_FOR_USE_ANIMATION_FACTORY
  return basicAnimationInterfaceFactoryInterfaceCanBeNull
BaseResourceAnimationInterfaceFactoryInterfaceFactory.getRectangle = (resource) =>
  rectangleCanBeNull = self.rectangleHashtable\get(resource)
  if rawequal(rectangleCanBeNull, nil)
    return RectangleFactory.SINGLETON
  return rectangleCanBeNull
BaseResourceAnimationInterfaceFactoryInterfaceFactory.addRectangle = (resource, rectangle) =>
  self.rectangleHashtable\put(resource, rectangle)
  return
BaseResourceAnimationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays = (resource) =>
  valueCanBeNull = self.rectangleArrayOfArraysHashtable\get(resource)
  if not rawequal(valueCanBeNull, nil)
    rectangleArrayOfArrays = valueCanBeNull
    return rectangleArrayOfArrays
  else
    return RectangleFactory.ARRAY_OF_ARRAYS
  return
BaseResourceAnimationInterfaceFactoryInterfaceFactory.addRectangleArrayOfArrays = (resource, rectangleArrayOfArrays) =>
  self.rectangleArrayOfArraysHashtable\put(resource, rectangleArrayOfArrays)
  return
BaseResourceAnimationInterfaceFactoryInterfaceFactory.isFeature = =>
  return false
BaseResourceAnimationInterfaceFactoryInterfaceFactory.isLoadingLevel = (level) =>
  resourceLoadingLevelFactory = ResourceLoadingLevelFactory.getInstance()
  if rawequal(level, resourceLoadingLevelFactory.LOAD_ALL\getLevel())
    return true
  else
    return false
  return
BaseResourceAnimationInterfaceFactoryInterfaceFactory.toString = =>
  return tostring(StringMaker.new()\append((getmetatable(self).javaClassName or getmetatable(self).className))\append(CommonSeps.getInstance().SEMICOLON)\append(CommonSeps.getInstance().SPACE)\append(self.name_f))
BaseResourceAnimationInterfaceFactoryInterfaceFactory.__tostring = (self) ->
  return self\toString()
BaseResourceAnimationInterfaceFactoryInterfaceFactory.getHashtable = =>
  return self.hashtable
BaseResourceAnimationInterfaceFactoryInterfaceFactory.getRectangleHashtable = =>
  return self.rectangleHashtable
BaseResourceAnimationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArraysHashtable = =>
  return self.rectangleArrayOfArraysHashtable
BaseResourceAnimationInterfaceFactoryInterfaceFactory.setInitialized = (initialized) =>
  self.initialized = initialized
  return
BaseResourceAnimationInterfaceFactoryInterfaceFactory.isInitialized = =>
  return self.initialized
return BaseResourceAnimationInterfaceFactoryInterfaceFactory

