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
-- package org.allbinary.business.backup
BlisketBackupFactory = {}
package.loaded['org.allbinary.business.backup.BlisketBackupFactory'] = BlisketBackupFactory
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
StoreFrontInterface = java_lazy('org.allbinary.business.context.modules.storefront.StoreFrontInterface')
StoreFrontsEntity = java_lazy('org.allbinary.data.tables.context.module.storefronts.StoreFrontsEntity')
StoreFrontsEntityFactory = java_lazy('org.allbinary.data.tables.context.module.storefronts.StoreFrontsEntityFactory')
PATH_GLOBALS = java_lazy('org.allbinary.globals.PATH_GLOBALS')
URLGLOBALS = java_lazy('org.allbinary.globals.URLGLOBALS')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
PreLogUtil = java_lazy('org.allbinary.logic.communication.log.PreLogUtil')
AbFile = java_lazy('org.allbinary.logic.io.file.AbFile')
Directory = java_lazy('org.allbinary.logic.io.file.directory.Directory')
ZipFileUtil = java_lazy('org.allbinary.logic.io.file.zip.ZipFileUtil')
AbPath = java_lazy('org.allbinary.logic.io.path.AbPath')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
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
BlisketBackupFactory.__index = BlisketBackupFactory
BlisketBackupFactory.className = 'BlisketBackupFactory'
BlisketBackupFactory.javaClassName = 'org.allbinary.business.backup.BlisketBackupFactory'
BlisketBackupFactory._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.stringUtil_pBlisketBackupFactory = StringUtil.getInstance()
  self.commonStrings_pBlisketBackupFactory = CommonStrings.getInstance()
  self.directory_pBlisketBackupFactory = Directory.getInstance()
  return
BlisketBackupFactory._jinit = (self) ->
  BlisketBackupFactory._init_fields(self)
  return self
BlisketBackupFactory.new = ->
  return BlisketBackupFactory._jinit(setmetatable({}, BlisketBackupFactory))
BlisketBackupFactory.getInstance = ->
  return BlisketBackupFactory.instance_f
BlisketBackupFactory.getFileBasicArrayList = (pathString) =>
  path = AbPath.new(pathString, self.stringUtil_pBlisketBackupFactory.EMPTY_STRING)
  file = AbFile.createAbFileFromAbPath(path)
  return self.directory_pBlisketBackupFactory\search(file, true)
BlisketBackupFactory.backup_j0 = =>
  jm_fn_3 = ->
    self.logUtil\putF(self.commonStrings_pBlisketBackupFactory.START, self, 'backup()')
    stringBuffer = StringMaker.new()
    stringBuffer\append(URLGLOBALS.getWebappPath())
    stringBuffer\append(PATH_GLOBALS.getInstance().BACKUP_PATH)
    backupPath = require('allbinary_java').to_string(stringBuffer)
    path = AbPath.new(backupPath, self.stringUtil_pBlisketBackupFactory.EMPTY_STRING)
    fileBasicArrayList = self\getFileBasicArrayList(backupPath)
    self\backup(fileBasicArrayList, require('allbinary_java').to_string(path\toFileSystemString()) .. 'backup.zip')
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put(self.commonStrings_pBlisketBackupFactory.EXCEPTION, self, 'backup()', e)
  if not try_ok
    error(try_error, 0)
  return
BlisketBackupFactory.backupViews = =>
  jm_fn_4 = ->
    self.logUtil\putF(self.commonStrings_pBlisketBackupFactory.START, self, 'backupViews()')
    stringBuffer = StringMaker.new()
    stringBuffer\append(URLGLOBALS.getWebappPath())
    stringBuffer\append(PATH_GLOBALS.getInstance().BACKUP_PATH)
    backupPath = require('allbinary_java').to_string(stringBuffer)
    path = AbPath.new(backupPath, self.stringUtil_pBlisketBackupFactory.EMPTY_STRING)
    fileBasicArrayList = BasicArrayListD.new()
    storeFrontsEntity = StoreFrontsEntityFactory.getInstance()\getStoreFrontsEntityInstance()
    storeFrontNamesBasicArrayList = storeFrontsEntity\getStoreFrontNames()
    size = storeFrontNamesBasicArrayList\size()
    nextStore = nil
    viewsPath = nil
    for index = 0, size - 1
      nextStore = storeFrontNamesBasicArrayList\get(index)
      stringBuffer\delete(0, stringBuffer\length())
      stringBuffer\append(URLGLOBALS.getWebappPath())
      stringBuffer\append(PATH_GLOBALS.getInstance().VIEWS_PATH)
      stringBuffer\append(nextStore)
      viewsPath = require('allbinary_java').to_string(stringBuffer)
      stringBuffer\delete(0, stringBuffer\length())
      stringBuffer\append('Backup Store Views: ')
      stringBuffer\append(nextStore)
      stringBuffer\append(' from: ')
      stringBuffer\append(viewsPath)
      PreLogUtil.put(require('allbinary_java').to_string(stringBuffer), self, 'backupViews()')
      fileBasicArrayList\addAllList(self\getFileBasicArrayList(viewsPath))
    self\backup(fileBasicArrayList, require('allbinary_java').to_string(path\toFileSystemString()) .. 'backupViews.zip')
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put(self.commonStrings_pBlisketBackupFactory.EXCEPTION, self, 'backupViews()', e)
  if not try_ok
    error(try_error, 0)
  return
