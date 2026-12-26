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
-- package org.allbinary.game.layer.pickup
PickupBehavior = {}
package.loaded['org.allbinary.game.layer.pickup.PickupBehavior'] = PickupBehavior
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
HealthInterfaceCompositeInterface = java_lazy('org.allbinary.game.health.HealthInterfaceCompositeInterface')
CollidableCompositeLayer = java_lazy('org.allbinary.game.layer.CollidableCompositeLayer')
CollidableDestroyableDamageableLayer = java_lazy('org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer')
CountedLayerInterfaceFactoryPart = java_lazy('org.allbinary.game.part.CountedLayerInterfaceFactoryPart')
PartInterface = java_lazy('org.allbinary.game.part.PartInterface')
NullUtil = java_lazy('org.allbinary.logic.NullUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
PreLogUtil = java_lazy('org.allbinary.logic.communication.log.PreLogUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
PickupBehaviorInterface = require('org.allbinary.game.layer.pickup.PickupBehaviorInterface')
CountedPickedUpLayerInterfaceFactory = java_lazy('org.allbinary.game.layer.pickup.CountedPickedUpLayerInterfaceFactory')
CountedPickedUpLayerInterfaceFactoryInterface = java_lazy('org.allbinary.game.layer.pickup.CountedPickedUpLayerInterfaceFactoryInterface')
PickedUpLayerInterface = java_lazy('org.allbinary.game.layer.pickup.PickedUpLayerInterface')
PickedUpLayerInterfaceFactoryInterface = java_lazy('org.allbinary.game.layer.pickup.PickedUpLayerInterfaceFactoryInterface')
PickedUpLayerType = java_lazy('org.allbinary.game.layer.pickup.PickedUpLayerType')
PickedUpLayerTypeFactory = java_lazy('org.allbinary.game.layer.pickup.PickedUpLayerTypeFactory')
PickupProcessorInterface = java_lazy('org.allbinary.game.layer.pickup.PickupProcessorInterface')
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
PickupBehavior.__index = PickupBehavior
PickupBehavior.className = 'PickupBehavior'
PickupBehavior.javaClassName = 'org.allbinary.game.layer.pickup.PickupBehavior'
PickupBehavior.java_implements = ' PickupBehaviorInterface '
PickupBehavior.java_interfaces = ->
  return {PickupBehaviorInterface}
PickupBehavior._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  if self.countedIndex_pPickupBehavior == nil
    self.countedIndex_pPickupBehavior = 0
  if self.ownerLayerInterface_pPickupBehavior == nil
    self.ownerLayerInterface_pPickupBehavior = nil
  return
PickupBehavior.getNullInstance = ->
  if rawequal(PickupBehavior.NULL_PICKUP_BEHAVIOR, NullUtil.getInstance().NULL_OBJECT)
    PickupBehavior.NULL_PICKUP_BEHAVIOR = PickupBehavior.new(CollidableCompositeLayer.getNullInstance(), 0)
  return PickupBehavior.NULL_PICKUP_BEHAVIOR
PickupBehavior._jinit = (self, ownerLayerInterface, countedIndex) ->
  PickupBehavior._init_fields(self)
  self.ownerLayerInterface_pPickupBehavior = ownerLayerInterface
  self.countedIndex_pPickupBehavior = countedIndex
  return self
PickupBehavior.new = (...) ->
  self = setmetatable({}, PickupBehavior)
  PickupBehavior._jinit(self, ...)
  return self
PickupBehavior.doPickup = (pickupProcessorInterface) =>
  jm_fn_3 = ->
    healthInterfaceCompositeInterface = self.ownerLayerInterface_pPickupBehavior
    if healthInterfaceCompositeInterface\getHealthInterface()\isAlive()
      pickupProcessorInterface\process(self.ownerLayerInterface_pPickupBehavior)
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      commonStrings = CommonStrings.getInstance()
      self.logUtil\put(commonStrings.EXCEPTION, self, 'doPickup', e)
  if not try_ok
    error(try_error, 0)
  return
PickupBehavior.doPickupLayer = (pickupLayerInterface) =>
  jm_fn_4 = ->
    pickedUpLayerInterfaceFactoryInterface = pickupLayerInterface\getPickedUpLayerInterfaceFactoryInterface()
    pickedUpLayerType = pickedUpLayerInterfaceFactoryInterface\getPickedUpLayerType()
    pickedUpLayerTypeFactory = PickedUpLayerTypeFactory.getInstance()
    if rawequal(pickedUpLayerType, pickedUpLayerTypeFactory.BEAM) or rawequal(pickedUpLayerType, pickedUpLayerTypeFactory.MINE) or rawequal(pickedUpLayerType, pickedUpLayerTypeFactory.PROJECTILE) or rawequal(pickedUpLayerType, pickedUpLayerTypeFactory.ENHANCEMENT)
      self\add(pickedUpLayerInterfaceFactoryInterface)
    elseif rawequal(pickedUpLayerInterfaceFactoryInterface\getPickedUpLayerType(), pickedUpLayerTypeFactory.PART)
      collidableDestroyableDamageableLayer = self.ownerLayerInterface_pPickupBehavior
      collidableDestroyableDamageableLayer\addPart(pickedUpLayerInterfaceFactoryInterface)
    elseif rawequal(pickedUpLayerType, pickedUpLayerTypeFactory.NONE)
      nil
    else
      pickupProcessorInterface = pickedUpLayerInterfaceFactoryInterface
      self\doPickup(pickupProcessorInterface)
    pickupLayerInterface\setPickedUp()
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      commonStrings = CommonStrings.getInstance()
      PreLogUtil.putOE(commonStrings.EXCEPTION, self, 'doPickup', e)
  if not try_ok
    error(try_error, 0)
  return
PickupBehavior.add = (countedPickedUpLayerInterfaceFactoryInterface) =>
  partIndex = (((countedPickedUpLayerInterfaceFactoryInterface\getId() + self.countedIndex_pPickupBehavior) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  self\addAt(countedPickedUpLayerInterfaceFactoryInterface, partIndex)
  return
PickupBehavior.addAt = (countedPickedUpLayerInterfaceFactoryInterface, partIndex) =>
  collidableDestroyableDamageableLayer = self.ownerLayerInterface_pPickupBehavior
  countedLayerInterfaceFactory = collidableDestroyableDamageableLayer\getPartInterfaceArray()[partIndex + 1]
  countedLayerInterfaceFactory\setTotal((((countedLayerInterfaceFactory\getTotal() + countedPickedUpLayerInterfaceFactoryInterface\getTotal()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
  return
PickupBehavior.getFirstAvailableCountedLayerInterfaceFactory = (pickedUpLayerTypeArray) =>
  collidableDestroyableDamageableLayer = self.ownerLayerInterface_pPickupBehavior
  partInterfaceArray = collidableDestroyableDamageableLayer\getPartInterfaceArray()
  size = (partInterfaceArray.n or (#partInterfaceArray))
  nextCountedLayerInterfaceFactory = nil
  countedPickedUpLayerInterfaceFactory = nil
  for index = self.countedIndex_pPickupBehavior, size - 1
    nextCountedLayerInterfaceFactory = collidableDestroyableDamageableLayer\getPartInterfaceArray()[index + 1]
    countedPickedUpLayerInterfaceFactory = nextCountedLayerInterfaceFactory\getCountedPickedUpLayerInterfaceFactory()
    do
      index2 = (pickedUpLayerTypeArray.n or (#pickedUpLayerTypeArray))
      jm_fn_5 = ->
        java_v = (((index2 - (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        index2 = java_v
        return java_v
      while (jm_fn_5)() >= 0
        if rawequal(countedPickedUpLayerInterfaceFactory\getPickedUpLayerType(), pickedUpLayerTypeArray[index2 + 1])
          if nextCountedLayerInterfaceFactory\getTotal() > 0
            return nextCountedLayerInterfaceFactory
  return CountedLayerInterfaceFactoryPart.NULL_COUNTED_LAYER_INTERFACE_FACTORY
PickupBehavior.getCountedLayerInterfaceFactoryForSlot = (slotIndex) =>
  currentSlot = 0
  collidableDestroyableDamageableLayer = self.ownerLayerInterface_pPickupBehavior
  partInterfaceArray = collidableDestroyableDamageableLayer\getPartInterfaceArray()
  size = (partInterfaceArray.n or (#partInterfaceArray))
  nextCountedLayerInterfaceFactory = nil
  for index = self.countedIndex_pPickupBehavior, size - 1
    nextCountedLayerInterfaceFactory = collidableDestroyableDamageableLayer\getPartInterfaceArray()[index + 1]
    if nextCountedLayerInterfaceFactory\getTotal() > 0
      if rawequal(currentSlot, slotIndex)
        return nextCountedLayerInterfaceFactory
      else
        currentSlot = (((currentSlot + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  return CountedLayerInterfaceFactoryPart.NULL_COUNTED_LAYER_INTERFACE_FACTORY
PickupBehavior.getCountedIndex = =>
  return self.countedIndex_pPickupBehavior
PickupBehavior.NULL_PICKUP_BEHAVIOR = NullUtil.getInstance().NULL_OBJECT
return PickupBehavior

