-- Generated Code Do Not Modify
-- package org.allbinary.android
ToastUtil = {}
package.loaded['org.allbinary.android.ToastUtil'] = ToastUtil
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
Context = java_lazy('android.content.Context')
View = java_lazy('android.view.View')
Toast = java_lazy('android.widget.Toast')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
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
  if self.context_pMakeToast == nil
    self.context_pMakeToast = nil
  if self.string__pMakeToast == nil
    self.string__pMakeToast = nil
  if self.time_pMakeToast == nil
    self.time_pMakeToast = 0
  return
MakeToast._jinit = (self, context, string_, time) ->
  MakeToast._init_fields(self)
  self.context_pMakeToast = context
  self.string__pMakeToast = string_
  self.time_pMakeToast = time
  return self
MakeToast.new = (...) ->
  self = setmetatable({}, MakeToast)
  MakeToast._jinit(self, ...)
  return self
MakeToast.run = =>
  logUtil = LogUtil.getInstance()
  jm_fn_3 = ->
    Toast.makeText(self.context_pMakeToast, self.string__pMakeToast, self.time_pMakeToast)\show()
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      commonStrings = CommonStrings.getInstance()
      logUtil\put(commonStrings.EXCEPTION, self, commonStrings.RUN, e)
  if not try_ok
    error(try_error, 0)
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

