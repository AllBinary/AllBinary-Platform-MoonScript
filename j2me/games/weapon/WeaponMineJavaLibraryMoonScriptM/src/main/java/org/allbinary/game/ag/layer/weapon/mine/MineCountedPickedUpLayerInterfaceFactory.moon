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
-- package org.allbinary.game.ag.layer.weapon.mine
MineCountedPickedUpLayerInterfaceFactory = {}
package.loaded['org.allbinary.game.ag.layer.weapon.mine.MineCountedPickedUpLayerInterfaceFactory'] = MineCountedPickedUpLayerInterfaceFactory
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
FeaturedAnimationInterfaceFactoryInterfaceFactory = java_lazy('org.allbinary.animation.FeaturedAnimationInterfaceFactoryInterfaceFactory')
WeaponProperties = java_lazy('org.allbinary.game.combat.weapon.WeaponProperties')
CountedPickedUpLayerInterfaceFactory = require('org.allbinary.game.layer.pickup.CountedPickedUpLayerInterfaceFactory')
IconLayerFactory = java_lazy('org.allbinary.game.layer.pickup.IconLayerFactory')
PickedUpLayerInterfaceFactoryInterface = java_lazy('org.allbinary.game.layer.pickup.PickedUpLayerInterfaceFactoryInterface')
PickedUpLayerTypeFactory = java_lazy('org.allbinary.game.layer.pickup.PickedUpLayerTypeFactory')
WeaponLayerCircularPool = java_lazy('org.allbinary.game.layer.weapon.WeaponLayerCircularPool')
ScoreableInterface = java_lazy('org.allbinary.game.score.ScoreableInterface')
AllBinaryLayer = java_lazy('org.allbinary.layer.AllBinaryLayer')
SmallIntegerSingletonFactory = java_lazy('org.allbinary.logic.math.SmallIntegerSingletonFactory')
ABHashtable = java_lazy('org.allbinary.util.ABHashtable')
MineLayerCircularStaticPool = java_lazy('org.allbinary.game.ag.layer.weapon.mine.MineLayerCircularStaticPool')
MineWeaponResources = java_lazy('org.allbinary.game.ag.layer.weapon.mine.MineWeaponResources')
local java_is_interface
java_is_interface = (interface, name, depth) ->
  interface = java_real(interface)
  if type(interface) != 'table' or depth > 32
    return false
  if rawget(interface, 'className') == name
    return true
  interfaces = rawget(interface, 'java_interfaces')
  if interfaces != nil
    for _, each in pairs(interfaces())
      if java_is_interface(each, name, depth + 1)
        return true
  parent = getmetatable(interface)
  return parent != nil and parent.__index != interface and java_is_interface(parent.__index, name, depth + 1)
local java_class_matches
java_class_matches = (class_jm, name) ->
  while type(class_jm) == 'table'
    class_jm = java_real(class_jm)
    if rawget(class_jm, 'className') == name
      return true
    implements = rawget(class_jm, 'java_implements')
    if implements != nil and string.find(implements, ' ' .. name .. ' ', 1, true)
      return true
    interfaces = rawget(class_jm, 'java_interfaces')
    if interfaces != nil
      for _, each in pairs(interfaces())
        if java_is_interface(each, name, 0)
          return true
    parent = getmetatable(class_jm)
    if parent != nil
      class_jm = parent.__index
    else
      index = rawget(class_jm, '__index')
      if index != class_jm
        class_jm = index
      else
        class_jm = nil
  return false
java_type_matches = setmetatable({}, {__mode: 'k'})
local java_is
java_is = (object, name) ->
  if type(object) != 'table'
    return false
  class_jm = getmetatable(object)
  if type(class_jm) != 'table'
    return false
  matches = java_type_matches[class_jm]
  if matches and matches[name]
    return true
  if not java_class_matches(class_jm, name)
    return false
  if not matches
    matches = {}
    java_type_matches[class_jm] = matches
  matches[name] = true
  return true
local java_super_init
java_super_init = (base, self, ...) ->
  init = rawget(base, '_jinit')
  if init != nil
    return init(self, ...)
  if base.new != nil
    object = base.new(...)
    if type(object) == 'table'
      for key, value in pairs(object)
        if rawget(self, key) == nil
          self[key] = value
  return
