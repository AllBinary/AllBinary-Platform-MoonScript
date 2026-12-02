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
-- package org.allbinary.media.image.search
ImageComparisonSearchWorker = {}
package.loaded['org.allbinary.media.image.search.ImageComparisonSearchWorker'] = ImageComparisonSearchWorker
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
ImageComparisonSearchConstraintsInterface = java_lazy('org.allbinary.media.image.search.ImageComparisonSearchConstraintsInterface')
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
ImageComparisonSearchWorker.__index = ImageComparisonSearchWorker
ImageComparisonSearchWorker.className = 'ImageComparisonSearchWorker'
ImageComparisonSearchWorker.javaClassName = 'org.allbinary.media.image.search.ImageComparisonSearchWorker'
setmetatable(ImageComparisonSearchWorker, {__index: BasicEventHandler})
ImageComparisonSearchWorker.java_implements = ' ImageComparisonResultsListener '
ImageComparisonSearchWorker.java_interfaces = ->
  return {ImageComparisonResultsListener}
ImageComparisonSearchWorker._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  if self.imageComparisonInfoVector == nil
    self.imageComparisonInfoVector = nil
  if self.index == nil
    self.index = 0
  if self.running == nil
    self.running = false
  if self.imageSearchConstraintsInterface == nil
    self.imageSearchConstraintsInterface = nil
  return
ImageComparisonSearchWorker._jinit = (self, imageSearchConstraintsInterface) ->
  java_super_init(BasicEventHandler, self)
  ImageComparisonSearchWorker._init_fields(self)
  self.imageComparisonInfoVector = BasicArrayListD.new()
  self.imageSearchConstraintsInterface = imageSearchConstraintsInterface
  return self
ImageComparisonSearchWorker.new = (...) ->
  self = setmetatable({}, ImageComparisonSearchWorker)
  ImageComparisonSearchWorker._jinit(self, ...)
  return self
ImageComparisonSearchWorker.onImageComparisonResultsEvent = (imageComparisonResultsEvent) =>
  self.imageComparisonInfoVector\add(imageComparisonResultsEvent\getImageComparisonResult())
  self\run()
  return
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ImageComparisonResultsEvent'))
  java_overload(ImageComparisonSearchWorker, 'onImageComparisonResultsEvent', 1, jm_fn_3)
ImageComparisonSearchWorker.onEvent = (allBinaryEventObject) =>
  self\onImageComparisonResultsEvent(allBinaryEventObject)
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryEventObject'))
  java_overload(ImageComparisonSearchWorker, 'onEvent', 1, jm_fn_4)
ImageComparisonSearchWorker.isRunning = =>
  return self.running
java_overload(ImageComparisonSearchWorker, 'isRunning', 0)
ImageComparisonSearchWorker.setRunning = (running) =>
  self.running = running
  return
do
  jm_fn_5 = (java_a1) ->
    return true and type(java_a1) == 'boolean'
  java_overload(ImageComparisonSearchWorker, 'setRunning', 1, jm_fn_5)
ImageComparisonSearchWorker.run = =>
  jm_fn_6 = ->
    self.logUtil\putF(self.commonStrings.START, self, self.commonStrings.RUN)
    self\setRunning(true)
    timeHelper = TimeDelayHelper.new(1000)
    timeHelper\setStartTimeTNT()
    imageComparisonInfo = self.imageComparisonInfoVector\get(0)
    self.logUtil\putF(tostring(imageComparisonInfo), self, self.commonStrings.RUN)
    latestBufferedImage = imageComparisonInfo\getBufferedImages()[2]
    self.imageComparisonInfoVector\remove(imageComparisonInfo)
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
java_overload(ImageComparisonSearchWorker, 'run', 0)
return ImageComparisonSearchWorker

