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
-- package org.allbinary.game.configuration.feature
InputFeatureFactory = {}
package.loaded['org.allbinary.game.configuration.feature.InputFeatureFactory'] = InputFeatureFactory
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
Features = java_lazy('org.allbinary.game.configuration.feature.Features')
InputFeature = java_lazy('org.allbinary.game.configuration.feature.InputFeature')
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
InputFeatureFactory.__index = InputFeatureFactory
InputFeatureFactory.className = 'InputFeatureFactory'
InputFeatureFactory.javaClassName = 'org.allbinary.game.configuration.feature.InputFeatureFactory'
InputFeatureFactory._init_fields = =>
  self.REMOVE_DUPLICATE_KEY_PRESSES = InputFeature.new('Remove Duplicate Key Presses')
  self.INPUT_MAPPING = InputFeature.new('Input Mapping')
  self.MULTI_KEY_PRESS = InputFeature.new('Multi Key Press')
  self.SINGLE_KEY_REPEAT_PRESS = InputFeature.new('Single Key Repeat Press')
  self.SINGLE_KEY_PRESS = InputFeature.new('Single Key Press')
  return
InputFeatureFactory.getInstance = ->
  return InputFeatureFactory.instance_f
InputFeatureFactory._jinit = (self) ->
  InputFeatureFactory._init_fields(self)
  return self
InputFeatureFactory.new = (...) ->
  self = setmetatable({}, InputFeatureFactory)
  InputFeatureFactory._jinit(self, ...)
  return self
InputFeatureFactory.isSingleKeyProcessing = =>
  features = Features.getInstance()
  if features\isFeature(self.SINGLE_KEY_REPEAT_PRESS) or features\isFeature(self.SINGLE_KEY_PRESS)
    return true
  else
    return false
  return
InputFeatureFactory.instance_f = InputFeatureFactory.new()
return InputFeatureFactory

