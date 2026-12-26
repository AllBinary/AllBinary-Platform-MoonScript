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
-- package org.allbinary.media.image.comparison
ComparisonImageInputOutput = {}
package.loaded['org.allbinary.media.image.comparison.ComparisonImageInputOutput'] = ComparisonImageInputOutput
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
BufferedImage = java_lazy('java.awt.image.BufferedImage')
ImageOutputData = java_lazy('org.allbinary.input.automation.ImageOutputData')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
LongUtil = java_lazy('org.allbinary.logic.java.number.LongUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
AutomaticCacheInterface = java_lazy('org.allbinary.logic.util.cache.AutomaticCacheInterface')
MediaDataFactory = java_lazy('org.allbinary.logic.visual.media.MediaDataFactory')
ImagePersistanceUtil = java_lazy('org.allbinary.media.image.ImagePersistanceUtil')
BufferedImageCacheable = java_lazy('org.allbinary.media.image.cache.BufferedImageCacheable')
ImageIOInterface = java_lazy('org.allbinary.media.image.io.ImageIOInterface')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
ChangedPixelsUtil = java_lazy('org.allbinary.media.image.comparison.ChangedPixelsUtil')
ImageComparisonResult = java_lazy('org.allbinary.media.image.comparison.ImageComparisonResult')
ImageComparisonResultCacheSingleton = java_lazy('org.allbinary.media.image.comparison.ImageComparisonResultCacheSingleton')
ImageComparisonResultFrameCacheable = java_lazy('org.allbinary.media.image.comparison.ImageComparisonResultFrameCacheable')
local java_new_array
java_new_array = (default, size, ...) ->
  array = {n: size}
  if select('#', ...) > 0
    for index = 1, size
      array[index] = java_new_array(default, ...)
  else
    for index = 1, size
      array[index] = default
  return array
local java_typed_array
java_typed_array = (code, array) ->
  array.jt = code
  return array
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
ComparisonImageInputOutput.__index = ComparisonImageInputOutput
ComparisonImageInputOutput.className = 'ComparisonImageInputOutput'
ComparisonImageInputOutput.javaClassName = 'org.allbinary.media.image.comparison.ComparisonImageInputOutput'
ComparisonImageInputOutput.java_implements = ' ImageIOInterface '
ComparisonImageInputOutput.java_interfaces = ->
  return {ImageIOInterface}
ComparisonImageInputOutput._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  return
ComparisonImageInputOutput._jinit = (self) ->
  ComparisonImageInputOutput._init_fields(self)
  return self
ComparisonImageInputOutput.new = (...) ->
  self = setmetatable({}, ComparisonImageInputOutput)
  ComparisonImageInputOutput._jinit(self, ...)
  return self
ComparisonImageInputOutput.save_j1 = (frame) =>
  commonStrings = CommonStrings.getInstance()
  if frame > 0
    imageComparisonResultFrameCacheable = (ImageComparisonResultCacheSingleton.getInstance())\get(frame)
    if not rawequal(imageComparisonResultFrameCacheable, nil)
      imageComparisonResult = imageComparisonResultFrameCacheable\getImageComparisonResult()
      self\save(imageComparisonResult, imageComparisonResultFrameCacheable\getFrame())
    else
      self.logUtil\putF('Comparison Results Not Available for Output: ' .. require('allbinary_java').to_string(frame), self, commonStrings.SAVE)
  else
    self.logUtil\putF('No Comparison Results: for first frame: ' .. require('allbinary_java').to_string(frame), self, commonStrings.SAVE)
  return
ComparisonImageInputOutput.save_j2 = (imageComparisonResult, frame) =>
  commonStrings = CommonStrings.getInstance()
  filePathStringBuffer = StringMaker.new()
  filePathStringBuffer\append(ImageOutputData.SAVE_PATH)
  filePathStringBuffer\append(LongUtil.fillIn(require('allbinary_java').to_string(frame)))
  filePathStringBuffer\append(ComparisonImageInputOutput.ROOT_NAME)
  filePathStringBuffer1 = StringMaker.new()
  filePathStringBuffer1\append(require('allbinary_java').to_string(filePathStringBuffer))
  filePathStringBuffer1\append('_1')
  filePathStringBuffer1\append(MediaDataFactory.getInstance().JPG\getExtension())
  filePath1 = require('allbinary_java').to_string(filePathStringBuffer1)
  filePathStringBuffer2 = StringMaker.new()
  filePathStringBuffer2\append(require('allbinary_java').to_string(filePathStringBuffer))
  filePathStringBuffer2\append('_2')
  filePathStringBuffer2\append(MediaDataFactory.getInstance().JPG\getExtension())
  filePath2 = require('allbinary_java').to_string(filePathStringBuffer2)
  bufferedImageCacheables = ChangedPixelsUtil.generateBufferedImageChacheables(imageComparisonResult)
  self.logUtil\putF('Comparison Image File Path 1: ' .. require('allbinary_java').to_string(filePath1), self, commonStrings.SAVE)
  self.logUtil\putF('Comparison Image File Path 2: ' .. require('allbinary_java').to_string(filePath2), self, commonStrings.SAVE)
  bufferedImageArray = java_new_array(nil, 2)
  bufferedImageArray[1] = bufferedImageCacheables[1]\getBufferedImage()
  bufferedImageArray[2] = bufferedImageCacheables[2]\getBufferedImage()
  imagePersistanceUtil = ImagePersistanceUtil.getInstance()
  imagePersistanceUtil\saveWithImageIO(filePath1, bufferedImageArray[1])
  imagePersistanceUtil\saveWithImageIO(filePath2, bufferedImageArray[2])
  return
ComparisonImageInputOutput.save = (...) =>
  count = select('#', ...)
  if count == 1
    return self\save_j1(...)
  if count == 2
    return self\save_j2(...)
  error('No method save takes ' .. count .. ' arguments')
  return
ComparisonImageInputOutput.save__jdispatcher = ComparisonImageInputOutput.save
ComparisonImageInputOutput.ROOT_NAME = '_Changed_'
return ComparisonImageInputOutput

