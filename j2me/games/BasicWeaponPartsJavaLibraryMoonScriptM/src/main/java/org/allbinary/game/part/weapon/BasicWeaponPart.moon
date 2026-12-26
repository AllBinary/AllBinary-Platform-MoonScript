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
  local module
  jm_fn_1 = (_, key) ->
    module = module or require(name)
    return module[key]
  jm_fn_2 = (_, key, value) ->
    module = module or require(name)
    module[key] = value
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
java_fmod = math.fmod
local java_div_zero
java_div_zero = ->
  error(require('java.lang.ArithmeticException').new('/ by zero'), 0)
  return
local java_idiv
java_idiv = (a, b) ->
  if b == 0
    java_div_zero()
  q = a // b
  if q < 0 and q * b != a
    q = q + 1
  if q == 0x80000000
    return -0x80000000
  return q | 0
local java_ldiv
java_ldiv = (a, b) ->
  if b == 0
    java_div_zero()
  q = a // b
  if q < 0 and q * b != a
    q = q + 1
  return q | 0
local java_irem
java_irem = (a, b) ->
  if b == 0
    java_div_zero()
  return java_fmod(a, b)
local java_div
java_div = (a, b) ->
  if math.type(a) == 'integer' and math.type(b) == 'integer'
    if b == 0
      java_div_zero()
    q = a // b
    if q < 0 and q * b != a
      q = q + 1
    return q
  return a / b
local java_rem
java_rem = (a, b) ->
  if b == 0 and math.type(a) == 'integer' and math.type(b) == 'integer'
    java_div_zero()
  return java_fmod(a, b)
local java_lsar
java_lsar = (a, n) ->
  n = n & 63
  if n == 63
    if a < 0
      return -1
    return 0
  return a // (1 << n)
local java_int
java_int = (value) ->
  if math.type(value) == 'integer'
    return (value + 0x80000000 & 0xFFFFFFFF) - 0x80000000
  if type(value) == 'string'
    ok, code = pcall(utf8.codepoint, value)
    if ok and code != nil
      return code
    return string.byte(value) or 0
  if value != value
    return 0
  if value >= 2147483647
    return 2147483647
  if value <= (-2147483648)
    return -2147483648
  if value < 0
    return (-((-value) // 1)) | 0
  return (value // 1) | 0
local java_long
java_long = (value) ->
  if math.type(value) == 'integer'
    return value
  if type(value) == 'string'
    return java_int(value)
  if value != value
    return 0
  if value >= 9.2233720368547758e18
    return math.maxinteger
  if value <= (-9.2233720368547758e18)
    return math.mininteger
  if value < 0
    return (-((-value) // 1)) | 0
  return (value // 1) | 0
BasicWeaponPart.__index = BasicWeaponPart
BasicWeaponPart.className = 'BasicWeaponPart'
BasicWeaponPart.javaClassName = 'org.allbinary.game.part.weapon.BasicWeaponPart'
BasicWeaponPart.java_implements = ' PartInterface SalvoInterface '
BasicWeaponPart.java_interfaces = ->
  return {PartInterface, SalvoInterface}
BasicWeaponPart._init_fields = =>
  self.animationInterface_pBasicWeaponPart = NullAnimationFactory.getFactoryInstance()\getInstance(0)
  self.ownerLayerInterface_pBasicWeaponPart = AllBinaryLayer.NULL_ALLBINARY_LAYER
  self.weaponProperties_pBasicWeaponPart = WeaponProperties.NULL_WEAPON_PROPERTIES
  self.scoreableInterface_pBasicWeaponPart = NoScoreable.getInstance()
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
  self.scoreableInterface_pBasicWeaponPart = scoreableInterface
  self.relativeRelationship = relativeRelationship
  return
BasicWeaponPart.process = (allbinaryLayerManager, angle, otherAngle) =>
  self\processScore(allbinaryLayerManager, angle, otherAngle, self\getWeaponProperties(), self.scoreableInterface_pBasicWeaponPart)
  return
BasicWeaponPart.processScore = (allbinaryLayerManager, angle, otherAngle, weaponProperties, scoreableInterface) =>
  error(require('java.lang.Exception').new(CommonStrings.getInstance().NOT_IMPLEMENTED), 0)
  return
BasicWeaponPart.getOwnerLayerInterface = =>
  return self.ownerLayerInterface_pBasicWeaponPart
BasicWeaponPart.setOwnerLayerInterface = (ownerLayerInterface) =>
  self.ownerLayerInterface_pBasicWeaponPart = ownerLayerInterface
  return
BasicWeaponPart.getAnimationInterface = =>
  return self.animationInterface_pBasicWeaponPart
BasicWeaponPart.setAnimationInterface = (animationInterface) =>
  self.animationInterface_pBasicWeaponPart = animationInterface
  return
BasicWeaponPart.paint = (graphics) =>
  viewPosition = self\getOwnerLayerInterface()\getViewPosition()
  viewX = viewPosition\getX()
  viewY = viewPosition\getY()
  self.animationInterface_pBasicWeaponPart\paintXY(graphics, viewX, viewY)
  return
BasicWeaponPart.paintThreed = (graphics) =>
  return
BasicWeaponPart.getWeaponProperties = =>
  return self.weaponProperties_pBasicWeaponPart
BasicWeaponPart.setWeaponProperties = (weaponProperties) =>
  self.weaponProperties_pBasicWeaponPart = weaponProperties
  return
BasicWeaponPart.NULL_BASIC_WEAPON_PART = BasicWeaponPart.createBasicWeaponPart(NullAnimationFactory.getFactoryInstance()\getInstance(0))
return BasicWeaponPart

