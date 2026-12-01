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
-- package org.allbinary.logic.visual.media
MediaData = {}
package.loaded['org.allbinary.logic.visual.media.MediaData'] = MediaData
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
HashMap = java_lazy('java.util.HashMap')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
MediaDataFactory = java_lazy('org.allbinary.logic.visual.media.MediaDataFactory')
MediaTypeData = java_lazy('org.allbinary.logic.visual.media.MediaTypeData')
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
MediaData.__index = MediaData
MediaData.className = 'MediaData'
MediaData.javaClassName = 'org.allbinary.logic.visual.media.MediaData'
MediaData._init_fields = =>
  if self.name_f == nil
    self.name_f = nil
  if self.type == nil
    self.type = nil
  if self.extension == nil
    self.extension = nil
  return
MediaData._jinit = (self, a_Name) ->
  MediaData._init_fields(self)
  self.name_f = a_Name
  self.extension = require('allbinary_java').to_string('.') .. require('allbinary_java').to_string(self.name_f)
  self.type = MediaTypeData.getInstance().NOT_RESIZABLE_MEDIA
  MediaData.hashMap\put(a_Name, self)
  return self
MediaData.new = (...) ->
  self = setmetatable({}, MediaData)
  MediaData._jinit(self, ...)
  return self
MediaData.getName = =>
  return self.name_f
MediaData.getType = =>
  return self.type
MediaData.getExtension = =>
  return self.extension
MediaData.isConvertableTo = (mediaData) =>
  if rawequal(self, MediaDataFactory.getInstance().GIF) and rawequal(mediaData, MediaDataFactory.getInstance().JPG)
    return true
  return false
MediaData.toString = =>
  return self\getName()
MediaData.__tostring = (self) ->
  return self\toString()
MediaData.get = (a_Name) ->
  mediaData = MediaData.hashMap\get(a_Name)
  if not rawequal(mediaData, nil)
    return mediaData
  else
    error(require('java.lang.Exception').new('No Such MediaData'), 0)
  return
MediaData.getDefault = ->
  return MediaDataFactory.getInstance().JPG
MediaData.toHashMap = ->
  return MediaData.hashMap
MediaData.hashMap = StdUtil.getInstance()\createHashMap()
return MediaData

