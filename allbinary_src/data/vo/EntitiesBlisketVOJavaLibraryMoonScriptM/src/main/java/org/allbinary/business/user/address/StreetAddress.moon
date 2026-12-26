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
-- package org.allbinary.business.user.address
StreetAddress = {}
package.loaded['org.allbinary.business.user.address.StreetAddress'] = StreetAddress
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
Set = java_lazy('java.util.Set')
HttpServletRequest = java_lazy('javax.servlet.http.HttpServletRequest')
DomNodeHelper = java_lazy('org.allbinary.data.tree.dom.DomNodeHelper')
DomSearchHelper = java_lazy('org.allbinary.data.tree.dom.DomSearchHelper')
ModDomHelper = java_lazy('org.allbinary.data.tree.dom.ModDomHelper')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
StringValidationUtil = java_lazy('org.allbinary.logic.string.StringValidationUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
Document = java_lazy('org.w3c.dom.Document')
Node = java_lazy('org.w3c.dom.Node')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
StreetAddressData = java_lazy('org.allbinary.business.user.address.StreetAddressData')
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
StreetAddress.__index = StreetAddress
StreetAddress.className = 'StreetAddress'
StreetAddress.javaClassName = 'org.allbinary.business.user.address.StreetAddress'
StreetAddress._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  if self.id_pStreetAddress == nil
    self.id_pStreetAddress = nil
  if self.name_f_pStreetAddress == nil
    self.name_f_pStreetAddress = nil
  if self.street_pStreetAddress == nil
    self.street_pStreetAddress = nil
  if self.city_pStreetAddress == nil
    self.city_pStreetAddress = nil
  if self.state_pStreetAddress == nil
    self.state_pStreetAddress = nil
  if self.code_pStreetAddress == nil
    self.code_pStreetAddress = nil
  if self.country_pStreetAddress == nil
    self.country_pStreetAddress = nil
  self.isDefault_f_pStreetAddress = false
  return
StreetAddress._jinit = (self, ...) ->
  count = select('#', ...)
  if count == 0
    return StreetAddress._new0(self, ...)
  elseif count == 1
    return StreetAddress._new1(self, ...)
  elseif count == 6
    return StreetAddress._new6(self, ...)
  error('No constructor of StreetAddress takes ' .. count .. ' arguments')
  return
StreetAddress.new = (...) ->
  self = setmetatable({}, StreetAddress)
  StreetAddress._jinit(self, ...)
  return self
StreetAddress._new1 = (self, ...) ->
  java_a1 = ...
  if true and (java_a1 == nil or java_is(java_a1, 'Node'))
    return StreetAddress._new1_1(self, ...)
  if true and (java_a1 == nil or java_is(java_a1, 'StreetAddress'))
    return StreetAddress._new1_2(self, ...)
  if true and (java_a1 == nil or java_is(java_a1, 'HttpServletRequest'))
    return StreetAddress._new1_3(self, ...)
  return StreetAddress._new1_4(self, ...)
StreetAddress._new0 = (self) ->
  StreetAddress._init_fields(self)
  return self
StreetAddress._new1_1 = (self, node) ->
  StreetAddress._init_fields(self)
  nameNode = DomSearchHelper.getNode(StreetAddressData.NAME, node\getChildNodes())
  self.name_f_pStreetAddress = DomNodeHelper.getTextNodeValue(nameNode)
  streetNode = DomSearchHelper.getNode(StreetAddressData.STREET, node\getChildNodes())
  self.street_pStreetAddress = DomNodeHelper.getTextNodeValue(streetNode)
  cityNode = DomSearchHelper.getNode(StreetAddressData.CITY, node\getChildNodes())
  self.city_pStreetAddress = DomNodeHelper.getTextNodeValue(cityNode)
  stateNode = DomSearchHelper.getNode(StreetAddressData.STATE, node\getChildNodes())
  self.state_pStreetAddress = DomNodeHelper.getTextNodeValue(stateNode)
  codeNode = DomSearchHelper.getNode(StreetAddressData.CODE, node\getChildNodes())
  self.code_pStreetAddress = DomNodeHelper.getTextNodeValue(codeNode)
  countryNode = DomSearchHelper.getNode(StreetAddressData.COUNTRY, node\getChildNodes())
  self.country_pStreetAddress = DomNodeHelper.getTextNodeValue(countryNode)
  self\log()
  return self
StreetAddress._new1_2 = (self, streetAddress) ->
  StreetAddress._init_fields(self)
  self.id_pStreetAddress = streetAddress\getId()
  self.name_f_pStreetAddress = streetAddress\getName()
  self.street_pStreetAddress = streetAddress\getStreet()
  self.city_pStreetAddress = streetAddress\getCity()
  self.state_pStreetAddress = streetAddress\getState()
  self.code_pStreetAddress = streetAddress\getCode()
  self.country_pStreetAddress = streetAddress\getCountry()
  self.isDefault_f_pStreetAddress = streetAddress\isDefault()
  self\log()
  return self
StreetAddress._new1_3 = (self, request) ->
  StreetAddress._init_fields(self)
  self\setId(request\getParameter(StreetAddressData.ID))
  self\setName(request\getParameter(StreetAddressData.NAME))
  self\setStreet(request\getParameter(StreetAddressData.STREET))
  self\setCity(request\getParameter(StreetAddressData.CITY))
  self\setState(request\getParameter(StreetAddressData.STATE))
  self\setCode(request\getParameter(StreetAddressData.CODE))
  self\setCountry(request\getParameter(StreetAddressData.COUNTRY))
  self\log()
  return self
StreetAddress._new6 = (self, name, street, city, state, code, country) ->
  StreetAddress._init_fields(self)
  self.name_f_pStreetAddress = name
  self.street_pStreetAddress = street
  self.city_pStreetAddress = city
  self.state_pStreetAddress = state
  self.code_pStreetAddress = code
  self.country_pStreetAddress = country
  self\log()
  return self
StreetAddress._new1_4 = (self, address) ->
  StreetAddress._init_fields(self)
  self.id_pStreetAddress = address\get(StreetAddressData.ID)
  self.name_f_pStreetAddress = address\get(StreetAddressData.NAME)
  self.street_pStreetAddress = address\get(StreetAddressData.STREET)
  self.city_pStreetAddress = address\get(StreetAddressData.CITY)
  self.state_pStreetAddress = address\get(StreetAddressData.STATE)
  self.code_pStreetAddress = address\get(StreetAddressData.CODE)
  self.country_pStreetAddress = address\get(StreetAddressData.COUNTRY)
  def = address\get(StreetAddressData.DEFAULT)
  if (not rawequal(def, nil)) and rawequal(((def < StreetAddressData.DEFAULT and (-1)) or (def > StreetAddressData.DEFAULT and 1) or 0), 0)
    self.isDefault_f_pStreetAddress = true
  else
    self.isDefault_f_pStreetAddress = false
  self\log()
  return self
StreetAddress.log = =>
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGING)
    self.logUtil\putF('Created Address: \n' .. require('allbinary_java').to_string(self\toHashMap()), self, 'log')
  return
