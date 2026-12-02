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
-- package org.allbinary.input.automation.module.generic
SavedCaptureImagesWorker = {}
package.loaded['org.allbinary.input.automation.module.generic.SavedCaptureImagesWorker'] = SavedCaptureImagesWorker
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
BufferedImage = java_lazy('java.awt.image.BufferedImage')
File = java_lazy('java.io.File')
ImageIO = java_lazy('javax.imageio.ImageIO')
SavedCaptureGenericProfileDataWorkerType = java_lazy('org.allbinary.input.automation.module.generic.configuration.profile.SavedCaptureGenericProfileDataWorkerType')
CaptureWorkerInterface = java_lazy('org.allbinary.input.media.image.capture.CaptureWorkerInterface')
CapturedBufferedImagesCacheSingleton = java_lazy('org.allbinary.input.media.image.capture.CapturedBufferedImagesCacheSingleton')
CapturedImageWorkerResultsEvent = java_lazy('org.allbinary.input.media.image.capture.CapturedImageWorkerResultsEvent')
ProcessingFrameIndexFactory = java_lazy('org.allbinary.input.media.image.capture.ProcessingFrameIndexFactory')
ScreenScavangerRobot = java_lazy('org.allbinary.input.media.image.capture.ScreenScavangerRobot')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
LongUtil = java_lazy('org.allbinary.logic.java.number.LongUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
BasicEventHandler = require('org.allbinary.logic.util.event.handler.BasicEventHandler')
MediaDataFactory = java_lazy('org.allbinary.logic.visual.media.MediaDataFactory')
BufferedImageFrameCacheable = java_lazy('org.allbinary.media.image.cache.BufferedImageFrameCacheable')
CommonLabels = java_lazy('org.allbinary.string.CommonLabels')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
TimeDelayHelper = java_lazy('org.allbinary.time.TimeDelayHelper')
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
SavedCaptureImagesWorker.__index = SavedCaptureImagesWorker
SavedCaptureImagesWorker.className = 'SavedCaptureImagesWorker'
SavedCaptureImagesWorker.javaClassName = 'org.allbinary.input.automation.module.generic.SavedCaptureImagesWorker'
setmetatable(SavedCaptureImagesWorker, {__index: BasicEventHandler})
SavedCaptureImagesWorker.java_implements = ' CaptureWorkerInterface '
SavedCaptureImagesWorker.java_interfaces = ->
  return {CaptureWorkerInterface}
SavedCaptureImagesWorker._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  if self.running == nil
    self.running = false
  if self.screenScavangerRobot == nil
    self.screenScavangerRobot = nil
  if self.savedCaptureGenericProfileDataWorkerType == nil
    self.savedCaptureGenericProfileDataWorkerType = nil
  return
SavedCaptureImagesWorker._jinit = (self, savedCaptureGenericProfileDataWorkerType) ->
  java_super_init(BasicEventHandler, self)
  SavedCaptureImagesWorker._init_fields(self)
  self.savedCaptureGenericProfileDataWorkerType = savedCaptureGenericProfileDataWorkerType
  self.screenScavangerRobot = ScreenScavangerRobot.new()
  SavedCaptureImagesWorker.index = ProcessingFrameIndexFactory.next()
  return self
SavedCaptureImagesWorker.new = (...) ->
  self = setmetatable({}, SavedCaptureImagesWorker)
  SavedCaptureImagesWorker._jinit(self, ...)
  return self
SavedCaptureImagesWorker.setThread = (thread) =>
  return
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Thread'))
  java_overload(SavedCaptureImagesWorker, 'setThread', 1, jm_fn_3)
SavedCaptureImagesWorker.isRunning = =>
  return self.running
java_overload(SavedCaptureImagesWorker, 'isRunning', 0)
SavedCaptureImagesWorker.setRunning = (running) =>
  self.running = running
  return
do
  jm_fn_4 = (java_a1) ->
    return true and type(java_a1) == 'boolean'
  java_overload(SavedCaptureImagesWorker, 'setRunning', 1, jm_fn_4)
SavedCaptureImagesWorker.run = =>
  jm_fn_5 = ->
    self.logUtil\putF(self.commonStrings.START, self, self.commonStrings.RUN)
    self\setRunning(true)
    timeHelper = TimeDelayHelper.new(1000)
    while self\isRunning()
      timeHelper\setStartTimeTNT()
      frame = SavedCaptureImagesWorker.index
      filePathStringBuffer = StringMaker.new()
      filePathStringBuffer\append(self.savedCaptureGenericProfileDataWorkerType\getPath())
      filePathStringBuffer\append(LongUtil.fillIn(tostring(frame)))
      filePathStringBuffer\append(MediaDataFactory.getInstance().JPG\getExtension())
      filePath = tostring(filePathStringBuffer)
      self.logUtil\putF(require('allbinary_java').to_string('Loading Image File Path: ') .. require('allbinary_java').to_string(filePath), self, self.commonStrings.RUN)
      file = File.new(filePath)
      if file\isFile()
        bufferedImage = ImageIO.read(file)
        SavedCaptureImagesWorker.index = SavedCaptureImagesWorker.index + 1
        CapturedBufferedImagesCacheSingleton.getInstance()\add(BufferedImageFrameCacheable.new(bufferedImage, frame))
        capturedImageEvent = CapturedImageWorkerResultsEvent.new(self, frame, bufferedImage)
        self\fireEvent(capturedImageEvent)
      else
        self.logUtil\putF(require('allbinary_java').to_string('Could Not Load File: ') .. require('allbinary_java').to_string(filePath), self, self.commonStrings.RUN)
      self.logUtil\putF(CommonLabels.getInstance().ELAPSED + timeHelper\getElapsedTNT(), self, self.commonStrings.RUN)
      self\setRunning(false)
    self.logUtil\putF(self.commonStrings.END, self, self.commonStrings.RUN)
    return
  try_ok, try_error, try_value = pcall(jm_fn_5)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, self.commonStrings.RUN, e)
  return
java_overload(SavedCaptureImagesWorker, 'run', 0)
SavedCaptureImagesWorker.index = 0
return SavedCaptureImagesWorker

