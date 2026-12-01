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
-- package org.allbinary.logic.communication.http.file.upload
HttpFilePermissions = {}
package.loaded['org.allbinary.logic.communication.http.file.upload.HttpFilePermissions'] = HttpFilePermissions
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
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
BasicUserRoleFactory = java_lazy('org.allbinary.business.user.role.BasicUserRoleFactory')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
AbFile = java_lazy('org.allbinary.logic.io.file.AbFile')
AbPath = java_lazy('org.allbinary.logic.io.path.AbPath')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
FileUploadData = java_lazy('org.allbinary.logic.communication.http.file.upload.FileUploadData')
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
HttpFilePermissions.__index = HttpFilePermissions
HttpFilePermissions.className = 'HttpFilePermissions'
HttpFilePermissions.javaClassName = 'org.allbinary.logic.communication.http.file.upload.HttpFilePermissions'
HttpFilePermissions._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  if self.file == nil
    self.file = nil
  self.userRoles = BasicArrayListD.new()
  return
HttpFilePermissions._jinit = (self, fullPath) ->
  HttpFilePermissions._init_fields(self)
  self.file = AbFile.createAbFileFromAbPath(AbPath.new(fullPath\toFileSystemString(), FileUploadData.getInstance().FILE))
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEWERROR)
    self.logUtil\putF(require('allbinary_java').to_string('Loading Privileges: ') .. require('allbinary_java').to_string(fullPath\toFileSystemString()), self, self.commonStrings.CONSTRUCTOR)
  if self\isFile()
    self.userRoles\add(BasicUserRoleFactory.getInstance().ADMINISTRATOR)
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEWERROR)
    self.logUtil\putF(require('allbinary_java').to_string('User Roles: ') .. require('allbinary_java').to_string(self.userRoles), self, self.commonStrings.CONSTRUCTOR)
  return self
HttpFilePermissions.new = (...) ->
  self = setmetatable({}, HttpFilePermissions)
  HttpFilePermissions._jinit(self, ...)
  return self
HttpFilePermissions.isFile = =>
  return self.file\isFile()
HttpFilePermissions.getUserRoles = =>
  return self.userRoles
return HttpFilePermissions

