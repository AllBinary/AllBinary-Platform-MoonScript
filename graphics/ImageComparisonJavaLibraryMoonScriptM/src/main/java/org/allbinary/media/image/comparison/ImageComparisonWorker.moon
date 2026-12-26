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
local java_super_init
java_super_init = (base, self, ...) ->
  proxy = getmetatable(base)
  if type(proxy) == 'table' and rawget(proxy, '__jmodule')
    base = require(proxy.__jmodule)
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
java_overload = (class_jm, name, count, test, signature) ->
  parent = getmetatable(class_jm)
  base = parent and parent.__index
  if type(base) != 'table' or base == class_jm
    return
  override = rawget(class_jm, name)
  mangled = name .. '_j' .. count
  signatureKey = mangled .. '__jsignature'
  resolved = nil
  local resolve
  resolve = ->
    inherited = base[mangled]
    if inherited == nil
      plain = base[name]
      if plain != nil and plain != base[name .. '__jdispatcher']
        inherited = plain
    if inherited == nil or inherited == override
      return false
    if signature != nil
      current = base
      while type(current) == 'table'
        if rawget(current, mangled) != nil
          if rawget(current, signatureKey) == signature
            return false
          break
        up = getmetatable(current)
        up = up and up.__index
        if up == current
          up = nil
        current = up
    return inherited
  typed = (self, ...) ->
    if resolved == nil
      resolved = resolve()
    if resolved == false or test == nil or test(...)
      return override(self, ...)
    return resolved(self, ...)
  class_jm[mangled] = typed
  if signature != nil
    class_jm[signatureKey] = signature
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
ImageComparisonWorker.__index = ImageComparisonWorker
ImageComparisonWorker.className = 'ImageComparisonWorker'
ImageComparisonWorker.javaClassName = 'org.allbinary.media.image.comparison.ImageComparisonWorker'
setmetatable(ImageComparisonWorker, {__index: BasicEventHandler})
ImageComparisonWorker.java_implements = ' CapturedImageWorkerResultsListener '
ImageComparisonWorker.java_interfaces = ->
  return {CapturedImageWorkerResultsListener}
ImageComparisonWorker._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings_pImageComparisonWorker = CommonStrings.getInstance()
  self.bufferedImageVector_pImageComparisonWorker = BasicArrayListD.new()
  if self.imageComparatorConstraintsInterface_pImageComparisonWorker == nil
    self.imageComparatorConstraintsInterface_pImageComparisonWorker = nil
  if self.imageComparator_pImageComparisonWorker == nil
    self.imageComparator_pImageComparisonWorker = nil
  if self.running_pImageComparisonWorker == nil
    self.running_pImageComparisonWorker = false
  if self.index2_pImageComparisonWorker == nil
    self.index2_pImageComparisonWorker = 0
  return
ImageComparisonWorker._jinit = (self, imageComparatorConstraintsInterface) ->
  java_super_init(BasicEventHandler, self)
  ImageComparisonWorker._init_fields(self)
  self.imageComparatorConstraintsInterface_pImageComparisonWorker = imageComparatorConstraintsInterface
  self.imageComparator_pImageComparisonWorker = ImageComparator.new(imageComparatorConstraintsInterface)
  return self
ImageComparisonWorker.new = (...) ->
  self = setmetatable({}, ImageComparisonWorker)
  ImageComparisonWorker._jinit(self, ...)
  return self
ImageComparisonWorker.isRunning = =>
  return self.running_pImageComparisonWorker
java_overload(ImageComparisonWorker, 'isRunning', 0, nil, '')
ImageComparisonWorker.setRunning = (running) =>
  self.running_pImageComparisonWorker = running
  return
do
  jm_fn_3 = (java_a1) ->
    return true and type(java_a1) == 'boolean'
  java_overload(ImageComparisonWorker, 'setRunning', 1, jm_fn_3, 'BOOLEAN:')
