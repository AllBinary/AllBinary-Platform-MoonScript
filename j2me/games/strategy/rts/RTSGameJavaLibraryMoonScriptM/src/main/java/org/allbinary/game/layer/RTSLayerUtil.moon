-- 
-- AllBinary Open License Version 1
-- Copyright (c) 2003 AllBinary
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
-- package org.allbinary.game.layer
RTSLayerUtil = {}
package.loaded['org.allbinary.game.layer.RTSLayerUtil'] = RTSLayerUtil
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
GroupCommonFactory = java_lazy('org.allbinary.game.identification.GroupCommonFactory')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
DirectionFactory = java_lazy('org.allbinary.direction.DirectionFactory')
GameInfo = java_lazy('org.allbinary.game.GameInfo')
WeaponProperties = java_lazy('org.allbinary.game.combat.weapon.WeaponProperties')
BasicGroupFactory = java_lazy('org.allbinary.game.identification.BasicGroupFactory')
PartInterface = java_lazy('org.allbinary.game.part.PartInterface')
BasicWeaponPart = java_lazy('org.allbinary.game.part.weapon.BasicWeaponPart')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
BasicGeographicMap = java_lazy('org.allbinary.media.graphics.geography.map.BasicGeographicMap')
BaseRaceTrackGeographicMap = java_lazy('org.allbinary.media.graphics.geography.map.racetrack.BaseRaceTrackGeographicMap')
ABHashtable = java_lazy('org.allbinary.util.ABHashtable')
AllBinaryGameLayerManager = java_lazy('org.allbinary.game.layer.AllBinaryGameLayerManager')
FakeLayerManager = java_lazy('org.allbinary.game.layer.FakeLayerManager')
RTSLayer = java_lazy('org.allbinary.game.layer.RTSLayer')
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
RTSLayerUtil.__index = RTSLayerUtil
RTSLayerUtil.className = 'RTSLayerUtil'
RTSLayerUtil.javaClassName = 'org.allbinary.game.layer.RTSLayerUtil'
RTSLayerUtil._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.groupCommonFactory_pRTSLayerUtil = GroupCommonFactory.getInstance()
  self.MAX_RELOAD_TIME_pRTSLayerUtil = java_ldiv(require('java.lang.Integer').MAX_VALUE, 100000)
  return
RTSLayerUtil._jinit = (self) ->
  RTSLayerUtil._init_fields(self)
  return self
RTSLayerUtil.new = ->
  return RTSLayerUtil._jinit(setmetatable({}, RTSLayerUtil))
RTSLayerUtil.getInstance = ->
  return RTSLayerUtil.instance_f
