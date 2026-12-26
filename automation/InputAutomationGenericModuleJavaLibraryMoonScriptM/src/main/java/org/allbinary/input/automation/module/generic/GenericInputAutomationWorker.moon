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
GenericInputAutomationWorker = {}
package.loaded['org.allbinary.input.automation.module.generic.GenericInputAutomationWorker'] = GenericInputAutomationWorker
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
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
AbstractInputAutomationWorker = require('org.allbinary.input.automation.module.AbstractInputAutomationWorker')
InputAutomationActionInterface = java_lazy('org.allbinary.input.automation.module.InputAutomationActionInterface')
GenericProfile = java_lazy('org.allbinary.input.automation.module.generic.configuration.profile.GenericProfile')
GenericProfileDataWorkerType = java_lazy('org.allbinary.input.automation.module.generic.configuration.profile.GenericProfileDataWorkerType')
GenericProfileAction = java_lazy('org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileAction')
GenericProfileActionScript = java_lazy('org.allbinary.input.automation.module.generic.configuration.profile.actions.script.GenericProfileActionScript')
CapturedBufferedImagesCacheSingleton = java_lazy('org.allbinary.input.media.image.capture.CapturedBufferedImagesCacheSingleton')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
J2SECacheInterface = java_lazy('org.allbinary.logic.util.cache.J2SECacheInterface')
ImageComparatorConstraintsInterface = java_lazy('org.allbinary.media.image.comparison.ImageComparatorConstraintsInterface')
ImageComparisonWorker = java_lazy('org.allbinary.media.image.comparison.ImageComparisonWorker')
MotionRectangleConstraintsInterface = java_lazy('org.allbinary.media.image.comparison.motion.MotionRectangleConstraintsInterface')
MotionRectanglesWorker = java_lazy('org.allbinary.media.image.comparison.motion.MotionRectanglesWorker')
CaptureWorkerUtil = java_lazy('org.allbinary.input.automation.module.generic.CaptureWorkerUtil')
GenericProfileCaptureWorkerFactory = java_lazy('org.allbinary.input.automation.module.generic.GenericProfileCaptureWorkerFactory')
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
GenericInputAutomationWorker.__index = GenericInputAutomationWorker
GenericInputAutomationWorker.className = 'GenericInputAutomationWorker'
GenericInputAutomationWorker.javaClassName = 'org.allbinary.input.automation.module.generic.GenericInputAutomationWorker'
setmetatable(GenericInputAutomationWorker, {__index: AbstractInputAutomationWorker})
GenericInputAutomationWorker._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.PROCESS_DATA_WORKER_RESULTS = 'processDataWorkerResults'
  self.lastFrame_pGenericInputAutomationWorker = -(1)
  if self.frame_pGenericInputAutomationWorker == nil
    self.frame_pGenericInputAutomationWorker = nil
  if self.genericProfile_pGenericInputAutomationWorker == nil
    self.genericProfile_pGenericInputAutomationWorker = nil
  return
GenericInputAutomationWorker._jinit = (self, inputAutomationActionInterface, genericProfile, motionRectangleConstraintsInterface, imageComparatorConstraintsInterface) ->
  java_super_init(AbstractInputAutomationWorker, self, inputAutomationActionInterface)
  GenericInputAutomationWorker._init_fields(self)
  self.logUtil\putF(self.commonStrings.START, self, self.commonStrings.CONSTRUCTOR)
  self\setCaptureWorker(GenericProfileCaptureWorkerFactory.getInstance(genericProfile))
  self\setInputAutomationActionInterface(inputAutomationActionInterface)
  self\setImageComparisonWorker(ImageComparisonWorker.new(imageComparatorConstraintsInterface))
  self\setMotionRectanglesWorker(MotionRectanglesWorker.new(motionRectangleConstraintsInterface))
  self\setGenericProfile(genericProfile)
  vector = self\getGenericProfile()\getGenericProfileDataWorkerTypeVector()
  size = vector\size()
  for index = 0, size - 1
    genericProfileDataWorkerType = vector\get(index)
    self.logUtil\putF('Adding Listener: ' .. require('allbinary_java').to_string(genericProfileDataWorkerType), self, self.commonStrings.CONSTRUCTOR)
    if rawequal(genericProfileDataWorkerType, GenericProfileDataWorkerType.COMPARISON)
      self\getCaptureWorker()\addListenerInterface(self\getImageComparisonWorker())
    elseif rawequal(genericProfileDataWorkerType, GenericProfileDataWorkerType.MOTION)
      self\getImageComparisonWorker()\addListenerInterface(self\getMotionRectanglesWorker())
  return self
