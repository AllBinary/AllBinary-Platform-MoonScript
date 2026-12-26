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
-- package org.allbinary.business.init
InitInfo = {}
package.loaded['org.allbinary.business.init.InitInfo'] = InitInfo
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
HashMap = java_lazy('java.util.HashMap')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
PreLogUtil = java_lazy('org.allbinary.logic.communication.log.PreLogUtil')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
AbPath = java_lazy('org.allbinary.logic.io.path.AbPath')
BooleanUtil = java_lazy('org.allbinary.logic.java.bool.BooleanUtil')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
InitException = java_lazy('org.allbinary.business.init.InitException')
InitInfoEntity = java_lazy('org.allbinary.business.init.InitInfoEntity')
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
InitInfo.__index = InitInfo
InitInfo.className = 'InitInfo'
InitInfo.javaClassName = 'org.allbinary.business.init.InitInfo'
InitInfo._init_fields = =>
  self.TESTING = 'TESTING'
  self.MAINPATH = 'MAINPATH'
  self.TESTHTMLPATH = 'TESTHTMLPATH'
  self.testing_pInitInfo = nil
  self.mainPath_pInitInfo = nil
  self.testHtmlPath_pInitInfo = nil
  self.hasRead_pInitInfo = false
  return
InitInfo.getInstance = ->
  return InitInfo.instance_f
InitInfo._jinit = (self) ->
  InitInfo._init_fields(self)
  return self
InitInfo.new = (...) ->
  self = setmetatable({}, InitInfo)
  InitInfo._jinit(self, ...)
  return self
InitInfo.set_j0 = =>
  jm_fn_3 = ->
    initInfoEntity = InitInfoEntity.new()
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().PRELOADER)
      PreLogUtil.put('created entity', 'InitInfo', 'set()')
    if not (initInfoEntity\is())
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().PRELOADER)
        PreLogUtil.put('adding', 'InitInfo', 'set()')
      initInfoEntity\add()
    else
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().PRELOADER)
        PreLogUtil.put('update', 'InitInfo', 'set()')
      initInfoEntity\update()
    self.hasRead_pInitInfo = false
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().PRELOADERERROR)
        PreLogUtil.putOE('error', 'InitInfo', 'set()', e)
  if not try_ok
    error(try_error, 0)
  return
InitInfo.set_j1 = (hashMap) =>
  jm_fn_4 = ->
    self.testing_pInitInfo = hashMap\get(self.TESTING)
    self.mainPath_pInitInfo = AbPath.new(hashMap\get(self.MAINPATH), StringUtil.getInstance().EMPTY_STRING)
    self.testHtmlPath_pInitInfo = AbPath.new(hashMap\get(self.TESTHTMLPATH), StringUtil.getInstance().EMPTY_STRING)
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().PRELOADERERROR)
        PreLogUtil.putOE('error', 'InitInfo', 'set()', e)
  if not try_ok
    error(try_error, 0)
  return
InitInfo.set = (...) =>
  count = select('#', ...)
  if count == 0
    return self\set_j0(...)
  if count == 1
    return self\set_j1(...)
  error('No method set takes ' .. count .. ' arguments')
  return
InitInfo.set__jdispatcher = InitInfo.set
InitInfo.get = =>
  jm_fn_5 = ->
    self.testing_pInitInfo = nil
    self.mainPath_pInitInfo = nil
    self.testHtmlPath_pInitInfo = nil
    initInfoEntity = InitInfoEntity.new()
    initInfoEntity\get()
    return
  try_ok, try_error, try_value = pcall(jm_fn_5)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().PRELOADERERROR)
        PreLogUtil.putOE('error', 'InitInfo', 'set()', e)
      return
  if not try_ok
    error(try_error, 0)
  return
InitInfo.setHasRead = (value) =>
  self.hasRead_pInitInfo = value
  return
InitInfo.updateIfNeeded = =>
  jm_fn_6 = ->
    if not (self.hasRead_pInitInfo)
      self.hasRead_pInitInfo = true
      self\get()
    return
  try_ok, try_error, try_value = pcall(jm_fn_6)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().PRELOADERERROR)
        PreLogUtil.putOE('error', 'InitInfo', 'updateIfNeeded()', e)
      return
  if not try_ok
    error(try_error, 0)
  return
InitInfo.isTesting = =>
  jm_fn_7 = ->
    self\updateIfNeeded()
    do
      return '__jreturn', BooleanUtil.getInstance()\getFromString(self.testing_pInitInfo)
    return
  try_ok, try_error, try_value = pcall(jm_fn_7)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().PRELOADERERROR)
        PreLogUtil.putOE('error', 'InitInfo', 'updateIfNeeded()', e)
      return false
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
InitInfo.getTesting = =>
  self\updateIfNeeded()
  return self.testing_pInitInfo
InitInfo.getTestHtmlPath = =>
  self\updateIfNeeded()
  if not rawequal(self.testHtmlPath_pInitInfo, nil)
    return require('allbinary_java').to_string(self.testHtmlPath_pInitInfo)
  else
    return nil
  return
InitInfo.getMainPath = =>
  self\updateIfNeeded()
  if not rawequal(self.mainPath_pInitInfo, nil)
    return require('allbinary_java').to_string(self.mainPath_pInitInfo)
  else
    return nil
  return
InitInfo.setTesting = (value) =>
  self.testing_pInitInfo = value
  return
InitInfo.setTestHtmlPath = (value) =>
  self.testHtmlPath_pInitInfo = value
  return
InitInfo.setMainPath = (value) =>
  self.mainPath_pInitInfo = value
  return
InitInfo.isMainPathValid = (abPath) =>
  return true
InitInfo.isTestHtmlPathValid = (abPath) =>
  return true
InitInfo.isTestingValid = (testing) =>
  return BooleanUtil.getInstance()\isStringBoolean(testing)
InitInfo.toHashMap = =>
  hashMap = StdUtil.getInstance()\createHashMap()
  hashMap\put(self.TESTING, self\getTesting())
  hashMap\put(self.MAINPATH, self\getMainPath())
  hashMap\put(self.TESTHTMLPATH, self\getTestHtmlPath())
  return hashMap
InitInfo.instance_f = InitInfo.new()
return InitInfo