StreetAddress.setId = (id) =>
  self.id_pStreetAddress = id
  return
StreetAddress.setName = (name) =>
  self.name_f_pStreetAddress = name
  return
StreetAddress.setStreet = (value) =>
  self.street_pStreetAddress = value
  return
StreetAddress.setCity = (value) =>
  self.city_pStreetAddress = value
  return
StreetAddress.setState = (value) =>
  self.state_pStreetAddress = value
  return
StreetAddress.setCode = (value) =>
  self.code_pStreetAddress = value
  return
StreetAddress.setCountry = (value) =>
  self.country_pStreetAddress = value
  return
StreetAddress.getName = =>
  return self.name_f_pStreetAddress
StreetAddress.getStreet = =>
  return self.street_pStreetAddress
StreetAddress.getCity = =>
  return self.city_pStreetAddress
StreetAddress.getState = =>
  return self.state_pStreetAddress
StreetAddress.getCode = =>
  return self.code_pStreetAddress
StreetAddress.getCountry = =>
  return self.country_pStreetAddress
StreetAddress.getId = =>
  return self.id_pStreetAddress
StreetAddress.isDefault = =>
  return self.isDefault_f_pStreetAddress
StreetAddress.isEmpty = =>
  EMPTY_STRING = StringUtil.getInstance().EMPTY_STRING
  if rawequal(self\getName(), nil) and rawequal(((self\getName() < EMPTY_STRING and (-1)) or (self\getName() > EMPTY_STRING and 1) or 0), 0) and rawequal(self\getStreet(), nil) and rawequal(((self\getStreet() < EMPTY_STRING and (-1)) or (self\getStreet() > EMPTY_STRING and 1) or 0), 0) and rawequal(self\getCity(), nil) and rawequal(((self\getCity() < EMPTY_STRING and (-1)) or (self\getCity() > EMPTY_STRING and 1) or 0), 0) and rawequal(self\getState(), nil) and rawequal(((self\getState() < EMPTY_STRING and (-1)) or (self\getState() > EMPTY_STRING and 1) or 0), 0) and rawequal(self\getCode(), nil) and rawequal(((self\getCode() < EMPTY_STRING and (-1)) or (self\getCode() > EMPTY_STRING and 1) or 0), 0) and rawequal(self\getCountry(), nil) and rawequal(((self\getCountry() < EMPTY_STRING and (-1)) or (self\getCountry() > EMPTY_STRING and 1) or 0), 0)
    return true
  return false
