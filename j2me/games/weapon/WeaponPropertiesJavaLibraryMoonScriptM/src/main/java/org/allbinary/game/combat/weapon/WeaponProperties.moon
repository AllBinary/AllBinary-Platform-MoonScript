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
PreLogUtil = java_lazy('org.allbinary.logic.communication.log.PreLogUtil')
BasicDecimal = java_lazy('org.allbinary.logic.math.BasicDecimal')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
SimpleWeaponProperties = require('org.allbinary.game.combat.weapon.SimpleWeaponProperties')
local java_new_array
java_new_array = (default, size, ...) ->
  array = {n: size}
  if select('#', ...) > 0
    for index = 1, size
      array[index] = java_new_array(default, ...)
  else
    for index = 1, size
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
  proxy = getmetatable(base)
  if type(proxy) == 'table' and rawget(proxy, '__jmodule')
    base = require(proxy.__jmodule)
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
java_overload = (class_jm, name, count, test, signature) ->
  parent = getmetatable(class_jm)
  base = parent and parent.__index
  if type(base) != 'table' or base == class_jm
    return
  override = rawget(class_jm, name)
  mangled = name .. '_j' .. count
  signatureKey = mangled .. '__jsignature'
  resolved = nil
  local resolve
  resolve = ->
    inherited = base[mangled]
    if inherited == nil
      plain = base[name]
      if plain != nil and plain != base[name .. '__jdispatcher']
        inherited = plain
    if inherited == nil or inherited == override
      return false
    if signature != nil
      current = base
      while type(current) == 'table'
        if rawget(current, mangled) != nil
          if rawget(current, signatureKey) == signature
            return false
          break
        up = getmetatable(current)
        up = up and up.__index
        if up == current
          up = nil
        current = up
    return inherited
  typed = (self, ...) ->
    if resolved == nil
      resolved = resolve()
    if resolved == false or test == nil or test(...)
      return override(self, ...)
    return resolved(self, ...)
  class_jm[mangled] = typed
  if signature != nil
    class_jm[signatureKey] = signature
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
WeaponProperties.__index = WeaponProperties
WeaponProperties.className = 'WeaponProperties'
WeaponProperties.javaClassName = 'org.allbinary.game.combat.weapon.WeaponProperties'
setmetatable(WeaponProperties, {__index: SimpleWeaponProperties})
WeaponProperties._init_fields = =>
  if self.reloadTime_pWeaponProperties == nil
    self.reloadTime_pWeaponProperties = 0
  if self.targetingTime_pWeaponProperties == nil
    self.targetingTime_pWeaponProperties = 0
  self.speed_pWeaponProperties = BasicDecimal.ZERO_BIGDECIMAL
  self.MAX_pWeaponProperties = 10240
  self.ZERO_pWeaponProperties = 0
  return
