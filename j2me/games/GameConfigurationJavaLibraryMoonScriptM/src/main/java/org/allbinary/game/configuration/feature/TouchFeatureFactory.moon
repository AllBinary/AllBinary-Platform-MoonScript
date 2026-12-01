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
TouchFeatureFactory = {}
package.loaded['org.allbinary.game.configuration.feature.TouchFeatureFactory'] = TouchFeatureFactory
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
TouchFeature = java_lazy('org.allbinary.game.configuration.feature.TouchFeature')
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
TouchFeatureFactory.__index = TouchFeatureFactory
TouchFeatureFactory.className = 'TouchFeatureFactory'
TouchFeatureFactory.javaClassName = 'org.allbinary.game.configuration.feature.TouchFeatureFactory'
TouchFeatureFactory._init_fields = =>
  self.TOUCH_ENABLED = TouchFeature.new('Touch Enabled')
  self.SHOW_SCREEN_BUTTONS = TouchFeature.new('Show')
  self.AUTO_HIDE_SHOW_SCREEN_BUTTONS = TouchFeature.new('Auto Hide (One Level)')
  self.HIDE_SCREEN_BUTTONS = TouchFeature.new('Hide')
  return
TouchFeatureFactory.getInstance = ->
  return TouchFeatureFactory.instance_f
TouchFeatureFactory._jinit = (self) ->
  TouchFeatureFactory._init_fields(self)
  return self
TouchFeatureFactory.new = (...) ->
  self = setmetatable({}, TouchFeatureFactory)
  TouchFeatureFactory._jinit(self, ...)
  return self
TouchFeatureFactory.instance_f = TouchFeatureFactory.new()
return TouchFeatureFactory

