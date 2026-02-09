*** Settings ***
Library     SeleniumLibrary
Library     ../Operaciones.py
Resource    ../Pages/LoginPage.resource
Resource    ../Pages/InventoryPage.resource

*** Keywords ***
Ingresar Credenciales
    [Arguments]    ${usuario}    ${password}
    # Esperamos hasta 10 segundos a que el input sea visible
    Wait Until Element Is Visible    ${LOGIN_PAGE.input_username}    timeout=10s
    Input Text     ${LOGIN_PAGE.input_username}    ${usuario}
    Input Text     ${LOGIN_PAGE.input_password}    ${password}

Presionar Boton De Login
    # Esperamos a que el botón esté habilitado para hacer clic
    Wait Until Element Is Enabled    ${LOGIN_PAGE.btn_login}
    Click Button    ${LOGIN_PAGE.btn_login}

Verificar Mensaje De Error
    [Arguments]    ${mensaje_esperado}
    Element Text Should Be    ${LOGIN_PAGE.label_error}    ${mensaje_esperado}

Abrir Navegador En La Pagina
    Open Browser    https://www.saucedemo.com    chrome
    Maximize Browser Window

Cerrar Navegador
    Close Browser

Ordenar Productos Por Precio Bajo A Alto
    # Esperamos que el menú sea visible
    Wait Until Element Is Visible    ${INVENTORY_PAGE.dropdown_sort}    10s
    # Seleccionamos por el texto que ve el humano
    Select From List By Label        ${INVENTORY_PAGE.dropdown_sort}    Price (low to high)


Validar Primer Producto Y Obtener Precio
   [Arguments]    ${nombre_esperado}
    # 1. Extraemos el texto de la web como antes
    ${precio_texto}=    Get Text    xpath:(//div[@class='inventory_item_price'])[1]
    
    # 2. LLAMAMOS A PYTHON (Aquí está la magia)
    # Robot convierte 'limpiar_precio' en 'Limpiar Precio'
    ${precio_numero}=    Limpiar Precio    ${precio_texto}
    
    # 3. Mostramos la diferencia en la consola
    Log To Console    \nTexto original de la web: ${precio_texto}
    Log To Console    Valor procesado por Python: ${precio_numero}
    
    # 4. Tomamos una captura manual para ver el éxito
    Capture Page Screenshot    final_del_test.png