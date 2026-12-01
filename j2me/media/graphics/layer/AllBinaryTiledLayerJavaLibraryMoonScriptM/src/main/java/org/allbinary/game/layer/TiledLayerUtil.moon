-- 
-- AllBinary Open License Version 1
-- Copyright (c) 2006 AllBinary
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
TiledLayerUtil = {}
package.loaded['org.allbinary.game.layer.TiledLayerUtil'] = TiledLayerUtil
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
AllBinaryTiledLayer = java_lazy('org.allbinary.game.layer.AllBinaryTiledLayer')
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
TiledLayerUtil.__index = TiledLayerUtil
TiledLayerUtil.className = 'TiledLayerUtil'
TiledLayerUtil.javaClassName = 'org.allbinary.game.layer.TiledLayerUtil'
TiledLayerUtil._jinit = (self) ->
  return self
TiledLayerUtil.new = ->
  return TiledLayerUtil._jinit(setmetatable({}, TiledLayerUtil))
TiledLayerUtil.getInstance = ->
  return TiledLayerUtil.instance_f
TiledLayerUtil.keepOnBorderdMapX = (terrainTiledLayer, x, width, mapBorderBufferWidth) =>
  newX = x
  maxRight = terrainTiledLayer\getWidth() - width - mapBorderBufferWidth
  if x + width > maxRight
    newX = maxRight
  if x < mapBorderBufferWidth
    newX = mapBorderBufferWidth
  return newX
TiledLayerUtil.keepOnBorderdMapY = (terrainTiledLayer, y, height, mapBorderBufferHeight) =>
  newY = y
  maxBottom = terrainTiledLayer\getHeight() - height - mapBorderBufferHeight
  if y + height > maxBottom
    newY = maxBottom
  if y < mapBorderBufferHeight
    newY = mapBorderBufferHeight
  return newY
TiledLayerUtil.keepOnMapX = (terrainTiledLayer, x, width) =>
  newX = x
  maxRight = terrainTiledLayer\getWidth() - width
  if x >= maxRight
    newX = maxRight
  if x < 0
    newX = 0
  return newX
TiledLayerUtil.keepOnMapY = (terrainTiledLayer, y, height) =>
  newY = y
  maxBottom = terrainTiledLayer\getHeight() - height
  if y >= maxBottom
    newY = maxBottom
  if y < 0
    newY = 0
  return newY
TiledLayerUtil.instance_f = TiledLayerUtil.new()
return TiledLayerUtil

