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
MotionRectanglesWorker = {}
package.loaded['org.allbinary.media.image.comparison.motion.MotionRectanglesWorker'] = MotionRectanglesWorker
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
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
AllBinaryEventObject = java_lazy('org.allbinary.logic.util.event.AllBinaryEventObject')
BasicEventHandler = require('org.allbinary.logic.util.event.handler.BasicEventHandler')
ImageComparisonResult = java_lazy('org.allbinary.media.image.comparison.ImageComparisonResult')
ImageComparisonResultsEvent = java_lazy('org.allbinary.media.image.comparison.ImageComparisonResultsEvent')
ImageComparisonResultsListener = java_lazy('org.allbinary.media.image.comparison.ImageComparisonResultsListener')
CommonLabels = java_lazy('org.allbinary.string.CommonLabels')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
TimeDelayHelper = java_lazy('org.allbinary.time.TimeDelayHelper')
AllMotionRectangles = java_lazy('org.allbinary.media.image.comparison.motion.AllMotionRectangles')
AllMotionRectanglesResultsCacheSingleton = java_lazy('org.allbinary.media.image.comparison.motion.AllMotionRectanglesResultsCacheSingleton')
ConsolidateMotionRectangles = java_lazy('org.allbinary.media.image.comparison.motion.ConsolidateMotionRectangles')
ConsolidatedMotionRectanglesResultsCacheSingleton = java_lazy('org.allbinary.media.image.comparison.motion.ConsolidatedMotionRectanglesResultsCacheSingleton')
ConstrainedMotionRectangles = java_lazy('org.allbinary.media.image.comparison.motion.ConstrainedMotionRectangles')
ConstrainedMotionRectanglesResultsCacheSingleton = java_lazy('org.allbinary.media.image.comparison.motion.ConstrainedMotionRectanglesResultsCacheSingleton')
MotionRectangleConstraintsInterface = java_lazy('org.allbinary.media.image.comparison.motion.MotionRectangleConstraintsInterface')
MotionRectangles = java_lazy('org.allbinary.media.image.comparison.motion.MotionRectangles')
MotionRectanglesResultsEvent = java_lazy('org.allbinary.media.image.comparison.motion.MotionRectanglesResultsEvent')
MotionRectanglesResultsFrameCacheable = java_lazy('org.allbinary.media.image.comparison.motion.MotionRectanglesResultsFrameCacheable')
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
MotionRectanglesWorker.__index = MotionRectanglesWorker
MotionRectanglesWorker.className = 'MotionRectanglesWorker'
MotionRectanglesWorker.javaClassName = 'org.allbinary.media.image.comparison.motion.MotionRectanglesWorker'
setmetatable(MotionRectanglesWorker, {__index: BasicEventHandler})
MotionRectanglesWorker.java_implements = ' ImageComparisonResultsListener '
MotionRectanglesWorker.java_interfaces = ->
  return {ImageComparisonResultsListener}
MotionRectanglesWorker._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  self.imageComparisonInfoVector_pMotionRectanglesWorker = BasicArrayListD.new()
  if self.motionRectangleConstraintsInterface_pMotionRectanglesWorker == nil
    self.motionRectangleConstraintsInterface_pMotionRectanglesWorker = nil
  if self.index_pMotionRectanglesWorker == nil
    self.index_pMotionRectanglesWorker = 0
  if self.running_pMotionRectanglesWorker == nil
    self.running_pMotionRectanglesWorker = false
  return
MotionRectanglesWorker._jinit = (self, motionRectangleConstraintsInterface) ->
  java_super_init(BasicEventHandler, self)
  MotionRectanglesWorker._init_fields(self)
  self.motionRectangleConstraintsInterface_pMotionRectanglesWorker = motionRectangleConstraintsInterface
  return self
MotionRectanglesWorker.new = (...) ->
  self = setmetatable({}, MotionRectanglesWorker)
  MotionRectanglesWorker._jinit(self, ...)
  return self
