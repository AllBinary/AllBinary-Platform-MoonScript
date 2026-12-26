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
-- package org.allbinary.input.automation.robot
InputRobotFactory = {}
package.loaded['org.allbinary.input.automation.robot.InputRobotFactory'] = InputRobotFactory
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
GraphicsDevice = java_lazy('java.awt.GraphicsDevice')
GraphicsEnvironment = java_lazy('java.awt.GraphicsEnvironment')
Collection = java_lazy('java.util.Collection')
Iterator = java_lazy('java.util.Iterator')
Set = java_lazy('java.util.Set')
HelpSet = java_lazy('javax.help.HelpSet')
HelpSetEvent = java_lazy('javax.help.event.HelpSetEvent')
HelpSetListener = java_lazy('javax.help.event.HelpSetListener')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
JavaHelpSetNotifier = java_lazy('org.allbinary.logic.java.help.JavaHelpSetNotifier')
InterfaceUtil = java_lazy('org.allbinary.logic.java.anyType.InterfaceUtil')
SecuredNativeLibraryInterface = java_lazy('org.allbinary.logic.system.loader.SecuredNativeLibraryInterface')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
ABHashtable = java_lazy('org.allbinary.util.ABHashtable')
InputRobot = java_lazy('org.allbinary.input.automation.robot.InputRobot')
InputRobotInterface = java_lazy('org.allbinary.input.automation.robot.InputRobotInterface')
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
InputRobotFactory.__index = InputRobotFactory
InputRobotFactory.className = 'InputRobotFactory'
InputRobotFactory.javaClassName = 'org.allbinary.input.automation.robot.InputRobotFactory'
InputRobotFactory._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings_pInputRobotFactory = CommonStrings.getInstance()
  self.hashtable_pInputRobotFactory = StdUtil.getInstance()\createHashtable()
  if self.helpSetListenerInterface_pInputRobotFactory == nil
    self.helpSetListenerInterface_pInputRobotFactory = nil
  return
InputRobotFactory.getInstance = ->
  return InputRobotFactory.inputRobotFactory
InputRobotFactory._jinit = (self) ->
  InputRobotFactory._init_fields(self)
  jm_fn_3 = ->
    graphenv = GraphicsEnvironment.getLocalGraphicsEnvironment()
    screens = graphenv\getScreenDevices()
    inputRobotInterface = nil
    for i = 0, (screens.n or (#screens)) - 1
      inputRobotInterface = InputRobot.new(screens[i + 1])
      self.logUtil\putF('Adding Robot: ' .. require('allbinary_java').to_string(inputRobotInterface\getName()), self, 'getRobots')
      self\get()\put(inputRobotInterface\getName(), inputRobotInterface)
    self.logUtil\putF('Number Of Robots: ' .. require('allbinary_java').to_string(self.hashtable_pInputRobotFactory\size()), self, 'getRobots')
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\putF(self.commonStrings_pInputRobotFactory.EXCEPTION, self, self.commonStrings_pInputRobotFactory.CONSTRUCTOR)
  if not try_ok
    error(try_error, 0)
  return self
InputRobotFactory.new = (...) ->
  self = setmetatable({}, InputRobotFactory)
  InputRobotFactory._jinit(self, ...)
  return self
InputRobotFactory.addListener = (helpSetListenerInterface) =>
  self.helpSetListenerInterface_pInputRobotFactory = helpSetListenerInterface
  return
InputRobotFactory.add = (inputRobotInterface) =>
  self.logUtil\putF('Adding InputRobotInterface: ' .. require('allbinary_java').to_string(inputRobotInterface\getName()), self, 'add')
  self\get()\put(inputRobotInterface\getName(), inputRobotInterface)
  helpSet = inputRobotInterface\getHelpSet()
  if not rawequal(self.helpSetListenerInterface_pInputRobotFactory, nil)
    if not rawequal(helpSet, nil)
      if not (JavaHelpSetNotifier.isNotified(helpSet))
        helpSetEvent = HelpSetEvent.new(self, helpSet, HelpSetEvent.HELPSET_ADDED)
        self.helpSetListenerInterface_pInputRobotFactory\helpSetAdded(helpSetEvent)
    else
      self.logUtil\putF('Null HelpSet For: ' .. require('allbinary_java').to_string(inputRobotInterface\getName()), self, 'add')
  else
    self.logUtil\putF('No HelpSet Listener', self, 'add')
  return
InputRobotFactory.loadLibraries = =>
  set = self\get()\keySet()
  self.logUtil\putF('Loading Libraries', self, 'loadLibraries')
  nameArray = set\toArray()
  size = (nameArray.n or (#nameArray))
  for index = 0, size - 1
    inputRobotInterface = InputRobotFactory.getInstance()\get(nameArray[index + 1])
    InputRobotFactory.loadLibrary(inputRobotInterface)
  return
InputRobotFactory.loadLibraries = (collection) ->
  logUtil = LogUtil.getInstance()
  logUtil\putF('Loading Libraries', 'InputRobotFactory', 'loadLibraries')
  iterator = collection\iterator()
  while iterator\hasNext()
    InputRobotFactory.loadLibrary(iterator\next())
  return
InputRobotFactory.loadLibrary = (inputRobotInterface) ->
  logUtil = LogUtil.getInstance()
  if InterfaceUtil.isImplemented(SecuredNativeLibraryInterface, inputRobotInterface)
    logUtil\putF('Loading Library: ' .. require('allbinary_java').to_string(inputRobotInterface\getName()), 'InputRobotFactory', 'loadLibraries')
    securedNativeLibraryInterface = inputRobotInterface
    securedNativeLibraryInterface\load()
  return
InputRobotFactory.unloadLibraries = =>
  self.logUtil\putF('Unloading Libraries', self, 'unloadLibraries')
  set = self\get()\keySet()
  inputRobotInterface = nil
  inputRobotArray = set\toArray()
  size = (inputRobotArray.n or (#inputRobotArray))
  for index = 0, size - 1
    inputRobotInterface = self\get(inputRobotArray[index + 1])
    if InterfaceUtil.isImplemented(SecuredNativeLibraryInterface, inputRobotInterface)
      self.logUtil\putF('Unloading Library: ' .. require('allbinary_java').to_string(inputRobotInterface\getName()), self, 'unloadLibraries')
      securedNativeLibraryInterface = inputRobotInterface
      securedNativeLibraryInterface\unload()
  return
InputRobotFactory.get_j0 = =>
  return self.hashtable_pInputRobotFactory
InputRobotFactory.get_j1 = (name) =>
  self.logUtil\putF('Getting Robot: ' .. require('allbinary_java').to_string(name), self, 'getRobots')
  return self.hashtable_pInputRobotFactory\get(name)
InputRobotFactory.get = (...) =>
  count = select('#', ...)
  if count == 0
    return self\get_j0(...)
  if count == 1
    return self\get_j1(...)
  error('No method get takes ' .. count .. ' arguments')
  return
InputRobotFactory.get__jdispatcher = InputRobotFactory.get
InputRobotFactory.inputRobotFactory = InputRobotFactory.new()
return InputRobotFactory

