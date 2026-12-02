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
ImageComparisonWorker = {}
package.loaded['org.allbinary.media.image.comparison.ImageComparisonWorker'] = ImageComparisonWorker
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
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
CapturedImageWorkerResultsEvent = java_lazy('org.allbinary.input.media.image.capture.CapturedImageWorkerResultsEvent')
CapturedImageWorkerResultsListener = java_lazy('org.allbinary.input.media.image.capture.CapturedImageWorkerResultsListener')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
AllBinaryEventObject = java_lazy('org.allbinary.logic.util.event.AllBinaryEventObject')
BasicEventHandler = require('org.allbinary.logic.util.event.handler.BasicEventHandler')
CommonLabels = java_lazy('org.allbinary.string.CommonLabels')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
TimeDelayHelper = java_lazy('org.allbinary.time.TimeDelayHelper')
ImageComparator = java_lazy('org.allbinary.media.image.comparison.ImageComparator')
ImageComparatorConstraintsInterface = java_lazy('org.allbinary.media.image.comparison.ImageComparatorConstraintsInterface')
ImageComparisonResult = java_lazy('org.allbinary.media.image.comparison.ImageComparisonResult')
ImageComparisonResultCacheSingleton = java_lazy('org.allbinary.media.image.comparison.ImageComparisonResultCacheSingleton')
ImageComparisonResultFrameCacheable = java_lazy('org.allbinary.media.image.comparison.ImageComparisonResultFrameCacheable')
ImageComparisonResultsEvent = java_lazy('org.allbinary.media.image.comparison.ImageComparisonResultsEvent')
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
ImageComparisonWorker.__index = ImageComparisonWorker
ImageComparisonWorker.className = 'ImageComparisonWorker'
ImageComparisonWorker.javaClassName = 'org.allbinary.media.image.comparison.ImageComparisonWorker'
setmetatable(ImageComparisonWorker, {__index: BasicEventHandler})
ImageComparisonWorker.java_implements = ' CapturedImageWorkerResultsListener '
ImageComparisonWorker.java_interfaces = ->
  return {CapturedImageWorkerResultsListener}
ImageComparisonWorker._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  self.bufferedImageVector = BasicArrayListD.new()
  if self.imageComparatorConstraintsInterface == nil
    self.imageComparatorConstraintsInterface = nil
  if self.imageComparator == nil
    self.imageComparator = nil
  if self.running == nil
    self.running = false
  if self.index2 == nil
    self.index2 = 0
  return
ImageComparisonWorker._jinit = (self, imageComparatorConstraintsInterface) ->
  java_super_init(BasicEventHandler, self)
  ImageComparisonWorker._init_fields(self)
  self.imageComparatorConstraintsInterface = imageComparatorConstraintsInterface
  self.imageComparator = ImageComparator.new(imageComparatorConstraintsInterface)
  return self
ImageComparisonWorker.new = (...) ->
  self = setmetatable({}, ImageComparisonWorker)
  ImageComparisonWorker._jinit(self, ...)
  return self
ImageComparisonWorker.isRunning = =>
  return self.running
java_overload(ImageComparisonWorker, 'isRunning', 0)
ImageComparisonWorker.setRunning = (running) =>
  self.running = running
  return
do
  jm_fn_3 = (java_a1) ->
    return true and type(java_a1) == 'boolean'
  java_overload(ImageComparisonWorker, 'setRunning', 1, jm_fn_3)
ImageComparisonWorker.onCaptureEvent = (capturedImageWorkerResultsEvent) =>
  self.bufferedImageVector\add(capturedImageWorkerResultsEvent)
  if self.bufferedImageVector\size() > 1
    self\run()
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'CapturedImageWorkerResultsEvent'))
  java_overload(ImageComparisonWorker, 'onCaptureEvent', 1, jm_fn_4)
ImageComparisonWorker.onEvent = (allBinaryEventObject) =>
  self\onCaptureEvent(allBinaryEventObject)
  return
do
  jm_fn_5 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryEventObject'))
  java_overload(ImageComparisonWorker, 'onEvent', 1, jm_fn_5)
ImageComparisonWorker.run = =>
  jm_fn_6 = ->
    self.logUtil\putF(self.commonStrings.START, self, self.commonStrings.RUN)
    self\setRunning(true)
    timeHelper = TimeDelayHelper.new(1000)
    timeHelper\setStartTimeTNT()
    if self.imageComparatorConstraintsInterface\isFrameAllowed(self.index2)
      capturedImageWorkerResultsEvent = java_new_array(nil, 2)
      capturedImageWorkerResultsEvent[1] = self.bufferedImageVector\get(0)
      capturedImageWorkerResultsEvent[2] = self.bufferedImageVector\get(1)
      if self.imageComparatorConstraintsInterface\isImageValid(capturedImageWorkerResultsEvent[1]\getBufferedImage()) and self.imageComparatorConstraintsInterface\isImageValid(capturedImageWorkerResultsEvent[2]\getBufferedImage())
        imageComparisonResult = self.imageComparator\compare(capturedImageWorkerResultsEvent[1]\getBufferedImage(), capturedImageWorkerResultsEvent[2]\getBufferedImage(), capturedImageWorkerResultsEvent[1]\getFrame(), capturedImageWorkerResultsEvent[2]\getFrame(), 0)
        frame = capturedImageWorkerResultsEvent[2]\getFrame()
        imageComparisonResultFrameCacheable = ImageComparisonResultFrameCacheable.new(imageComparisonResult, frame)
        ImageComparisonResultCacheSingleton.getInstance()\add(imageComparisonResultFrameCacheable)
        self\fireEvent(ImageComparisonResultsEvent.new(self, imageComparisonResult))
        self.logUtil\putF(tostring(StringMaker.new()\append('Image Comparison Result: ')\append(tostring(imageComparisonResult))\append(' for frame: ')\appendlong(frame)), self, self.commonStrings.RUN)
      else
        self.logUtil\putF('An Image Was Not Valid: Image Worker Event Processing terminated', self, self.commonStrings.RUN)
    self.bufferedImageVector\remove(0)
    self.index2 = self.index2 + 1
    message = tostring(StringMaker.new()\append('Frame: ')\appendint(self.index2)\append(CommonLabels.getInstance().ELAPSED)\appendlong(java_int(timeHelper\getElapsedTNT())))
    self.logUtil\putF(message, self, self.commonStrings.RUN)
    self\setRunning(false)
    self.logUtil\putF(self.commonStrings.END, self, self.commonStrings.RUN)
    return
  try_ok, try_error, try_value = pcall(jm_fn_6)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, self.commonStrings.RUN, e)
  return
java_overload(ImageComparisonWorker, 'run', 0)
return ImageComparisonWorker

