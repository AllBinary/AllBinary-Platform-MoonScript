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
-- package org.allbinary.logic.io.file
FileUtil = {}
package.loaded['org.allbinary.logic.io.file.FileUtil'] = FileUtil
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
InputStream = java_lazy('java.io.InputStream')
OutputStream = java_lazy('java.io.OutputStream')
URLGLOBALS = java_lazy('org.allbinary.globals.URLGLOBALS')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
PreLogUtil = java_lazy('org.allbinary.logic.communication.log.PreLogUtil')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
AbDataOutputStream = java_lazy('org.allbinary.logic.io.AbDataOutputStream')
AbFileInputStream = java_lazy('org.allbinary.logic.io.AbFileInputStream')
AbFileLocalInputStream = java_lazy('org.allbinary.logic.io.AbFileLocalInputStream')
AbIOSystem = java_lazy('org.allbinary.logic.io.AbIOSystem')
DataOutputStreamFactory = java_lazy('org.allbinary.logic.io.DataOutputStreamFactory')
FileStreamFactory = java_lazy('org.allbinary.logic.io.FileStreamFactory')
StreamUtil = java_lazy('org.allbinary.logic.io.StreamUtil')
Directory = java_lazy('org.allbinary.logic.io.file.directory.Directory')
AbPath = java_lazy('org.allbinary.logic.io.path.AbPath')
AbPathData = java_lazy('org.allbinary.logic.io.path.AbPathData')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
CommonLabels = java_lazy('org.allbinary.string.CommonLabels')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
File = java_lazy('java.io.File')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
AbFile = java_lazy('org.allbinary.logic.io.file.AbFile')
FilePathData = java_lazy('org.allbinary.logic.io.file.FilePathData')
FileUtil2 = java_lazy('org.allbinary.logic.io.file.FileUtil2')
FileWrapperUtil = java_lazy('org.allbinary.logic.io.file.FileWrapperUtil')
local java_exception
java_exception = (className, message, cause) ->
  if cause == nil and type(message) == 'table'
    cause = message
    message = tostring(message)
  exception = {className: className, message: message, cause: cause}
  exception.getMessage = =>
    return self.message
  exception.getCause = =>
    return self.cause
  exception.printStackTrace = =>
    print(debug.traceback(tostring(self)))
    return
  jm_fn_3 = (self) ->
    if self.message != nil
      return tostring(self.message)
    return self.className
  return setmetatable(exception, {__tostring: jm_fn_3})
local java_new_array
java_new_array = (default, size, ...) ->
  array = {n: size}
  if select('#', ...) > 0
    for index = 1, size
      array[index] = java_new_array(default, ...)
  else
    for index = 1, size
      array[index] = default
  return array
local java_typed_array
java_typed_array = (code, array) ->
  array.jt = code
  return array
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
FileUtil.__index = FileUtil
FileUtil.className = 'FileUtil'
FileUtil.javaClassName = 'org.allbinary.logic.io.file.FileUtil'
FileUtil._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.directory_pFileUtil = Directory.getInstance()
  self.logConfigTypeFactory_pFileUtil = LogConfigTypeFactory.getInstance()
  self.commonStrings_pFileUtil = CommonStrings.getInstance()
  self.streamUtil_pFileUtil = StreamUtil.getInstance()
  self.WRITE_LABEL_pFileUtil = 'Write file: '
  self.DATA_LABEL_pFileUtil = ' data: '
  self.WRITE_METHOD_pFileUtil = 'write'
  return
FileUtil.getInstance = ->
  return FileUtil.instance_f
FileUtil._jinit = (self) ->
  FileUtil._init_fields(self)
  return self
FileUtil.new = (...) ->
  self = setmetatable({}, FileUtil)
  FileUtil._jinit(self, ...)
  return self
FileUtil.write_j2_1 = (inputStream, file) =>
  dataOutputStream = DataOutputStreamFactory.getInstance()\getInstanceForAbFile(file)
  self\write(inputStream, dataOutputStream)
  return
