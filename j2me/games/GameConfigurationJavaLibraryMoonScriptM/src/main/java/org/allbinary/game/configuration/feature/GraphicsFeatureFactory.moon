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
GraphicsFeatureFactory = {}
package.loaded['org.allbinary.game.configuration.feature.GraphicsFeatureFactory'] = GraphicsFeatureFactory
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
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
GraphicsFeature = java_lazy('org.allbinary.game.configuration.feature.GraphicsFeature')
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
GraphicsFeatureFactory.__index = GraphicsFeatureFactory
GraphicsFeatureFactory.className = 'GraphicsFeatureFactory'
GraphicsFeatureFactory.javaClassName = 'org.allbinary.game.configuration.feature.GraphicsFeatureFactory'
GraphicsFeatureFactory._init_fields = =>
  self.NONE = GraphicsFeature.new(StringUtil.getInstance().NULL_STRING)
  self.TRANSPARENT_IMAGE_CREATION = GraphicsFeature.new('Transparent Image Creation')
  self.IMAGE_GRAPHICS = GraphicsFeature.new('Image Graphics')
  self.IMAGE_ROTATION_ON_THE_FLY = GraphicsFeature.new('Image Rotated On The Fly')
  self.IMAGE_TO_ARRAY_GRAPHICS = GraphicsFeature.new('Image To Array Graphics')
  self.SPRITE_QUARTER_ROTATION_GRAPHICS = GraphicsFeature.new('Sprite Quarter Rotation Graphics')
  self.SPRITE_FULL_GRAPHICS = GraphicsFeature.new('Sprite Full Rotation Graphics')
  self.VECTOR_GRAPHICS = GraphicsFeature.new('BasicArrayList Graphics')
  self.VECTOR_TO_IMAGE_GRAPHICS = GraphicsFeature.new('BasicArrayList To Image Graphics')
  return
GraphicsFeatureFactory.getInstance = ->
  return GraphicsFeatureFactory.instance_f
GraphicsFeatureFactory._jinit = (self) ->
  GraphicsFeatureFactory._init_fields(self)
  return self
GraphicsFeatureFactory.new = (...) ->
  self = setmetatable({}, GraphicsFeatureFactory)
  GraphicsFeatureFactory._jinit(self, ...)
  return self
GraphicsFeatureFactory.instance_f = GraphicsFeatureFactory.new()
return GraphicsFeatureFactory

