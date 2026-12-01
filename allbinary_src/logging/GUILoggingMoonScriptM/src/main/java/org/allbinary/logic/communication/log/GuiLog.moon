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
GuiLog.__index = GuiLog
GuiLog.className = 'GuiLog'
GuiLog.javaClassName = 'org.allbinary.logic.communication.log.GuiLog'
GuiLog._init_fields = =>
  self.logFormatUtil = LogFormatUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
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
  size = (#msg) * 9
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
    data = self.logFormatUtil\get(specialMessage, (getmetatable(anyType).javaClassName or getmetatable(anyType).className), functionName, exception)
    self\showDialog(data)
    print(data)
    do
      return '__jreturn', data
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    PreLogUtil.putOE(self.commonStrings.EXCEPTION, self, 'put', e)
    return 'Logging Error'
  if try_ok and try_error == '__jreturn'
    return try_value
  return
GuiLog.put_j3_2 = (specialMessage, className, functionName) =>
  return self\put(specialMessage, className, functionName, nil)
GuiLog.put_j4_2 = (specialMessage, className, functionName, exception) =>
  jm_fn_4 = ->
    data = self.logFormatUtil\get(specialMessage, className, functionName, exception)
    self\showDialog(data)
    print(data)
    do
      return '__jreturn', data
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    PreLogUtil.putOE(self.commonStrings.EXCEPTION, self, 'put', e)
    return 'Logging Error'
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