WeaponProperties._jinit = (self, reloadTime, targetingTime, speed, damage, dissipation) ->
  java_super_init(SimpleWeaponProperties, self)
  WeaponProperties._init_fields(self)
  if speed < self.MAX_pWeaponProperties and (not rawequal(speed, 0)) and (not (WeaponProperties.messageSent))
    MESSAGE = 'Danger Danger Danger: Speed probably to slow if using 1 degree calculations as velocity for a single axis could be below 1024: '
    commonStrings = CommonStrings.getInstance()
    PreLogUtil.put(require('allbinary_java').to_string(StringMaker.new()\append(MESSAGE)\appendlong(speed)), self, commonStrings.CONSTRUCTOR)
    WeaponProperties.messageSent = true
  self\setReloadTime(reloadTime)
  self\setTargetingTime(targetingTime)
  self\setDamage(damage)
  self\setDissipation(dissipation)
  self\setSpeed(BasicDecimal.new(speed))
  if not rawequal(dissipation, self.ZERO_pWeaponProperties)
    unscaledDamage = self.speed_pWeaponProperties\getUnscaled() * damage
    scaledDissipation = (((dissipation * self.speed_pWeaponProperties\getScaledFactorValue()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
    value = (java_ldiv(unscaledDamage, scaledDissipation))
    self\setRange(java_idiv(((((value * 9)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), 10))
  return self
WeaponProperties.new = (...) ->
  self = setmetatable({}, WeaponProperties)
  WeaponProperties._jinit(self, ...)
  return self
WeaponProperties.setReloadTime = (reloadTime) =>
  self.reloadTime_pWeaponProperties = reloadTime
  return
do
  jm_fn_3 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(WeaponProperties, 'setReloadTime', 1, jm_fn_3, 'LONG:')
WeaponProperties.getReloadTime = =>
  return self.reloadTime_pWeaponProperties
java_overload(WeaponProperties, 'getReloadTime', 0, nil, '')
WeaponProperties.setTargetingTime = (targetingTime) =>
  self.targetingTime_pWeaponProperties = targetingTime
  return
do
  jm_fn_4 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(WeaponProperties, 'setTargetingTime', 1, jm_fn_4, 'LONG:')
WeaponProperties.getTargetingTime = =>
  return self.targetingTime_pWeaponProperties
java_overload(WeaponProperties, 'getTargetingTime', 0, nil, '')
WeaponProperties.getSpeed = =>
  return self.speed_pWeaponProperties
java_overload(WeaponProperties, 'getSpeed', 0, nil, '')
WeaponProperties.setSpeed = (speed) =>
  self.speed_pWeaponProperties = speed
  return
do
  jm_fn_5 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'BasicDecimal'))
  java_overload(WeaponProperties, 'setSpeed', 1, jm_fn_5, 'ClassOrInterfaceType:BasicDecimal')
WeaponProperties.getDamageI = (range) =>
  return (((self\getDamage() - (java_idiv(((((self\getDissipation() * range) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)), self.speed_pWeaponProperties\getScaled()))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
do
  jm_fn_6 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(WeaponProperties, 'getDamageI', 1, jm_fn_6, 'INT:')
WeaponProperties.toStringArray = =>
  index = 0
  stringArray = java_new_array(nil, 3)
  stringBuffer = StringMaker.new()
  do
    jm_fn_7 = ->
      java_v = index
      index = (((java_v + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
      return java_v
    java_a, java_i = stringArray, (jm_fn_7)()
    java_a[java_i + 1] = require('allbinary_java').to_string(stringBuffer\append(WeaponProperties.DAMAGE)\appendint(self\getDamage()))
  stringBuffer\delete(0, stringBuffer\length())
  do
    jm_fn_8 = ->
      java_v = index
      index = (((java_v + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
      return java_v
    java_a, java_i = stringArray, (jm_fn_8)()
    java_a[java_i + 1] = require('allbinary_java').to_string(stringBuffer\append(WeaponProperties.RANGE)\appendint(self\getRange()))
  stringBuffer\delete(0, stringBuffer\length())
  do
    jm_fn_9 = ->
      java_v = index
      index = (((java_v + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
      return java_v
    java_a, java_i = stringArray, (jm_fn_9)()
    java_a[java_i + 1] = require('allbinary_java').to_string(stringBuffer\append(WeaponProperties.RELOAD)\appendlong(self\getReloadTime()))
  return stringArray
java_overload(WeaponProperties, 'toStringArray', 0, nil, '')
WeaponProperties.toString = =>
  stringBuffer = StringMaker.new()
  stringBuffer\append(WeaponProperties.DAMAGE)\appendint(self\getDamage())
  stringBuffer\append(CommonSeps.getInstance().SPACE)
  stringBuffer\append(WeaponProperties.RANGE)\appendint(self\getRange())
  stringBuffer\append(CommonSeps.getInstance().SPACE)
  stringBuffer\append(WeaponProperties.RELOAD)\appendlong(self\getReloadTime())
  return require('allbinary_java').to_string(stringBuffer)
java_overload(WeaponProperties, 'toString', 0, nil, '')
WeaponProperties.__tostring = (self) ->
  return self\toString()
WeaponProperties.NULL_WEAPON_PROPERTIES = WeaponProperties.new(0, 0, 0, 0, (((0) + 0x8000 & 0xFFFF) - 0x8000))
WeaponProperties.messageSent = false
WeaponProperties.DAMAGE = 'Damage: '
WeaponProperties.RANGE = 'Range: '
WeaponProperties.RELOAD = 'Reload: '
return WeaponProperties

