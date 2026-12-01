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
Animation = {}
package.loaded['org.allbinary.animation.Animation'] = Animation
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
GL = java_lazy('javax.microedition.khronos.opengles.GL')
Graphics = java_lazy('javax.microedition.lcdui.Graphics')
BasicColor = java_lazy('org.allbinary.graphics.color.BasicColor')
BasicColorFactory = java_lazy('org.allbinary.graphics.color.BasicColorFactory')
BasicColorSetUtil = java_lazy('org.allbinary.graphics.color.BasicColorSetUtil')
OpenGLSurfaceChangedInterface = java_lazy('org.allbinary.image.opengles.OpenGLSurfaceChangedInterface')
AnimationInterface = require('org.allbinary.animation.AnimationInterface')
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
Animation.__index = Animation
Animation.className = 'Animation'
Animation.javaClassName = 'org.allbinary.animation.Animation'
Animation.java_implements = ' AnimationInterface OpenGLSurfaceChangedInterface '
Animation.java_interfaces = ->
  return {AnimationInterface, OpenGLSurfaceChangedInterface}
Animation._init_fields = =>
  self.basicSetColorUtil = BasicColorSetUtil.getInstance()
  self.basicColor = BasicColorFactory.getInstance().WHITE
  if self.colorP == nil
    self.colorP = 0
  self.changeBasicColorP = BasicColorFactory.getInstance().NULL_COLOR
  if self.changeColorP == nil
    self.changeColorP = 0
  if self.alphaP == nil
    self.alphaP = 0
  return
Animation._jinit = (self) ->
  Animation._init_fields(self)
  return self
Animation.new = (...) ->
  self = setmetatable({}, Animation)
  Animation._jinit(self, ...)
  return self
Animation.setAlpha = (alpha) =>
  self.alphaP = alpha
  return
Animation.nextFrame = =>
  return
Animation.paintXY = (graphics, x, y) =>
  self.basicSetColorUtil\setBasicColorP3(graphics, self\getBasicColorP(), self\getColor())
  return
Animation.paintThreedXYZ = (graphics, x, y, z) =>
  return
Animation.isThreed = =>
  return false
Animation.getBasicColorP = =>
  return self.basicColor
Animation.setBasicColorP = (basicColor) =>
  self.basicColor = basicColor
  self.colorP = require('allbinary_java').number_value(self.basicColor, 'intValue')
  return
Animation.setBackgroundBasicColorP = (basicColor) =>
  return
Animation.getChangeBasicColor = =>
  return self.changeBasicColorP
Animation.changeBasicColor = (basicColor) =>
  self.changeBasicColorP = basicColor
  self.changeColorP = require('allbinary_java').number_value(self.changeBasicColorP, 'intValue')
  return
Animation.getChangeColor = =>
  return self.changeColorP
Animation.getColor = =>
  return self.colorP
Animation.setScale = (scaleX, scaleY) =>
  return
Animation.setMaxScale = (maxScaleX, maxScaleY) =>
  return
Animation.set = (gl) =>
  return
Animation.setDx = (dx) =>
  return
Animation.getDx = =>
  return 0
Animation.setDy = (dy) =>
  return
Animation.getDy = =>
  return 0
return Animation

