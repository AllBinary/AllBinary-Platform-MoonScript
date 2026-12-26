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
  local module
  jm_fn_1 = (_, key) ->
    module = module or require(name)
    return module[key]
  jm_fn_2 = (_, key, value) ->
    module = module or require(name)
    module[key] = value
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
java_fmod = math.fmod
local java_div_zero
java_div_zero = ->
  error(require('java.lang.ArithmeticException').new('/ by zero'), 0)
  return
local java_idiv
java_idiv = (a, b) ->
  if b == 0
    java_div_zero()
  q = a // b
  if q < 0 and q * b != a
    q = q + 1
  if q == 0x80000000
    return -0x80000000
  return q | 0
local java_ldiv
java_ldiv = (a, b) ->
  if b == 0
    java_div_zero()
  q = a // b
  if q < 0 and q * b != a
    q = q + 1
  return q | 0
local java_irem
java_irem = (a, b) ->
  if b == 0
    java_div_zero()
  return java_fmod(a, b)
local java_div
java_div = (a, b) ->
  if math.type(a) == 'integer' and math.type(b) == 'integer'
    if b == 0
      java_div_zero()
    q = a // b
    if q < 0 and q * b != a
      q = q + 1
    return q
  return a / b
local java_rem
java_rem = (a, b) ->
  if b == 0 and math.type(a) == 'integer' and math.type(b) == 'integer'
    java_div_zero()
  return java_fmod(a, b)
local java_lsar
java_lsar = (a, n) ->
  n = n & 63
  if n == 63
    if a < 0
      return -1
    return 0
  return a // (1 << n)
local java_int
java_int = (value) ->
  if math.type(value) == 'integer'
    return (value + 0x80000000 & 0xFFFFFFFF) - 0x80000000
  if type(value) == 'string'
    ok, code = pcall(utf8.codepoint, value)
    if ok and code != nil
      return code
    return string.byte(value) or 0
  if value != value
    return 0
  if value >= 2147483647
    return 2147483647
  if value <= (-2147483648)
    return -2147483648
  if value < 0
    return (-((-value) // 1)) | 0
  return (value // 1) | 0
local java_long
java_long = (value) ->
  if math.type(value) == 'integer'
    return value
  if type(value) == 'string'
    return java_int(value)
  if value != value
    return 0
  if value >= 9.2233720368547758e18
    return math.maxinteger
  if value <= (-9.2233720368547758e18)
    return math.mininteger
  if value < 0
    return (-((-value) // 1)) | 0
  return (value // 1) | 0
UploadMediaSingleton.__index = UploadMediaSingleton
UploadMediaSingleton.className = 'UploadMediaSingleton'
UploadMediaSingleton.javaClassName = 'org.allbinary.logic.communication.http.file.upload.media.UploadMediaSingleton'
UploadMediaSingleton._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  if self.readerFileTypesHashMap_pUploadMediaSingleton == nil
    self.readerFileTypesHashMap_pUploadMediaSingleton = nil
  if self.writerFileTypesHashMap_pUploadMediaSingleton == nil
    self.writerFileTypesHashMap_pUploadMediaSingleton = nil
  return
UploadMediaSingleton._jinit = (self) ->
  UploadMediaSingleton._init_fields(self)
  self.readerFileTypesHashMap_pUploadMediaSingleton = StdUtil.getInstance()\createHashMap()
  self.writerFileTypesHashMap_pUploadMediaSingleton = StdUtil.getInstance()\createHashMap()
  hashMap = MediaData.toHashMap()
  set = hashMap\keySet()
  mediaDataNameArray = set\toArray()
  size = (mediaDataNameArray.n or (#mediaDataNameArray))
  for index = 0, size - 1
    mediaDataName = mediaDataNameArray[index + 1]
    mediaData = hashMap\get(mediaDataName)
    self.readerFileTypesHashMap_pUploadMediaSingleton\put(mediaData\getName(), mediaData\getType())
  mediaIOUtil = MediaIOUtil.getInstance()
  RESIZABLE_MEDIA = MediaTypeData.getInstance().RESIZABLE_MEDIA
  readerFileTypes = mediaIOUtil\getReaderFormatNames()
  for index = 0, (readerFileTypes.n or (#readerFileTypes)) - 1
    self.readerFileTypesHashMap_pUploadMediaSingleton\put(readerFileTypes[index + 1], RESIZABLE_MEDIA)
  writerFileTypes = mediaIOUtil\getWriterFormatNames()
  for index = 0, (writerFileTypes.n or (#writerFileTypes)) - 1
    self.writerFileTypesHashMap_pUploadMediaSingleton\put(writerFileTypes[index + 1], RESIZABLE_MEDIA)
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().HTTPREQUEST)
    stringBuffer = StringMaker.new()
    stringBuffer\append('Supported Media Readers: ')
    stringBuffer\append(require('allbinary_java').to_string(self.readerFileTypesHashMap_pUploadMediaSingleton))
    stringBuffer\append(' Writers: ')
    stringBuffer\append(require('allbinary_java').to_string(self.writerFileTypesHashMap_pUploadMediaSingleton))
    self.logUtil\putF(require('allbinary_java').to_string(stringBuffer), self, self.commonStrings.CONSTRUCTOR)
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
  return self.readerFileTypesHashMap_pUploadMediaSingleton\containsKey(mediaFileType)
UploadMediaSingleton.isWriterSupported = (mediaFileType) =>
  return self.readerFileTypesHashMap_pUploadMediaSingleton\containsKey(mediaFileType)
UploadMediaSingleton.isSupported = (mediaFileType) =>
  return self\isReaderSupported(mediaFileType) and self\isWriterSupported(mediaFileType)
UploadMediaSingleton.isMedia_j2 = (mediaFileType, aMediaType) =>
  return self\isReaderMedia(mediaFileType, aMediaType) and self\isWriterMedia(mediaFileType, aMediaType)
UploadMediaSingleton.isReaderMedia = (mediaFileType, aMediaType) =>
  return self\isMedia(mediaFileType, aMediaType, self.readerFileTypesHashMap_pUploadMediaSingleton)
UploadMediaSingleton.isWriterMedia = (mediaFileType, aMediaType) =>
  return self\isMedia(mediaFileType, aMediaType, self.writerFileTypesHashMap_pUploadMediaSingleton)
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

