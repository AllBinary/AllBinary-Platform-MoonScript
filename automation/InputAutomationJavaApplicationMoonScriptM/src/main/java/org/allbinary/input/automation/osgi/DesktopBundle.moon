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
-- package org.allbinary.input.automation.osgi
DesktopBundle = {}
package.loaded['org.allbinary.input.automation.osgi.DesktopBundle'] = DesktopBundle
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
JDialog = java_lazy('javax.swing.JDialog')
Bundle = java_lazy('org.osgi.framework.Bundle')
BundleContext = java_lazy('org.osgi.framework.BundleContext')
InputAutomationBundleActivator = java_lazy('bundle.input.automation.InputAutomationBundleActivator')
BasicTextJDialog = java_lazy('org.allbinary.gui.dialog.BasicTextJDialog')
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
DesktopBundle.__index = DesktopBundle
DesktopBundle.className = 'DesktopBundle'
DesktopBundle.javaClassName = 'org.allbinary.input.automation.osgi.DesktopBundle'
DesktopBundle._init_fields = =>
  if self.bundle == nil
    self.bundle = nil
  return
DesktopBundle._jinit = (self) ->
  DesktopBundle._init_fields(self)
  bundleContext = InputAutomationBundleActivator.getBundleContext()
  if not rawequal(bundleContext, nil)
    bundleArray = bundleContext\getBundles()
    for index = 0, (bundleArray.n or (#bundleArray)) - 1
      bundle = bundleArray[index + 1]
      symbolicName = bundle\getSymbolicName()
      if rawequal(((symbolicName < DesktopBundle.DESKTOP_SYMBOLIC_NAME and (-1)) or (symbolicName > DesktopBundle.DESKTOP_SYMBOLIC_NAME and 1) or 0), 0)
        self.bundle = bundle
  else
    textJDialog = BasicTextJDialog.new('BundlContext is Null')
    textJDialog\setVisible(true)
  return self
DesktopBundle.new = (...) ->
  self = setmetatable({}, DesktopBundle)
  DesktopBundle._jinit(self, ...)
  return self
DesktopBundle.start = =>
  self.bundle\start()
  return
DesktopBundle.DESKTOP_SYMBOLIC_NAME = 'org.knopflerfish.bundle.desktop'
return DesktopBundle

