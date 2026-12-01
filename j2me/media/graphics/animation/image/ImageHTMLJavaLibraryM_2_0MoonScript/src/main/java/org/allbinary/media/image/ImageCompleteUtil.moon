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
-- package org.allbinary.media.image
ImageCompleteUtil = {}
package.loaded['org.allbinary.media.image.ImageCompleteUtil'] = ImageCompleteUtil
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
PreLogUtil = java_lazy('org.allbinary.logic.communication.log.PreLogUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
TimeDelayHelper = java_lazy('org.allbinary.time.TimeDelayHelper')
PlaynImage = java_lazy('org.microemu.device.playn.PlaynImage')
CoreImage = java_lazy('playn.core.CoreImage')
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
ImageCompleteUtil.__index = ImageCompleteUtil
ImageCompleteUtil.className = 'ImageCompleteUtil'
ImageCompleteUtil.javaClassName = 'org.allbinary.media.image.ImageCompleteUtil'
ImageCompleteUtil._init_fields = =>
  self.ISREADY = 'isReady'
  self.COMPLETE = 'Image loading complete for: '
  return
ImageCompleteUtil._jinit = (self) ->
  ImageCompleteUtil._init_fields(self)
  return self
ImageCompleteUtil.new = ->
  return ImageCompleteUtil._jinit(setmetatable({}, ImageCompleteUtil))
ImageCompleteUtil.getInstance = ->
  return ImageCompleteUtil.instance_f
ImageCompleteUtil.waitForImage = (image, name) =>
  return
ImageCompleteUtil.isReady = (image, name, timeDelayHelper) =>
  playnImage = image
  playnCoreImage = playnImage\getImage()
  if (not (playnCoreImage\isReady())) or playnCoreImage\width() + playnCoreImage\height() <= 0
    self\handleTimeout(name)
    return false
  if not (image\isReady())
    image\init(image\getImage())
    if not (image\isReady())
      PreLogUtil.put(require('allbinary_java').to_string('Waiting for Not Ready Image: ') .. require('allbinary_java').to_string(image\getName()), self, self.ISREADY)
  commonStrings = CommonStrings.getInstance()
  PreLogUtil.put(require('allbinary_java').to_string(self.COMPLETE) .. require('allbinary_java').to_string(image\getName()), self, commonStrings.SUCCESS)
  return true
ImageCompleteUtil.handleTimeout = (name) =>
  return
ImageCompleteUtil.waitForAll = =>
  return
ImageCompleteUtil.instance_f = ImageCompleteUtil.new()
return ImageCompleteUtil

