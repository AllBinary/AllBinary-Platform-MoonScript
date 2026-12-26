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
-- package org.allbinary.android.input.api3
HideVirtualKeyboardRunnable = {}
package.loaded['org.allbinary.android.input.api3.HideVirtualKeyboardRunnable'] = HideVirtualKeyboardRunnable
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
Activity = java_lazy('android.app.Activity')
Context = java_lazy('android.content.Context')
IBinder = java_lazy('android.os.IBinder')
View = java_lazy('android.view.View')
InputMethodManager = java_lazy('android.view.inputmethod.InputMethodManager')
ViewCompositeInterface = java_lazy('org.allbinary.android.activity.ViewCompositeInterface')
ForcedLogUtil = java_lazy('org.allbinary.logic.communication.log.ForcedLogUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
Runnable = require('java.lang.Runnable')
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
HideVirtualKeyboardRunnable.__index = HideVirtualKeyboardRunnable
HideVirtualKeyboardRunnable.className = 'HideVirtualKeyboardRunnable'
HideVirtualKeyboardRunnable.javaClassName = 'org.allbinary.android.input.api3.HideVirtualKeyboardRunnable'
HideVirtualKeyboardRunnable.java_implements = ' Runnable '
HideVirtualKeyboardRunnable.java_interfaces = ->
  return {Runnable}
HideVirtualKeyboardRunnable._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  if self.activity_pHideVirtualKeyboardRunnable == nil
    self.activity_pHideVirtualKeyboardRunnable = nil
  return
HideVirtualKeyboardRunnable._jinit = (self, activity) ->
  HideVirtualKeyboardRunnable._init_fields(self)
  self.activity_pHideVirtualKeyboardRunnable = activity
  return self
HideVirtualKeyboardRunnable.new = (...) ->
  self = setmetatable({}, HideVirtualKeyboardRunnable)
  HideVirtualKeyboardRunnable._jinit(self, ...)
  return self
HideVirtualKeyboardRunnable.run = =>
  commonStrings = CommonStrings.getInstance()
  jm_fn_3 = ->
    inputMethodManager = self.activity_pHideVirtualKeyboardRunnable\getSystemService(Context.INPUT_METHOD_SERVICE)
    viewCompositeInterface = self.activity_pHideVirtualKeyboardRunnable
    if rawequal(viewCompositeInterface, nil)
      ForcedLogUtil.log('Activity Null', self)
    view = viewCompositeInterface\getView()
    if rawequal(view\getWindowToken(), nil)
      self.logUtil\putF('Unable to hide virtual keyboard as window token is null - This usually happens during loading when the view is not attached to a window', self, commonStrings.RUN)
      do
        return '__jreturn'
    token = view\getWindowToken()
    inputMethodManager\hideSoftInputFromWindow(token, 0)
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put(commonStrings.EXCEPTION, self, commonStrings.RUN, e)
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
return HideVirtualKeyboardRunnable

