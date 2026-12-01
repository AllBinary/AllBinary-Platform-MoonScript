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
-- package org.allbinary.android.input.motion
AnalogControllerHelper = {}
package.loaded['org.allbinary.android.input.motion.AnalogControllerHelper'] = AnalogControllerHelper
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
CollidableDestroyableDamageableLayer = java_lazy('org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer')
TimeDelayHelper = java_lazy('org.allbinary.time.TimeDelayHelper')
AnalogControllerConfigurationFactory = java_lazy('org.allbinary.android.input.motion.AnalogControllerConfigurationFactory')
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
AnalogControllerHelper.__index = AnalogControllerHelper
AnalogControllerHelper.className = 'AnalogControllerHelper'
AnalogControllerHelper.javaClassName = 'org.allbinary.android.input.motion.AnalogControllerHelper'
AnalogControllerHelper._init_fields = =>
  if self.reduceTimeFactor == nil
    self.reduceTimeFactor = 0
  self.SCALE_VALUE = AnalogControllerConfigurationFactory.getInstance().SCALE_VALUE
  self.rightTimeElapsedHelper = TimeDelayHelper.new(0)
  self.leftTimeElapsedHelper = TimeDelayHelper.new(0)
  self.downTimeElapsedHelper = TimeDelayHelper.new(0)
  self.upTimeElapsedHelper = TimeDelayHelper.new(0)
  return
AnalogControllerHelper._jinit = (self, reduceTimeFactor) ->
  AnalogControllerHelper._init_fields(self)
  self.reduceTimeFactor = reduceTimeFactor
  return self
AnalogControllerHelper.new = (...) ->
  self = setmetatable({}, AnalogControllerHelper)
  AnalogControllerHelper._jinit(self, ...)
  return self
AnalogControllerHelper.right = (collidableDestroyableDamageableLayer, xAnalogValue) =>
  self.rightTimeElapsedHelper.delay = ((((self.SCALE_VALUE - xAnalogValue)) // (1 << (self.reduceTimeFactor))))
  if self.rightTimeElapsedHelper\isTimeTNT()
    collidableDestroyableDamageableLayer\right()
  return
AnalogControllerHelper.left = (collidableDestroyableDamageableLayer, xAnalogValue) =>
  self.leftTimeElapsedHelper.delay = ((((self.SCALE_VALUE + xAnalogValue)) // (1 << (self.reduceTimeFactor))))
  if self.leftTimeElapsedHelper\isTimeTNT()
    collidableDestroyableDamageableLayer\left()
  return
AnalogControllerHelper.up = (collidableDestroyableDamageableLayer, xAnalogValue) =>
  self.upTimeElapsedHelper.delay = ((((self.SCALE_VALUE - xAnalogValue)) // (1 << (self.reduceTimeFactor))))
  if self.upTimeElapsedHelper\isTimeTNT()
    collidableDestroyableDamageableLayer\up()
  return
AnalogControllerHelper.down = (collidableDestroyableDamageableLayer, xAnalogValue) =>
  self.downTimeElapsedHelper.delay = ((((self.SCALE_VALUE + xAnalogValue)) // (1 << (self.reduceTimeFactor))))
  if self.downTimeElapsedHelper\isTimeTNT()
    collidableDestroyableDamageableLayer\down()
  return
return AnalogControllerHelper

