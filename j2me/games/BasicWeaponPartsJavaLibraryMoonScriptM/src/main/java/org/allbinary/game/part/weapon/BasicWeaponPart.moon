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
-- package org.allbinary.game.part.weapon
BasicWeaponPart = {}
package.loaded['org.allbinary.game.part.weapon.BasicWeaponPart'] = BasicWeaponPart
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
Graphics = java_lazy('javax.microedition.lcdui.Graphics')
Animation = java_lazy('org.allbinary.animation.Animation')
NullAnimationFactory = java_lazy('org.allbinary.animation.NullAnimationFactory')
WeaponProperties = java_lazy('org.allbinary.game.combat.weapon.WeaponProperties')
PartInterface = java_lazy('org.allbinary.game.part.PartInterface')
NoScoreable = java_lazy('org.allbinary.game.score.NoScoreable')
ScoreableInterface = java_lazy('org.allbinary.game.score.ScoreableInterface')
RelativeRelationship = java_lazy('org.allbinary.graphics.RelativeRelationship')
AllBinaryLayer = java_lazy('org.allbinary.layer.AllBinaryLayer')
AllBinaryLayerManager = java_lazy('org.allbinary.layer.AllBinaryLayerManager')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
ViewPositionBase = java_lazy('org.allbinary.view.ViewPositionBase')
SalvoInterface = require('org.allbinary.game.part.weapon.SalvoInterface')
local java_exception
java_exception = (className, message, cause) ->
  if cause == nil and type(message) == 'table'
    cause = message
    message = tostring(message)
  exception = {className: className, message: message, cause: cause}
  exception.getMessage = =>
    return self.message
  exception.getCause = =>
    return self.cause
  exception.printStackTrace = =>
    print(debug.traceback(tostring(self)))
    return
  jm_fn_3 = (self) ->
    if self.message != nil
      return tostring(self.message)
    return self.className
  return setmetatable(exception, {__tostring: jm_fn_3})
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
BasicWeaponPart.__index = BasicWeaponPart
BasicWeaponPart.className = 'BasicWeaponPart'
BasicWeaponPart.javaClassName = 'org.allbinary.game.part.weapon.BasicWeaponPart'
BasicWeaponPart.java_implements = ' PartInterface SalvoInterface '
BasicWeaponPart.java_interfaces = ->
  return {PartInterface, SalvoInterface}
BasicWeaponPart._init_fields = =>
  self.animationInterface = NullAnimationFactory.getFactoryInstance()\getInstance(0)
  self.ownerLayerInterface = AllBinaryLayer.NULL_ALLBINARY_LAYER
  self.weaponProperties = WeaponProperties.NULL_WEAPON_PROPERTIES
  self.scoreableInterface = NoScoreable.getInstance()
  self.relativeRelationship = RelativeRelationship.NULL_RELATIVE_RELATIONSHIP
  return
BasicWeaponPart.createBasicWeaponPart = (animationInterface) ->
  return BasicWeaponPart.new(animationInterface, AllBinaryLayer.NULL_ALLBINARY_LAYER, WeaponProperties.NULL_WEAPON_PROPERTIES, NoScoreable.getInstance(), RelativeRelationship.NULL_RELATIVE_RELATIONSHIP)
BasicWeaponPart._jinit = (self, animationInterface, sourceLayerInterface, weaponProperties, scoreableInterface, relativeRelationship) ->
  BasicWeaponPart._init_fields(self)
  self\init(sourceLayerInterface, weaponProperties, scoreableInterface, relativeRelationship)
  self\setAnimationInterface(animationInterface)
  return self
BasicWeaponPart.new = (...) ->
  self = setmetatable({}, BasicWeaponPart)
  BasicWeaponPart._jinit(self, ...)
  return self
BasicWeaponPart.init = (sourceLayerInterface, weaponProperties, scoreableInterface, relativeRelationship) =>
  self\setOwnerLayerInterface(sourceLayerInterface)
  self\setWeaponProperties(weaponProperties)
  self.scoreableInterface = scoreableInterface
  self.relativeRelationship = relativeRelationship
  return
BasicWeaponPart.process = (allbinaryLayerManager, angle, otherAngle) =>
  self\processScore(allbinaryLayerManager, angle, otherAngle, self\getWeaponProperties(), self.scoreableInterface)
  return
BasicWeaponPart.processScore = (allbinaryLayerManager, angle, otherAngle, weaponProperties, scoreableInterface) =>
  error(require('java.lang.Exception').new(CommonStrings.getInstance().NOT_IMPLEMENTED), 0)
  return
BasicWeaponPart.getOwnerLayerInterface = =>
  return self.ownerLayerInterface
BasicWeaponPart.setOwnerLayerInterface = (ownerLayerInterface) =>
  self.ownerLayerInterface = ownerLayerInterface
  return
BasicWeaponPart.getAnimationInterface = =>
  return self.animationInterface
BasicWeaponPart.setAnimationInterface = (animationInterface) =>
  self.animationInterface = animationInterface
  return
BasicWeaponPart.paint = (graphics) =>
  viewPosition = self\getOwnerLayerInterface()\getViewPosition()
  viewX = viewPosition\getX()
  viewY = viewPosition\getY()
  self.animationInterface\paintXY(graphics, viewX, viewY)
  return
BasicWeaponPart.paintThreed = (graphics) =>
  return
BasicWeaponPart.getWeaponProperties = =>
  return self.weaponProperties
BasicWeaponPart.setWeaponProperties = (weaponProperties) =>
  self.weaponProperties = weaponProperties
  return
BasicWeaponPart.NULL_BASIC_WEAPON_PART = BasicWeaponPart.createBasicWeaponPart(NullAnimationFactory.getFactoryInstance()\getInstance(0))
return BasicWeaponPart

