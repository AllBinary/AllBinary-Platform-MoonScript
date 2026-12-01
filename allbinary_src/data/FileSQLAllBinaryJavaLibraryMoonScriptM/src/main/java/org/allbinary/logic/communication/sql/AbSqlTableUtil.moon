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
-- package org.allbinary.logic.communication.sql
AbSqlTableUtil = {}
package.loaded['org.allbinary.logic.communication.sql.AbSqlTableUtil'] = AbSqlTableUtil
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
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
ResultSet = java_lazy('java.sql.ResultSet')
ResultSetMetaData = java_lazy('java.sql.ResultSetMetaData')
Calendar = java_lazy('java.util.Calendar')
Portion = java_lazy('org.allbinary.business.installer.Portion')
AbFileOutputStream = java_lazy('org.allbinary.logic.io.AbFileOutputStream')
BufferedLineReader = java_lazy('org.allbinary.logic.io.BufferedLineReader')
StreamUtil = java_lazy('org.allbinary.logic.io.StreamUtil')
AbFile = java_lazy('org.allbinary.logic.io.file.AbFile')
FileUtil = java_lazy('org.allbinary.logic.io.file.FileUtil')
Directory = java_lazy('org.allbinary.logic.io.file.directory.Directory')
AbPath = java_lazy('org.allbinary.logic.io.path.AbPath')
AbPathData = java_lazy('org.allbinary.logic.io.path.AbPathData')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
PATH_GLOBALS = java_lazy('org.allbinary.globals.PATH_GLOBALS')
OutputStream = java_lazy('java.io.OutputStream')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
URLGLOBALS = java_lazy('org.allbinary.globals.URLGLOBALS')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
AbSqlTable = java_lazy('org.allbinary.logic.communication.sql.AbSqlTable')
SqlStrings = java_lazy('org.allbinary.logic.communication.sql.SqlStrings')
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
AbSqlTableUtil.__index = AbSqlTableUtil
AbSqlTableUtil.className = 'AbSqlTableUtil'
AbSqlTableUtil.javaClassName = 'org.allbinary.logic.communication.sql.AbSqlTableUtil'
AbSqlTableUtil._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.EXTENSION = '.adb'
  self.END = '\')\n'
  self.SAVING_BACKUP_PATH = 'Saving Backup: Path: '
  self.FILE_LABEL = ' File: '
  self.METHOD_RESTORE_TABLE = 'restoreTable()'
  self.METHOD_BACKUP_TABLE = 'backupTable()'
  self.METHOD_BACKUP_FILE = 'backupFile()'
  self.METHOD_GET_OUTPUT_STREAM = 'getOutputStream()'
  self.TABLE_CREATION_SUCCESS = 'Table Creation Successful: '
  self.DROPPED_SUCCESS = ' Dropped Successfully'
  self.SAVING = 'Saving: '
  self.APPENDING = 'Appending: '
  self.TABLE_LABEL = 'Table: '
  self.BACKUP_SUCCESS = ' Backup Success'
  self.ERROR_CREATING = 'Error Creating: '
  self.TOTAL_LABEL = ' Total: '
  self.SECTION_LABEL = ' Section: '
  self.DASH = ' - '
  self.PORTION_RESTORED = ' Portion Restored'
  self.specialCharArray = {'\n', '\f', '\r'}
  self.NEW_LINE = '\\n'
  self.stringUtil = StringUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  self.commonSeps = CommonSeps.getInstance()
  self.sqlStrings = SqlStrings.getInstance()
  return
AbSqlTableUtil._jinit = (self) ->
  AbSqlTableUtil._init_fields(self)
  return self
AbSqlTableUtil.new = ->
  return AbSqlTableUtil._jinit(setmetatable({}, AbSqlTableUtil))
AbSqlTableUtil.getInstance = ->
  return AbSqlTableUtil.instance_f
