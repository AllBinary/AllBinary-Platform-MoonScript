-- 
-- AllBinary Open License Version 1
-- Copyright (c) 2022 AllBinary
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
-- package org.allbinary.animation.image
AnimationFactoryInitializationVisitor = {}
package.loaded['org.allbinary.animation.image.AnimationFactoryInitializationVisitor'] = AnimationFactoryInitializationVisitor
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
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
PositionStrings = java_lazy('org.allbinary.math.PositionStrings')
CommonLabels = java_lazy('org.allbinary.string.CommonLabels')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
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
AnimationFactoryInitializationVisitor.__index = AnimationFactoryInitializationVisitor
AnimationFactoryInitializationVisitor.className = 'AnimationFactoryInitializationVisitor'
AnimationFactoryInitializationVisitor.javaClassName = 'org.allbinary.animation.image.AnimationFactoryInitializationVisitor'
AnimationFactoryInitializationVisitor._init_fields = =>
  if self.width == nil
    self.width = 0
  if self.height == nil
    self.height = 0
  if self.dx == nil
    self.dx = 0
  if self.dy == nil
    self.dy = 0
  if self.originalDx == nil
    self.originalDx = 0
  if self.originalDy == nil
    self.originalDy = 0
  return
AnimationFactoryInitializationVisitor._jinit = (self) ->
  AnimationFactoryInitializationVisitor._init_fields(self)
  return self
AnimationFactoryInitializationVisitor.new = ->
  return AnimationFactoryInitializationVisitor._jinit(setmetatable({}, AnimationFactoryInitializationVisitor))
AnimationFactoryInitializationVisitor.visit = =>
  return
AnimationFactoryInitializationVisitor.toString = =>
  commonSeps = CommonSeps.getInstance()
  commonLabels = CommonLabels.getInstance()
  stringBuffer = StringMaker.new()
  stringBuffer\append(PositionStrings.getInstance().DX_LABEL)\appendfloat((self.dx + 0.0))
  stringBuffer\append(PositionStrings.getInstance().DY_LABEL)\appendfloat((self.dy + 0.0))
  stringBuffer\append(commonLabels.WIDTH_LABEL)
  stringBuffer\appendint(self.width)
  stringBuffer\append(commonSeps.SPACE)
  stringBuffer\append(commonLabels.HEIGHT_LABEL)
  stringBuffer\appendint(self.height)
  return tostring(stringBuffer)
AnimationFactoryInitializationVisitor.__tostring = (self) ->
  return self\toString()
return AnimationFactoryInitializationVisitor

