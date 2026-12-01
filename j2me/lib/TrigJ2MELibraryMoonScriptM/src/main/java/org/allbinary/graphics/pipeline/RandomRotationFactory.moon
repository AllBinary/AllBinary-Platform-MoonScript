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
-- package org.allbinary.graphics.pipeline
RandomRotationFactory = {}
package.loaded['org.allbinary.graphics.pipeline.RandomRotationFactory'] = RandomRotationFactory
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
MyRandomFactory = java_lazy('org.allbinary.game.rand.MyRandomFactory')
AngleFactory = java_lazy('org.allbinary.math.AngleFactory')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicGraphicsPipeline = java_lazy('org.allbinary.graphics.pipeline.BasicGraphicsPipeline')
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
RandomRotationFactory.__index = RandomRotationFactory
RandomRotationFactory.className = 'RandomRotationFactory'
RandomRotationFactory.javaClassName = 'org.allbinary.graphics.pipeline.RandomRotationFactory'
RandomRotationFactory._init_fields = =>
  self.myRandomFactory = MyRandomFactory.getInstance()
  self.angleFactory = AngleFactory.getInstance()
  return
RandomRotationFactory._jinit = (self) ->
  RandomRotationFactory._init_fields(self)
  return self
RandomRotationFactory.new = ->
  return RandomRotationFactory._jinit(setmetatable({}, RandomRotationFactory))
RandomRotationFactory.getInstance = ->
  return RandomRotationFactory.instance_f
RandomRotationFactory.getInstanceList = (vector, howMuch) =>
  graphicsPipe = BasicGraphicsPipeline.new(vector)
  graphicsPipe\createMatrix()
  graphicsPipe\rotateToAngle(self.angleFactory\getAt(self\getNextRandomAngle(howMuch)))
  return graphicsPipe\getMatrix()
RandomRotationFactory.getNextRandomAngle = (howMuch) =>
  return self.myRandomFactory\getNextInt(howMuch * 10)
RandomRotationFactory.instance_f = RandomRotationFactory.new()
return RandomRotationFactory