ImageComparisonWorker.onCaptureEvent = (capturedImageWorkerResultsEvent) =>
  self.bufferedImageVector_pImageComparisonWorker\add(capturedImageWorkerResultsEvent)
  if self.bufferedImageVector_pImageComparisonWorker\size() > 1
    self\run()
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'CapturedImageWorkerResultsEvent'))
  java_overload(ImageComparisonWorker, 'onCaptureEvent', 1, jm_fn_4, 'ClassOrInterfaceType:CapturedImageWorkerResultsEvent')
ImageComparisonWorker.onEvent = (allBinaryEventObject) =>
  self\onCaptureEvent(allBinaryEventObject)
  return
do
  jm_fn_5 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryEventObject'))
  java_overload(ImageComparisonWorker, 'onEvent', 1, jm_fn_5, 'ClassOrInterfaceType:AllBinaryEventObject')
ImageComparisonWorker.run = =>
  jm_fn_6 = ->
    self.logUtil\putF(self.commonStrings_pImageComparisonWorker.START, self, self.commonStrings_pImageComparisonWorker.RUN)
    self\setRunning(true)
    timeHelper = TimeDelayHelper.new(1000)
    timeHelper\setStartTimeTNT()
    if self.imageComparatorConstraintsInterface_pImageComparisonWorker\isFrameAllowed(self.index2_pImageComparisonWorker)
      capturedImageWorkerResultsEvent = java_new_array(nil, 2)
      capturedImageWorkerResultsEvent[1] = self.bufferedImageVector_pImageComparisonWorker\get(0)
      capturedImageWorkerResultsEvent[2] = self.bufferedImageVector_pImageComparisonWorker\get(1)
      if self.imageComparatorConstraintsInterface_pImageComparisonWorker\isImageValid(capturedImageWorkerResultsEvent[1]\getBufferedImage()) and self.imageComparatorConstraintsInterface_pImageComparisonWorker\isImageValid(capturedImageWorkerResultsEvent[2]\getBufferedImage())
        imageComparisonResult = self.imageComparator_pImageComparisonWorker\compare(capturedImageWorkerResultsEvent[1]\getBufferedImage(), capturedImageWorkerResultsEvent[2]\getBufferedImage(), capturedImageWorkerResultsEvent[1]\getFrame(), capturedImageWorkerResultsEvent[2]\getFrame(), 0)
        frame = capturedImageWorkerResultsEvent[2]\getFrame()
        imageComparisonResultFrameCacheable = ImageComparisonResultFrameCacheable.new(imageComparisonResult, frame)
        ImageComparisonResultCacheSingleton.getInstance()\add(imageComparisonResultFrameCacheable)
        self\fireEvent(ImageComparisonResultsEvent.new(self, imageComparisonResult))
        self.logUtil\putF(require('allbinary_java').to_string(StringMaker.new()\append('Image Comparison Result: ')\append(require('allbinary_java').to_string(imageComparisonResult))\append(' for frame: ')\appendlong(frame)), self, self.commonStrings_pImageComparisonWorker.RUN)
      else
        self.logUtil\putF('An Image Was Not Valid: Image Worker Event Processing terminated', self, self.commonStrings_pImageComparisonWorker.RUN)
    self.bufferedImageVector_pImageComparisonWorker\remove(0)
    self.index2_pImageComparisonWorker = (((self.index2_pImageComparisonWorker + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
    message = require('allbinary_java').to_string(StringMaker.new()\append('Frame: ')\appendint(self.index2_pImageComparisonWorker)\append(CommonLabels.getInstance().ELAPSED)\appendlong(timeHelper\getElapsedTNT()))
    self.logUtil\putF(message, self, self.commonStrings_pImageComparisonWorker.RUN)
    self\setRunning(false)
    self.logUtil\putF(self.commonStrings_pImageComparisonWorker.END, self, self.commonStrings_pImageComparisonWorker.RUN)
    return
  try_ok, try_error, try_value = pcall(jm_fn_6)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put(self.commonStrings_pImageComparisonWorker.EXCEPTION, self, self.commonStrings_pImageComparisonWorker.RUN, e)
  if not try_ok
    error(try_error, 0)
  return
java_overload(ImageComparisonWorker, 'run', 0, nil, '')
return ImageComparisonWorker

