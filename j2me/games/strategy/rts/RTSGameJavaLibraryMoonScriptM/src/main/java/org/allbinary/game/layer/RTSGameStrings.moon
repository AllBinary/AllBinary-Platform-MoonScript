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
RTSGameStrings = {}
package.loaded['org.allbinary.game.layer.RTSGameStrings'] = RTSGameStrings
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
RTSGameStrings.__index = RTSGameStrings
RTSGameStrings.className = 'RTSGameStrings'
RTSGameStrings.javaClassName = 'org.allbinary.game.layer.RTSGameStrings'
RTSGameStrings._init_fields = =>
  self.DRAG_TO_SPOT = 'Please Drag'
  self.NOT_YOURS = 'Not Yours'
  self.NEW_UNIT = 'New Unit'
  self.NEW_WAYPOINT = 'New Waypoint'
  self.BUILDING = 'Building'
  self.UPGRADE = 'Upgrading'
  self.DOWNGRADE = 'Downgrading'
  self.NO_MONEY = 'Not Enough Money'
  self.SPOT_TAKEN = 'Spot Taken'
  self.BUILDING_COLLISION = 'Building Collision'
  self.STRUCTURE_TO_CLOSE = 'Building To Close'
  self.MAP_EDGE = 'Map Edge'
  self.ROAD_COLLISION = 'Road Collision'
  self.SELECT_BUILD_SPOT = 'Select Build Spot'
  self.BUILD_ON_PATH = 'Not On Path'
  self.DRAGGABLE = 'Draggable'
  return
RTSGameStrings._jinit = (self) ->
  RTSGameStrings._init_fields(self)
  return self
RTSGameStrings.new = ->
  return RTSGameStrings._jinit(setmetatable({}, RTSGameStrings))
RTSGameStrings.getInstance = ->
  return RTSGameStrings.instance_f
RTSGameStrings.instance_f = RTSGameStrings.new()
return RTSGameStrings