FileUtil.write_j2_2 = (inputStream, dataOutputStream) =>
  jm_fn_4 = ->
    dataOutputStream = StreamUtil.getInstance()\get(inputStream, dataOutputStream, java_typed_array('B', java_new_array(0, 16384)))
    dataOutputStream\flush()
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  do
    StreamUtil.getInstance()\close(dataOutputStream)
  if not try_ok
    error(try_error, 0)
  return
FileUtil.write_j3 = (inputStream, dataOutputStream, buffer) =>
  jm_fn_5 = ->
    dataOutputStream = StreamUtil.getInstance()\get(inputStream, dataOutputStream, buffer)
    dataOutputStream\flush()
    return
  try_ok, try_error, try_value = pcall(jm_fn_5)
  do
    StreamUtil.getInstance()\close(dataOutputStream)
  if not try_ok
    error(try_error, 0)
  return
FileUtil.copy_j2_1 = (dataInputStream, dataOutputStream) =>
  jm_fn_6 = ->
    dataOutputStream = StreamUtil.getInstance()\get(dataInputStream, dataOutputStream, java_typed_array('B', java_new_array(0, 16384)))
    dataOutputStream\flush()
    return
  try_ok, try_error, try_value = pcall(jm_fn_6)
  do
    StreamUtil.getInstance()\close(dataOutputStream)
    StreamUtil.getInstance()\close(dataInputStream)
  if not try_ok
    error(try_error, 0)
  return
