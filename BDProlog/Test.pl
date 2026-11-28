% --------------------------------------

% 1. SERVICIOS Y COMPONENTES

% --------------------------------------


servicio(red_cable).
servicio(red_inalambrica).
servicio(vpn).
servicio(correo).
servicio(sistema_operativo).
servicio(cuentas).
servicio(impresion).
servicio(aplicaciones_negocio).
servicio(almacenamiento_nube).

 
% --------------------------------------

% 2. SINTOMAS

% --------------------------------------
 

sintoma(sin_internet).
sintoma(lentitud_red).
sintoma(vpn_desconectada).
sintoma(no_recibe_correos).
sintoma(no_envia_correos).
sintoma(credenciales_rechazadas).
sintoma(cuenta_bloqueada).
sintoma(pantalla_azul).
sintoma(no_imprime).
sintoma(aplicacion_no_responde).
 

% Relación síntoma-componente

afecta(sin_internet, red_cable).
afecta(sin_internet, red_inalambrica).
afecta(vpn_desconectada, vpn).
afecta(no_recibe_correos, correo).
afecta(no_envia_correos, correo).
afecta(credenciales_rechazadas, cuentas).
afecta(cuenta_bloqueada, cuentas).
afecta(no_imprime, impresion).
afecta(aplicacion_no_responde, aplicaciones_negocio).
afecta(pantalla_azul, sistema_operativo).


% --------------------------------------

% 3. CAUSAS

% --------------------------------------
 

causa(cable_desconectado).
causa(dhcp_sin_respuesta).
causa(ap_punto_acceso_caido).
causa(servidor_vpn_fuera_servicio).
causa(certificado_vencido).
causa(contrasena_expirada).
causa(cuenta_bloqueada_ad).
causa(cola_impresion_detenida).
causa(driver_impresora_corrupto).
causa(servicio_correo_caido).
 

% Relacion síntoma -> causa

causa_probable(sin_internet, cable_desconectado).
causa_probable(sin_internet, dhcp_sin_respuesta).
causa_probable(vpn_desconectada, servidor_vpn_fuera_servicio).
causa_probable(vpn_desconectada, certificado_vencido).
causa_probable(no_recibe_correos, servicio_correo_caido).
causa_probable(credenciales_rechazadas, contrasena_expirada).
causa_probable(cuenta_bloqueada, cuenta_bloqueada_ad).
causa_probable(no_imprime, cola_impresion_detenida).
causa_probable(no_imprime, driver_impresora_corrupto).
 

% --------------------------------------

% 4. SOLUCIONES

% --------------------------------------


paso(cuenta_bloqueada_ad,1,verificar_identidad_usuario).
paso(cuenta_bloqueada_ad,2,revisar_eventos_bloqueo).
paso(cuenta_bloqueada_ad,3,desbloquear_cuenta).
paso(cuenta_bloqueada_ad,4,validar_acceso).
paso(contrasena_expirada,1,forzar_cambio_contrasena).
paso(contrasena_expirada,2,validar_inicio_sesion).
paso(cola_impresion_detenida,1,reiniciar_spooler).
paso(cola_impresion_detenida,2,limpiar_cola).
paso(cola_impresion_detenida,3,probar_impresion).
paso(dhcp_sin_respuesta,1,liberar_ip).
paso(dhcp_sin_respuesta,2,renovar_ip).
paso(dhcp_sin_respuesta,3,validar_conectividad).
 

% --------------------------------------

% 5. IMPACTO Y URGENCIA

% --------------------------------------


impacto(individual).
impacto(departamento).
impacto(organizacion).
 
urgencia(baja).
urgencia(media).
urgencia(alta).

% prioridad(Impacto,Urgencia,Prioridad,SLA)

prioridad(individual,baja,p4,"72h").
prioridad(individual,media,p3,"24h").
prioridad(individual,alta,p2,"8h").
prioridad(departamento,baja,p3,"24h").
prioridad(departamento,media,p2,"8h").
prioridad(departamento,alta,p1,"4h").
prioridad(organizacion,baja,p2,"8h").
prioridad(organizacion,media,p1,"4h").
prioridad(organizacion,alta,p1,"1h").
 

% --------------------------------------

% 6. TIPOS DE REGISTRO

% --------------------------------------


tipo_registro(incidente).
tipo_registro(solicitud_servicio).
tipo_registro(problema).
 
% reglas
 
clasificar(falla_servicio, incidente).
clasificar(alta_usuario, solicitud_servicio).
clasificar(reset_password, solicitud_servicio).
clasificar(instalacion_software, solicitud_servicio).
clasificar(falla_recurrente, problema).
clasificar(causa_raiz_desconocida, problema).
 

% --------------------------------------

% 7. ESCALAMIENTO

% --------------------------------------


grupo_service_desk(nivel1).
grupo_redes(nivel2).
grupo_sistemas(nivel2).
grupo_mensajeria(nivel2).
grupo_seguridad(nivel3).
 
escalar(pasos_agotados, nivel2).
escalar(multiples_usuarios, nivel2).
escalar(permisos_administrativos, nivel2).
escalar(sospecha_seguridad, nivel3).
 
grupo_resolutor(red_cable, grupo_redes).
grupo_resolutor(red_inalambrica, grupo_redes).
grupo_resolutor(vpn, grupo_redes).
grupo_resolutor(correo, grupo_mensajeria).
grupo_resolutor(cuentas, grupo_sistemas).
grupo_resolutor(sistema_operativo, grupo_sistemas).
grupo_resolutor(seguridad, grupo_seguridad).


% --------------------------------------

% 8. INFERENCIAS AVANZADAS

% --------------------------------------
 

causa_mas_probable(

    [sin_internet,vpn_desconectada,multiples_usuarios],

    falla_red_corporativa).

causa_mas_probable(

    [sin_internet,multiples_usuarios],

    dhcp_corporativo_caido).

causa_mas_probable(

    [vpn_desconectada,multiples_usuarios],

    servidor_vpn_fuera_servicio).