AbSqlTableUtil.getOutputStream = (backupPath, tableName) =>
  jm_fn_3 = ->
    fileName = require('allbinary_java').to_string(tableName) .. require('allbinary_java').to_string(self.EXTENSION)
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGING)
      self.logUtil\putF(require('allbinary_java').to_string(self.SAVING) .. require('allbinary_java').to_string(tableName), self, self.METHOD_GET_OUTPUT_STREAM)
    backupFilePath = AbPath.new(backupPath, fileName)
    backupFile = AbFile.createAbFile(backupFilePath)
    if backupFile\exists()
      self\backupFile(backupFilePath, backupPath, tableName)
      backupFile\delete()
    backupFile\createNewFile()
    outputStream = AbFileOutputStream.new(backupFile)
    do
      return '__jreturn', outputStream
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGINGERROR)
      self.logUtil\put('Create File', self, self.METHOD_GET_OUTPUT_STREAM, e)
    return nil
  if try_ok and try_error == '__jreturn'
    return try_value
  return
AbSqlTableUtil.backupFile = (path, backupPath, tableName) =>
  jm_fn_4 = ->
    calendar = Calendar.getInstance()
    timeLong = calendar\getTimeInMillis()
    time = tostring(timeLong)
    stringBuffer = StringMaker.new()
    fileName = require('allbinary_java').to_string(tableName) .. require('allbinary_java').to_string(self.EXTENSION)
    stringBuffer\append(backupPath)
    stringBuffer\append(AbPathData.getInstance().SEPARATOR)
    stringBuffer\append(time)
    backupAbPath = AbPath.new(tostring(stringBuffer))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGING)
      stringBuffer\delete(0, stringBuffer\length())
      stringBuffer\append(self.SAVING_BACKUP_PATH)
      stringBuffer\append(backupAbPath\toFileSystemString())
      stringBuffer\append(self.FILE_LABEL)
      stringBuffer\append(fileName)
      self.logUtil\putF(tostring(stringBuffer), self, self.METHOD_BACKUP_FILE)
    Directory.create(backupAbPath)
    backupFileBak = AbFile.createAbFile(backupAbPath\toFileSystemString())
    backupFileBak\createNewFile()
    FileUtil.getInstance()\copy(path, backupAbPath)
    do
      return '__jreturn', true
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGINGERROR)
      self.logUtil\put(self.commonStrings.EXCEPTION, self, self.METHOD_BACKUP_FILE, e)
    return false
  if try_ok and try_error == '__jreturn'
    return try_value
  return
