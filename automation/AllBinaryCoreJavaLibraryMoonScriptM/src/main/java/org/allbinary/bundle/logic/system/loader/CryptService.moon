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
-- package org.allbinary.bundle.logic.system.loader
CryptService = {}
package.loaded['org.allbinary.bundle.logic.system.loader.CryptService'] = CryptService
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
ByteArrayInputStream = java_lazy('java.io.ByteArrayInputStream')
InputStream = java_lazy('java.io.InputStream')
Globals = java_lazy('org.allbinary.globals.Globals')
URLGLOBALS = java_lazy('org.allbinary.globals.URLGLOBALS')
BasicTextJDialog = java_lazy('org.allbinary.gui.dialog.BasicTextJDialog')
ExitCloseListener = java_lazy('org.allbinary.gui.dialog.ExitCloseListener')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
AbCryptUtil = java_lazy('org.allbinary.logic.system.security.AbCryptUtil')
AbKeys = java_lazy('org.allbinary.logic.system.security.AbKeys')
AbeClientInformationInterface = java_lazy('org.allbinary.logic.system.security.licensing.AbeClientInformationInterface')
AbeLicenseInterface = java_lazy('org.allbinary.logic.system.security.licensing.AbeLicenseInterface')
AbeLicenseInterfaceFactory = java_lazy('org.allbinary.logic.system.security.licensing.AbeLicenseInterfaceFactory')
AbeNoLicense = java_lazy('org.allbinary.logic.system.security.licensing.AbeNoLicense')
LicensingException = java_lazy('org.allbinary.logic.system.security.licensing.LicensingException')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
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
CryptService.__index = CryptService
CryptService.className = 'CryptService'
CryptService.javaClassName = 'org.allbinary.bundle.logic.system.loader.CryptService'
CryptService._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  self.abCryptUtil = AbCryptUtil.getInstance()
  return
CryptService._jinit = (self) ->
  CryptService._init_fields(self)
  Globals.getInstance()\init(require('java.lang.ClassLoader').getSystemClassLoader(), './')
  self.logUtil\putF(require('allbinary_java').to_string('Set Globals: ') .. require('allbinary_java').to_string(URLGLOBALS.getWebappPath()), self, self.commonStrings.CONSTRUCTOR)
  return self
CryptService.new = (...) ->
  self = setmetatable({}, CryptService)
  CryptService._jinit(self, ...)
  return self
CryptService.getDecryptedInputStream = (abeClientInformation, name, inputStream) =>
  jm_fn_3 = ->
    key = AbKeys.getInstance()\getKey(abeClientInformation, name)
    decrypted = self.abCryptUtil\decrypt(inputStream, key)
    do
      return '__jreturn', ByteArrayInputStream.new(decrypted)
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self\showLicenseDialog(abeClientInformation, e)
  if try_ok and try_error == '__jreturn'
    return try_value
  return nil
CryptService.showLicenseDialog = (abeClientInformation, e) =>
  jm_fn_4 = ->
    self.logUtil\put(self.commonStrings.EXCEPTION, self, self.commonStrings.INIT, e)
    basicTextJDialog = BasicTextJDialog.new(tostring(e))
    jm_fn_5 = ->
      abeLicenseInterface = AbeLicenseInterfaceFactory.getInstance()\getLicenseInstance(abeClientInformation)
      if not rawequal(abeLicenseInterface, AbeNoLicense.getInstance())
        if abeLicenseInterface\isValid()
          basicTextJDialog\setText('Subscription Invalid')
      return
    try_ok, try_error, try_value = pcall(jm_fn_5)
    if not try_ok
      e2 = try_error
      if type(e2) != 'table'
        e2 = require('java.lang.RuntimeException').new(tostring(e2))
      self.logUtil\put(self.commonStrings.EXCEPTION, self, self.commonStrings.INIT, e2)
    basicTextJDialog\addCloseListener(ExitCloseListener.new())
    basicTextJDialog\setVisible(true)
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    e3 = try_error
    if type(e3) != 'table'
      e3 = require('java.lang.RuntimeException').new(tostring(e3))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, self.commonStrings.INIT, e3)
  return
return CryptService

