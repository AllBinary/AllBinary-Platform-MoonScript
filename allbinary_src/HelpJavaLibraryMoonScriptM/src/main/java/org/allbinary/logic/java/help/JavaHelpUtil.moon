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
-- package org.allbinary.logic.java.help
JavaHelpUtil = {}
package.loaded['org.allbinary.logic.java.help.JavaHelpUtil'] = JavaHelpUtil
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
Point = java_lazy('java.awt.Point')
Dimension = java_lazy('java.awt.Dimension')
ActionEvent = java_lazy('java.awt.event.ActionEvent')
File = java_lazy('java.io.File')
URI = java_lazy('java.net.URI')
URL = java_lazy('java.net.URL')
CSH = java_lazy('javax.help.CSH')
HelpBroker = java_lazy('javax.help.HelpBroker')
HelpSet = java_lazy('javax.help.HelpSet')
JLabel = java_lazy('javax.swing.JLabel')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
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
JavaHelpUtil.__index = JavaHelpUtil
JavaHelpUtil.className = 'JavaHelpUtil'
JavaHelpUtil.javaClassName = 'org.allbinary.logic.java.help.JavaHelpUtil'
JavaHelpUtil._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.point = Point.new(0, 0)
  self.dimension = Dimension.new(640, 480)
  self.contextSensitiveHelpActionEvent = ActionEvent.new(JLabel.new(), ActionEvent.ACTION_FIRST, nil)
  self.commonStrings = CommonStrings.getInstance()
  return
JavaHelpUtil.getInstance = ->
  return JavaHelpUtil.instance_f
JavaHelpUtil._jinit = (self) ->
  JavaHelpUtil._init_fields(self)
  return self
JavaHelpUtil.new = (...) ->
  self = setmetatable({}, JavaHelpUtil)
  JavaHelpUtil._jinit(self, ...)
  return self
JavaHelpUtil.getHelpSet_j1_1 = (filePath) =>
  jm_fn_3 = ->
    helpSetURI = File.new(filePath)\toURI()
    helpSetURL = helpSetURI\toURL()
    do
      return '__jreturn', self\getHelpSet(helpSetURL)
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, JavaHelpUtil.getInstance(), 'set', e)
    return nil
  if try_ok and try_error == '__jreturn'
    return try_value
  return
JavaHelpUtil.getHelpSet_j1_2 = (url) =>
  jm_fn_4 = ->
    do
      return '__jreturn', HelpSet.new(nil, url)
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, JavaHelpUtil.getInstance(), 'set', e)
    return nil
  if try_ok and try_error == '__jreturn'
    return try_value
  return
JavaHelpUtil.getHelpSet = (...) =>
  count = select('#', ...)
  if count == 1
    return self\getHelpSet_j1(...)
  error('No method getHelpSet takes ' .. count .. ' arguments')
  return
JavaHelpUtil.getHelpSet__jdispatcher = JavaHelpUtil.getHelpSet
JavaHelpUtil.getHelpSet_j1 = (...) =>
  java_a1 = ...
  if true and (java_a1 == nil or type(java_a1) == 'string')
    return JavaHelpUtil.getHelpSet_j1_1(self, ...)
  return JavaHelpUtil.getHelpSet_j1_2(self, ...)
JavaHelpUtil.show = (helpSet) =>
  jm_fn_5 = ->
    helpBroker = helpSet\createHelpBroker()
    helpBroker\setLocation(self.point)
    helpBroker\setSize(self.dimension)
    CSH.DisplayHelpFromSource.new(helpBroker)\actionPerformed(self.contextSensitiveHelpActionEvent)
    self.logUtil\putF('CSH Action', JavaHelpUtil.getInstance(), 'show')
    return
  try_ok, try_error, try_value = pcall(jm_fn_5)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, JavaHelpUtil.getInstance(), 'show', e)
  return
JavaHelpUtil.main = (args) ->
  jm_fn_6 = ->
    javaHelpUtil = JavaHelpUtil.getInstance()
    javaHelpUtil\show(javaHelpUtil\getHelpSet('G:/mnt/bc/mydev/working/automation/InputAutomationJavaApplication/AllBinaryInputAutomationHelp/AllBinaryInputAutomation.hs'))
    return
  try_ok, try_error, try_value = pcall(jm_fn_6)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
  return
JavaHelpUtil.instance_f = JavaHelpUtil.new()
return JavaHelpUtil

