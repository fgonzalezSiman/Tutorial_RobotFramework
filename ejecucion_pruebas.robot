*** Settings ***
Documentation    Ejercicio práctico de la anatomía de un script.

*** Variables ***
${SALUDO}        Hola Maestro, ya entiendo las secciones.
@{FRUTAS}        Manzana    Banana    Cereza

*** Keywords ***
Imprimir Saludo Personalizado
    Log To Console    \n${SALUDO}
Imprimir Lista De Frutas
    FOR    ${FRUTA}    IN    @{FRUTAS}
        Log To Console    \t- ${FRUTA}
    END
Imprimir fruta específica   
    Log To Console    \nFruta seleccionada: ${FRUTAS}[1]

Generar Correo Corporativo
    [Arguments]    ${nombre}    ${departamento}
    # Creamos el correo uniendo las variables y el texto fijo
    ${correo_final}=    Set Variable    ${nombre}@empresa-${departamento}.com
    # Devolvemos el valor al Test Case
    RETURN    ${correo_final}
Generar Correo Corporativo2
    [Arguments]    ${nombre}    ${departamento}
    # Creamos el correo uniendo las variables y el texto fijo
    ${correo_final}=    Set Variable    ${nombre}@empresa-${departamento}.com
    # Devolvemos el valor al Test Case
    RETURN    ${correo_final}

Verificar rol
    [Arguments]    ${rol}
    IF    "${rol}" == 'admin'
        Log To Console    \nEl usuario tiene permisos de administrador.
    ELSE IF     "${rol}" == 'invitado'
        Log To Console    \nEl usuario tiene permisos limitados.
    ELSE 
        Log To Console    \nEl usuario tiene permisos estándar.
    END

*** Test Cases ***
Caso De Prueba De Saludo
    [Documentation]    Este test usa una variable y una keyword propia.
    Imprimir Saludo Personalizado

Caso De Prueba De Lista De Frutas
    [Documentation]    Este test itera sobre una lista usando una keyword propia.
    Imprimir Lista De Frutas

Caso de prueba imprimir una fruta  
    [Documentation]    Este test imprime una fruta específica de la lista.
    Imprimir fruta específica

Caso de Prueba: Creación de Usuario
    [Documentation]    Prueba la lógica de generación de correos.
    ${mi_correo}=    Generar Correo Corporativo    juan.perez    ventas
    Log To Console    \nEl correo generado es: ${mi_correo}

Caso de Prueba: Creación de Usuario2
    [Documentation]    Prueba la lógica de generación de correos.
    ${mi_correo}=    Generar Correo Corporativo    juan.perez    ventas
    Log To Console    \nEl correo generado es: ${mi_correo}

Caso de Prueba: Verificación de Rol
    [Documentation]    Prueba la lógica de verificación de roles.
    Verificar rol    admin
    Verificar rol    invitado    
    Verificar rol    usuario

Cado de Prueba: verificar rol con for
    [Documentation]    Prueba la lógica de verificación de roles usando un bucle.
    @{roles}=    Create List    admin    invitado    usuario
    FOR    ${rol}    IN    @{roles}
        Verificar rol    ${rol}
    END