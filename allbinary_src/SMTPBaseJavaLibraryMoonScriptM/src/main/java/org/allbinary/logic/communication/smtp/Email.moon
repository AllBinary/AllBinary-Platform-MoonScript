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
-- package org.allbinary.logic.communication.smtp
Email = {}
package.loaded['org.allbinary.logic.communication.smtp.Email'] = Email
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
ByteArrayOutputStream = java_lazy('java.io.ByteArrayOutputStream')
PrintStream = java_lazy('java.io.PrintStream')
HashMap = java_lazy('java.util.HashMap')
Properties = java_lazy('java.util.Properties')
Address = java_lazy('javax.mail.Address')
Authenticator = java_lazy('javax.mail.Authenticator')
Message = java_lazy('javax.mail.Message')
MessagingException = java_lazy('javax.mail.MessagingException')
Session = java_lazy('javax.mail.Session')
InternetAddress = java_lazy('javax.mail.internet.InternetAddress')
InternetHeaders = java_lazy('javax.mail.internet.InternetHeaders')
MimeBodyPart = java_lazy('javax.mail.internet.MimeBodyPart')
MimeMessage = java_lazy('javax.mail.internet.MimeMessage')
MimeMultipart = java_lazy('javax.mail.internet.MimeMultipart')
ModDomHelper = java_lazy('org.allbinary.data.tree.dom.ModDomHelper')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
StringValidationUtil = java_lazy('org.allbinary.logic.string.StringValidationUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
Document = java_lazy('org.w3c.dom.Document')
Node = java_lazy('org.w3c.dom.Node')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
EmailInterface = require('org.allbinary.logic.communication.smtp.EmailInterface')
EmailData = java_lazy('org.allbinary.logic.communication.smtp.EmailData')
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
Email.__index = Email
Email.className = 'Email'
Email.javaClassName = 'org.allbinary.logic.communication.smtp.Email'
Email.java_implements = ' EmailInterface '
Email.java_interfaces = ->
  return {EmailInterface}
Email._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings_pEmail = CommonStrings.getInstance()
  if self.msg_pEmail == nil
    self.msg_pEmail = nil
  if self.properties_pEmail == nil
    self.properties_pEmail = nil
  if self.bs_pEmail == nil
    self.bs_pEmail = nil
  if self.isDebug_pEmail == nil
    self.isDebug_pEmail = false
  return
Email._jinit = (self, ...) ->
  count = select('#', ...)
  if count == 7
    return Email._new7(self, ...)
  elseif count == 8
    return Email._new8(self, ...)
  error('No constructor of Email takes ' .. count .. ' arguments')
  return
Email.new = (...) ->
  self = setmetatable({}, Email)
  Email._jinit(self, ...)
  return self
Email._new7 = (self, from_jm, to, subject, server, textBody, htmlAttachment, contentBase) ->
  Email._init_fields(self)
  self.isDebug_pEmail = false
  self\init(from_jm, to, subject, server, textBody, htmlAttachment, contentBase)
  return self
Email._new8 = (self, from_jm, to, subject, server, textBody, htmlAttachment, contentBase, isDebug) ->
  Email._init_fields(self)
  self.isDebug_pEmail = isDebug
  self\init(from_jm, to, subject, server, textBody, htmlAttachment, contentBase)
  return self
Email.init_j7 = (from_jm, to, subject, server, textBody, htmlAttachment, contentBase) =>
  jm_fn_4 = ->
    stringValidationUtil = StringValidationUtil.getInstance()
    jm_fn_5 = ->
      if not (stringValidationUtil\isEmpty(htmlAttachment))
        return 2
      else
        return 1
      return
    mimeBodyParts = java_new_array(nil, (jm_fn_5)())
    mimeBodyParts[1] = MimeBodyPart.new()
    mimeBodyParts[1]\setText(textBody)
    if not (stringValidationUtil\isEmpty(htmlAttachment))
      internetHeaders = InternetHeaders.new()
      internetHeaders\addHeader('Content-Type', 'text/html')
      if not (stringValidationUtil\isEmpty(contentBase))
        internetHeaders\addHeader('Content-Base', contentBase)
      mimeBodyParts[2] = MimeBodyPart.new(internetHeaders, {string.byte(htmlAttachment, 1, -1)})
    self\init(server, nil, {InternetAddress.new(from_jm)}, {InternetAddress.new(to)}, nil, nil, subject, mimeBodyParts)
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().EMAILLOGGINGERROR)
        commonStrings = CommonStrings.getInstance()
        self.logUtil\put(commonStrings.EXCEPTION, self, 'emailConstructor', e)
      error(e, 0)
  if not try_ok
    error(try_error, 0)
  return
