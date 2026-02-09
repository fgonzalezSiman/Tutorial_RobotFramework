*** Settings ***
Resource    ../Resources/Keywords/LoginKeywords.resource
Resource    ../Resources/Pages/InventoryPage.resource



*** Test Cases ***
Login Fallido - Usuario Invalido
    Abrir Navegador En La Pagina
    Ingresar Credenciales    user_error    12345
    Presionar Boton De Login
    Verificar Mensaje De Error    Epic sadface: Username and password do not match any user in this service
    [Teardown]    Cerrar Navegador

Ordenar Catalogo Por Precio
    [Setup]    Abrir Navegador En La Pagina
    Ingresar Credenciales    standard_user    secret_sauce
    Presionar Boton De Login
    Ordenar Productos Por Precio Bajo A Alto
    # Verificamos que el primer producto sea el más barato (Sauce Labs Onesie)
    Validar Primer Producto Y Obtener Precio    Sauce Labs Onesie
    [Teardown]    Cerrar Navegador