StreetAddress.isValid = =>
  EMPTY_STRING = StringUtil.getInstance().EMPTY_STRING
  if rawequal(self\getName(), nil) or rawequal(((self\getName() < EMPTY_STRING and (-1)) or (self\getName() > EMPTY_STRING and 1) or 0), 0) or rawequal(self\getStreet(), nil) or rawequal(((self\getStreet() < EMPTY_STRING and (-1)) or (self\getStreet() > EMPTY_STRING and 1) or 0), 0) or rawequal(self\getCity(), nil) or rawequal(((self\getCity() < EMPTY_STRING and (-1)) or (self\getCity() > EMPTY_STRING and 1) or 0), 0) or rawequal(self\getState(), nil) or rawequal(((self\getState() < EMPTY_STRING and (-1)) or (self\getState() > EMPTY_STRING and 1) or 0), 0) or rawequal(self\getCode(), nil) or rawequal(((self\getCode() < EMPTY_STRING and (-1)) or (self\getCode() > EMPTY_STRING and 1) or 0), 0) or rawequal(self\getCountry(), nil) or rawequal(((self\getCountry() < EMPTY_STRING and (-1)) or (self\getCountry() > EMPTY_STRING and 1) or 0), 0)
    return false
  return true
StreetAddress.validationInfo = =>
  stringBuffer = StringMaker.new()
  stringBuffer\append('Address Failed To Validate - All fields must contain data.<br></br>')
  stringValidationUtil = StringValidationUtil.getInstance()
  if not (stringValidationUtil\isValidRequired(self\getName(), StreetAddressData.MIN, StreetAddressData.MAX))
    stringBuffer\append('Please enter a valid name')
    stringBuffer\append('<br></br>')
  if not (stringValidationUtil\isValidRequired(self\getStreet(), StreetAddressData.MIN, StreetAddressData.MAX))
    stringBuffer\append('Please enter a valid street')
    stringBuffer\append('<br></br>')
  if not (stringValidationUtil\isValidRequired(self\getCity(), StreetAddressData.MIN, StreetAddressData.MAX))
    stringBuffer\append('Please enter a valid city')
    stringBuffer\append('<br></br>')
  if not (stringValidationUtil\isValidRequired(self\getState(), StreetAddressData.MIN, StreetAddressData.MAX))
    stringBuffer\append('Please enter a valid state')
    stringBuffer\append('<br></br>')
  if not (stringValidationUtil\isValidRequired(self\getCode(), StreetAddressData.MIN, StreetAddressData.MAX))
    stringBuffer\append('Please enter a valid zipcode')
    stringBuffer\append('<br></br>')
  if not (stringValidationUtil\isValidRequired(self\getCountry(), StreetAddressData.MIN, StreetAddressData.MAX))
    stringBuffer\append('Please enter a valid country')
    stringBuffer\append('<br></br>')
  return require('allbinary_java').to_string(stringBuffer)
StreetAddress.toValidationInfoDoc = =>
  return nil
StreetAddress.toValidationInfoNode = (document) =>
  jm_fn_3 = ->
    node = document\createElement(StreetAddressData.FORM)
    node\appendChild(self\toXmlNode(document))
    do
      return '__jreturn', node
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGINGERROR)
        commonStrings = CommonStrings.getInstance()
        self.logUtil\put(commonStrings.EXCEPTION, self, 'toValidationInfoNode', e)
      return nil
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
StreetAddress.toHashMap = =>
  hashMap = StdUtil.getInstance()\createHashMap()
  hashMap\put(StreetAddressData.ID, self.id_pStreetAddress)
  hashMap\put(StreetAddressData.NAME, self.name_f_pStreetAddress)
  hashMap\put(StreetAddressData.STREET, self.street_pStreetAddress)
  hashMap\put(StreetAddressData.CITY, self.city_pStreetAddress)
  hashMap\put(StreetAddressData.STATE, self.state_pStreetAddress)
  hashMap\put(StreetAddressData.CODE, self.code_pStreetAddress)
  hashMap\put(StreetAddressData.COUNTRY, self.country_pStreetAddress)
  return hashMap
StreetAddress.toXmlNode = (document) =>
  stringUtil = StringUtil.getInstance()
  hashMap = self\toHashMap()
  keySet = hashMap\keySet()
  keyArray = keySet\toArray()
  size = (keyArray.n or (#keyArray))
  node = document\createElement(StreetAddressData.ADDRESS)
  for i = 0, size - 1
    name = keyArray[i + 1]
    value = stringUtil\getNonNull(hashMap\get(name))
    node\appendChild(ModDomHelper.createNameValueNodes(document, name, value))
  return node
return StreetAddress

