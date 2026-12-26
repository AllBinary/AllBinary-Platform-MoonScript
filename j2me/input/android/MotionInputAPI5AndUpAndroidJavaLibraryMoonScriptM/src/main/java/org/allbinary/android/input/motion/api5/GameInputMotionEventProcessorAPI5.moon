-- 
-- AllBinary Open License Version 1
-- Copyright (c) 2009 AllBinary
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
-- package org.allbinary.android.input.motion.api5
GameInputMotionEventProcessorAPI5 = {}
package.loaded['org.allbinary.android.input.motion.api5.GameInputMotionEventProcessorAPI5'] = GameInputMotionEventProcessorAPI5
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
MotionEvent = java_lazy('android.view.MotionEvent')
BaseGameInputMotionEventProcessor = require('org.allbinary.android.input.motion.BaseGameInputMotionEventProcessor')
DisplayInfoSingleton = java_lazy('org.allbinary.graphics.displayable.DisplayInfoSingleton')
ScalableListener = java_lazy('org.allbinary.graphics.displayable.ScalableListener')
AllMotionRecognizer = java_lazy('org.allbinary.input.motion.AllMotionRecognizer')
MotionRecognizer = java_lazy('org.allbinary.input.motion.MotionRecognizer')
NullUtil = java_lazy('org.allbinary.logic.NullUtil')
ForcedLogUtil = java_lazy('org.allbinary.logic.communication.log.ForcedLogUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
GameInputMotionInfoAPI5 = java_lazy('org.allbinary.android.input.motion.api5.GameInputMotionInfoAPI5')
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
GameInputMotionEventProcessorAPI5.__index = GameInputMotionEventProcessorAPI5
GameInputMotionEventProcessorAPI5.className = 'GameInputMotionEventProcessorAPI5'
GameInputMotionEventProcessorAPI5.javaClassName = 'org.allbinary.android.input.motion.api5.GameInputMotionEventProcessorAPI5'
setmetatable(GameInputMotionEventProcessorAPI5, {__index: BaseGameInputMotionEventProcessor})
GameInputMotionEventProcessorAPI5._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.displayInfo_pGameInputMotionEventProcessorAPI5 = DisplayInfoSingleton.getInstance()
  if self.motionRecognizerArray_pGameInputMotionEventProcessorAPI5 == nil
    self.motionRecognizerArray_pGameInputMotionEventProcessorAPI5 = nil
  if self.TOTAL_MINUS_ONE_pGameInputMotionEventProcessorAPI5 == nil
    self.TOTAL_MINUS_ONE_pGameInputMotionEventProcessorAPI5 = 0
  return
GameInputMotionEventProcessorAPI5.getInstance = ->
  if rawequal(GameInputMotionEventProcessorAPI5.instance_f, NullUtil.getInstance().NULL_OBJECT)
    GameInputMotionEventProcessorAPI5.instance_f = GameInputMotionEventProcessorAPI5.new()
  return GameInputMotionEventProcessorAPI5.instance_f
GameInputMotionEventProcessorAPI5._jinit = (self) ->
  java_super_init(BaseGameInputMotionEventProcessor, self)
  GameInputMotionEventProcessorAPI5._init_fields(self)
  size = GameInputMotionInfoAPI5.getInstance().MAX_POINTERS
  self.motionRecognizerArray_pGameInputMotionEventProcessorAPI5 = java_new_array(nil, size)
  self.TOTAL_MINUS_ONE_pGameInputMotionEventProcessorAPI5 = (((size - 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  for index = 0, size - 1
    self.motionRecognizerArray_pGameInputMotionEventProcessorAPI5[index + 1] = AllMotionRecognizer.new()
  return self
GameInputMotionEventProcessorAPI5.new = (...) ->
  self = setmetatable({}, GameInputMotionEventProcessorAPI5)
  GameInputMotionEventProcessorAPI5._jinit(self, ...)
  return self
GameInputMotionEventProcessorAPI5.isValid = (pointerId) =>
  if pointerId > self.TOTAL_MINUS_ONE_pGameInputMotionEventProcessorAPI5
    message = 'Log that the pointer Ids are not what would be expected or Android has more than what I set my stuff to support pointerId: '
    ForcedLogUtil.log(require('allbinary_java').to_string(message) .. require('allbinary_java').to_string(pointerId), self)
    return false
  else
    return true
  return
do
  jm_fn_3 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(GameInputMotionEventProcessorAPI5, 'isValid', 1, jm_fn_3, 'INT:')
GameInputMotionEventProcessorAPI5.process = (motionEvent) =>
  jm_fn_4 = ->
    action = motionEvent\getAction() & MotionEvent.ACTION_MASK
    total = (self.motionRecognizerArray_pGameInputMotionEventProcessorAPI5.n or (#self.motionRecognizerArray_pGameInputMotionEventProcessorAPI5))
    if total > motionEvent\getPointerCount()
      total = motionEvent\getPointerCount()
    else
      message = 'Log that Android has more pointers than I have expected so increase it motionEvent.getPointerCount(): '
      ForcedLogUtil.log(require('allbinary_java').to_string(message) .. require('allbinary_java').to_string(motionEvent\getPointerCount()), self)
    totalMinusOne = (((total - 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
    if rawequal(action, MotionEvent.ACTION_POINTER_DOWN) or rawequal(action, MotionEvent.ACTION_POINTER_UP)
      pointerIndex = (((motionEvent\getAction() & MotionEvent.ACTION_POINTER_ID_MASK)) // (1 << ((MotionEvent.ACTION_POINTER_ID_SHIFT) & 31)))
      pointerId = motionEvent\getPointerId(pointerIndex)
      if self\isValid(pointerId)
        scalableListener = self.displayInfo_pGameInputMotionEventProcessorAPI5\getScalableListener()
        x = java_int(((motionEvent\getX(pointerIndex) - self.displayInfo_pGameInputMotionEventProcessorAPI5\getLeft()) / scalableListener\getRatio(self.displayInfo_pGameInputMotionEventProcessorAPI5\getRatio())))
        y = java_int(((motionEvent\getY(pointerIndex) - self.displayInfo_pGameInputMotionEventProcessorAPI5\getTop()) / scalableListener\getRatio(self.displayInfo_pGameInputMotionEventProcessorAPI5\getRatio())))
        if rawequal(action, MotionEvent.ACTION_POINTER_DOWN)
          self.motionRecognizerArray_pGameInputMotionEventProcessorAPI5[pointerId + 1]\processStartMotionEvent(x, y, motionEvent\getDeviceId(), 0)
        else
          self.motionRecognizerArray_pGameInputMotionEventProcessorAPI5[pointerId + 1]\processEndMotionEvent(x, y, motionEvent\getDeviceId(), 0)
      do
        return '__jreturn'
    if rawequal(action, MotionEvent.ACTION_DOWN)
      for pointerIndex = totalMinusOne, 0, -1
        pointerId = motionEvent\getPointerId(pointerIndex)
        if self\isValid(pointerId)
          scalableListener = self.displayInfo_pGameInputMotionEventProcessorAPI5\getScalableListener()
          x = java_int(((motionEvent\getX(pointerIndex) - self.displayInfo_pGameInputMotionEventProcessorAPI5\getLeft()) / scalableListener\getRatio(self.displayInfo_pGameInputMotionEventProcessorAPI5\getRatio())))
          y = java_int(((motionEvent\getY(pointerIndex) - self.displayInfo_pGameInputMotionEventProcessorAPI5\getTop()) / scalableListener\getRatio(self.displayInfo_pGameInputMotionEventProcessorAPI5\getRatio())))
          self.motionRecognizerArray_pGameInputMotionEventProcessorAPI5[pointerId + 1]\processStartMotionEvent(x, y, motionEvent\getDeviceId(), 0)
    elseif rawequal(action, MotionEvent.ACTION_UP) or rawequal(action, MotionEvent.ACTION_CANCEL)
      for pointerIndex = totalMinusOne, 0, -1
        pointerId = motionEvent\getPointerId(pointerIndex)
        if self\isValid(pointerId)
          scalableListener = self.displayInfo_pGameInputMotionEventProcessorAPI5\getScalableListener()
          x = java_int(((motionEvent\getX(pointerIndex) - self.displayInfo_pGameInputMotionEventProcessorAPI5\getLeft()) / scalableListener\getRatio(self.displayInfo_pGameInputMotionEventProcessorAPI5\getRatio())))
          y = java_int(((motionEvent\getY(pointerIndex) - self.displayInfo_pGameInputMotionEventProcessorAPI5\getTop()) / scalableListener\getRatio(self.displayInfo_pGameInputMotionEventProcessorAPI5\getRatio())))
          self.motionRecognizerArray_pGameInputMotionEventProcessorAPI5[pointerId + 1]\processEndMotionEvent(x, y, motionEvent\getDeviceId(), 0)
    elseif rawequal(action, MotionEvent.ACTION_MOVE)
      for pointerIndex = totalMinusOne, 0, -1
        pointerId = motionEvent\getPointerId(pointerIndex)
        if self\isValid(pointerId)
          scalableListener = self.displayInfo_pGameInputMotionEventProcessorAPI5\getScalableListener()
          x = java_int(((motionEvent\getX(pointerIndex) - self.displayInfo_pGameInputMotionEventProcessorAPI5\getLeft()) / scalableListener\getRatio(self.displayInfo_pGameInputMotionEventProcessorAPI5\getRatio())))
          y = java_int(((motionEvent\getY(pointerIndex) - self.displayInfo_pGameInputMotionEventProcessorAPI5\getTop()) / scalableListener\getRatio(self.displayInfo_pGameInputMotionEventProcessorAPI5\getRatio())))
          self.motionRecognizerArray_pGameInputMotionEventProcessorAPI5[pointerId + 1]\processDraggedMotionEvent(x, y, motionEvent\getDeviceId(), 0)
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put(self.commonStrings.EXCEPTION, self, self.commonStrings.PROCESS, e)
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
do
  jm_fn_5 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'MotionEvent'))
  java_overload(GameInputMotionEventProcessorAPI5, 'process', 1, jm_fn_5, 'ClassOrInterfaceType:MotionEvent')
GameInputMotionEventProcessorAPI5.instance_f = NullUtil.getInstance().NULL_OBJECT
return GameInputMotionEventProcessorAPI5

