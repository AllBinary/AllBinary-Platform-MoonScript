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
GameFeatureImageCacheFactory = java_lazy('org.allbinary.image.GameFeatureImageCacheFactory')
PreLogUtil = java_lazy('org.allbinary.logic.communication.log.PreLogUtil')
TimeDelayHelper = java_lazy('org.allbinary.time.TimeDelayHelper')
HashtableUtil = java_lazy('org.allbinary.util.HashtableUtil')
PlaynImage = java_lazy('org.microemu.device.playn.PlaynImage')
local java_exception
java_exception = (className, message, cause) ->
  if cause == nil and type(message) == 'table'
    cause = message
    message = tostring(message)
  exception = {className: className, message: message, cause: cause}
  exception.getMessage = =>
    return self.message
  exception.getCause = =>
    return self.cause
  exception.printStackTrace = =>
    print(debug.traceback(tostring(self)))
    return
  jm_fn_3 = (self) ->
    if self.message != nil
      return tostring(self.message)
    return self.className
  return setmetatable(exception, {__tostring: jm_fn_3})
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
  self.timeDelayHelper = TimeDelayHelper.new(18000)
  self.allTimeDelayHelper = TimeDelayHelper.new(120000)
  return
ImageCompleteUtil._jinit = (self) ->
  ImageCompleteUtil._init_fields(self)
  return self
ImageCompleteUtil.new = ->
  return ImageCompleteUtil._jinit(setmetatable({}, ImageCompleteUtil))
ImageCompleteUtil.getInstance = ->
  return ImageCompleteUtil.instance_f
ImageCompleteUtil.waitForImage = (image, name) =>
  self.timeDelayHelper\setStartTime()
  self\waitForATime(image, name, self.timeDelayHelper)
  return
ImageCompleteUtil.isReady = (image, name, timeDelayHelper) =>
  playnImage = image
  if (not (playnImage\getImage()\isReady())) and rawequal(playnImage\getImage()\width() + playnImage\getImage()\height(), 0)
    if timeDelayHelper\isTime()
      error(require('java.lang.Exception').new(require('allbinary_java').to_string('isReady: Timeout Waiting or GameHtmlHasLoadedResourcesProcessor does not have this Image: ') .. require('allbinary_java').to_string(name)), 0)
    return false
  return true
ImageCompleteUtil.waitForATime = (image, name, timeDelayHelper) =>
  playnImage = image
  while (not (playnImage\getImage()\isReady())) and rawequal(playnImage\getImage()\width() + playnImage\getImage()\height(), 0)
    if timeDelayHelper\isTime()
      error(require('java.lang.Exception').new(require('allbinary_java').to_string('waitFor: Timeout Waiting or GameHtmlHasLoadedResourcesProcessor does not have this Image: ') .. require('allbinary_java').to_string(name)), 0)
  return
ImageCompleteUtil.waitForAll = =>
  self.allTimeDelayHelper\setStartTime()
  hashtable = GameFeatureImageCacheFactory.getInstance()\getHashtable()
  objectArray = HashtableUtil.getInstance()\getKeysAsArray(hashtable)
  size = (objectArray.n or (#objectArray))
  PreLogUtil.put(require('allbinary_java').to_string('Total: ') .. require('allbinary_java').to_string(size), self, 'waitForAll')
  for index = 0, size - 1
    self\waitForATime(hashtable\get(objectArray[index + 1]), objectArray[index + 1], self.allTimeDelayHelper)
  return
ImageCompleteUtil.instance_f = ImageCompleteUtil.new()
return ImageCompleteUtil

