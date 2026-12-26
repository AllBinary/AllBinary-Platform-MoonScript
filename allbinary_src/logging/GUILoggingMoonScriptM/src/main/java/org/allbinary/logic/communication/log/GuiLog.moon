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
-- package org.allbinary.logic.communication.log
GuiLog = {}
package.loaded['org.allbinary.logic.communication.log.GuiLog'] = GuiLog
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
GridLayout = java_lazy('java.awt.GridLayout')
JDialog = java_lazy('javax.swing.JDialog')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
JLabel = java_lazy('javax.swing.JLabel')
JScrollPane = java_lazy('javax.swing.JScrollPane')
JTextArea = java_lazy('javax.swing.JTextArea')
LogFormatUtil = java_lazy('org.allbinary.logic.communication.log.LogFormatUtil')
PreLogUtil = java_lazy('org.allbinary.logic.communication.log.PreLogUtil')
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
GuiLog.__index = GuiLog
GuiLog.className = 'GuiLog'
GuiLog.javaClassName = 'org.allbinary.logic.communication.log.GuiLog'
GuiLog._init_fields = =>
  self.logFormatUtil_pGuiLog = LogFormatUtil.getInstance()
  self.commonStrings_pGuiLog = CommonStrings.getInstance()
  return
GuiLog.getInstance = ->
  return GuiLog.instance_f
GuiLog._jinit = (self) ->
  GuiLog._init_fields(self)
  return self
GuiLog.new = (...) ->
  self = setmetatable({}, GuiLog)
  GuiLog._jinit(self, ...)
  return self
GuiLog.showDialog = (msg) =>
  error = JDialog.new()
  size = ((((#msg) * 9) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  x = size
  if x > 550
    x = 550
  error\getContentPane()\setLayout(GridLayout.new(1, 1))
  if size > 255
    y = 550
    error\setSize(x, y)
    error\getContentPane()\add(JScrollPane.new(JTextArea.new(msg)))
  elseif size > 0
    y = 50
    error\setSize(x, y)
    error\getContentPane()\add(JScrollPane.new(JLabel.new(msg)))
  error\show()
  return
GuiLog.put_j3_1 = (specialMessage, anyType, functionName) =>
  return self\put(specialMessage, anyType, functionName, nil)
GuiLog.put_j4_1 = (specialMessage, anyType, functionName, exception) =>
  jm_fn_3 = ->
    data = self.logFormatUtil_pGuiLog\get(specialMessage, (require('allbinary_java').get_class(anyType).javaClassName or require('allbinary_java').get_class(anyType).className), functionName, exception)
    self\showDialog(data)
    print(data)
    do
      return '__jreturn', data
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      PreLogUtil.putOE(self.commonStrings_pGuiLog.EXCEPTION, self, 'put', e)
      return 'Logging Error'
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
GuiLog.put_j3_2 = (specialMessage, className, functionName) =>
  return self\put(specialMessage, className, functionName, nil)
GuiLog.put_j4_2 = (specialMessage, className, functionName, exception) =>
  jm_fn_4 = ->
    data = self.logFormatUtil_pGuiLog\get(specialMessage, className, functionName, exception)
    self\showDialog(data)
    print(data)
    do
      return '__jreturn', data
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      PreLogUtil.putOE(self.commonStrings_pGuiLog.EXCEPTION, self, 'put', e)
      return 'Logging Error'
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
GuiLog.put = (...) =>
  count = select('#', ...)
  if count == 3
    return self\put_j3(...)
  if count == 4
    return self\put_j4(...)
  error('No method put takes ' .. count .. ' arguments')
  return
GuiLog.put__jdispatcher = GuiLog.put
GuiLog.put_j3 = (...) =>
  java_a1, java_a2, java_a3 = ...
  if true and (java_a1 == nil or type(java_a1) == 'string') and (java_a2 == nil or type(java_a2) == 'string') and (java_a3 == nil or type(java_a3) == 'string')
    return GuiLog.put_j3_2(self, ...)
  return GuiLog.put_j3_1(self, ...)
GuiLog.put_j4 = (...) =>
  java_a1, java_a2, java_a3, java_a4 = ...
  if true and (java_a1 == nil or type(java_a1) == 'string') and (java_a2 == nil or type(java_a2) == 'string') and (java_a3 == nil or type(java_a3) == 'string') and (java_a4 == nil or java_is(java_a4, 'Exception'))
    return GuiLog.put_j4_2(self, ...)
  return GuiLog.put_j4_1(self, ...)
GuiLog.instance_f = GuiLog.new()
return GuiLog

