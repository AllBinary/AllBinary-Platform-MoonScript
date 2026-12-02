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
  self.imageComparisonInfoVector = BasicArrayListD.new()
  if self.motionRectangleConstraintsInterface == nil
    self.motionRectangleConstraintsInterface = nil
  if self.index == nil
    self.index = 0
  if self.running == nil
    self.running = false
  return
MotionRectanglesWorker._jinit = (self, motionRectangleConstraintsInterface) ->
  java_super_init(BasicEventHandler, self)
  MotionRectanglesWorker._init_fields(self)
  self.motionRectangleConstraintsInterface = motionRectangleConstraintsInterface
  return self
MotionRectanglesWorker.new = (...) ->
  self = setmetatable({}, MotionRectanglesWorker)
  MotionRectanglesWorker._jinit(self, ...)
  return self
MotionRectanglesWorker.onImageComparisonResultsEvent = (imageComparisonResultsEvent) =>
  self.imageComparisonInfoVector\add(imageComparisonResultsEvent)
  self\run()
  return
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ImageComparisonResultsEvent'))
  java_overload(MotionRectanglesWorker, 'onImageComparisonResultsEvent', 1, jm_fn_3)
MotionRectanglesWorker.onEvent = (allBinaryEventObject) =>
  self\onImageComparisonResultsEvent(allBinaryEventObject)
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryEventObject'))
  java_overload(MotionRectanglesWorker, 'onEvent', 1, jm_fn_4)
MotionRectanglesWorker.isRunning = =>
  return self.running
java_overload(MotionRectanglesWorker, 'isRunning', 0)
MotionRectanglesWorker.setRunning = (running) =>
  self.running = running
  return
do
  jm_fn_5 = (java_a1) ->
    return true and type(java_a1) == 'boolean'
  java_overload(MotionRectanglesWorker, 'setRunning', 1, jm_fn_5)
MotionRectanglesWorker.run = =>
  jm_fn_6 = ->
    self.logUtil\putF(self.commonStrings.START, self, self.commonStrings.RUN)
    self\setRunning(true)
    timeHelper = TimeDelayHelper.new(1000)
    timeHelper\setStartTimeTNT()
    imageComparisonResultsEvent = self.imageComparisonInfoVector\get(0)
    imageComparisonInfo = imageComparisonResultsEvent\getImageComparisonResult()
    self.logUtil\putF(tostring(imageComparisonInfo), self, self.commonStrings.RUN)
    allMotionRectangles = AllMotionRectangles.new(imageComparisonInfo)
    AllMotionRectanglesResultsCacheSingleton.getInstance()\add(MotionRectanglesResultsFrameCacheable.new(allMotionRectangles, imageComparisonInfo\getFrameTwo()))
    consolidatedMotionRectangles = ConsolidateMotionRectangles.new(allMotionRectangles)
    ConsolidatedMotionRectanglesResultsCacheSingleton.getInstance()\add(MotionRectanglesResultsFrameCacheable.new(consolidatedMotionRectangles, imageComparisonInfo\getFrameTwo()))
    constrainedMotionRectangles = ConstrainedMotionRectangles.new(self.motionRectangleConstraintsInterface, consolidatedMotionRectangles)
    constrainedMotionRectangles\applyMotionRectangleConstraints(consolidatedMotionRectangles)
    ConstrainedMotionRectanglesResultsCacheSingleton.getInstance()\add(MotionRectanglesResultsFrameCacheable.new(constrainedMotionRectangles, imageComparisonInfo\getFrameTwo()))
    self\fireEvent(MotionRectanglesResultsEvent.new(self, imageComparisonInfo\getFrameTwo(), constrainedMotionRectangles))
    self.imageComparisonInfoVector\remove(imageComparisonResultsEvent)
    self.index = self.index + 1
    self.logUtil\putF(CommonLabels.getInstance().ELAPSED + timeHelper\getElapsedTNT(), self, self.commonStrings.RUN)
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
java_overload(MotionRectanglesWorker, 'run', 0)
return MotionRectanglesWorker