MotionRectanglesWorker.onImageComparisonResultsEvent = (imageComparisonResultsEvent) =>
  self.imageComparisonInfoVector_pMotionRectanglesWorker\add(imageComparisonResultsEvent)
  self\run()
  return
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ImageComparisonResultsEvent'))
  java_overload(MotionRectanglesWorker, 'onImageComparisonResultsEvent', 1, jm_fn_3, 'ClassOrInterfaceType:ImageComparisonResultsEvent')
MotionRectanglesWorker.onEvent = (allBinaryEventObject) =>
  self\onImageComparisonResultsEvent(allBinaryEventObject)
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryEventObject'))
  java_overload(MotionRectanglesWorker, 'onEvent', 1, jm_fn_4, 'ClassOrInterfaceType:AllBinaryEventObject')
MotionRectanglesWorker.isRunning = =>
  return self.running_pMotionRectanglesWorker
java_overload(MotionRectanglesWorker, 'isRunning', 0, nil, '')
MotionRectanglesWorker.setRunning = (running) =>
  self.running_pMotionRectanglesWorker = running
  return
do
  jm_fn_5 = (java_a1) ->
    return true and type(java_a1) == 'boolean'
  java_overload(MotionRectanglesWorker, 'setRunning', 1, jm_fn_5, 'BOOLEAN:')
MotionRectanglesWorker.run = =>
  jm_fn_6 = ->
    self.logUtil\putF(self.commonStrings.START, self, self.commonStrings.RUN)
    self\setRunning(true)
    timeHelper = TimeDelayHelper.new(1000)
    timeHelper\setStartTimeTNT()
    imageComparisonResultsEvent = self.imageComparisonInfoVector_pMotionRectanglesWorker\get(0)
    imageComparisonInfo = imageComparisonResultsEvent\getImageComparisonResult()
    self.logUtil\putF(require('allbinary_java').to_string(imageComparisonInfo), self, self.commonStrings.RUN)
    allMotionRectangles = AllMotionRectangles.new(imageComparisonInfo)
    AllMotionRectanglesResultsCacheSingleton.getInstance()\add(MotionRectanglesResultsFrameCacheable.new(allMotionRectangles, imageComparisonInfo\getFrameTwo()))
    consolidatedMotionRectangles = ConsolidateMotionRectangles.new(allMotionRectangles)
    ConsolidatedMotionRectanglesResultsCacheSingleton.getInstance()\add(MotionRectanglesResultsFrameCacheable.new(consolidatedMotionRectangles, imageComparisonInfo\getFrameTwo()))
    constrainedMotionRectangles = ConstrainedMotionRectangles.new(self.motionRectangleConstraintsInterface_pMotionRectanglesWorker, consolidatedMotionRectangles)
    constrainedMotionRectangles\applyMotionRectangleConstraints(consolidatedMotionRectangles)
    ConstrainedMotionRectanglesResultsCacheSingleton.getInstance()\add(MotionRectanglesResultsFrameCacheable.new(constrainedMotionRectangles, imageComparisonInfo\getFrameTwo()))
    self\fireEvent(MotionRectanglesResultsEvent.new(self, imageComparisonInfo\getFrameTwo(), constrainedMotionRectangles))
    self.imageComparisonInfoVector_pMotionRectanglesWorker\remove(imageComparisonResultsEvent)
    self.index_pMotionRectanglesWorker = self.index_pMotionRectanglesWorker + (1)
    self.logUtil\putF(CommonLabels.getInstance().ELAPSED + timeHelper\getElapsedTNT(), self, self.commonStrings.RUN)
    self\setRunning(false)
    self.logUtil\putF(self.commonStrings.END, self, self.commonStrings.RUN)
    return
  try_ok, try_error, try_value = pcall(jm_fn_6)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put(self.commonStrings.EXCEPTION, self, self.commonStrings.RUN, e)
  if not try_ok
    error(try_error, 0)
  return
java_overload(MotionRectanglesWorker, 'run', 0, nil, '')
return MotionRectanglesWorker

