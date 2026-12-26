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
-- package org.allbinary.input.automation.module.osgi
InputAutomationNewBundleRunnable = {}
package.loaded['org.allbinary.input.automation.module.osgi.InputAutomationNewBundleRunnable'] = InputAutomationNewBundleRunnable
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
File = java_lazy('java.io.File')
FileFilter = java_lazy('java.io.FileFilter')
FileInputStream = java_lazy('java.io.FileInputStream')
URL = java_lazy('java.net.URL')
HashMap = java_lazy('java.util.HashMap')
Set = java_lazy('java.util.Set')
JarInputStream = java_lazy('java.util.jar.JarInputStream')
Manifest = java_lazy('java.util.jar.Manifest')
Bundle = java_lazy('org.osgi.framework.Bundle')
BundleContext = java_lazy('org.osgi.framework.BundleContext')
Constants = java_lazy('org.osgi.framework.Constants')
InputAutomationBundleActivator = java_lazy('bundle.input.automation.InputAutomationBundleActivator')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
FileWrapperUtil = java_lazy('org.allbinary.logic.io.file.FileWrapperUtil')
SubDirectory = java_lazy('org.allbinary.logic.io.file.directory.SubDirectory')
BasicFileFilterUtil = java_lazy('org.allbinary.logic.io.file.filter.BasicFileFilterUtil')
CommonLabels = java_lazy('org.allbinary.string.CommonLabels')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
RunnableInterface = java_lazy('org.allbinary.thread.RunnableInterface')
TimeDelayHelper = java_lazy('org.allbinary.time.TimeDelayHelper')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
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
InputAutomationNewBundleRunnable.__index = InputAutomationNewBundleRunnable
InputAutomationNewBundleRunnable.className = 'InputAutomationNewBundleRunnable'
InputAutomationNewBundleRunnable.javaClassName = 'org.allbinary.input.automation.module.osgi.InputAutomationNewBundleRunnable'
InputAutomationNewBundleRunnable.java_implements = ' RunnableInterface '
InputAutomationNewBundleRunnable.java_interfaces = ->
  return {RunnableInterface}
InputAutomationNewBundleRunnable._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  if self.inputAutomationBundleActivator_pInputAutomationNewBundleRunnable == nil
    self.inputAutomationBundleActivator_pInputAutomationNewBundleRunnable = nil
  if self.running_pInputAutomationNewBundleRunnable == nil
    self.running_pInputAutomationNewBundleRunnable = false
  if self.fileBasicArrayList_pInputAutomationNewBundleRunnable == nil
    self.fileBasicArrayList_pInputAutomationNewBundleRunnable = nil
  return
InputAutomationNewBundleRunnable._jinit = (self, inputAutomationBundleActivator) ->
  InputAutomationNewBundleRunnable._init_fields(self)
  self.inputAutomationBundleActivator_pInputAutomationNewBundleRunnable = inputAutomationBundleActivator
  self.fileBasicArrayList_pInputAutomationNewBundleRunnable = BasicArrayListD.new()
  return self
InputAutomationNewBundleRunnable.new = (...) ->
  self = setmetatable({}, InputAutomationNewBundleRunnable)
  InputAutomationNewBundleRunnable._jinit(self, ...)
  return self
InputAutomationNewBundleRunnable.setThread = (thread) =>
  return
InputAutomationNewBundleRunnable.isRunning = =>
  return self.running_pInputAutomationNewBundleRunnable
InputAutomationNewBundleRunnable.setRunning = (running) =>
  self.running_pInputAutomationNewBundleRunnable = running
  return
InputAutomationNewBundleRunnable.updateModules = =>
  self.logUtil\putF(self.commonStrings.START, self, 'updateModules')
  list = self\findNewModules()
  size = list\size()
  bundle = nil
  for index = 0, size - 1
    bundle = self\install(list\get(index))
    if not rawequal(bundle, nil)
      bundle\start(InputAutomationNewBundleRunnable.MODULES_START_LEVEL)
  return
InputAutomationNewBundleRunnable.getAllJarSymbolicNameHashMap = =>
  self.logUtil\putF(self.commonStrings.START, self, 'getAllJarSymbolicNameHashMap')
  hashMap = StdUtil.getInstance()\createHashMap()
  jarFileBasicArrayList = self\getJarModuleFileBasicArrayList()
  self.logUtil\putF('Jar Module Files: ' .. require('allbinary_java').to_string(jarFileBasicArrayList), self, 'getAllJarSymbolicNameHashMap')
  size = jarFileBasicArrayList\size()
  file = nil
  for index = 0, size - 1
    file = jarFileBasicArrayList\get(index)
    if not (file\isDirectory())
      fileInputStream = FileInputStream.new(file)
      jarInputStream = JarInputStream.new(fileInputStream)
      manifest = jarInputStream\getManifest()
      if rawequal(manifest, nil)
        nil
      else
        symbolicName = manifest\getMainAttributes()\getValue(Constants.BUNDLE_SYMBOLICNAME)
        if not rawequal(symbolicName, nil)
          hashMap\put(symbolicName, URL.new(InputAutomationNewBundleRunnable.FILE + file\getAbsolutePath()))
  return hashMap
