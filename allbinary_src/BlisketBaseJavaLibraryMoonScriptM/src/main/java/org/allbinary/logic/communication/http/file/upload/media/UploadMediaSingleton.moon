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
-- package org.allbinary.logic.communication.http.file.upload.media
UploadMediaSingleton = {}
package.loaded['org.allbinary.logic.communication.http.file.upload.media.UploadMediaSingleton'] = UploadMediaSingleton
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
Set = java_lazy('java.util.Set')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
MediaData = java_lazy('org.allbinary.logic.visual.media.MediaData')
MediaIOUtil = java_lazy('org.allbinary.logic.visual.media.MediaIOUtil')
MediaTypeData = java_lazy('org.allbinary.logic.visual.media.MediaTypeData')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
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
UploadMediaSingleton.__index = UploadMediaSingleton
UploadMediaSingleton.className = 'UploadMediaSingleton'
UploadMediaSingleton.javaClassName = 'org.allbinary.logic.communication.http.file.upload.media.UploadMediaSingleton'
UploadMediaSingleton._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  if self.readerFileTypesHashMap == nil
    self.readerFileTypesHashMap = nil
  if self.writerFileTypesHashMap == nil
    self.writerFileTypesHashMap = nil
  return
UploadMediaSingleton._jinit = (self) ->
  UploadMediaSingleton._init_fields(self)
  self.readerFileTypesHashMap = StdUtil.getInstance()\createHashMap()
  self.writerFileTypesHashMap = StdUtil.getInstance()\createHashMap()
  hashMap = MediaData.toHashMap()
  set = hashMap\keySet()
  mediaDataNameArray = set\toArray()
  size = (mediaDataNameArray.n or (#mediaDataNameArray))
  for index = 0, size - 1
    mediaDataName = mediaDataNameArray[index + 1]
    mediaData = hashMap\get(mediaDataName)
    self.readerFileTypesHashMap\put(mediaData\getName(), mediaData\getType())
  mediaIOUtil = MediaIOUtil.getInstance()
  RESIZABLE_MEDIA = MediaTypeData.getInstance().RESIZABLE_MEDIA
  readerFileTypes = mediaIOUtil\getReaderFormatNames()
  for index = 0, (readerFileTypes.n or (#readerFileTypes)) - 1
    self.readerFileTypesHashMap\put(readerFileTypes[index + 1], RESIZABLE_MEDIA)
  writerFileTypes = mediaIOUtil\getWriterFormatNames()
  for index = 0, (writerFileTypes.n or (#writerFileTypes)) - 1
    self.writerFileTypesHashMap\put(writerFileTypes[index + 1], RESIZABLE_MEDIA)
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().HTTPREQUEST)
    stringBuffer = StringMaker.new()
    stringBuffer\append('Supported Media Readers: ')
    stringBuffer\append(tostring(self.readerFileTypesHashMap))
    stringBuffer\append(' Writers: ')
    stringBuffer\append(tostring(self.writerFileTypesHashMap))
    self.logUtil\putF(tostring(stringBuffer), self, self.commonStrings.CONSTRUCTOR)
  return self
UploadMediaSingleton.new = (...) ->
  self = setmetatable({}, UploadMediaSingleton)
  UploadMediaSingleton._jinit(self, ...)
  return self
UploadMediaSingleton.getInstance = ->
  if rawequal(UploadMediaSingleton.uploadMedia, nil)
    UploadMediaSingleton.uploadMedia = UploadMediaSingleton.new()
  return UploadMediaSingleton.uploadMedia
UploadMediaSingleton.isReaderSupported = (mediaFileType) =>
  return self.readerFileTypesHashMap\containsKey(mediaFileType)
UploadMediaSingleton.isWriterSupported = (mediaFileType) =>
  return self.readerFileTypesHashMap\containsKey(mediaFileType)
UploadMediaSingleton.isSupported = (mediaFileType) =>
  return self\isReaderSupported(mediaFileType) and self\isWriterSupported(mediaFileType)
UploadMediaSingleton.isMedia_j2 = (mediaFileType, aMediaType) =>
  return self\isReaderMedia(mediaFileType, aMediaType) and self\isWriterMedia(mediaFileType, aMediaType)
UploadMediaSingleton.isReaderMedia = (mediaFileType, aMediaType) =>
  return self\isMedia(mediaFileType, aMediaType, self.readerFileTypesHashMap)
UploadMediaSingleton.isWriterMedia = (mediaFileType, aMediaType) =>
  return self\isMedia(mediaFileType, aMediaType, self.writerFileTypesHashMap)
UploadMediaSingleton.isMedia_j3 = (mediaFileType, aMediaType, hashMap) =>
  if hashMap\containsKey(mediaFileType)
    mediaType = hashMap\get(mediaFileType)
    if rawequal(((mediaType < aMediaType and (-1)) or (mediaType > aMediaType and 1) or 0), 0)
      return true
    else
      return false
  else
    return false
  return
UploadMediaSingleton.isMedia = (...) =>
  count = select('#', ...)
  if count == 2
    return self\isMedia_j2(...)
  if count == 3
    return self\isMedia_j3(...)
  error('No method isMedia takes ' .. count .. ' arguments')
  return
UploadMediaSingleton.isMedia__jdispatcher = UploadMediaSingleton.isMedia
UploadMediaSingleton.uploadMedia = nil
return UploadMediaSingleton

