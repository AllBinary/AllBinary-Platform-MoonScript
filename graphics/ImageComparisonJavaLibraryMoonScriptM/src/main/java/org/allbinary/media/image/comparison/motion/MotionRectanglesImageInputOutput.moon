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
-- package org.allbinary.media.image.comparison.motion
MotionRectanglesImageInputOutput = {}
package.loaded['org.allbinary.media.image.comparison.motion.MotionRectanglesImageInputOutput'] = MotionRectanglesImageInputOutput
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
Graphics = java_lazy('java.awt.Graphics')
Rectangle = java_lazy('java.awt.Rectangle')
Color = java_lazy('java.awt.Color')
BufferedImage = java_lazy('java.awt.image.BufferedImage')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
ImageOutputData = java_lazy('org.allbinary.input.automation.ImageOutputData')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
LongUtil = java_lazy('org.allbinary.logic.java.number.LongUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
AutomaticCacheInterface = java_lazy('org.allbinary.logic.util.cache.AutomaticCacheInterface')
PoolInterface = java_lazy('org.allbinary.logic.util.cache.PoolInterface')
MediaDataFactory = java_lazy('org.allbinary.logic.visual.media.MediaDataFactory')
ImagePersistanceUtil = java_lazy('org.allbinary.media.image.ImagePersistanceUtil')
BufferedImageCacheable = java_lazy('org.allbinary.media.image.cache.BufferedImageCacheable')
BufferedImageInfo = java_lazy('org.allbinary.media.image.cache.BufferedImageInfo')
BufferedImageInfoFactory = java_lazy('org.allbinary.media.image.cache.BufferedImageInfoFactory')
BufferedImagePoolSingleton = java_lazy('org.allbinary.media.image.cache.BufferedImagePoolSingleton')
ImageComparisonResult = java_lazy('org.allbinary.media.image.comparison.ImageComparisonResult')
ImageIOInterface = java_lazy('org.allbinary.media.image.io.ImageIOInterface')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
AllMotionRectanglesResultsCacheSingleton = java_lazy('org.allbinary.media.image.comparison.motion.AllMotionRectanglesResultsCacheSingleton')
ConsolidatedMotionRectanglesResultsCacheSingleton = java_lazy('org.allbinary.media.image.comparison.motion.ConsolidatedMotionRectanglesResultsCacheSingleton')
ConstrainedMotionRectanglesResultsCacheSingleton = java_lazy('org.allbinary.media.image.comparison.motion.ConstrainedMotionRectanglesResultsCacheSingleton')
MotionRectangle = java_lazy('org.allbinary.media.image.comparison.motion.MotionRectangle')
MotionRectangles = java_lazy('org.allbinary.media.image.comparison.motion.MotionRectangles')
MotionRectanglesResultsFrameCacheable = java_lazy('org.allbinary.media.image.comparison.motion.MotionRectanglesResultsFrameCacheable')
local java_new_array
java_new_array = (default, size, ...) ->
  array = {n: size}
  for index = 1, size
    if select('#', ...) > 0
      array[index] = java_new_array(default, ...)
    else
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
MotionRectanglesImageInputOutput.__index = MotionRectanglesImageInputOutput
MotionRectanglesImageInputOutput.className = 'MotionRectanglesImageInputOutput'
MotionRectanglesImageInputOutput.javaClassName = 'org.allbinary.media.image.comparison.motion.MotionRectanglesImageInputOutput'
MotionRectanglesImageInputOutput.java_implements = ' ImageIOInterface '
MotionRectanglesImageInputOutput.java_interfaces = ->
  return {ImageIOInterface}
MotionRectanglesImageInputOutput._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.NUMBER_OF_IMAGES = 1
  return
MotionRectanglesImageInputOutput._jinit = (self) ->
  MotionRectanglesImageInputOutput._init_fields(self)
  return self
MotionRectanglesImageInputOutput.new = (...) ->
  self = setmetatable({}, MotionRectanglesImageInputOutput)
  MotionRectanglesImageInputOutput._jinit(self, ...)
  return self
MotionRectanglesImageInputOutput.save_j1 = (frame) =>
  commonStrings = CommonStrings.getInstance()
  motionRectanglesResultsFrameCacheable = (AllMotionRectanglesResultsCacheSingleton.getInstance())\get(frame)
  if not rawequal(motionRectanglesResultsFrameCacheable, nil)
    motionRectangles = motionRectanglesResultsFrameCacheable\getMotionRectangles()
    self\save(motionRectangles, frame)
    motionRectanglesResultsFrameCacheable = (ConsolidatedMotionRectanglesResultsCacheSingleton.getInstance())\get(frame)
    motionRectangles = motionRectanglesResultsFrameCacheable\getMotionRectangles()
    self\save(motionRectangles, frame)
    motionRectanglesResultsFrameCacheable = (ConstrainedMotionRectanglesResultsCacheSingleton.getInstance())\get(frame)
    motionRectangles = motionRectanglesResultsFrameCacheable\getMotionRectangles()
    self\save(motionRectangles, frame)
  else
    self.logUtil\putF(require('allbinary_java').to_string('No Motion Rectangle Results for Frame: ') .. require('allbinary_java').to_string(frame), self, commonStrings.SAVE)
  return
MotionRectanglesImageInputOutput.save_j2 = (motionRectangles, frame) =>
  commonStrings = CommonStrings.getInstance()
  filePathStringBuffer = StringMaker.new()
  filePathStringBuffer\append(ImageOutputData.SAVE_PATH)
  filePathStringBuffer\append(LongUtil.fillIn(tostring(frame)))
  filePathStringBuffer\append('_')
  filePathStringBuffer\append(motionRectangles\getName())
  filePathStringBuffer1 = StringMaker.new()
  filePathStringBuffer1\append(tostring(filePathStringBuffer))
  filePathStringBuffer1\append('_1')
  filePathStringBuffer1\append(MediaDataFactory.getInstance().JPG\getExtension())
  filePathStringBuffer2 = StringMaker.new()
  filePathStringBuffer2\append(tostring(filePathStringBuffer))
  filePathStringBuffer2\append('_2')
  filePathStringBuffer2\append(MediaDataFactory.getInstance().JPG\getExtension())
  filePathStringBuffer3 = StringMaker.new()
  filePathStringBuffer3\append(tostring(filePathStringBuffer))
  filePathStringBuffer3\append(MediaDataFactory.getInstance().JPG\getExtension())
  self.logUtil\putF(require('allbinary_java').to_string('Motion Image File Path 1: ') .. require('allbinary_java').to_string(tostring(filePathStringBuffer1)), self, commonStrings.SAVE)
  self.logUtil\putF(require('allbinary_java').to_string('Motion Image File Path 2: ') .. require('allbinary_java').to_string(tostring(filePathStringBuffer2)), self, commonStrings.SAVE)
  self.logUtil\putF(require('allbinary_java').to_string('Motion Image File Path 2: ') .. require('allbinary_java').to_string(tostring(filePathStringBuffer3)), self, commonStrings.SAVE)
  bufferedImageCacheables = java_new_array(nil, self.NUMBER_OF_IMAGES)
  imageComparisonInfo = motionRectangles\getImageComparisonResult()
  originalBufferedImage = imageComparisonInfo\getBufferedImages()[1]
  bufferedImageInfo = BufferedImageInfoFactory.getInstance(imageComparisonInfo.imageWidth, imageComparisonInfo.imageHeight, originalBufferedImage\getType())
  poolInterface = BufferedImagePoolSingleton.getInstance()
  for index = 0, self.NUMBER_OF_IMAGES - 1
    bufferedImageCacheables[index + 1] = poolInterface\remove(bufferedImageInfo)
  bufferedImageCacheables[1]\getBufferedImage()\setData(imageComparisonInfo\getBufferedImages()[2]\getData())
  if self.NUMBER_OF_IMAGES > 1
    bufferedImageCacheables[2]\getBufferedImage()\setData(imageComparisonInfo\getBufferedImages()[2]\getData())
  bufferedImageGraphicsArray = nil
  bufferedImageGraphicsArray = java_new_array(nil, self.NUMBER_OF_IMAGES)
  for index = 0, self.NUMBER_OF_IMAGES - 1
    bufferedImageGraphicsArray[index + 1] = bufferedImageCacheables[index + 1]\getBufferedImage()\getGraphics()
  rectangelList = motionRectangles\getVector()
  size = rectangelList\size()
  for index2 = 0, size - 1
    motionRectangle = rectangelList\get(index2)
    rectangle = motionRectangle\getRectangle()
    for index = 0, self.NUMBER_OF_IMAGES - 1
      bufferedImageGraphicsArray[index + 1]\setColor(Color.ORANGE)
      bufferedImageGraphicsArray[index + 1]\drawRect(rectangle.x, rectangle.y, rectangle.width, rectangle.height)
  imagePersistanceUtil = ImagePersistanceUtil.getInstance()
  if self.NUMBER_OF_IMAGES > 1
    imagePersistanceUtil\saveWithImageIO(tostring(filePathStringBuffer1), bufferedImageCacheables[2]\getBufferedImage())
  imagePersistanceUtil\saveWithImageIO(tostring(filePathStringBuffer2), bufferedImageCacheables[1]\getBufferedImage())
  if self.NUMBER_OF_IMAGES > 2
    imagePersistanceUtil\saveWithImageIO(tostring(filePathStringBuffer3), bufferedImageCacheables[3]\getBufferedImage())
  return
MotionRectanglesImageInputOutput.save = (...) =>
  count = select('#', ...)
  if count == 1
    return self\save_j1(...)
  if count == 2
    return self\save_j2(...)
  error('No method save takes ' .. count .. ' arguments')
  return
MotionRectanglesImageInputOutput.save__jdispatcher = MotionRectanglesImageInputOutput.save
return MotionRectanglesImageInputOutput

