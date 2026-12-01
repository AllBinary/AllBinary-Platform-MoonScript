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
HideVirtualKeyboardRunnable.__index = HideVirtualKeyboardRunnable
HideVirtualKeyboardRunnable.className = 'HideVirtualKeyboardRunnable'
HideVirtualKeyboardRunnable.javaClassName = 'org.allbinary.android.input.api3.HideVirtualKeyboardRunnable'
HideVirtualKeyboardRunnable.java_implements = ' Runnable '
HideVirtualKeyboardRunnable.java_interfaces = ->
  return {Runnable}
HideVirtualKeyboardRunnable._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  if self.activity == nil
    self.activity = nil
  return
HideVirtualKeyboardRunnable._jinit = (self, activity) ->
  HideVirtualKeyboardRunnable._init_fields(self)
  self.activity = activity
  return self
HideVirtualKeyboardRunnable.new = (...) ->
  self = setmetatable({}, HideVirtualKeyboardRunnable)
  HideVirtualKeyboardRunnable._jinit(self, ...)
  return self
HideVirtualKeyboardRunnable.run = =>
  commonStrings = CommonStrings.getInstance()
  jm_fn_3 = ->
    inputMethodManager = self.activity\getSystemService(Context.INPUT_METHOD_SERVICE)
    viewCompositeInterface = self.activity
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
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(commonStrings.EXCEPTION, self, commonStrings.RUN, e)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
return HideVirtualKeyboardRunnable