GenericInputAutomationWorker.new = (...) ->
  self = setmetatable({}, GenericInputAutomationWorker)
  GenericInputAutomationWorker._jinit(self, ...)
  return self
GenericInputAutomationWorker.processDataWorkerResults = =>
  self.logUtil\putF(self.commonStrings.START, self, self.PROCESS_DATA_WORKER_RESULTS)
  self\waitForDataWorkers()
  cacheInterface = CapturedBufferedImagesCacheSingleton.getInstance()
  keyArray = cacheInterface\keySet()\toArray()
  if (keyArray.n or (#keyArray)) > 0
    self.logUtil\putF('Image Available', self, self.PROCESS_DATA_WORKER_RESULTS)
    self\setFrame(keyArray[(keyArray.n or (#keyArray)) - 1 + 1])
    if self\getFrame() > self.lastFrame_pGenericInputAutomationWorker
      self.logUtil\putF('Processing new frame: ' .. require('allbinary_java').to_string(self\getFrame()), self, self.PROCESS_DATA_WORKER_RESULTS)
      hashMap = self\getGenericProfile()\getGenericProfileActions()\getHashMap()
      set = hashMap\keySet()
      self.logUtil\putF('Processing ' .. require('allbinary_java').to_string(set\size()) .. 'Actions', self, self.PROCESS_DATA_WORKER_RESULTS)
      actionNameArray = set\toArray()
      size = (actionNameArray.n or (#actionNameArray))
      for index = 0, size - 1
        actionNameString = actionNameArray[index + 1]
        self.logUtil\putF('Processing Action: ' .. require('allbinary_java').to_string(actionNameString), self, self.PROCESS_DATA_WORKER_RESULTS)
        genericProfileAction = hashMap\get(actionNameString)
        genericProfileActionScript = genericProfileAction\getGenericProfileActionScript()
        vector = genericProfileActionScript\getProfileActionConditionInterfaceVector()
        CaptureWorkerUtil.processProfileActionConditions(vector, self\getFrame())
      self.lastFrame_pGenericInputAutomationWorker = self\getFrame()
  else
    self.logUtil\putF('Image Not Available', self, self.PROCESS_DATA_WORKER_RESULTS)
  return
java_overload(GenericInputAutomationWorker, 'processDataWorkerResults', 0, nil, '')
GenericInputAutomationWorker.process = =>
  self.logUtil\putF(self.commonStrings.START, self, self.commonStrings.PROCESS)
  self\startDataWorkers()
  self\processDataWorkerResults()
  return
java_overload(GenericInputAutomationWorker, 'process', 0, nil, '')
GenericInputAutomationWorker.getGenericProfile = =>
  return self.genericProfile_pGenericInputAutomationWorker
java_overload(GenericInputAutomationWorker, 'getGenericProfile', 0, nil, '')
GenericInputAutomationWorker.setGenericProfile = (genericProfile) =>
  self.genericProfile_pGenericInputAutomationWorker = genericProfile
  return
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'GenericProfile'))
  java_overload(GenericInputAutomationWorker, 'setGenericProfile', 1, jm_fn_3, 'ClassOrInterfaceType:GenericProfile')
GenericInputAutomationWorker.getFrame = =>
  return self.frame_pGenericInputAutomationWorker
java_overload(GenericInputAutomationWorker, 'getFrame', 0, nil, '')
GenericInputAutomationWorker.setFrame = (frame) =>
  self.frame_pGenericInputAutomationWorker = frame
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or math.type(java_a1) == 'integer')
  java_overload(GenericInputAutomationWorker, 'setFrame', 1, jm_fn_4, 'ClassOrInterfaceType:Long')
return GenericInputAutomationWorker

