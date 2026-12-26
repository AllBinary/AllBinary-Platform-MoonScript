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
BaseResourceAnimationInterfaceFactoryInterfaceFactory.__index = BaseResourceAnimationInterfaceFactoryInterfaceFactory
BaseResourceAnimationInterfaceFactoryInterfaceFactory.className = 'BaseResourceAnimationInterfaceFactoryInterfaceFactory'
BaseResourceAnimationInterfaceFactoryInterfaceFactory.javaClassName = 'org.allbinary.animation.resource.BaseResourceAnimationInterfaceFactoryInterfaceFactory'
BaseResourceAnimationInterfaceFactoryInterfaceFactory.java_implements = ' FeatureResourceAnimationInterfaceFactoryInterface '
BaseResourceAnimationInterfaceFactoryInterfaceFactory.java_interfaces = ->
  return {FeatureResourceAnimationInterfaceFactoryInterface}
BaseResourceAnimationInterfaceFactoryInterfaceFactory._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  if self.hashtable_pBaseResourceAnimationInterfaceFactoryInterfaceFactory == nil
    self.hashtable_pBaseResourceAnimationInterfaceFactoryInterfaceFactory = nil
  if self.rectangleHashtable_pBaseResourceAnimationInterfaceFactoryInterfaceFactory == nil
    self.rectangleHashtable_pBaseResourceAnimationInterfaceFactoryInterfaceFactory = nil
  if self.rectangleArrayOfArraysHashtable_pBaseResourceAnimationInterfaceFactoryInterfaceFactory == nil
    self.rectangleArrayOfArraysHashtable_pBaseResourceAnimationInterfaceFactoryInterfaceFactory = nil
  if self.name_f_pBaseResourceAnimationInterfaceFactoryInterfaceFactory == nil
    self.name_f_pBaseResourceAnimationInterfaceFactoryInterfaceFactory = nil
  if self.initialized_pBaseResourceAnimationInterfaceFactoryInterfaceFactory == nil
    self.initialized_pBaseResourceAnimationInterfaceFactoryInterfaceFactory = false
  return
BaseResourceAnimationInterfaceFactoryInterfaceFactory._jinit = (self, name, hashtable, rectangleHashtable, rectangleArrayHashtable) ->
  BaseResourceAnimationInterfaceFactoryInterfaceFactory._init_fields(self)
  self.hashtable_pBaseResourceAnimationInterfaceFactoryInterfaceFactory = hashtable
  self.rectangleHashtable_pBaseResourceAnimationInterfaceFactoryInterfaceFactory = rectangleHashtable
  self.rectangleArrayOfArraysHashtable_pBaseResourceAnimationInterfaceFactoryInterfaceFactory = rectangleArrayHashtable
  self.name_f_pBaseResourceAnimationInterfaceFactoryInterfaceFactory = name
  return self
BaseResourceAnimationInterfaceFactoryInterfaceFactory.new = (...) ->
  self = setmetatable({}, BaseResourceAnimationInterfaceFactoryInterfaceFactory)
  BaseResourceAnimationInterfaceFactoryInterfaceFactory._jinit(self, ...)
  return self
BaseResourceAnimationInterfaceFactoryInterfaceFactory.getName = =>
  return self.name_f_pBaseResourceAnimationInterfaceFactoryInterfaceFactory
BaseResourceAnimationInterfaceFactoryInterfaceFactory.init = (level) =>
  commonStrings = CommonStrings.getInstance()
  self.logUtil\putF(require('allbinary_java').to_string(StringMaker.new()\append('Available List of Animations: ')\append(require('allbinary_java').to_string(self.hashtable_pBaseResourceAnimationInterfaceFactoryInterfaceFactory))), self, commonStrings.INIT)
  self\setInitialized(true)
  return
BaseResourceAnimationInterfaceFactoryInterfaceFactory.initImageCache = (imageCache, level) =>
  return
