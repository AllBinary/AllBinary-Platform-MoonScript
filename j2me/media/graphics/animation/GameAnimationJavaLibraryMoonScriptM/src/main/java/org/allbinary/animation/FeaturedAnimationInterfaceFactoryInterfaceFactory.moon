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
FeaturedAnimationInterfaceFactoryInterfaceFactory = {}
package.loaded['org.allbinary.animation.FeaturedAnimationInterfaceFactoryInterfaceFactory'] = FeaturedAnimationInterfaceFactoryInterfaceFactory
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
FeatureResourceAnimationInterfaceFactoryInterface = java_lazy('org.allbinary.animation.resource.FeatureResourceAnimationInterfaceFactoryInterface')
GameConfigurationCentral = java_lazy('org.allbinary.game.configuration.GameConfigurationCentral')
FeaturedResourceFactory = require('org.allbinary.game.resource.FeaturedResourceFactory')
PointFactory = java_lazy('org.allbinary.graphics.PointFactory')
Rectangle = java_lazy('org.allbinary.graphics.Rectangle')
RectangleFactory = java_lazy('org.allbinary.graphics.RectangleFactory')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
AnimationInterfaceFactoryInterface = java_lazy('org.allbinary.animation.AnimationInterfaceFactoryInterface')
BasicAnimationInterfaceFactoryInterface = java_lazy('org.allbinary.animation.BasicAnimationInterfaceFactoryInterface')
NullAnimationFactory = java_lazy('org.allbinary.animation.NullAnimationFactory')
ProceduralAnimationInterfaceFactoryInterface = java_lazy('org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface')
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
FeaturedAnimationInterfaceFactoryInterfaceFactory.__index = FeaturedAnimationInterfaceFactoryInterfaceFactory
FeaturedAnimationInterfaceFactoryInterfaceFactory.className = 'FeaturedAnimationInterfaceFactoryInterfaceFactory'
FeaturedAnimationInterfaceFactoryInterfaceFactory.javaClassName = 'org.allbinary.animation.FeaturedAnimationInterfaceFactoryInterfaceFactory'
setmetatable(FeaturedAnimationInterfaceFactoryInterfaceFactory, {__index: FeaturedResourceFactory})
FeaturedAnimationInterfaceFactoryInterfaceFactory._jinit = (self) ->
  java_super_init(FeaturedResourceFactory, self)
  return self
FeaturedAnimationInterfaceFactoryInterfaceFactory.new = (...) ->
  self = setmetatable({}, FeaturedAnimationInterfaceFactoryInterfaceFactory)
  FeaturedAnimationInterfaceFactoryInterfaceFactory._jinit(self, ...)
  return self
FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance = ->
  return FeaturedAnimationInterfaceFactoryInterfaceFactory.INSTANCE
FeaturedAnimationInterfaceFactoryInterfaceFactory.getRectangle = (resource) =>
  return self\getRectangleXY(resource, 0, 0)
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or type(java_a1) == 'string')
  java_overload(FeaturedAnimationInterfaceFactoryInterfaceFactory, 'getRectangle', 1, jm_fn_4)
