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
-- package org.allbinary.game.ag.ai
InputProbability = {}
package.loaded['org.allbinary.game.ag.ai.InputProbability'] = InputProbability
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
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
SmallIntegerSingletonFactory = java_lazy('org.allbinary.logic.math.SmallIntegerSingletonFactory')
TimeDelayHelper = java_lazy('org.allbinary.time.TimeDelayHelper')
ABHashtable = java_lazy('org.allbinary.util.ABHashtable')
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
InputProbability.__index = InputProbability
InputProbability.className = 'InputProbability'
InputProbability.javaClassName = 'org.allbinary.game.ag.ai.InputProbability'
InputProbability._init_fields = =>
  if self.likelyhoodIntegerArray == nil
    self.likelyhoodIntegerArray = nil
  if self.repeatLikelyhoodIntegerArray == nil
    self.repeatLikelyhoodIntegerArray = nil
  if self.max == nil
    self.max = 0
  if self.timeDelayHelper == nil
    self.timeDelayHelper = nil
  return
InputProbability._jinit = (self, likelyhoodIntegerArray, repeatLikelyhoodIntegerArray, max, timeDelayHelper) ->
  InputProbability._init_fields(self)
  self.likelyhoodIntegerArray = likelyhoodIntegerArray
  self.repeatLikelyhoodIntegerArray = repeatLikelyhoodIntegerArray
  self.max = max
  self.timeDelayHelper = timeDelayHelper
  return self
InputProbability.new = (...) ->
  self = setmetatable({}, InputProbability)
  InputProbability._jinit(self, ...)
  return self
InputProbability.getLikelyhoodIntegerArray = =>
  return self.likelyhoodIntegerArray
InputProbability.getRepeatLikelyhoodIntegerArray = =>
  return self.repeatLikelyhoodIntegerArray
InputProbability.getMax = =>
  return self.max
InputProbability.getTimeDelayHelper = =>
  return self.timeDelayHelper
InputProbability.toHashtable = =>
  hashtable = StdUtil.getInstance()\createHashtable()
  hashtable\put(InputProbability.INPUT_PROBABILITY, self)
  return hashtable
InputProbability.INPUT_PROBABILITY = SmallIntegerSingletonFactory.getInstance()\getAt(0)
return InputProbability