BlisketBackupFactory.backupResources = =>
  jm_fn_5 = ->
    self.logUtil\putF(self.commonStrings_pBlisketBackupFactory.START, self, 'backupResources()')
    stringBuffer = StringMaker.new()
    stringBuffer\append(URLGLOBALS.getWebappPath())
    stringBuffer\append(PATH_GLOBALS.getInstance().BACKUP_PATH)
    backupPath = require('allbinary_java').to_string(stringBuffer)
    path = AbPath.new(backupPath, self.stringUtil_pBlisketBackupFactory.EMPTY_STRING)
    fileBasicArrayList = BasicArrayListD.new()
    storeFrontsEntity = StoreFrontsEntityFactory.getInstance()\getStoreFrontsEntityInstance()
    storeFrontNamesBasicArrayList = storeFrontsEntity\getStoreFrontNames()
    size = storeFrontNamesBasicArrayList\size()
    nextStore = nil
    storeFrontInterface = nil
    resourcesPath = nil
    for index = 0, size - 1
      nextStore = storeFrontNamesBasicArrayList\get(index)
      storeFrontInterface = storeFrontsEntity\getStoreFrontInterface(nextStore)
      stringBuffer\delete(0, stringBuffer\length())
      stringBuffer\append(URLGLOBALS.getWebappPath())
      stringBuffer\append(storeFrontInterface\getCurrentHostNamePath())
      stringBuffer\append(storeFrontInterface\getCategoryPath())
      resourcesPath = require('allbinary_java').to_string(stringBuffer)
      stringBuffer\delete(0, stringBuffer\length())
      stringBuffer\append('Backup Store Resrouces: ')
      stringBuffer\append(nextStore)
      stringBuffer\append(' from: ')
      stringBuffer\append(resourcesPath)
      PreLogUtil.put(require('allbinary_java').to_string(stringBuffer), self, 'backupResources()')
      fileBasicArrayList\addAllList(self\getFileBasicArrayList(resourcesPath))
    self\backup(fileBasicArrayList, require('allbinary_java').to_string(path\toFileSystemString()) .. 'backupResources.zip')
    return
  try_ok, try_error, try_value = pcall(jm_fn_5)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put(self.commonStrings_pBlisketBackupFactory.EXCEPTION, self, 'backupResources()', e)
  if not try_ok
    error(try_error, 0)
  return
BlisketBackupFactory.backupJsps = =>
  jm_fn_6 = ->
    self.logUtil\putF(self.commonStrings_pBlisketBackupFactory.START, self, 'backupJsps()')
    stringBuffer = StringMaker.new()
    stringBuffer\append(URLGLOBALS.getWebappPath())
    stringBuffer\append(PATH_GLOBALS.getInstance().BACKUP_PATH)
    backupPath = require('allbinary_java').to_string(stringBuffer)
    path = AbPath.new(backupPath, self.stringUtil_pBlisketBackupFactory.EMPTY_STRING)
    fileBasicArrayList = BasicArrayListD.new()
    storeFrontsEntity = StoreFrontsEntityFactory.getInstance()\getStoreFrontsEntityInstance()
    storeFrontNamesBasicArrayList = storeFrontsEntity\getStoreFrontNames()
    size = storeFrontNamesBasicArrayList\size()
    nextStore = nil
    for index = 0, size - 1
      nextStore = storeFrontNamesBasicArrayList\get(index)
      PreLogUtil.put('Backup Store Jsps: ' .. require('allbinary_java').to_string(nextStore), self, 'backupJsps()')
      stringBuffer\delete(0, stringBuffer\length())
      stringBuffer\append(URLGLOBALS.getWebappPath())
      stringBuffer\append(nextStore)
      fileBasicArrayList\addAllList(self\getFileBasicArrayList(require('allbinary_java').to_string(stringBuffer)))
    self\backup(fileBasicArrayList, require('allbinary_java').to_string(path\toFileSystemString()) .. 'backupJsps.zip')
    return
  try_ok, try_error, try_value = pcall(jm_fn_6)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put(self.commonStrings_pBlisketBackupFactory.EXCEPTION, self, 'backupJsps()', e)
  if not try_ok
    error(try_error, 0)
  return
BlisketBackupFactory.backup_j2 = (fileBasicArrayList, zipFile) =>
  jm_fn_7 = ->
    stringBuffer = StringMaker.new()
    stringBuffer\delete(0, stringBuffer\length())
    stringBuffer\append('ZipFile: ')
    stringBuffer\append(zipFile)
    stringBuffer\append(' BasicArrayList: ')
    stringBuffer\appendint(fileBasicArrayList\size())
    PreLogUtil.put('Creating Backup Zip File: ' .. require('allbinary_java').to_string(require('allbinary_java').to_string(stringBuffer)), self, 'backup()')
    ZipFileUtil.getInstance()\create(zipFile, fileBasicArrayList)
    self.logUtil\putF('Created Backup Zip File', self, 'backup()')
    return
  try_ok, try_error, try_value = pcall(jm_fn_7)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put(self.commonStrings_pBlisketBackupFactory.EXCEPTION, self, 'backup()', e)
  if not try_ok
    error(try_error, 0)
  return
BlisketBackupFactory.backup = (...) =>
  count = select('#', ...)
  if count == 0
    return self\backup_j0(...)
  if count == 2
    return self\backup_j2(...)
  error('No method backup takes ' .. count .. ' arguments')
  return
BlisketBackupFactory.backup__jdispatcher = BlisketBackupFactory.backup
BlisketBackupFactory.instance_f = BlisketBackupFactory.new()
return BlisketBackupFactory

