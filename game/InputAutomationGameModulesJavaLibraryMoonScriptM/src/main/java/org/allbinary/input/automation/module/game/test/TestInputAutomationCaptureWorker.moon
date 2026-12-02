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
-- package org.allbinary.input.automation.module.game.test
TestInputAutomationCaptureWorker = {}
package.loaded['org.allbinary.input.automation.module.game.test.TestInputAutomationCaptureWorker'] = TestInputAutomationCaptureWorker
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
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
AbstractInputAutomationWorker = require('org.allbinary.input.automation.module.AbstractInputAutomationWorker')
InputAutomationActionInterface = java_lazy('org.allbinary.input.automation.module.InputAutomationActionInterface')
GenericProfileAction = java_lazy('org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileAction')
GenericProfileActions = java_lazy('org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileActions')
GenericProfileActionScript = java_lazy('org.allbinary.input.automation.module.generic.configuration.profile.actions.script.GenericProfileActionScript')
CapturedBufferedImagesCacheSingleton = java_lazy('org.allbinary.input.media.image.capture.CapturedBufferedImagesCacheSingleton')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
J2SECacheInterface = java_lazy('org.allbinary.logic.util.cache.J2SECacheInterface')
ImageComparatorConstraintsInterface = java_lazy('org.allbinary.media.image.comparison.ImageComparatorConstraintsInterface')
MotionRectangleConstraintsInterface = java_lazy('org.allbinary.media.image.comparison.motion.MotionRectangleConstraintsInterface')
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
TestInputAutomationCaptureWorker.__index = TestInputAutomationCaptureWorker
TestInputAutomationCaptureWorker.className = 'TestInputAutomationCaptureWorker'
TestInputAutomationCaptureWorker.javaClassName = 'org.allbinary.input.automation.module.game.test.TestInputAutomationCaptureWorker'
setmetatable(TestInputAutomationCaptureWorker, {__index: AbstractInputAutomationWorker})
TestInputAutomationCaptureWorker._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  if self.genericProfileActions == nil
    self.genericProfileActions = nil
  self.MESSAGE = 'GenericInputAutomationCaptureWorker'
  self.PROCESS_DATA_WORKER_RESULTS = 'processDataWorkerResults'
  self.IMAGE_AVAILABLE_SO_PROCESSING = 'Image Available so processing'
  self.IMAGE_NOT_AVAILABLE = 'Image Not Available'
  return
TestInputAutomationCaptureWorker._jinit = (self, inputAutomationActionInterface, genericProfileActions, imageComparatorConstraintsInterface, motionRectangleConstraintsInterface) ->
  java_super_init(AbstractInputAutomationWorker, self, inputAutomationActionInterface)
  TestInputAutomationCaptureWorker._init_fields(self)
  self.logUtil\putF(self.MESSAGE, self, self.commonStrings.CONSTRUCTOR)
  self\setGenericProfileActions(genericProfileActions)
  return self
TestInputAutomationCaptureWorker.new = (...) ->
  self = setmetatable({}, TestInputAutomationCaptureWorker)
  TestInputAutomationCaptureWorker._jinit(self, ...)
  return self
TestInputAutomationCaptureWorker.processDataWorkerResults = =>
  cacheInterface = CapturedBufferedImagesCacheSingleton.getInstance()
  if cacheInterface\keySet()\size() > 0
    self.logUtil\putF(self.IMAGE_AVAILABLE_SO_PROCESSING, self, self.PROCESS_DATA_WORKER_RESULTS)
    anyType = cacheInterface\keySet()\toArray()[1]
    hashMap = self\getGenericProfileActions()\getHashMap()
    set = hashMap\keySet()
    actionNameArray = set\toArray()
    size = (actionNameArray.n or (#actionNameArray))
    for index = 0, size - 1
      actionNameString = actionNameArray[index + 1]
      genericProfileAction = hashMap\get(actionNameString)
      genericProfileActionScript = genericProfileAction\getGenericProfileActionScript()
      vector = genericProfileActionScript\getProfileActionConditionInterfaceVector()
    cacheInterface\get(anyType)
  else
    self.logUtil\putF(self.IMAGE_NOT_AVAILABLE, self, self.PROCESS_DATA_WORKER_RESULTS)
  return
java_overload(TestInputAutomationCaptureWorker, 'processDataWorkerResults', 0)
TestInputAutomationCaptureWorker.process = =>
  self.logUtil\putF(self.commonStrings.START, self, self.commonStrings.PROCESS)
  self\startDataWorkers()
  self\processDataWorkerResults()
  return
java_overload(TestInputAutomationCaptureWorker, 'process', 0)
TestInputAutomationCaptureWorker.getGenericProfileActions = =>
  return self.genericProfileActions
java_overload(TestInputAutomationCaptureWorker, 'getGenericProfileActions', 0)
TestInputAutomationCaptureWorker.setGenericProfileActions = (genericProfileActions) =>
  self.genericProfileActions = genericProfileActions
  return
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'GenericProfileActions'))
  java_overload(TestInputAutomationCaptureWorker, 'setGenericProfileActions', 1, jm_fn_3)
return TestInputAutomationCaptureWorker