FileUtil.fixPath = (file, path, realPath, cloud) =>
  beginIndex = (((((string.find(file\getPath(), cloud, 1, true) or 0) - 1) + (#cloud)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  endIndex = ((string.find(file\getPath(), file\getName(), 1, true) or 0) - 1)
  fixedPathString = require('allbinary_java').to_string(realPath\toFileSystemString()) .. require('allbinary_java').to_string(string.sub(file\getPath(), (beginIndex) + 1, endIndex))
  fixedPath = AbPath.new(fixedPathString, StringUtil.getInstance().EMPTY_STRING)
  self.directory_pFileUtil\create(fixedPath)
  string_ = fixedPath\toFileSystemString()
  if LogConfigTypes.LOGGING\contains(self.logConfigTypeFactory_pFileUtil.FILE)
    self.logUtil\putF(string_, self, 'fixPath')
  outPath = AbPath.new(string_, file\getName())
  return outPath
FileUtil.copyToCloud_j4_1 = (file, path, realPath, cloud) =>
  self\copyToCloud(file, path, realPath, cloud, false, false)
  return
FileUtil.copyToCloud_j6 = (file, path, realPath, cloud, overwriteNewer, overwriteAll) =>
  jm_fn_7 = ->
    outPath = self\fixPath(file, path, realPath, cloud)
    outFile = AbFile.createAbFileFromAbPath(outPath)
    if not (self\copyPrepare(file, outFile, overwriteNewer, overwriteAll))
      do
        return '__jreturn'
    else
      if LogConfigTypes.LOGGING\contains(self.logConfigTypeFactory_pFileUtil.FILE)
        stringBuffer = StringMaker.new()
        stringBuffer\append('Out File: ')
        stringBuffer\append(outFile\getPath())
        stringBuffer\append(' In File: ')
        stringBuffer\append(file\getPath())
        stringBuffer\append(' to cloud.')
        self.logUtil\putF(require('allbinary_java').to_string(stringBuffer), FileUtil.getInstance(), 'copyToCloud')
    dataOutputStream = DataOutputStreamFactory.getInstance()\getInstanceForAbFile(outFile)
    fileInputStream = AbFileLocalInputStream.new(file)
    self\copy(fileInputStream, dataOutputStream)
    return
  try_ok, try_error, try_value = pcall(jm_fn_7)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      if LogConfigTypes.LOGGING\contains(self.logConfigTypeFactory_pFileUtil.FILEERROR)
        stringBuffer = StringMaker.new()
        stringBuffer\append('Error Copying File File: ')
        stringBuffer\append(require('allbinary_java').to_string(file))
        stringBuffer\append(' to cloud.')
        self.logUtil\put(require('allbinary_java').to_string(stringBuffer), FileUtil.getInstance(), 'copyToCloud', e)
      error(e, 0)
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
FileUtil.copyToCloud_j2 = (file, outFile) =>
  self\copyToCloud(file, outFile, false, false)
  return
FileUtil.copyToCloud_j4_2 = (file, outFile, overwriteNewer, overwriteAll) =>
  jm_fn_8 = ->
    stringBuffer = StringMaker.new()
    if not (self\copyPrepare(file, outFile, overwriteNewer, overwriteAll))
      do
        return '__jreturn'
    else
      if LogConfigTypes.LOGGING\contains(self.logConfigTypeFactory_pFileUtil.FILE)
        stringBuffer\delete(0, stringBuffer\length())
        stringBuffer\append('Out File: ')
        stringBuffer\append(outFile\getPath())
        stringBuffer\append(' In File: ')
        stringBuffer\append(file\getPath())
        stringBuffer\append(' to cloud.')
        self.logUtil\putF(require('allbinary_java').to_string(stringBuffer), FileUtil.getInstance(), 'copyToCloud')
    dataOutputStream = DataOutputStreamFactory.getInstance()\getInstanceForAbFile(outFile)
    fileInputStream = AbFileLocalInputStream.new(file)
    self\copy(fileInputStream, dataOutputStream)
    return
  try_ok, try_error, try_value = pcall(jm_fn_8)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      if LogConfigTypes.LOGGING\contains(self.logConfigTypeFactory_pFileUtil.FILEERROR)
        stringBuffer = StringMaker.new()
        stringBuffer\append('Error Copying File File: ')
        stringBuffer\append(require('allbinary_java').to_string(file))
        stringBuffer\append(' to cloud.')
        self.logUtil\put(require('allbinary_java').to_string(stringBuffer), FileUtil.getInstance(), 'copyToCloud', e)
      error(e, 0)
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
FileUtil.copyToCloud = (...) =>
  count = select('#', ...)
  if count == 4
    return self\copyToCloud_j4(...)
  if count == 6
    return self\copyToCloud_j6(...)
  if count == 2
    return self\copyToCloud_j2(...)
  error('No method copyToCloud takes ' .. count .. ' arguments')
  return
FileUtil.copyToCloud__jdispatcher = FileUtil.copyToCloud
FileUtil.copyToCloud_j4 = (...) =>
  java_a1, java_a2, java_a3, java_a4 = ...
  if true and (java_a1 == nil or java_is(java_a1, 'AbFile')) and (java_a2 == nil or java_is(java_a2, 'AbPath')) and (java_a3 == nil or java_is(java_a3, 'AbPath')) and (java_a4 == nil or type(java_a4) == 'string')
    return FileUtil.copyToCloud_j4_1(self, ...)
  return FileUtil.copyToCloud_j4_2(self, ...)
FileUtil.copyPrepare = (fromFile, toFile, overwriteNewer, overwriteAll) =>
  if toFile\exists()
    stringBuffer = StringMaker.new()
    if overwriteAll
      if LogConfigTypes.LOGGING\contains(self.logConfigTypeFactory_pFileUtil.FILE)
        stringBuffer\delete(0, stringBuffer\length())
        stringBuffer\append('Overwriting File: ')
        stringBuffer\append(toFile\getPath())
        self.logUtil\putF(require('allbinary_java').to_string(stringBuffer), FileUtil.getInstance(), 'copyFile')
      toFile\delete()
      toFile\createNewFile()
    elseif toFile\lastModified() < fromFile\lastModified() and overwriteNewer
      if LogConfigTypes.LOGGING\contains(self.logConfigTypeFactory_pFileUtil.FILE)
        stringBuffer\delete(0, stringBuffer\length())
        stringBuffer\append('Newer by: ')
        stringBuffer\appendlong(fromFile\lastModified() - toFile\lastModified())
        stringBuffer\append('ms ')
        stringBuffer\append('Copying File: ')
        stringBuffer\append(toFile\getPath())
        self.logUtil\putF(require('allbinary_java').to_string(stringBuffer), FileUtil.getInstance(), 'copyFile')
      toFile\delete()
      toFile\createNewFile()
    else
      if LogConfigTypes.LOGGING\contains(self.logConfigTypeFactory_pFileUtil.FILE)
        stringBuffer\delete(0, stringBuffer\length())
        stringBuffer\append('File Already Exists')
        if overwriteNewer
          stringBuffer\append(' And Is Not Older')
        else
          stringBuffer\append(' And Not A In Overwrite Mode')
        stringBuffer\append(CommonLabels.getInstance().COLON_SEP)
        stringBuffer\append(toFile\getPath())
        self.logUtil\putF(require('allbinary_java').to_string(stringBuffer), FileUtil.getInstance(), 'copyFile')
      return false
  else
    toFile\createNewFile()
  return true
FileUtil.copyFile_j2 = (fromFile, toFile) =>
  self\copyFile(fromFile, toFile, false, false)
  return
FileUtil.copyFile_j4 = (fromFile, toFile, overwriteNewer, overwriteAll) =>
  jm_fn_9 = ->
    if LogConfigTypes.LOGGING\contains(self.logConfigTypeFactory_pFileUtil.FILE)
      stringBuffer = StringMaker.new()
      stringBuffer\append('Copying ')
      stringBuffer\appendlong(fromFile\length())
      stringBuffer\append(' bytes from File: ')
      stringBuffer\append(fromFile\getPath())
      stringBuffer\append(' to: ')
      stringBuffer\append(toFile\getPath())
      self.logUtil\putF(require('allbinary_java').to_string(stringBuffer), FileUtil.getInstance(), 'copyFile')
    if not (self\copyPrepare(fromFile, toFile, overwriteNewer, overwriteAll))
      do
        return '__jreturn'
    dataOutputStream = DataOutputStreamFactory.getInstance()\getInstanceForAbFile(toFile)
    fileInputStream = AbFileInputStream.createFromAbFile(fromFile)
    self\copy(fileInputStream, dataOutputStream)
    return
  try_ok, try_error, try_value = pcall(jm_fn_9)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      if LogConfigTypes.LOGGING\contains(self.logConfigTypeFactory_pFileUtil.FILEERROR)
        stringBuffer = StringMaker.new()
        stringBuffer\append('Error Copying File fromFile: ')
        stringBuffer\append(require('allbinary_java').to_string(fromFile))
        stringBuffer\append(' to: ')
        stringBuffer\append(require('allbinary_java').to_string(toFile))
        self.logUtil\put(require('allbinary_java').to_string(stringBuffer), FileUtil.getInstance(), 'copyFile', e)
      error(e, 0)
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
FileUtil.copyFile = (...) =>
  count = select('#', ...)
  if count == 2
    return self\copyFile_j2(...)
  if count == 4
    return self\copyFile_j4(...)
  error('No method copyFile takes ' .. count .. ' arguments')
  return
FileUtil.copyFile__jdispatcher = FileUtil.copyFile
FileUtil.getNewDirectory = (fromFile) ->
  newDirectory = fromFile\getPath()
  separatorChar = FilePathData.getInstance().PATH_START
  if AbIOSystem.getInstance()\isType('com.vobject.appengine.java.io')
    separatorChar = AbPathData.getInstance().SEPARATOR
  lastIndex = newDirectory\lastIndexOf(separatorChar)
  if lastIndex >= (#newDirectory)
    newDirectory = string.sub(newDirectory, (0) + 1, (#newDirectory) - 1)
    lastIndex = newDirectory\lastIndexOf(separatorChar)
  return string.sub(newDirectory, (lastIndex) + 1, #newDirectory)
FileUtil.copyDirectoryPortion = (fromDirectoryAbPath, toDirectoryAbPath, overwriteNewer, overwriteAll, current, total) =>
  file = AbFile.createAbFileFromAbPath(fromDirectoryAbPath)
  if not (file\isDirectory())
    error(require('java.lang.Exception').new('Not a directory: ' .. require('allbinary_java').to_string(file\getPath())), 0)
  fileList = self.directory_pFileUtil\search(file, true)
  size = fileList\size()
  stringBuffer = StringMaker.new()
  stringBuffer\append('Searched: ')
  stringBuffer\append(file\getPath())
  stringBuffer\append(' Total: ')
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
  if LogConfigTypes.LOGGING\contains(self.logConfigTypeFactory_pFileUtil.FILE)
    self.logUtil\putF(require('allbinary_java').to_string(stringBuffer), FileUtil.getInstance(), 'copySomeFilesToDirectory()')
  nextFile = nil
  for index = start, end_ - 1
    nextFile = fileList\get(index)
    if nextFile\isDirectory()
      nil
    else
      path = AbPath.new(nextFile\getPath(), StringUtil.getInstance().EMPTY_STRING)\getPath()
      beginIndex = #fromDirectoryAbPath\getPath()
      if path\indexOf(URLGLOBALS.getWebappPath()) < 0
        beginIndex = (((beginIndex - (#AbPath.new(URLGLOBALS.getWebappPath(), StringUtil.getInstance().EMPTY_STRING)\getPath())) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
      newPath = require('allbinary_java').to_string(toDirectoryAbPath\toFileSystemString()) .. require('allbinary_java').to_string(path\substring(beginIndex))
      toFile = AbFile.createAbFileFromAbPath(AbPath.new(newPath, StringUtil.getInstance().EMPTY_STRING))
      self\copyFile(nextFile, toFile, overwriteNewer, overwriteAll)
  return
FileUtil.copyDirectory = (fromFile, to) =>
  jm_fn_10 = ->
    if LogConfigTypes.LOGGING\contains(self.logConfigTypeFactory_pFileUtil.FILE)
      stringBuffer = StringMaker.new()
      stringBuffer\append('Copying Directory from: ')
      stringBuffer\append(fromFile\getPath())
      stringBuffer\append(' to: ')
      stringBuffer\append(to\getPath())
      self.logUtil\putF(require('allbinary_java').to_string(stringBuffer), FileUtil.getInstance(), 'copyDirectory')
    newDirectory = FileUtil.getNewDirectory(fromFile)
    newDirectoryAbPath = AbPath.new(require('allbinary_java').to_string(to\getPath() + AbPathData.getInstance().SEPARATOR) .. require('allbinary_java').to_string(newDirectory), StringUtil.getInstance().EMPTY_STRING)
    if not (self.directory_pFileUtil\create(newDirectoryAbPath))
      error(require('java.lang.Exception').new('Failed to create directory: ' .. require('allbinary_java').to_string(newDirectoryAbPath)), 0)
    fileArray = FileWrapperUtil.wrapFiles(fromFile\listFiles())
    size = (fileArray.n or (#fileArray))
    if LogConfigTypes.LOGGING\contains(self.logConfigTypeFactory_pFileUtil.FILE)
      stringBuffer = StringMaker.new()
      stringBuffer\append('Copying ')
      stringBuffer\appendint(size)
      stringBuffer\append(' files from: ')
      stringBuffer\append(fromFile\getPath())
      stringBuffer\append(' to: ')
      stringBuffer\append(to\getPath())
      self.logUtil\putF(require('allbinary_java').to_string(stringBuffer), FileUtil.getInstance(), 'copyDirectory')
    file = nil
    for index = 0, size - 1
      file = fileArray[index + 1]
      if file\isFile()
        self\copyFile(file, AbFile.createAbFilePathAndName(require('allbinary_java').to_string(newDirectoryAbPath), file\getName()))
      elseif file\isDirectory()
        self\copyDirectory(file, AbFile.createAbFileFromAbPath(newDirectoryAbPath))
      else
        error(require('java.lang.Exception').new('File Copy Error'), 0)
    return
  try_ok, try_error, try_value = pcall(jm_fn_10)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      if LogConfigTypes.LOGGING\contains(self.logConfigTypeFactory_pFileUtil.FILEERROR)
        stringBuffer = StringMaker.new()
        stringBuffer\append('Error Copying Directory fromFile: ')
        stringBuffer\append(require('allbinary_java').to_string(fromFile))
        stringBuffer\append(' to: ')
        stringBuffer\append(require('allbinary_java').to_string(to))
        self.logUtil\put(require('allbinary_java').to_string(stringBuffer), FileUtil.getInstance(), 'copyDirectory', e)
      error(e, 0)
  if not try_ok
    error(try_error, 0)
  return
FileUtil.copy_j2_2 = (fromAbPath, to) =>
  COPY = 'copy'
  jm_fn_11 = ->
    if LogConfigTypes.LOGGING\contains(self.logConfigTypeFactory_pFileUtil.FILE)
      stringBuffer = StringMaker.new()
      stringBuffer\append('Copying AbPaths from: ')
      stringBuffer\append(require('allbinary_java').to_string(fromAbPath))
      stringBuffer\append(' to: ')
      stringBuffer\append(require('allbinary_java').to_string(to))
      self.logUtil\putF(require('allbinary_java').to_string(stringBuffer), FileUtil.getInstance(), COPY)
    if rawequal(fromAbPath, nil)
      error(require('java.lang.Exception').new('Cannot Copy From A Null Location'), 0)
    if rawequal(to, nil)
      error(require('java.lang.Exception').new('Cannot Copy To A Null Location'), 0)
    fromLocationFile = AbFile.createAbFileFromAbPath(fromAbPath)
    toLocationFile = AbFile.createAbFileFromAbPath(to)
    if fromLocationFile\isFile()
      if toLocationFile\isDirectory()
        file = AbFile.createAbFileWithChild(toLocationFile, fromLocationFile\getName())
        self\copyFile(fromLocationFile, file)
        if LogConfigTypes.LOGGING\contains(self.logConfigTypeFactory_pFileUtil.FILE)
          stringBuffer = StringMaker.new()
          stringBuffer\append('Copied file=')
          stringBuffer\append(fromLocationFile\getName())
          stringBuffer\append(' from: ')
          stringBuffer\append(fromLocationFile\getPath())
          stringBuffer\append(' to: ')
          stringBuffer\append(toLocationFile\getPath())
          self.logUtil\putF(require('allbinary_java').to_string(stringBuffer), FileUtil.getInstance(), COPY)
      else
        self\copyFile(fromLocationFile, toLocationFile)
        if LogConfigTypes.LOGGING\contains(self.logConfigTypeFactory_pFileUtil.FILE)
          stringBuffer = StringMaker.new()
          stringBuffer\append('Copied file with new name ')
          stringBuffer\append(' from: ')
          stringBuffer\append(fromLocationFile\getPath())
          stringBuffer\append(' to: ')
          stringBuffer\append(toLocationFile\getPath())
          self.logUtil\putF(require('allbinary_java').to_string(stringBuffer), FileUtil.getInstance(), COPY)
    elseif fromLocationFile\isDirectory() and toLocationFile\isDirectory()
      jm_fn_12 = (java_s, java_c) ->
        return string.sub(java_s, java_c + 1, java_c + 1)
      if rawequal((jm_fn_12)(fromAbPath\toFileSystemString(), (#fromAbPath\toFileSystemString()) - 1), File.separatorChar)
        if LogConfigTypes.LOGGING\contains(self.logConfigTypeFactory_pFileUtil.FILE)
          self.logUtil\putF('Copying subdirectories', FileUtil.getInstance(), COPY)
        fileArray = FileWrapperUtil.wrapFiles(fromLocationFile\listFiles())
        for index = 0, (fileArray.n or (#fileArray)) - 1
          file = fileArray[index + 1]
          if file\isFile()
            aFile = AbFile.createAbFileWithChild(toLocationFile, file\getName())
            self\copyFile(file, aFile)
          elseif file\isDirectory()
            self\copyDirectory(file, toLocationFile)
          else
            error(require('java.lang.Exception').new('File Copy Error'), 0)
        if LogConfigTypes.LOGGING\contains(self.logConfigTypeFactory_pFileUtil.FILE)
          self.logUtil\putF('Copied subdirectories', FileUtil.getInstance(), COPY)
      else
        if LogConfigTypes.LOGGING\contains(self.logConfigTypeFactory_pFileUtil.FILE)
          self.logUtil\putF('Copyinhg directory', FileUtil.getInstance(), COPY)
        self\copyDirectory(fromLocationFile, toLocationFile)
        if LogConfigTypes.LOGGING\contains(self.logConfigTypeFactory_pFileUtil.FILE)
          self.logUtil\putF('Copied directory', FileUtil.getInstance(), COPY)
    do
      return '__jreturn', true
    return
  try_ok, try_error, try_value = pcall(jm_fn_11)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      if LogConfigTypes.LOGGING\contains(self.logConfigTypeFactory_pFileUtil.FILEERROR)
        stringBuffer = StringMaker.new()
        stringBuffer\append('Error Copying fromAbPath: ')
        stringBuffer\append(require('allbinary_java').to_string(fromAbPath))
        stringBuffer\append(' to: ')
        stringBuffer\append(require('allbinary_java').to_string(to))
        self.logUtil\put(require('allbinary_java').to_string(stringBuffer), FileUtil.getInstance(), COPY, e)
      error(e, 0)
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
FileUtil.copy = (...) =>
  count = select('#', ...)
  if count == 2
    return self\copy_j2(...)
  error('No method copy takes ' .. count .. ' arguments')
  return
FileUtil.copy__jdispatcher = FileUtil.copy
FileUtil.copy_j2 = (...) =>
  java_a1, java_a2 = ...
  if true and (java_a1 == nil or java_is(java_a1, 'AbFileInputStream')) and (java_a2 == nil or java_is(java_a2, 'AbDataOutputStream'))
    return FileUtil.copy_j2_1(self, ...)
  return FileUtil.copy_j2_2(self, ...)
FileUtil.shouldSkip = (file, skipFiles) =>
  size = (skipFiles.n or (#skipFiles))
  skipFile = nil
  for index = 0, size - 1
    skipFile = skipFiles[index + 1]
    if rawequal(((file\getPath() < skipFile and (-1)) or (file\getPath() > skipFile and 1) or 0), 0)
      return true
  return false
FileUtil.write_j2_3 = (filePath, string_) =>
  dataOutputStream = nil
  jm_fn_13 = ->
    PreLogUtil.put(require('allbinary_java').to_string(StringMaker.new()\append(self.WRITE_LABEL_pFileUtil)\append(filePath)\append(self.DATA_LABEL_pFileUtil)\append(string_)), self, self.WRITE_METHOD_pFileUtil)
    fileInputStreamFactory = FileStreamFactory.getInstance()
    fileOutputStream = fileInputStreamFactory\getFileOutputStreamInstance(StringUtil.getInstance().EMPTY_STRING, filePath)
    dataOutputStream = AbDataOutputStream.new(fileOutputStream)
    dataOutputStream\write({string.byte(string_, 1, -1)}, 0, #string_)
    dataOutputStream\flush()
    return
  try_ok, try_error, try_value = pcall(jm_fn_13)
  do
    StreamUtil.getInstance()\close(dataOutputStream)
  if not try_ok
    error(try_error, 0)
  return
FileUtil.write = (...) =>
  count = select('#', ...)
  if count == 2
    return self\write_j2(...)
  if count == 3
    return self\write_j3(...)
  error('No method write takes ' .. count .. ' arguments')
  return
FileUtil.write__jdispatcher = FileUtil.write
FileUtil.write_j2 = (...) =>
  java_a1, java_a2 = ...
  if true and (java_a1 == nil or java_is(java_a1, 'InputStream')) and (java_a2 == nil or java_is(java_a2, 'AbFile'))
    return FileUtil.write_j2_1(self, ...)
  if true and (java_a1 == nil or java_is(java_a1, 'InputStream')) and (java_a2 == nil or java_is(java_a2, 'AbDataOutputStream'))
    return FileUtil.write_j2_2(self, ...)
  return FileUtil.write_j2_3(self, ...)
FileUtil.loadFileAsList = (file, max, byteArray1) =>
  return FileUtil2.getInstance()\loadFileAsList(file, max, byteArray1)
FileUtil.instance_f = FileUtil.new()
return FileUtil

