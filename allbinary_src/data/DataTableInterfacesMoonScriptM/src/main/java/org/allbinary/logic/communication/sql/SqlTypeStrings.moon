-- Generated Code Do Not Modify
-- package org.allbinary.logic.communication.sql
SqlTypeStrings = {}
package.loaded['org.allbinary.logic.communication.sql.SqlTypeStrings'] = SqlTypeStrings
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
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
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
SqlTypeStrings.__index = SqlTypeStrings
SqlTypeStrings.className = 'SqlTypeStrings'
SqlTypeStrings.javaClassName = 'org.allbinary.logic.communication.sql.SqlTypeStrings'
SqlTypeStrings._init_fields = =>
  self.CHAR_COLUMN = 'VARCHAR'
  self.INT_COLUMN = 'VARCHAR'
  self.MAX_SIZE = '(255)'
  self.SIXTY_SIZE = '(60)'
  self.NOT_NULL = 'NOT NULL'
  self.ONE_SIZE = '(1)'
  self.TWO_SIZE = '(2)'
  self.THREE_SIZE = '(3)'
  self.SIX_SIZE = '(6)'
  self.ELEVEN_SIZE = '(11)'
  self.TWELVE_SIZE = '(12)'
  self.ONE_KB_CHAR_COLUMN = require('allbinary_java').to_string(StringMaker.new()\append(CommonSeps.getInstance().SPACE)\append(self.CHAR_COLUMN)\append('(1024)')\append(CommonSeps.getInstance().COMMA_SEP))
  self.MAX_CHAR_COLUMN = require('allbinary_java').to_string(StringMaker.new()\append(CommonSeps.getInstance().SPACE)\append(self.CHAR_COLUMN)\append(self.MAX_SIZE)\append(CommonSeps.getInstance().COMMA_SEP))
  self.MAX_CHAR_COLUMN_NOT_NULL = require('allbinary_java').to_string(StringMaker.new()\append(CommonSeps.getInstance().SPACE)\append(self.CHAR_COLUMN)\append(self.MAX_SIZE)\append(CommonSeps.getInstance().SPACE)\append(self.NOT_NULL)\append(CommonSeps.getInstance().COMMA_SEP))
  self.SIXTY_CHAR_COLUMN_NOT_NULL = require('allbinary_java').to_string(StringMaker.new()\append(CommonSeps.getInstance().SPACE)\append(self.CHAR_COLUMN)\append(self.SIXTY_SIZE)\append(self.NOT_NULL)\append(CommonSeps.getInstance().COMMA_SEP))
  self.ONE_CHAR_COLUMN_NOT_NULL = require('allbinary_java').to_string(StringMaker.new()\append(CommonSeps.getInstance().SPACE)\append(self.CHAR_COLUMN)\append(self.ONE_SIZE)\append(self.NOT_NULL)\append(CommonSeps.getInstance().COMMA_SEP))
  self.SIX_CHAR_COLUMN_NOT_NULL = require('allbinary_java').to_string(StringMaker.new()\append(CommonSeps.getInstance().SPACE)\append(self.CHAR_COLUMN)\append(self.SIX_SIZE)\append(self.NOT_NULL)\append(CommonSeps.getInstance().COMMA_SEP))
  self.TWELVE_CHAR_COLUMN_NOT_NULL = require('allbinary_java').to_string(StringMaker.new()\append(CommonSeps.getInstance().SPACE)\append(self.CHAR_COLUMN)\append(self.TWELVE_SIZE)\append(self.NOT_NULL)\append(CommonSeps.getInstance().COMMA_SEP))
  self.TWO_INT_NOT_NULL = ' INT(2) NOT NULL, '
  self.THREE_INT_NOT_NULL = ' INT(3) NOT NULL, '
  self.FOUR_INT_NOT_NULL = ' INT(4) NOT NULL, '
  self.MAX_INT_NOT_NULL = ' INT(11) NOT NULL, '
  self.MAX_INT_UNSIGNED = ' INT(11) UNSIGNED, '
  self.MAX_INT_UNSIGNED_NOT_NULL = ' INT(11) UNSIGNED NOT NULL, '
  self.MAX_BIG_INT_NOT_NULL = ' BIGINT(19) NOT NULL, '
  self.MAX_BIG_INT_UNSIGNED = ' BIGINT(19) UNSIGNED, '
  self.MAX_BIG_INT_UNSIGNED_NOT_NULL = ' BIGINT(19) UNSIGNED NOT NULL, '
  self.MAX_BIG_INT_UNSIGNED_AUTO_INCREMENT_NOT_NULL = ' BIGINT(19) UNSIGNED AUTO_INCREMENT NOT NULL,'
  self.LONG_BLOB = ' LONGBLOB, '
  self.BLOB = ' BLOB, '
  self.BLOB_NOT_NULL = ' BLOB NOT NULL, '
  return
SqlTypeStrings._jinit = (self) ->
  SqlTypeStrings._init_fields(self)
  return self
SqlTypeStrings.new = ->
  return SqlTypeStrings._jinit(setmetatable({}, SqlTypeStrings))
SqlTypeStrings.getInstance = ->
  return SqlTypeStrings.instance_f
SqlTypeStrings.instance_f = SqlTypeStrings.new()
return SqlTypeStrings

