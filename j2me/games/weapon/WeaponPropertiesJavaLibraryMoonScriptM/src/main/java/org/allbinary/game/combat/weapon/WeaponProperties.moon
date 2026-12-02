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
-- package org.allbinary.game.combat.weapon
WeaponProperties = {}
package.loaded['org.allbinary.game.combat.weapon.WeaponProperties'] = WeaponProperties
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
PreLogUtil = java_lazy('org.allbinary.logic.communication.log.PreLogUtil')
BasicDecimal = java_lazy('org.allbinary.logic.math.BasicDecimal')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
SimpleWeaponProperties = require('org.allbinary.game.combat.weapon.SimpleWeaponProperties')
local java_new_array
java_new_array = (default, size, ...) ->
  array = {n: size}
  for index = 1, size
    if select('#', ...) > 0
      array[index] = java_new_array(default, ...)
    else
      array[index] = default
  return array
local java_typed_array
java_typed_array = (code, array) ->
  array.jt = code
  return array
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
WeaponProperties.__index = WeaponProperties
WeaponProperties.className = 'WeaponProperties'
WeaponProperties.javaClassName = 'org.allbinary.game.combat.weapon.WeaponProperties'
setmetatable(WeaponProperties, {__index: SimpleWeaponProperties})
WeaponProperties._init_fields = =>
  if self.reloadTime == nil
    self.reloadTime = 0
  if self.targetingTime == nil
    self.targetingTime = 0
  self.speed = BasicDecimal.ZERO_BIGDECIMAL
  self.MAX = 10240
  self.ZERO = 0
  return
WeaponProperties._jinit = (self, reloadTime, targetingTime, speed, damage, dissipation) ->
  java_super_init(SimpleWeaponProperties, self)
  WeaponProperties._init_fields(self)
  if speed < self.MAX and (not rawequal(speed, 0)) and (not (WeaponProperties.messageSent))
    MESSAGE = 'Danger Danger Danger: Speed probably to slow if using 1 degree calculations as velocity for a single axis could be below 1024: '
    commonStrings = CommonStrings.getInstance()
    PreLogUtil.put(tostring(StringMaker.new()\append(MESSAGE)\appendlong(speed)), self, commonStrings.CONSTRUCTOR)
    WeaponProperties.messageSent = true
  self\setReloadTime(reloadTime)
  self\setTargetingTime(targetingTime)
  self\setDamage(damage)
  self\setDissipation(dissipation)
  self\setSpeed(BasicDecimal.new(speed))
  if not rawequal(dissipation, self.ZERO)
    unscaledDamage = self.speed\getUnscaled() * damage
    scaledDissipation = dissipation * self.speed\getScaledFactorValue()
    value = (java_idiv(unscaledDamage, scaledDissipation))
    self\setRange(java_idiv((value * 9), 10))
  return self
WeaponProperties.new = (...) ->
  self = setmetatable({}, WeaponProperties)
  WeaponProperties._jinit(self, ...)
  return self
WeaponProperties.setReloadTime = (reloadTime) =>
  self.reloadTime = reloadTime
  return
do
  jm_fn_3 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(WeaponProperties, 'setReloadTime', 1, jm_fn_3)
WeaponProperties.getReloadTime = =>
  return self.reloadTime
java_overload(WeaponProperties, 'getReloadTime', 0)
WeaponProperties.setTargetingTime = (targetingTime) =>
  self.targetingTime = targetingTime
  return
do
  jm_fn_4 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(WeaponProperties, 'setTargetingTime', 1, jm_fn_4)
WeaponProperties.getTargetingTime = =>
  return self.targetingTime
java_overload(WeaponProperties, 'getTargetingTime', 0)
WeaponProperties.getSpeed = =>
  return self.speed
java_overload(WeaponProperties, 'getSpeed', 0)
WeaponProperties.setSpeed = (speed) =>
  self.speed = speed
  return
do
  jm_fn_5 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'BasicDecimal'))
  java_overload(WeaponProperties, 'setSpeed', 1, jm_fn_5)
WeaponProperties.getDamageI = (range) =>
  return self\getDamage() - ((self\getDissipation() * range) / self.speed\getScaled())
do
  jm_fn_6 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(WeaponProperties, 'getDamageI', 1, jm_fn_6)
WeaponProperties.toStringArray = =>
  index = 0
  stringArray = java_new_array(nil, 3)
  stringBuffer = StringMaker.new()
  jm_fn_7 = ->
    value = index
    index = value + 1
    return value
  stringArray[(jm_fn_7)() + 1] = tostring(stringBuffer\append(WeaponProperties.DAMAGE)\appendint(java_int(self\getDamage())))
  stringBuffer\delete(0, stringBuffer\length())
  jm_fn_8 = ->
    value = index
    index = value + 1
    return value
  stringArray[(jm_fn_8)() + 1] = tostring(stringBuffer\append(WeaponProperties.RANGE)\appendint(java_int(self\getRange())))
  stringBuffer\delete(0, stringBuffer\length())
  jm_fn_9 = ->
    value = index
    index = value + 1
    return value
  stringArray[(jm_fn_9)() + 1] = tostring(stringBuffer\append(WeaponProperties.RELOAD)\appendlong(self\getReloadTime()))
  return stringArray
java_overload(WeaponProperties, 'toStringArray', 0)
WeaponProperties.toString = =>
  stringBuffer = StringMaker.new()
  stringBuffer\append(WeaponProperties.DAMAGE)\appendint(java_int(self\getDamage()))
  stringBuffer\append(CommonSeps.getInstance().SPACE)
  stringBuffer\append(WeaponProperties.RANGE)\appendint(java_int(self\getRange()))
  stringBuffer\append(CommonSeps.getInstance().SPACE)
  stringBuffer\append(WeaponProperties.RELOAD)\appendlong(self\getReloadTime())
  return tostring(stringBuffer)
java_overload(WeaponProperties, 'toString', 0)
WeaponProperties.__tostring = (self) ->
  return self\toString()
WeaponProperties.NULL_WEAPON_PROPERTIES = WeaponProperties.new(0, 0, 0, 0, 0)
WeaponProperties.messageSent = false
WeaponProperties.DAMAGE = 'Damage: '
WeaponProperties.RANGE = 'Range: '
WeaponProperties.RELOAD = 'Reload: '
return WeaponProperties