RTSLayerUtil.createWeaponProperties = (weaponProperties, currentLevel, lastLevel) =>
  reloadTime = weaponProperties\getReloadTime()
  if lastLevel > currentLevel
    reloadTime = reloadTime + 50
  elseif lastLevel < currentLevel
    reloadTime = reloadTime - 50
  newWeaponProperties = WeaponProperties.new(reloadTime, weaponProperties\getTargetingTime(), weaponProperties\getSpeed()\getUnscaled(), (((java_idiv(weaponProperties\getDamage(), lastLevel) * currentLevel) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), weaponProperties\getDissipation())
  return newWeaponProperties
RTSLayerUtil.downgrade = (rtsLayer) =>
  rtsLayer\setLevel((((rtsLayer\getLevel() - 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
  partInterfaceArray = rtsLayer\getPartInterfaceArray()
  size = (partInterfaceArray.n or (#partInterfaceArray))
  partInterface = nil
  do
    index = size
    jm_fn_3 = ->
      java_v = (((index - (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
      index = java_v
      return java_v
    while (jm_fn_3)() >= 0
      partInterface = partInterfaceArray[index + 1]
      partInterface\setWeaponProperties(self\createWeaponProperties(partInterface\getWeaponProperties(), rtsLayer\getLevel(), (((rtsLayer\getLevel() + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)))
  rtsLayer\select()
  return
RTSLayerUtil.upgrade = (rtsLayer) =>
  rtsLayer\setLevel((((rtsLayer\getLevel() + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
  partInterfaceArray = rtsLayer\getPartInterfaceArray()
  size = (partInterfaceArray.n or (#partInterfaceArray))
  partInterface = nil
  do
    index = size
    jm_fn_4 = ->
      java_v = (((index - (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
      index = java_v
      return java_v
    while (jm_fn_4)() >= 0
      partInterface = partInterfaceArray[index + 1]
      partInterface\setWeaponProperties(self\createWeaponProperties(partInterface\getWeaponProperties(), rtsLayer\getLevel(), (((rtsLayer\getLevel() - 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)))
  rtsLayer\select()
  return
RTSLayerUtil.getCostExponential = (cost) =>
  return (java_ldiv((cost * cost * cost), (cost * 1000)))
RTSLayerUtil.getWeaponPropertiesCost = (weaponProperties) =>
  cost = ((((weaponProperties\getDamage() + weaponProperties\getRange()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) + (java_lsar((java_ldiv(self.MAX_RELOAD_TIME_pRTSLayerUtil, weaponProperties\getReloadTime())), 1)))
  cost = self\getCostExponential(cost)
  return (((cost) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
RTSLayerUtil.getCost = (rtsLayer) =>
  total = 0
  partInterfaceArray = rtsLayer\getPartInterfaceArray()
  size = (partInterfaceArray.n or (#partInterfaceArray))
  partInterface = nil
  weaponProperties = nil
  for index = size - 1, 0, -1
    partInterface = partInterfaceArray[index + 1]
    weaponProperties = partInterface\getWeaponProperties()
    total = (((total + (self\getWeaponPropertiesCost(weaponProperties))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  return total
RTSLayerUtil.getDowngradeCost = (rtsLayer) =>
  partInterfaceArray = rtsLayer\getPartInterfaceArray()
  size = (partInterfaceArray.n or (#partInterfaceArray))
  downgradeCost = 0
  partInterface = nil
  weaponProperties = nil
  downgradeWeaponCost = 0
  currentWeaponCost = 0
  for index = size - 1, 0, -1
    partInterface = partInterfaceArray[index + 1]
    weaponProperties = partInterface\getWeaponProperties()
    downgradeWeaponCost = self\getWeaponPropertiesCost(self\createWeaponProperties(weaponProperties, (((rtsLayer\getLevel() - 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), rtsLayer\getLevel()))
    currentWeaponCost = self\getWeaponPropertiesCost(weaponProperties)
    downgradeCost = (((downgradeCost + ((currentWeaponCost - downgradeWeaponCost))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  downgradeCost = java_idiv((((downgradeCost * 9) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), 10)
  self.logUtil\putF(require('allbinary_java').to_string(StringMaker.new()\append('Total Cost: ')\appendint(downgradeCost)), self, 'getDowngradeCost')
  return downgradeCost
RTSLayerUtil.getUpgradeCost = (rtsLayer) =>
  upgradeCost = 0
  partInterfaceArray = rtsLayer\getPartInterfaceArray()
  size = (partInterfaceArray.n or (#partInterfaceArray))
  partInterface = nil
  weaponProperties = nil
  upgradedWeaponCost = 0
  currentWeaponCost = 0
  for index = size - 1, 0, -1
    partInterface = partInterfaceArray[index + 1]
    weaponProperties = partInterface\getWeaponProperties()
    upgradedWeaponCost = self\getWeaponPropertiesCost(self\createWeaponProperties(weaponProperties, (((rtsLayer\getLevel() + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), rtsLayer\getLevel()))
    currentWeaponCost = self\getWeaponPropertiesCost(weaponProperties)
    upgradeCost = (((upgradeCost + ((upgradedWeaponCost - currentWeaponCost))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  self.logUtil\putF(require('allbinary_java').to_string(StringMaker.new()\append('Total Cost: ')\appendint(upgradeCost)), self, 'getUpgradeCost')
  return upgradeCost
RTSLayerUtil.destroyAndClear = (list) =>
  rtsLayer = nil
  for index = list\size() - 1, 0, -1
    rtsLayer = list\get(index)
    rtsLayer\setDestroyed(true)
  list\clear()
  return
RTSLayerUtil.createFakeRTSLayerHashtable = (baseRaceTrackGeographicMap) =>
  hashtable = StdUtil.getInstance()\createHashtable()
  layerManager = FakeLayerManager.new(GameInfo.NONE)
  layerManager\setGeographicMapInterface({baseRaceTrackGeographicMap})
  hashtable\put(AllBinaryGameLayerManager.ID, layerManager)
  hashtable\put(DirectionFactory.getInstance().NAME, DirectionFactory.getInstance().LEFT)
  hashtable\put(self.groupCommonFactory_pRTSLayerUtil.ID, BasicGroupFactory.getInstance().NONE_ARRAY)
  return hashtable
RTSLayerUtil.instance_f = RTSLayerUtil.new()
return RTSLayerUtil

