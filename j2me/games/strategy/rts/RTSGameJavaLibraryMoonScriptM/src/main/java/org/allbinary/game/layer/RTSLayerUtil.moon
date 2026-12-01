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
RTSLayerUtil.__index = RTSLayerUtil
RTSLayerUtil.className = 'RTSLayerUtil'
RTSLayerUtil.javaClassName = 'org.allbinary.game.layer.RTSLayerUtil'
RTSLayerUtil._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.groupCommonFactory = GroupCommonFactory.getInstance()
  self.MAX_RELOAD_TIME = java_idiv(java_int(require('java.lang.Integer').MAX_VALUE), 100000)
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
  newWeaponProperties = WeaponProperties.new(reloadTime, weaponProperties\getTargetingTime(), weaponProperties\getSpeed()\getUnscaled(), weaponProperties\getDamage() / lastLevel * currentLevel, weaponProperties\getDissipation())
  return newWeaponProperties
RTSLayerUtil.downgrade = (rtsLayer) =>
  rtsLayer\setLevel(rtsLayer\getLevel() - 1)
  partInterfaceArray = rtsLayer\getPartInterfaceArray()
  size = (partInterfaceArray.n or (#partInterfaceArray))
  partInterface = nil
  do
    index = size
    jm_fn_3 = ->
      index = index - 1
      return index
    while (jm_fn_3)() >= 0
      partInterface = partInterfaceArray[index + 1]
      partInterface\setWeaponProperties(self\createWeaponProperties(partInterface\getWeaponProperties(), rtsLayer\getLevel(), rtsLayer\getLevel() + 1))
  rtsLayer\select()
  return
RTSLayerUtil.upgrade = (rtsLayer) =>
  rtsLayer\setLevel(rtsLayer\getLevel() + 1)
  partInterfaceArray = rtsLayer\getPartInterfaceArray()
  size = (partInterfaceArray.n or (#partInterfaceArray))
  partInterface = nil
  do
    index = size
    jm_fn_4 = ->
      index = index - 1
      return index
    while (jm_fn_4)() >= 0
      partInterface = partInterfaceArray[index + 1]
      partInterface\setWeaponProperties(self\createWeaponProperties(partInterface\getWeaponProperties(), rtsLayer\getLevel(), rtsLayer\getLevel() - 1))
  rtsLayer\select()
  return
RTSLayerUtil.getCostExponential = (cost) =>
  return (java_idiv((cost * cost * cost), (cost * 1000)))
RTSLayerUtil.getWeaponPropertiesCost = (weaponProperties) =>
  cost = (weaponProperties\getDamage() + weaponProperties\getRange() + ((((self.MAX_RELOAD_TIME / weaponProperties\getReloadTime())) // (1 << (1)))))
  cost = self\getCostExponential(cost)
  return cost
RTSLayerUtil.getCost = (rtsLayer) =>
  total = 0
  partInterfaceArray = rtsLayer\getPartInterfaceArray()
  size = (partInterfaceArray.n or (#partInterfaceArray))
  partInterface = nil
  weaponProperties = nil
  for index = size - 1, 0, -1
    partInterface = partInterfaceArray[index + 1]
    weaponProperties = partInterface\getWeaponProperties()
    total = total + (self\getWeaponPropertiesCost(weaponProperties))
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
    downgradeWeaponCost = self\getWeaponPropertiesCost(self\createWeaponProperties(weaponProperties, rtsLayer\getLevel() - 1, rtsLayer\getLevel()))
    currentWeaponCost = self\getWeaponPropertiesCost(weaponProperties)
    downgradeCost = downgradeCost + ((currentWeaponCost - downgradeWeaponCost))
  downgradeCost = java_idiv(downgradeCost * 9, 10)
  self.logUtil\putF(tostring(StringMaker.new()\append('Total Cost: ')\appendint(downgradeCost)), self, 'getDowngradeCost')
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
    upgradedWeaponCost = self\getWeaponPropertiesCost(self\createWeaponProperties(weaponProperties, rtsLayer\getLevel() + 1, rtsLayer\getLevel()))
    currentWeaponCost = self\getWeaponPropertiesCost(weaponProperties)
    upgradeCost = upgradeCost + ((upgradedWeaponCost - currentWeaponCost))
  self.logUtil\putF(tostring(StringMaker.new()\append('Total Cost: ')\appendint(upgradeCost)), self, 'getUpgradeCost')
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
  hashtable\put(self.groupCommonFactory.ID, BasicGroupFactory.getInstance().NONE_ARRAY)
  return hashtable
RTSLayerUtil.instance_f = RTSLayerUtil.new()
return RTSLayerUtil