InputAutomationNewBundleRunnable.getJarModuleFileBasicArrayList = =>
  self.logUtil\putF(self.commonStrings.START, self, 'getJarModuleFileBasicArrayList')
  baseJarPath = require('java.lang.System').getProperty(InputAutomationNewBundleRunnable.JAR_DIR_PROP)
  if (string.sub(baseJarPath, 1, #InputAutomationNewBundleRunnable.FILE) == InputAutomationNewBundleRunnable.FILE)
    baseJarPath = string.sub(baseJarPath, (#InputAutomationNewBundleRunnable.FILE) + 1)
  jarFileFilter = BasicFileFilterUtil.getInstance('.jar')
  path = require('allbinary_java').to_string(baseJarPath) .. require('allbinary_java').to_string(InputAutomationNewBundleRunnable.INPUT_AUTMATION_MODULE_BUNDLE_JAR_PATH)
  self.logUtil\putF('Path: ' .. require('allbinary_java').to_string(path), self, 'getJarModuleFileBasicArrayList')
  file = File.new(path)
  self.logUtil\putF('File: ' .. require('allbinary_java').to_string(file\getAbsolutePath()) .. ' isDirectory: ' .. require('allbinary_java').to_string(file\isDirectory()), self, 'getJarModuleFileBasicArrayList')
  return SubDirectory.getInstance()\search(jarFileFilter, FileWrapperUtil.wrapFile(file))
InputAutomationNewBundleRunnable.getInstalledJarSymbolicNameBasicArrayList = =>
  self.logUtil\putF(self.commonStrings.START, self, 'getInstalledJarSymbolicNameBasicArrayList')
  vector = BasicArrayListD.new()
  bundleContext = InputAutomationBundleActivator.getBundleContext()
  bundleArray = bundleContext\getBundles()
  if not rawequal(bundleArray, nil)
    self.logUtil\putF('bundleArray: ' .. require('allbinary_java').to_string((bundleArray.n or (#bundleArray))), self, 'getInputAutomationModuleServices')
    for index = 0, (bundleArray.n or (#bundleArray)) - 1
      bundle = bundleArray[index + 1]
      vector\add(bundle\getSymbolicName())
  return vector
InputAutomationNewBundleRunnable.isInstalled = (symbolicName) =>
  self.logUtil\putF(require('allbinary_java').to_string(CommonLabels.getInstance().START) .. require('allbinary_java').to_string(symbolicName), self, 'isInstalled')
  list = self\getInstalledJarSymbolicNameBasicArrayList()
  size = list\size()
  nextSymbolicName = nil
  for index = 0, size - 1
    nextSymbolicName = list\get(index)
    if rawequal(((nextSymbolicName < symbolicName and (-1)) or (nextSymbolicName > symbolicName and 1) or 0), 0)
      return true
  return false
InputAutomationNewBundleRunnable.findNewModules = =>
  self.logUtil\putF(self.commonStrings.START, self, 'findNewModules')
  vector = BasicArrayListD.new()
  hashMap = self\getAllJarSymbolicNameHashMap()
  self.logUtil\putF('All: ' .. require('allbinary_java').to_string(hashMap), self, 'findNewModules')
  set = hashMap\keySet()
  symbolicNameArray = set\toArray()
  size = (symbolicNameArray.n or (#symbolicNameArray))
  for index = 0, size - 1
    symbolicName = symbolicNameArray[index + 1]
    if not (self\isInstalled(symbolicName))
      vector\add(hashMap\get(symbolicName))
  return vector
InputAutomationNewBundleRunnable.install = (url) =>
  self.logUtil\putF(CommonLabels.getInstance().START + url, self, 'install')
  bundleContext = InputAutomationBundleActivator.getBundleContext()
  return bundleContext\installBundle(require('allbinary_java').to_string(url))
InputAutomationNewBundleRunnable.run = =>
  jm_fn_3 = ->
    self.logUtil\putF(self.commonStrings.START, self, self.commonStrings.RUN)
    self\setRunning(true)
    timeHelper = TimeDelayHelper.new(1000)
    while self\isRunning()
      timeHelper\setStartTimeTNT()
      self.logUtil\putF(CommonLabels.getInstance().ELAPSED + timeHelper\getElapsedTNT(), self, self.commonStrings.RUN)
      self\updateModules()
      break
    self.logUtil\putF(self.commonStrings.END, self, self.commonStrings.RUN)
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put(self.commonStrings.EXCEPTION, self, self.commonStrings.RUN, e)
  if not try_ok
    error(try_error, 0)
  return
InputAutomationNewBundleRunnable.FILE = 'file:'
InputAutomationNewBundleRunnable.JAR_DIR_PROP = 'org.knopflerfish.gosg.jars'
InputAutomationNewBundleRunnable.INPUT_AUTMATION_MODULE_BUNDLE_JAR_PATH = 'ia/auto'
InputAutomationNewBundleRunnable.MODULES_START_LEVEL = 8
return InputAutomationNewBundleRunnable