local java_overload
java_overload = (class_jm, name, count, test) ->
  parent = getmetatable(class_jm)
  base = parent and parent.__index
  if type(base) != 'table' or base == class_jm
    return
  override = rawget(class_jm, name)
  mangled = name .. '_j' .. count
  typed = (self, ...) ->
    if test == nil or test(...)
      return override(self, ...)
    inherited = base[mangled]
    if inherited == nil
      plain = base[name]
      if plain != nil and plain != base[name .. '__jdispatcher']
        inherited = plain
    if inherited == nil or inherited == override
      return override(self, ...)
    return inherited(self, ...)
  class_jm[mangled] = typed
  dispatcher = (self, ...) ->
    if select('#', ...) == count
      return typed(self, ...)
    inherited = base[name]
    if inherited == nil
      return override(self, ...)
    return inherited(self, ...)
  class_jm[name] = dispatcher
  class_jm[name .. '__jdispatcher'] = dispatcher
  return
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
MineCountedPickedUpLayerInterfaceFactory.__index = MineCountedPickedUpLayerInterfaceFactory
MineCountedPickedUpLayerInterfaceFactory.className = 'MineCountedPickedUpLayerInterfaceFactory'
MineCountedPickedUpLayerInterfaceFactory.javaClassName = 'org.allbinary.game.ag.layer.weapon.mine.MineCountedPickedUpLayerInterfaceFactory'
setmetatable(MineCountedPickedUpLayerInterfaceFactory, {__index: CountedPickedUpLayerInterfaceFactory})
MineCountedPickedUpLayerInterfaceFactory._init_fields = =>
  self.weaponLayerCircularStaticPool = MineLayerCircularStaticPool.getInstance()
  self.weaponProperties = WeaponProperties.new(-1, -1, 0, 8000, 10)
  self.smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance()
  return
MineCountedPickedUpLayerInterfaceFactory.init = ->
  MineCountedPickedUpLayerInterfaceFactory.pickedUpLayerInterfaceFactoryInterface = MineCountedPickedUpLayerInterfaceFactory.new()
  return
MineCountedPickedUpLayerInterfaceFactory._jinit = (self) ->
  java_super_init(CountedPickedUpLayerInterfaceFactory, self, PickedUpLayerTypeFactory.getInstance().MINE, IconLayerFactory.getInstance(FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance()\get(MineWeaponResources.getInstance().DROP_ICON_RESOURCE)\getInstance(0), 10, 10), FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance()\get(MineWeaponResources.getInstance().DROP_RESOURCE)\getInstance(0))
  MineCountedPickedUpLayerInterfaceFactory._init_fields(self)
  return self
MineCountedPickedUpLayerInterfaceFactory.new = (...) ->
  self = setmetatable({}, MineCountedPickedUpLayerInterfaceFactory)
  MineCountedPickedUpLayerInterfaceFactory._jinit(self, ...)
  return self
MineCountedPickedUpLayerInterfaceFactory.getInstance = ->
  return MineCountedPickedUpLayerInterfaceFactory.pickedUpLayerInterfaceFactoryInterface
MineCountedPickedUpLayerInterfaceFactory.getTotal = =>
  return 3
java_overload(MineCountedPickedUpLayerInterfaceFactory, 'getTotal', 0)
MineCountedPickedUpLayerInterfaceFactory.getNextInstance = (hashtable, x, y, z) =>
  sourceLayerInterface = hashtable\get(self.smallIntegerSingletonFactory\getAt(0))
  angle = hashtable\get(self.smallIntegerSingletonFactory\getAt(1))
  scoreableInterface = sourceLayerInterface
  return self.weaponLayerCircularStaticPool\getInstanceWeaponLayer(sourceLayerInterface, x, y, z, java_int(require('allbinary_java').number_value(angle, 'intValue')), 0, self.weaponProperties, scoreableInterface)
do
  jm_fn_3 = (java_a1, java_a2, java_a3, java_a4) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ABHashtable')) and type(java_a2) == 'number' and type(java_a3) == 'number' and type(java_a4) == 'number'
  java_overload(MineCountedPickedUpLayerInterfaceFactory, 'getNextInstance', 4, jm_fn_3)
MineCountedPickedUpLayerInterfaceFactory.pickedUpLayerInterfaceFactoryInterface = CountedPickedUpLayerInterfaceFactory.NULL_COUNTED_PICKUP_LAYER_FACTORY
return MineCountedPickedUpLayerInterfaceFactory

