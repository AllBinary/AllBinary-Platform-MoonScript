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
-- package org.allbinary.game.resource
FeatureResourceInitializationUtil = {}
package.loaded['org.allbinary.game.resource.FeatureResourceInitializationUtil'] = FeatureResourceInitializationUtil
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
FeaturedAnimationInterfaceFactoryInterfaceFactory = java_lazy('org.allbinary.animation.FeaturedAnimationInterfaceFactoryInterfaceFactory')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
FeaturedResourceFactory = java_lazy('org.allbinary.game.resource.FeaturedResourceFactory')
FeaturedResourceRelativeRelationshipFactory = java_lazy('org.allbinary.game.resource.FeaturedResourceRelativeRelationshipFactory')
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
FeatureResourceInitializationUtil.__index = FeatureResourceInitializationUtil
FeatureResourceInitializationUtil.className = 'FeatureResourceInitializationUtil'
FeatureResourceInitializationUtil.javaClassName = 'org.allbinary.game.resource.FeatureResourceInitializationUtil'
FeatureResourceInitializationUtil._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  return
FeatureResourceInitializationUtil._jinit = (self) ->
  FeatureResourceInitializationUtil._init_fields(self)
  return self
FeatureResourceInitializationUtil.new = ->
  return FeatureResourceInitializationUtil._jinit(setmetatable({}, FeatureResourceInitializationUtil))
FeatureResourceInitializationUtil.getInstance = ->
  return FeatureResourceInitializationUtil.instance_f
FeatureResourceInitializationUtil.init = (level) =>
  commonStrings = CommonStrings.getInstance()
  self.logUtil\putF(commonStrings.START, self, commonStrings.INIT)
  featuredResourceFactory = FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance()
  featuredResourceFactory\init(level)
  FeaturedResourceRelativeRelationshipFactory.getInstance()\init(level)
  return
FeatureResourceInitializationUtil.instance_f = FeatureResourceInitializationUtil.new()
return FeatureResourceInitializationUtil

