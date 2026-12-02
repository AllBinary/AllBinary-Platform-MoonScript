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
-- package org.allbinary.media.image
ImageWaitCompleteUtil = {}
package.loaded['org.allbinary.media.image.ImageWaitCompleteUtil'] = ImageWaitCompleteUtil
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
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
PreLogUtil = java_lazy('org.allbinary.logic.communication.log.PreLogUtil')
TimeDelayHelper = java_lazy('org.allbinary.time.TimeDelayHelper')
ABHashtable = java_lazy('org.allbinary.util.ABHashtable')
HashtableUtil = java_lazy('org.allbinary.util.HashtableUtil')
PlaynImage = java_lazy('org.microemu.device.playn.PlaynImage')
CoreImage = java_lazy('playn.core.CoreImage')
ImageCompleteUtil = require('org.allbinary.media.image.ImageCompleteUtil')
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
ImageWaitCompleteUtil.__index = ImageWaitCompleteUtil
ImageWaitCompleteUtil.className = 'ImageWaitCompleteUtil'
ImageWaitCompleteUtil.javaClassName = 'org.allbinary.media.image.ImageWaitCompleteUtil'
setmetatable(ImageWaitCompleteUtil, {__index: ImageCompleteUtil})
ImageWaitCompleteUtil._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.timeDelayHelper = TimeDelayHelper.new(18000)
  self.allTimeDelayHelper = TimeDelayHelper.new(120000)
  return
ImageWaitCompleteUtil._jinit = (self) ->
  java_super_init(ImageCompleteUtil, self)
  ImageWaitCompleteUtil._init_fields(self)
  return self
ImageWaitCompleteUtil.new = (...) ->
  self = setmetatable({}, ImageWaitCompleteUtil)
  ImageWaitCompleteUtil._jinit(self, ...)
  return self
ImageWaitCompleteUtil.waitForImage = (image, name) =>
  self.timeDelayHelper\setStartTimeTNT()
  self\waitForATime(image, name, self.timeDelayHelper)
  return
do
  jm_fn_4 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Image')) and (java_a2 == nil or type(java_a2) == 'string')
  java_overload(ImageWaitCompleteUtil, 'waitForImage', 2, jm_fn_4)
ImageWaitCompleteUtil.handleTimeout = (name) =>
  if self.timeDelayHelper\isTimeTNT()
    error(require('java.lang.Exception').new(require('allbinary_java').to_string('isReady: Timeout Waiting or GameHtmlHasLoadedResourcesProcessor does not have this Image: ') .. require('allbinary_java').to_string(name)), 0)
  return
do
  jm_fn_5 = (java_a1) ->
    return true and (java_a1 == nil or type(java_a1) == 'string')
  java_overload(ImageWaitCompleteUtil, 'handleTimeout', 1, jm_fn_5)
ImageWaitCompleteUtil.waitForATime = (image, name, timeDelayHelper) =>
  playnImage = image
  playnCoreImage = playnImage\getImage()
  while (not (playnCoreImage\isReady())) or playnCoreImage\width() + playnCoreImage\height() <= 0
    if timeDelayHelper\isTimeTNT()
      error(require('java.lang.Exception').new(require('allbinary_java').to_string('waitFor: Timeout Waiting or GameHtmlHasLoadedResourcesProcessor does not have this Image: ') .. require('allbinary_java').to_string(name)), 0)
  if not (image\isReady())
    image\init(image\getImage())
  return
do
  jm_fn_6 = (java_a1, java_a2, java_a3) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Image')) and (java_a2 == nil or type(java_a2) == 'string') and (java_a3 == nil or java_is(java_a3, 'TimeDelayHelper'))
  java_overload(ImageWaitCompleteUtil, 'waitForATime', 3, jm_fn_6)
ImageWaitCompleteUtil.waitForAll = =>
  self.allTimeDelayHelper\setStartTimeTNT()
  hashtable = GameFeatureImageCacheFactory.getInstance()\getHashtableP()
  objectArray = HashtableUtil.getInstance()\getKeysAsArray(hashtable)
  size = (objectArray.n or (#objectArray))
  PreLogUtil.put(require('allbinary_java').to_string('Image Total: ') .. require('allbinary_java').to_string(size), self, 'waitForAll')
  for index = 0, size - 1
    self\waitForATime(hashtable\get(objectArray[index + 1]), objectArray[index + 1], self.allTimeDelayHelper)
  return
java_overload(ImageWaitCompleteUtil, 'waitForAll', 0)
return ImageWaitCompleteUtil