BaseResourceAnimationInterfaceFactoryInterfaceFactory.add = (resource, animationInterfaceFactoryInterface) =>
  if self.hashtable_pBaseResourceAnimationInterfaceFactoryInterfaceFactory\containsKey(resource)
    error(require('java.lang.Exception').new(require('allbinary_java').to_string(StringMaker.new()\append('Resource Already Created: ')\append(resource))), 0)
  self.hashtable_pBaseResourceAnimationInterfaceFactoryInterfaceFactory\put(resource, animationInterfaceFactoryInterface)
  return
BaseResourceAnimationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance = (resource) =>
  basicAnimationInterfaceFactoryInterfaceCanBeNull = self.hashtable_pBaseResourceAnimationInterfaceFactoryInterfaceFactory\get(resource)
  if rawequal(basicAnimationInterfaceFactoryInterfaceCanBeNull, nil)
    return NullAnimationFactory.NULL_NOT_FOR_USE_ANIMATION_FACTORY
  return basicAnimationInterfaceFactoryInterfaceCanBeNull
BaseResourceAnimationInterfaceFactoryInterfaceFactory.getRectangle = (resource) =>
  rectangleCanBeNull = self.rectangleHashtable_pBaseResourceAnimationInterfaceFactoryInterfaceFactory\get(resource)
  if rawequal(rectangleCanBeNull, nil)
    return RectangleFactory.SINGLETON
  return rectangleCanBeNull
BaseResourceAnimationInterfaceFactoryInterfaceFactory.addRectangle = (resource, rectangle) =>
  self.rectangleHashtable_pBaseResourceAnimationInterfaceFactoryInterfaceFactory\put(resource, rectangle)
  return
BaseResourceAnimationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays = (resource) =>
  valueCanBeNull = self.rectangleArrayOfArraysHashtable_pBaseResourceAnimationInterfaceFactoryInterfaceFactory\get(resource)
  if not rawequal(valueCanBeNull, nil)
    rectangleArrayOfArrays = valueCanBeNull
    return rectangleArrayOfArrays
  else
    return RectangleFactory.ARRAY_OF_ARRAYS
  return
BaseResourceAnimationInterfaceFactoryInterfaceFactory.addRectangleArrayOfArrays = (resource, rectangleArrayOfArrays) =>
  self.rectangleArrayOfArraysHashtable_pBaseResourceAnimationInterfaceFactoryInterfaceFactory\put(resource, rectangleArrayOfArrays)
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
  return require('allbinary_java').to_string(StringMaker.new()\append((getmetatable(self).javaClassName or getmetatable(self).className))\append(CommonSeps.getInstance().SEMICOLON)\append(CommonSeps.getInstance().SPACE)\append(self.name_f_pBaseResourceAnimationInterfaceFactoryInterfaceFactory))
BaseResourceAnimationInterfaceFactoryInterfaceFactory.__tostring = (self) ->
  return self\toString()
BaseResourceAnimationInterfaceFactoryInterfaceFactory.getHashtable = =>
  return self.hashtable_pBaseResourceAnimationInterfaceFactoryInterfaceFactory
BaseResourceAnimationInterfaceFactoryInterfaceFactory.getRectangleHashtable = =>
  return self.rectangleHashtable_pBaseResourceAnimationInterfaceFactoryInterfaceFactory
BaseResourceAnimationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArraysHashtable = =>
  return self.rectangleArrayOfArraysHashtable_pBaseResourceAnimationInterfaceFactoryInterfaceFactory
BaseResourceAnimationInterfaceFactoryInterfaceFactory.setInitialized = (initialized) =>
  self.initialized_pBaseResourceAnimationInterfaceFactoryInterfaceFactory = initialized
  return
BaseResourceAnimationInterfaceFactoryInterfaceFactory.isInitialized = =>
  return self.initialized_pBaseResourceAnimationInterfaceFactoryInterfaceFactory
return BaseResourceAnimationInterfaceFactoryInterfaceFactory

