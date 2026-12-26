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
-- package org.allbinary.business.installer
InitializeCloud = {}
package.loaded['org.allbinary.business.installer.InitializeCloud'] = InitializeCloud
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
PATH_GLOBALS = java_lazy('org.allbinary.globals.PATH_GLOBALS')
URLGLOBALS = java_lazy('org.allbinary.globals.URLGLOBALS')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
AbIOSystem = java_lazy('org.allbinary.logic.io.AbIOSystem')
AbFile = java_lazy('org.allbinary.logic.io.file.AbFile')
FileUtil = java_lazy('org.allbinary.logic.io.file.FileUtil')
Directory = java_lazy('org.allbinary.logic.io.file.directory.Directory')
AbPath = java_lazy('org.allbinary.logic.io.path.AbPath')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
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
InitializeCloud.__index = InitializeCloud
InitializeCloud.className = 'InitializeCloud'
InitializeCloud.javaClassName = 'org.allbinary.business.installer.InitializeCloud'
InitializeCloud._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  return
InitializeCloud._jinit = (self) ->
  InitializeCloud._init_fields(self)
  return self
InitializeCloud.new = (...) ->
  self = setmetatable({}, InitializeCloud)
  InitializeCloud._jinit(self, ...)
  return self
InitializeCloud.initialize = (cloud, overwriteNewer, overwriteAll, current, total) =>
  jm_fn_3 = ->
    if AbIOSystem.getInstance()\isType('com.vobject.appengine.java.io')
      stringBuffer = StringMaker.new()
      stringBuffer\append(URLGLOBALS.getWebappPath())
      stringBuffer\append(cloud)
      stringBuffer\append(PATH_GLOBALS.getInstance().DATA_PATH)
      path = AbPath.new(require('allbinary_java').to_string(stringBuffer), StringUtil.getInstance().EMPTY_STRING)
      stringBuffer\delete(0, stringBuffer\length())
      stringBuffer\append(URLGLOBALS.getWebappPath())
      realPath = AbPath.new(require('allbinary_java').to_string(stringBuffer), StringUtil.getInstance().EMPTY_STRING)
      file = AbFile.createAbFileFromAbPath(path)
      fileBasicArrayList = Directory.getInstance()\search(file, true)
      size = fileBasicArrayList\size()
      stringBuffer\delete(0, stringBuffer\length())
      stringBuffer\append('Searched: ')
      stringBuffer\append(path\toFileSystemString())
      stringBuffer\append(' BasicArrayList: ')
      stringBuffer\appendint(size)
      portion = (((java_idiv(size, total) + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
      start = (((portion * current) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
      end_ = (((start + portion) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
      if end_ > size
        end_ = size
      stringBuffer\append(' Section: ')
      stringBuffer\appendint(start)
      stringBuffer\append(' - ')
      stringBuffer\appendint(end_)
      self.logUtil\putF(require('allbinary_java').to_string(stringBuffer), self, 'initialize()')
      nextFile = nil
      for index = start, end_ - 1
        nextFile = fileBasicArrayList\get(index)
        if nextFile\isDirectory()
          nil
        else
          FileUtil.getInstance()\copyToCloud(nextFile, path, realPath, cloud, overwriteNewer, overwriteAll)
      self.logUtil\putF('Copied Files To Cloud', self, 'initialize()')
    do
      return '__jreturn', true
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put('Unable to copy installer files into cloud', self, 'initialize()', e)
      return false
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
InitializeCloud.CLOUD = 'cloud/'
InitializeCloud.CLOUD_UPDATE = 'cloudupdate/'
return InitializeCloud

