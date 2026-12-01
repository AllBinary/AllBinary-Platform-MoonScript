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
PickupBehavior.__index = PickupBehavior
PickupBehavior.className = 'PickupBehavior'
PickupBehavior.javaClassName = 'org.allbinary.game.layer.pickup.PickupBehavior'
PickupBehavior.java_implements = ' PickupBehaviorInterface '
PickupBehavior.java_interfaces = ->
  return {PickupBehaviorInterface}
PickupBehavior._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  if self.countedIndex == nil
    self.countedIndex = 0
  if self.ownerLayerInterface == nil
    self.ownerLayerInterface = nil
  return
PickupBehavior.getNullInstance = ->
  if rawequal(PickupBehavior.NULL_PICKUP_BEHAVIOR, NullUtil.getInstance().NULL_OBJECT)
    PickupBehavior.NULL_PICKUP_BEHAVIOR = PickupBehavior.new(CollidableCompositeLayer.getNullInstance(), 0)
  return PickupBehavior.NULL_PICKUP_BEHAVIOR
PickupBehavior._jinit = (self, ownerLayerInterface, countedIndex) ->
  PickupBehavior._init_fields(self)
  self.ownerLayerInterface = ownerLayerInterface
  self.countedIndex = countedIndex
  return self
PickupBehavior.new = (...) ->
  self = setmetatable({}, PickupBehavior)
  PickupBehavior._jinit(self, ...)
  return self
PickupBehavior.doPickup = (pickupProcessorInterface) =>
  jm_fn_3 = ->
    healthInterfaceCompositeInterface = self.ownerLayerInterface
    if healthInterfaceCompositeInterface\getHealthInterface()\isAlive()
      pickupProcessorInterface\process(self.ownerLayerInterface)
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    commonStrings = CommonStrings.getInstance()
    self.logUtil\put(commonStrings.EXCEPTION, self, 'doPickup', e)
  return
PickupBehavior.doPickupLayer = (pickupLayerInterface) =>
  jm_fn_4 = ->
    pickedUpLayerInterfaceFactoryInterface = pickupLayerInterface\getPickedUpLayerInterfaceFactoryInterface()
    pickedUpLayerType = pickedUpLayerInterfaceFactoryInterface\getPickedUpLayerType()
    pickedUpLayerTypeFactory = PickedUpLayerTypeFactory.getInstance()
    if rawequal(pickedUpLayerType, pickedUpLayerTypeFactory.BEAM) or rawequal(pickedUpLayerType, pickedUpLayerTypeFactory.MINE) or rawequal(pickedUpLayerType, pickedUpLayerTypeFactory.PROJECTILE) or rawequal(pickedUpLayerType, pickedUpLayerTypeFactory.ENHANCEMENT)
      self\add(pickedUpLayerInterfaceFactoryInterface)
    elseif rawequal(pickedUpLayerInterfaceFactoryInterface\getPickedUpLayerType(), pickedUpLayerTypeFactory.PART)
      collidableDestroyableDamageableLayer = self.ownerLayerInterface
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
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    commonStrings = CommonStrings.getInstance()
    PreLogUtil.putOE(commonStrings.EXCEPTION, self, 'doPickup', e)
  return
PickupBehavior.add = (countedPickedUpLayerInterfaceFactoryInterface) =>
  partIndex = countedPickedUpLayerInterfaceFactoryInterface\getId() + self.countedIndex
  self\addAt(countedPickedUpLayerInterfaceFactoryInterface, partIndex)
  return
PickupBehavior.addAt = (countedPickedUpLayerInterfaceFactoryInterface, partIndex) =>
  collidableDestroyableDamageableLayer = self.ownerLayerInterface
  countedLayerInterfaceFactory = collidableDestroyableDamageableLayer\getPartInterfaceArray()[partIndex + 1]
  countedLayerInterfaceFactory\setTotal(countedLayerInterfaceFactory\getTotal() + countedPickedUpLayerInterfaceFactoryInterface\getTotal())
  return
PickupBehavior.getFirstAvailableCountedLayerInterfaceFactory = (pickedUpLayerTypeArray) =>
  collidableDestroyableDamageableLayer = self.ownerLayerInterface
  partInterfaceArray = collidableDestroyableDamageableLayer\getPartInterfaceArray()
  size = (partInterfaceArray.n or (#partInterfaceArray))
  nextCountedLayerInterfaceFactory = nil
  countedPickedUpLayerInterfaceFactory = nil
  for index = self.countedIndex, size - 1
    nextCountedLayerInterfaceFactory = collidableDestroyableDamageableLayer\getPartInterfaceArray()[index + 1]
    countedPickedUpLayerInterfaceFactory = nextCountedLayerInterfaceFactory\getCountedPickedUpLayerInterfaceFactory()
    do
      index2 = (pickedUpLayerTypeArray.n or (#pickedUpLayerTypeArray))
      jm_fn_5 = ->
        index2 = index2 - 1
        return index2
      while (jm_fn_5)() >= 0
        if rawequal(countedPickedUpLayerInterfaceFactory\getPickedUpLayerType(), pickedUpLayerTypeArray[index2 + 1])
          if nextCountedLayerInterfaceFactory\getTotal() > 0
            return nextCountedLayerInterfaceFactory
  return CountedLayerInterfaceFactoryPart.NULL_COUNTED_LAYER_INTERFACE_FACTORY
PickupBehavior.getCountedLayerInterfaceFactoryForSlot = (slotIndex) =>
  currentSlot = 0
  collidableDestroyableDamageableLayer = self.ownerLayerInterface
  partInterfaceArray = collidableDestroyableDamageableLayer\getPartInterfaceArray()
  size = (partInterfaceArray.n or (#partInterfaceArray))
  nextCountedLayerInterfaceFactory = nil
  for index = self.countedIndex, size - 1
    nextCountedLayerInterfaceFactory = collidableDestroyableDamageableLayer\getPartInterfaceArray()[index + 1]
    if nextCountedLayerInterfaceFactory\getTotal() > 0
      if rawequal(currentSlot, slotIndex)
        return nextCountedLayerInterfaceFactory
      else
        currentSlot = currentSlot + 1
  return CountedLayerInterfaceFactoryPart.NULL_COUNTED_LAYER_INTERFACE_FACTORY
PickupBehavior.getCountedIndex = =>
  return self.countedIndex
PickupBehavior.NULL_PICKUP_BEHAVIOR = NullUtil.getInstance().NULL_OBJECT
return PickupBehavior

