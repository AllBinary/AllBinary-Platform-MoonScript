-- 
-- AllBinary Open License Version 1
-- Copyright (c) 2022 AllBinary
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
-- package org.allbinary.graphics.displayable.screen
WebCommandProcessor = {}
package.loaded['org.allbinary.graphics.displayable.screen.WebCommandProcessor'] = WebCommandProcessor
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
Canvas = java_lazy('javax.microedition.lcdui.Canvas')
Command = java_lazy('javax.microedition.lcdui.Command')
CommandListener = java_lazy('javax.microedition.lcdui.CommandListener')
Intent = java_lazy('android.content.Intent')
TsUtil = java_lazy('org.allbinary.TsUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
AboutCommandProcessor = java_lazy('org.allbinary.graphics.displayable.screen.AboutCommandProcessor')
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
WebCommandProcessor.__index = WebCommandProcessor
WebCommandProcessor.className = 'WebCommandProcessor'
WebCommandProcessor.javaClassName = 'org.allbinary.graphics.displayable.screen.WebCommandProcessor'
WebCommandProcessor._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.aboutCommandProcessor_pWebCommandProcessor = AboutCommandProcessor.getInstance()
  self.WEB_VIEW_ACTIVITY_pWebCommandProcessor = 'org.allbinary.android.activity.WebViewActivity'
  self.list = BasicArrayListD.new()
  return
WebCommandProcessor._jinit = (self) ->
  WebCommandProcessor._init_fields(self)
  return self
WebCommandProcessor.new = ->
  return WebCommandProcessor._jinit(setmetatable({}, WebCommandProcessor))
WebCommandProcessor.getInstance = ->
  return WebCommandProcessor.instance_f
WebCommandProcessor.process = (midletCommandListener, command, canvas) =>
  jm_fn_3 = ->
    context = self.aboutCommandProcessor_pWebCommandProcessor\getContext()
    intent = Intent.new(context, TsUtil.getInstance()\getClassClassLoader(self)\loadClass(self.WEB_VIEW_ACTIVITY_pWebCommandProcessor))
    intent\putExtra(self.aboutCommandProcessor_pWebCommandProcessor.URL, self.list\removeAt(0))
    intent\setFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
    context\startActivity(intent)
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'ClassNotFoundException')
      try_ok = true
      e = try_error
      commonStrings = CommonStrings.getInstance()
      self.logUtil\put(commonStrings.EXCEPTION, self, 'process', e)
  if not try_ok
    error(try_error, 0)
  return
WebCommandProcessor.instance_f = WebCommandProcessor.new()
return WebCommandProcessor

