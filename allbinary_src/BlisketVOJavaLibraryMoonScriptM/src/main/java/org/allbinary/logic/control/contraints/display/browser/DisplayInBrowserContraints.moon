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
-- package org.allbinary.logic.control.contraints.display.browser
DisplayInBrowserContraints = {}
package.loaded['org.allbinary.logic.control.contraints.display.browser.DisplayInBrowserContraints'] = DisplayInBrowserContraints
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
Node = java_lazy('org.w3c.dom.Node')
DisplayInBrowserContraintsInterface = require('org.allbinary.logic.control.contraints.display.browser.DisplayInBrowserContraintsInterface')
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
DisplayInBrowserContraints.__index = DisplayInBrowserContraints
DisplayInBrowserContraints.className = 'DisplayInBrowserContraints'
DisplayInBrowserContraints.javaClassName = 'org.allbinary.logic.control.contraints.display.browser.DisplayInBrowserContraints'
DisplayInBrowserContraints.java_implements = ' DisplayInBrowserContraintsInterface '
DisplayInBrowserContraints.java_interfaces = ->
  return {DisplayInBrowserContraintsInterface}
DisplayInBrowserContraints._init_fields = =>
  if self.frameable == nil
    self.frameable = false
  if self.mountable == nil
    self.mountable = false
  if self.quickFrameable == nil
    self.quickFrameable = false
  if self.mountedLink == nil
    self.mountedLink = nil
  return
DisplayInBrowserContraints._jinit = (self, node) ->
  DisplayInBrowserContraints._init_fields(self)
  return self
DisplayInBrowserContraints.new = (...) ->
  self = setmetatable({}, DisplayInBrowserContraints)
  DisplayInBrowserContraints._jinit(self, ...)
  return self
DisplayInBrowserContraints.isMountable = =>
  return self.mountable
DisplayInBrowserContraints.setMountable = (mountable) =>
  self.mountable = mountable
  return
DisplayInBrowserContraints.isFrameable = =>
  return self.frameable
DisplayInBrowserContraints.setFrameable = (frameable) =>
  self.frameable = frameable
  return
DisplayInBrowserContraints.isQuickFrameable = =>
  return self.quickFrameable
DisplayInBrowserContraints.setQuickFrameable = (quickFrameable) =>
  self.quickFrameable = quickFrameable
  return
DisplayInBrowserContraints.getMountedLink = =>
  return self.mountedLink
DisplayInBrowserContraints.setMountedLink = (mountedLink) =>
  self.mountedLink = mountedLink
  return
return DisplayInBrowserContraints

