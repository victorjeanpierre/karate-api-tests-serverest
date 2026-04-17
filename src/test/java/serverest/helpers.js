function() {
  return {
    generarEmail: function(prefix) {
      var uuid = java.util.UUID.randomUUID().toString();
      return (prefix || 'usuarioqa_') + uuid + '@test.com';
    },
    generarPassword: function() { return '123456'; },
    generarNombre: function(prefix) {
      var uuid = java.util.UUID.randomUUID().toString().substring(0, 8);
      return (prefix || 'Usuario') + '_' + uuid;
    }
  };
}