AbSqlTableUtil.convertNewLines = (value) =>
  stringBuffer = StringMaker.new()
  index = 0
  lastIndex = 0
  while index < (#value)
    index = ((string.find(value, self.specialCharArray[1], (lastIndex) + 1, true) or 0) - 1)
    if not rawequal(index, -1)
      nextLine = string.sub(value, (lastIndex) + 1, index - 1)
      stringBuffer\append(nextLine)
      stringBuffer\append(self.NEW_LINE)
      lastIndex = index + 1
    else
      break
  if lastIndex < (#value)
    stringBuffer\append(string.sub(value, (lastIndex) + 1, #value))
  return tostring(stringBuffer)
AbSqlTableUtil.backupTable = (abSqlTable) =>
  tableName = abSqlTable\getTableName()
  jm_fn_5 = ->
    count = 0
    sqlStatement = require('allbinary_java').to_string(self.sqlStrings.SELECT_ALL_FROM) .. require('allbinary_java').to_string(tableName)
    path = URLGLOBALS.getMainPath() + PATH_GLOBALS.getInstance().BACKUP_PATH
    if not (Directory.create(AbPath.new(path)))
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGING)
        self.logUtil\putF(require('allbinary_java').to_string(self.ERROR_CREATING) .. require('allbinary_java').to_string(path), self, self.METHOD_BACKUP_TABLE)
    rset = abSqlTable\executeSQLStatement(sqlStatement)
    rsmd = rset\getMetaData()
    colNum = rsmd\getColumnCount()
    QUERY_START = tostring(require('java.lang.StringBuilder').new()\append(self.sqlStrings.INSERT_INTO)\append(tableName)\append(self.sqlStrings.VALUES))
    stringBuffer = StringMaker.new()
    outputStream = self\getOutputStream(path, tableName)
    while rset\next()
      stringBuffer\delete(0, stringBuffer\length())
      stringBuffer\append(QUERY_START)
      for i = 1, colNum - 1
        value = rset\getString(i)
        stringBuffer\append(self\convertNewLines(value))
        stringBuffer\append(self.sqlStrings.SINGLE_QUOTE_COMMA_SEP)
      stringBuffer\append(rset\getString(colNum))
      stringBuffer\append(self.END)
      sqlStatementLine = tostring(stringBuffer)
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGING)
        self.logUtil\putF(require('allbinary_java').to_string(self.APPENDING) .. require('allbinary_java').to_string(sqlStatementLine), self, self.METHOD_BACKUP_TABLE)
      outputStream\write({string.byte(sqlStatementLine, 1, -1)})
    StreamUtil.getInstance()\close(outputStream)
    do
      return '__jreturn', require('allbinary_java').to_string(require('allbinary_java').to_string(self.TABLE_LABEL) .. require('allbinary_java').to_string(tableName)) .. require('allbinary_java').to_string(self.BACKUP_SUCCESS)
    return
  try_ok, try_error, try_value = pcall(jm_fn_5)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGINGERROR)
      self.logUtil\put('Backup Table Failed\nSQL Statement', self, self.METHOD_BACKUP_TABLE, e)
    return require('allbinary_java').to_string(require('allbinary_java').to_string(self.TABLE_LABEL) .. require('allbinary_java').to_string(tableName)) .. require('allbinary_java').to_string(' Backup Failed')
  if try_ok and try_error == '__jreturn'
    return try_value
  return
AbSqlTableUtil.restoreTable = (abSqlTable, portion) =>
  tableName = abSqlTable\getTableName()
  jm_fn_6 = ->
    path = URLGLOBALS.getMainPath() + PATH_GLOBALS.getInstance().BACKUP_PATH
    current = require('allbinary_java').number_value(portion\getCurrent(), 'intValue')
    if rawequal(current, 0)
      if Directory.create(AbPath.new(path))
        if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGING)
          self.logUtil\putF(require('allbinary_java').to_string(self.ERROR_CREATING) .. require('allbinary_java').to_string(path), self, self.METHOD_RESTORE_TABLE)
    backupFile = AbFile.createAbFile(path, require('allbinary_java').to_string(tableName) .. require('allbinary_java').to_string(self.EXTENSION))
    bufferedLineReader = BufferedLineReader.new(backupFile)
    size = bufferedLineReader\getSize()
    section = size / require('allbinary_java').number_value(portion\getTotal(), 'intValue') + 1
    start = section * current
    end_ = start + section
    if end_ > size
      end_ = size
    stringBuffer = StringMaker.new()
    stringBuffer\append(self.TOTAL_LABEL)
    stringBuffer\append(size)
    stringBuffer\append(self.SECTION_LABEL)
    stringBuffer\append(start)
    stringBuffer\append(self.DASH)
    stringBuffer\append(end_)
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGING)
      self.logUtil\putF(tostring(stringBuffer), self, self.METHOD_RESTORE_TABLE)
    bufferedLineReader\readUpToLines(start)
    line = self.stringUtil.EMPTY_STRING
    while bufferedLineReader\getCurrent() < end_ and bufferedLineReader\ready()
      line = bufferedLineReader\readLine()
      if (#line) > 1
        abSqlTable\executeSQLStatement(line)
    stringBuffer\append(self.commonSeps.SPACE)
    stringBuffer\append(self.TABLE_LABEL)
    stringBuffer\append(tableName)
    stringBuffer\append(self.PORTION_RESTORED)
    do
      return '__jreturn', tostring(stringBuffer)
    return
  try_ok, try_error, try_value = pcall(jm_fn_6)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGINGERROR)
      self.logUtil\put('Restore Table Failed\nSQL Statement', self, self.METHOD_RESTORE_TABLE, e)
    stringBuffer = StringMaker.new()
    stringBuffer\append(self.TABLE_LABEL)
    stringBuffer\append(tableName)
    stringBuffer\append(' Restoration Failed')
    return tostring(stringBuffer)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
AbSqlTableUtil.instance_f = AbSqlTableUtil.new()
return AbSqlTableUtil

