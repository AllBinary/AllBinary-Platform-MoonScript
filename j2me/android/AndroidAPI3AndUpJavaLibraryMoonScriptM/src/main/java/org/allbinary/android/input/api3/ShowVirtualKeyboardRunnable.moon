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
ShowVirtualKeyboardRunnable = {}
package.loaded['org.allbinary.android.input.api3.ShowVirtualKeyboardRunnable'] = ShowVirtualKeyboardRunnable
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
ShowVirtualKeyboardRunnable.__index = ShowVirtualKeyboardRunnable
ShowVirtualKeyboardRunnable.className = 'ShowVirtualKeyboardRunnable'
ShowVirtualKeyboardRunnable.javaClassName = 'org.allbinary.android.input.api3.ShowVirtualKeyboardRunnable'
ShowVirtualKeyboardRunnable.java_implements = ' Runnable '
ShowVirtualKeyboardRunnable.java_interfaces = ->
  return {Runnable}
ShowVirtualKeyboardRunnable._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  if self.activity == nil
    self.activity = nil
  return
ShowVirtualKeyboardRunnable._jinit = (self, activity) ->
  ShowVirtualKeyboardRunnable._init_fields(self)
  self.activity = activity
  return self
ShowVirtualKeyboardRunnable.new = (...) ->
  self = setmetatable({}, ShowVirtualKeyboardRunnable)
  ShowVirtualKeyboardRunnable._jinit(self, ...)
  return self
ShowVirtualKeyboardRunnable.run = =>
  jm_fn_3 = ->
    inputMethodManager = self.activity\getSystemService(Context.INPUT_METHOD_SERVICE)
    viewCompositeInterface = self.activity
    if rawequal(viewCompositeInterface, nil)
      ForcedLogUtil.log('Activity Null', self)
    view = viewCompositeInterface\getView()
    inputMethodManager\toggleSoftInputFromWindow(view\getWindowToken(), InputMethodManager.SHOW_FORCED, 0)
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    commonStrings = CommonStrings.getInstance()
    self.logUtil\put(commonStrings.EXCEPTION, self, commonStrings.RUN, e)
  return
return ShowVirtualKeyboardRunnable

