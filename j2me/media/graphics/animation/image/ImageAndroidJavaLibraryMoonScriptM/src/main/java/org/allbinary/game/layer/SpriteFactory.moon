-- 
-- AllBinary Open License Version 1
-- Copyright (c) 2022 AllBinary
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
SpriteFactory = {}
package.loaded['org.allbinary.game.layer.SpriteFactory'] = SpriteFactory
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
Image = java_lazy('javax.microedition.lcdui.Image')
Sprite = java_lazy('javax.microedition.lcdui.game.Sprite')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
SpriteFactoryInterface = require('org.allbinary.game.layer.SpriteFactoryInterface')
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
SpriteFactory.__index = SpriteFactory
SpriteFactory.className = 'SpriteFactory'
SpriteFactory.javaClassName = 'org.allbinary.game.layer.SpriteFactory'
SpriteFactory.java_implements = ' SpriteFactoryInterface '
SpriteFactory.java_interfaces = ->
  return {SpriteFactoryInterface}
SpriteFactory._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  return
SpriteFactory._jinit = (self) ->
  SpriteFactory._init_fields(self)
  return self
SpriteFactory.new = ->
  return SpriteFactory._jinit(setmetatable({}, SpriteFactory))
SpriteFactory.getInstance = ->
  return SpriteFactory.instance_f
SpriteFactory.createSprite = (image, frameWidth, frameHeight) =>
  return Sprite.new(image, frameWidth, frameHeight, image\getWidth() / frameWidth, image\getHeight() / frameHeight)
SpriteFactory.instance_f = SpriteFactory.new()
return SpriteFactory

