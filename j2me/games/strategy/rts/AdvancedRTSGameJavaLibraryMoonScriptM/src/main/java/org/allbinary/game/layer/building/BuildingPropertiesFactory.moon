-- 
-- AllBinary Open License Version 1
-- Copyright (c) 2025 AllBinary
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
-- package org.allbinary.game.layer.building
BuildingPropertiesFactory = {}
package.loaded['org.allbinary.game.layer.building.BuildingPropertiesFactory'] = BuildingPropertiesFactory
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
DamageFloaters = java_lazy('org.allbinary.game.combat.damage.DamageFloaters')
PtsDamageFloaters = java_lazy('org.allbinary.game.combat.damage.PtsDamageFloaters')
Features = java_lazy('org.allbinary.game.configuration.feature.Features')
GameFeatureFactory = java_lazy('org.allbinary.game.configuration.feature.GameFeatureFactory')
BasicHudFactory = java_lazy('org.allbinary.game.graphics.hud.BasicHudFactory')
HealthBar = java_lazy('org.allbinary.game.health.HealthBar')
HealthBarTwodAnimation = java_lazy('org.allbinary.game.health.HealthBarTwodAnimation')
TrackingEvent = java_lazy('org.allbinary.game.tracking.TrackingEvent')
NullPaintable = java_lazy('org.allbinary.graphics.paint.NullPaintable')
Paintable = java_lazy('org.allbinary.graphics.paint.Paintable')
AllBinaryLayer = java_lazy('org.allbinary.layer.AllBinaryLayer')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
ABHashtable = java_lazy('org.allbinary.util.ABHashtable')
BuildingLayer = java_lazy('org.allbinary.game.layer.building.BuildingLayer')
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
BuildingPropertiesFactory.__index = BuildingPropertiesFactory
BuildingPropertiesFactory.className = 'BuildingPropertiesFactory'
BuildingPropertiesFactory.javaClassName = 'org.allbinary.game.layer.building.BuildingPropertiesFactory'
BuildingPropertiesFactory._init_fields = =>
  self.damageFloatersPaintableInterface = NullPaintable.getInstance()
  return
BuildingPropertiesFactory._jinit = (self) ->
  BuildingPropertiesFactory._init_fields(self)
  return self
BuildingPropertiesFactory.new = ->
  return BuildingPropertiesFactory._jinit(setmetatable({}, BuildingPropertiesFactory))
BuildingPropertiesFactory.getInstance = ->
  return BuildingPropertiesFactory.instance_f
BuildingPropertiesFactory.getEfficiencyPerLevel = (buildingLayer) =>
  return 10000 / buildingLayer\getMaxLevel() + 10000 % buildingLayer\getMaxLevel()
BuildingPropertiesFactory.getDamageFloaters = (buildingLayer) =>
  damageFloaters = DamageFloaters.getInstance()
  if Features.getInstance()\isFeature(GameFeatureFactory.getInstance().DAMAGE_FLOATERS)
    damageFloaters = PtsDamageFloaters.new(buildingLayer)
    self.damageFloatersPaintableInterface = damageFloaters
  else
    damageFloaters = DamageFloaters.new()
  return damageFloaters
BuildingPropertiesFactory.getHealthBar = (buildingLayer) =>
  healthBar = NullPaintable.getInstance()
  if Features.getInstance()\isFeature(GameFeatureFactory.getInstance().HEALTH_BARS)
    healthBar = HealthBar.new(buildingLayer, buildingLayer\getHealthInterface(), HealthBarTwodAnimation.new(buildingLayer, BasicHudFactory.getInstance().BOTTOMLEFT), -1)
  return healthBar
BuildingPropertiesFactory.getHashtable = =>
  return StdUtil.getInstance()\createHashtable()
BuildingPropertiesFactory.getTrackingEvent = (buildingLayer) =>
  return TrackingEvent.new(buildingLayer)
BuildingPropertiesFactory.instance_f = BuildingPropertiesFactory.new()
return BuildingPropertiesFactory

