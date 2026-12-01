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
ReverseVelocityBoundsVisitor = {}
package.loaded['org.allbinary.game.ag.ai.ReverseVelocityBoundsVisitor'] = ReverseVelocityBoundsVisitor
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
BoundsVisitorInterface = java_lazy('org.allbinary.bounds.BoundsVisitorInterface')
VelocityInterface = java_lazy('org.allbinary.game.physics.velocity.VelocityInterface')
VelocityInterfaceCompositeInterface = java_lazy('org.allbinary.game.physics.velocity.VelocityInterfaceCompositeInterface')
LayerInterface = java_lazy('org.allbinary.layer.LayerInterface')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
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
ReverseVelocityBoundsVisitor.__index = ReverseVelocityBoundsVisitor
ReverseVelocityBoundsVisitor.className = 'ReverseVelocityBoundsVisitor'
ReverseVelocityBoundsVisitor.javaClassName = 'org.allbinary.game.ag.ai.ReverseVelocityBoundsVisitor'
ReverseVelocityBoundsVisitor.java_implements = ' BoundsVisitorInterface '
ReverseVelocityBoundsVisitor.java_interfaces = ->
  return {BoundsVisitorInterface}
ReverseVelocityBoundsVisitor._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  if self.velocityInterface == nil
    self.velocityInterface = nil
  if self.layerInterface == nil
    self.layerInterface = nil
  return
ReverseVelocityBoundsVisitor._jinit = (self, layerInterface) ->
  ReverseVelocityBoundsVisitor._init_fields(self)
  self.layerInterface = layerInterface
  velocityInterfaceCompositeInterface = layerInterface
  self.velocityInterface = velocityInterfaceCompositeInterface\getVelocityProperties()
  return self
ReverseVelocityBoundsVisitor.new = (...) ->
  self = setmetatable({}, ReverseVelocityBoundsVisitor)
  ReverseVelocityBoundsVisitor._jinit(self, ...)
  return self
ReverseVelocityBoundsVisitor.getX = =>
  return self.layerInterface\getXP()
ReverseVelocityBoundsVisitor.getY = =>
  return self.layerInterface\getYP()
ReverseVelocityBoundsVisitor.minX = =>
  if self.velocityInterface\getVelocityXBasicDecimalP()\getUnscaled() < 0
    self.velocityInterface\getVelocityXBasicDecimalP()\multiplyint(-1)
  return
ReverseVelocityBoundsVisitor.maxX = =>
  if self.velocityInterface\getVelocityXBasicDecimalP()\getUnscaled() > 0
    self.velocityInterface\getVelocityXBasicDecimalP()\multiplyint(-1)
  return
ReverseVelocityBoundsVisitor.minY = =>
  if self.velocityInterface\getVelocityYBasicDecimalP()\getUnscaled() < 0
    self.velocityInterface\getVelocityYBasicDecimalP()\multiplyint(-1)
  return
ReverseVelocityBoundsVisitor.maxY = =>
  if self.velocityInterface\getVelocityYBasicDecimalP()\getUnscaled() > 0
    self.velocityInterface\getVelocityYBasicDecimalP()\multiplyint(-1)
  return
return ReverseVelocityBoundsVisitor

