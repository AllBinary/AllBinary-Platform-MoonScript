-- Generated Code Do Not Modify
-- package org.allbinary.android
ToastUtil = {}
package.loaded['org.allbinary.android.ToastUtil'] = ToastUtil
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
Context = java_lazy('android.content.Context')
View = java_lazy('android.view.View')
Toast = java_lazy('android.widget.Toast')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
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
ToastUtil.__index = ToastUtil
ToastUtil.className = 'ToastUtil'
ToastUtil.javaClassName = 'org.allbinary.android.ToastUtil'
MakeToast = {}
MakeToast.__index = MakeToast
MakeToast.className = 'MakeToast'
MakeToast.javaClassName = 'org.allbinary.android.ToastUtil$MakeToast'
MakeToast.java_implements = ' Runnable '
MakeToast.java_interfaces = ->
  return {Runnable}
ToastUtil.MakeToast = MakeToast
MakeToast._init_fields = =>
  if self.context == nil
    self.context = nil
  if self.string_ == nil
    self.string_ = nil
  if self.time == nil
    self.time = 0
  return
MakeToast._jinit = (self, context, string_, time) ->
  MakeToast._init_fields(self)
  self.context = context
  self.string_ = string_
  self.time = time
  return self
MakeToast.new = (...) ->
  self = setmetatable({}, MakeToast)
  MakeToast._jinit(self, ...)
  return self
MakeToast.run = =>
  logUtil = LogUtil.getInstance()
  jm_fn_3 = ->
    Toast.makeText(self.context, self.string_, self.time)\show()
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    commonStrings = CommonStrings.getInstance()
    logUtil\put(commonStrings.EXCEPTION, self, commonStrings.RUN, e)
  return
ToastUtil._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  return
ToastUtil._jinit = (self) ->
  ToastUtil._init_fields(self)
  return self
ToastUtil.new = ->
  return ToastUtil._jinit(setmetatable({}, ToastUtil))
ToastUtil.getInstance = ->
  return ToastUtil.instance_f
ToastUtil.makeToast = (view, context, message, time) =>
  view\post(MakeToast.new(context, message, time))
  return
ToastUtil.instance_f = ToastUtil.new()
return ToastUtil

