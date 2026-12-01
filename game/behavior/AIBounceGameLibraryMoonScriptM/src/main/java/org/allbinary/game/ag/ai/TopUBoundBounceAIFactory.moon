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
TopUBoundBounceAIFactory = {}
package.loaded['org.allbinary.game.ag.ai.TopUBoundBounceAIFactory'] = TopUBoundBounceAIFactory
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
ArtificialIntelligenceInterface = java_lazy('org.allbinary.ai.ArtificialIntelligenceInterface')
TopULayerBounds = java_lazy('org.allbinary.bounds.TopULayerBounds')
ArtificialIntelligenceInterfaceFactoryInterface = java_lazy('org.allbinary.game.ai.ArtificialIntelligenceInterfaceFactoryInterface')
GameInput = java_lazy('org.allbinary.game.input.GameInput')
VelocityInterface = java_lazy('org.allbinary.game.physics.velocity.VelocityInterface')
VelocityInterfaceCompositeInterface = java_lazy('org.allbinary.game.physics.velocity.VelocityInterfaceCompositeInterface')
GPoint = java_lazy('org.allbinary.graphics.GPoint')
PointFactory = java_lazy('org.allbinary.graphics.PointFactory')
Rectangle = java_lazy('org.allbinary.graphics.Rectangle')
DisplayInfoSingleton = java_lazy('org.allbinary.graphics.displayable.DisplayInfoSingleton')
AllBinaryLayer = java_lazy('org.allbinary.layer.AllBinaryLayer')
ABHashtable = java_lazy('org.allbinary.util.ABHashtable')
BoundBounceAI = java_lazy('org.allbinary.game.ag.ai.BoundBounceAI')
ReverseVelocityBoundsVisitor = java_lazy('org.allbinary.game.ag.ai.ReverseVelocityBoundsVisitor')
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
TopUBoundBounceAIFactory.__index = TopUBoundBounceAIFactory
TopUBoundBounceAIFactory.className = 'TopUBoundBounceAIFactory'
TopUBoundBounceAIFactory.javaClassName = 'org.allbinary.game.ag.ai.TopUBoundBounceAIFactory'
TopUBoundBounceAIFactory.java_implements = ' ArtificialIntelligenceInterfaceFactoryInterface '
TopUBoundBounceAIFactory.java_interfaces = ->
  return {ArtificialIntelligenceInterfaceFactoryInterface}
TopUBoundBounceAIFactory._jinit = (self) ->
  return self
TopUBoundBounceAIFactory.new = ->
  return TopUBoundBounceAIFactory._jinit(setmetatable({}, TopUBoundBounceAIFactory))
TopUBoundBounceAIFactory.getInstance = (hashtable, ownerLayerInterface, gameInput) =>
  velocityInterfaceCompositeInterface = ownerLayerInterface
  velocityInterface = velocityInterfaceCompositeInterface\getVelocityProperties()
  maxDistancePerTick = (((velocityInterface\getMaxForwardVelocity()) // (1 << (velocityInterface\getVelocityXBasicDecimalP()\getScaledFactor()))))
  halfWidth = ownerLayerInterface\getWidth() * 2 + maxDistancePerTick + 1
  halfHeight = ownerLayerInterface\getHeight() * 2 + maxDistancePerTick + 1
  point = PointFactory.getInstance()\createXY(halfWidth, halfHeight + 60)
  displayInfo = DisplayInfoSingleton.getInstance()
  rectangle = Rectangle.new(point, (displayInfo\getLastWidth() - halfWidth - point\getX()), (displayInfo\getLastHeight() - halfHeight - point\getY()))
  return BoundBounceAI.new(ownerLayerInterface, gameInput, TopULayerBounds.new(rectangle), ReverseVelocityBoundsVisitor.new(ownerLayerInterface))
return TopUBoundBounceAIFactory