Email.init_j8 = (server, authenticator, addresses_from, addresses_to, addresses_cc, addresses_bcc, subject, mimeBodyParts) =>
  self.properties_pEmail = Properties.new()
  self.properties_pEmail\put(Email.SMTP_HOST, server)
  jm_fn_6 = ->
    hostName = StringUtil.getInstance().EMPTY_STRING
    if StringValidationUtil.getInstance()\isEmpty(hostName)
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().EMAILLOGGINGERROR)
        self.logUtil\putF('Unable to get HostName so using fake', self, 'init()')
      self.properties_pEmail\put(Email.SMTP_LOCAL_HOST, 'FakeHostName')
    return
  try_ok, try_error, try_value = pcall(jm_fn_6)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().EMAILLOGGINGERROR)
        self.logUtil\put('Continuing on Exception: Unable to get HostName', self, 'init()', e)
      self.properties_pEmail\put(Email.SMTP_LOCAL_HOST, 'FakeHostName')
  if not try_ok
    error(try_error, 0)
  if self.isDebug_pEmail
    self.properties_pEmail\put(Email.DEBUG, 'true')
  session = Session.getInstance(self.properties_pEmail, authenticator)
  if self.isDebug_pEmail
    session\setDebug(true)
    self.bs_pEmail = require('java.io.ByteArrayOutputStream').new()
    printStream = PrintStream.new(self.bs_pEmail)
    session\setDebugOut(printStream)
  self.msg_pEmail = MimeMessage.new(session)
  self.msg_pEmail\addFrom(addresses_from)
  self.msg_pEmail\setRecipients(Message.RecipientType.TO, addresses_to)
  self.msg_pEmail\setRecipients(Message.RecipientType.CC, addresses_cc)
  self.msg_pEmail\setRecipients(Message.RecipientType.BCC, addresses_bcc)
  self.msg_pEmail\setSubject(subject)
  mimeMultipart = MimeMultipart.new()
  for i = 0, (mimeBodyParts.n or (#mimeBodyParts)) - 1
    mimeMultipart\addBodyPart(mimeBodyParts[i + 1])
  self.msg_pEmail\setContent(mimeMultipart)
  return
Email.init = (...) =>
  count = select('#', ...)
  if count == 7
    return self\init_j7(...)
  if count == 8
    return self\init_j8(...)
  error('No method init takes ' .. count .. ' arguments')
  return
Email.init__jdispatcher = Email.init
Email.getMimeMessage = =>
  return self.msg_pEmail
Email.getDebugInfo = =>
  if self.isDebug_pEmail
    return 'More Logging Before This To Standard Out: ' .. require('allbinary_java').to_string(tostring(require('allbinary_java').to_string(self.bs_pEmail)))
  else
    return 'Debugging Is Off'
  return
Email.log = =>
  return '\nHashMap: ' .. require('allbinary_java').to_string(require('allbinary_java').to_string(self\toHashMap()))
Email.toHashMap = =>
  jm_fn_7 = ->
    hashMap = StdUtil.getInstance()\createHashMap()
    hashMap\put(EmailData.SERVER, self.properties_pEmail\get(Email.SMTP_HOST))
    addresses = self.msg_pEmail\getFrom()
    if not rawequal(addresses, nil)
      for index = 0, (addresses.n or (#addresses)) - 1
        hashMap\put(EmailData.FROM, require('allbinary_java').to_string(addresses[index + 1]))
    addresses = self.msg_pEmail\getRecipients(Message.RecipientType.TO)
    if not rawequal(addresses, nil)
      for index = 0, (addresses.n or (#addresses)) - 1
        hashMap\put(EmailData.TO, require('allbinary_java').to_string(addresses[index + 1]))
    addresses = self.msg_pEmail\getRecipients(Message.RecipientType.CC)
    if not rawequal(addresses, nil)
      for index = 0, (addresses.n or (#addresses)) - 1
        hashMap\put(EmailData.CC, require('allbinary_java').to_string(addresses[index + 1]))
    addresses = self.msg_pEmail\getRecipients(Message.RecipientType.BCC)
    if not rawequal(addresses, nil)
      for index = 0, (addresses.n or (#addresses)) - 1
        hashMap\put(EmailData.BCC, require('allbinary_java').to_string(addresses[index + 1]))
    hashMap\put(EmailData.SUBJECT, self.msg_pEmail\getSubject())
    mimeMultipart = self.msg_pEmail\getContent()
    if not rawequal(mimeMultipart, nil)
      for index = 0, mimeMultipart\getCount() - 1
        content = mimeMultipart\getBodyPart(index)\getContent()
        hashMap\put(EmailData.CONTENT, content)
    do
      return '__jreturn', hashMap
    return
  try_ok, try_error, try_value = pcall(jm_fn_7)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().EMAILLOGGINGERROR)
        self.logUtil\put(self.commonStrings_pEmail.EXCEPTION, self, 'toHashMap()', e)
      error(e, 0)
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
Email.toXmlNode = (document) =>
  node = ModDomHelper.createNameValueNodes(document, EmailData.NAME, self\toHashMap())
  return node
Email.toXmlDoc = =>
  error(require('java.lang.Exception').new(CommonStrings.getInstance().NOT_IMPLEMENTED), 0)
  return
Email.DEBUG = 'mail.debug'
Email.SMTP_HOST = 'mail.smtp.host'
Email.SMTP_PORT = 'mail.smtp.port'
Email.SMTP_USER = 'mail.smtp.user'
Email.SMTP_RETURN_ADDRESS = 'mail.from'
Email.SMTP_LOCAL_HOST = 'mail.smtp.localhost'
return Email