FeaturedAnimationInterfaceFactoryInterfaceFactory.getRectangleXY = (resource, x, y) =>
  pointFactory = PointFactory.getInstance()
  list = self\getList()
  scale = require('allbinary_java').number_value(GameConfigurationCentral.getInstance().SCALE\getValue(), 'intValue')
  size = self\getList()\size()
  for index = 0, size - 1
    featureInterface = list.objectArray[index + 1]
    if featureInterface\isFeature()
      rectangle = featureInterface\getRectangle(resource)
      if not rawequal(rectangle, RectangleFactory.SINGLETON)
        return Rectangle.new(pointFactory\createXY(x, y), ((((rectangle\getWidth() * scale)) // (1 << (1)))), ((((rectangle\getHeight() * scale)) // (1 << (1)))))
  error(require('java.lang.Exception').new(tostring(StringMaker.new()\append('No rectangle available for current feature selection or Resource: ')\append(resource))), 0)
  return
do
  jm_fn_5 = (java_a1, java_a2, java_a3) ->
    return true and (java_a1 == nil or type(java_a1) == 'string') and type(java_a2) == 'number' and type(java_a3) == 'number'
  java_overload(FeaturedAnimationInterfaceFactoryInterfaceFactory, 'getRectangleXY', 3, jm_fn_5)
FeaturedAnimationInterfaceFactoryInterfaceFactory.getProcedural = (resource) =>
  return self\getBasicAnimationInterfaceFactoryInstance(resource)
do
  jm_fn_6 = (java_a1) ->
    return true and (java_a1 == nil or type(java_a1) == 'string')
  java_overload(FeaturedAnimationInterfaceFactoryInterfaceFactory, 'getProcedural', 1, jm_fn_6)
FeaturedAnimationInterfaceFactoryInterfaceFactory.get = (resource) =>
  return self\getBasicAnimationInterfaceFactoryInstance(resource)
do
  jm_fn_7 = (java_a1) ->
    return true and (java_a1 == nil or type(java_a1) == 'string')
  java_overload(FeaturedAnimationInterfaceFactoryInterfaceFactory, 'get', 1, jm_fn_7)
FeaturedAnimationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance = (resource) =>
  list = self\getList()
  resourceTypeAvailableList = BasicArrayListD.new()
  size = self\getList()\size()
  featureInterface = nil
  animationInterfaceFactoryInterface = nil
  for index = 0, size - 1
    featureInterface = list.objectArray[index + 1]
    if featureInterface\isFeature()
      resourceTypeAvailableList\add(featureInterface)
      animationInterfaceFactoryInterface = featureInterface\getBasicAnimationInterfaceFactoryInstance(resource)
      if not rawequal(animationInterfaceFactoryInterface, NullAnimationFactory.NULL_NOT_FOR_USE_ANIMATION_FACTORY)
        return animationInterfaceFactoryInterface
  if resourceTypeAvailableList\size() > 0
    NO_ANIMATION_AVAILABLE_FROM = 'No animation available from: '
    FOR_FACTORIES = ' factories: '
    FOR_RESOURCE = ' for Resource: '
    HAS_KEY = ' has: '
    RESOURCES_LABEL = ' resources '
    stringBuffer = StringMaker.new()
    stringBuffer\append(NO_ANIMATION_AVAILABLE_FROM)
    stringBuffer\appendint(resourceTypeAvailableList\size())
    stringBuffer\append(CommonSeps.getInstance().FORWARD_SLASH)
    stringBuffer\appendint(size)
    stringBuffer\append(FOR_FACTORIES)
    size2 = resourceTypeAvailableList\size()
    for index = 0, size2 - 1
      stringBuffer\append(tostring(resourceTypeAvailableList\get(index)))
      stringBuffer\append(CommonSeps.getInstance().COMMA_SEP)
    stringBuffer\append(FOR_RESOURCE)
    stringBuffer\append(resource)
    for index = 0, size - 1
      stringBuffer\append(CommonSeps.getInstance().NEW_LINE)
      featureInterface = list.objectArray[index + 1]
      if featureInterface\isFeature()
        stringBuffer\append(StringUtil.getInstance()\toString(featureInterface))
        stringBuffer\append(HAS_KEY)
        stringBuffer\appendint(featureInterface\getHashtable()\size())
        stringBuffer\append(RESOURCES_LABEL)
    error(require('java.lang.Exception').new(tostring(stringBuffer)), 0)
  else
    stringBuffer = StringMaker.new()
    for index = 0, size - 1
      featureInterface = list.objectArray[index + 1]
      stringBuffer\append(tostring(featureInterface))
      stringBuffer\append(CommonSeps.getInstance().SPACE)
    result = tostring(stringBuffer)
    stringBuffer\delete(0, stringBuffer\length())
    error(require('java.lang.Exception').new(tostring(stringBuffer\append('No feature resource type available for Resource: ')\append(resource)\append(' Resource Factories Available: ')\append(result))), 0)
  return
do
  jm_fn_8 = (java_a1) ->
    return true and (java_a1 == nil or type(java_a1) == 'string')
  java_overload(FeaturedAnimationInterfaceFactoryInterfaceFactory, 'getBasicAnimationInterfaceFactoryInstance', 1, jm_fn_8)
FeaturedAnimationInterfaceFactoryInterfaceFactory.INSTANCE = FeaturedAnimationInterfaceFactoryInterfaceFactory.new()
return FeaturedAnimationInterfaceFactoryInterfaceFactory

