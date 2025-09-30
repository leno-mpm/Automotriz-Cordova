async function agregarProducto() {
    const marca = document.getElementById('marca').value;
    const nombre = document.getElementById('nombre').value;
    const precio_venta = document.getElementById('precio_venta').value;
    const stock = document.getElementById('stock').value;
    const es_devolvible = document.getElementById('es_devolvible').value;
    const tipo = document.getElementById('tipo').value; // Nuevo campo

    // Verifica los datos enviados
    console.log({
        marca,
        nombre,
        precio_venta: Number(precio_venta),
        stock: Number(stock),
        es_devolvible: es_devolvible === '1',
        tipo
    });

    const nuevoProducto = {
        marca,
        nombre,
        precio_venta: Number(precio_venta),
        stock: Number(stock),
        es_devolvible: es_devolvible === '1',
        tipo
    };

    const response = await fetch('/agregar', {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify(nuevoProducto)
    });

    if (response.ok) {
        alert('Producto agregado exitosamente');
        location.reload();
    } else {
        const error = await response.json();
        alert(`Error al agregar producto: ${error.error}`);
    }
}

async function eliminarProducto(id_producto) {
    try {
        const response = await fetch(`/eliminar/${id_producto}`, { method: 'DELETE' });

        if (response.ok) {
            const data = await response.json();
            alert(data.message); 
            location.reload();   
        } else {
            const errorData = await response.json();
            alert('Error al eliminar producto: ' + errorData.error); 
        }
    } catch (error) {
        console.error('Error en la solicitud:', error);
        alert('Error en la solicitud al servidor.');
    }
}

async function modificarProducto(id_producto) {
    const marca = prompt("Nueva Marca:");
    const nombre = prompt("Nuevo Nombre:");
    const precio_venta = prompt("Nuevo Precio:");
    const stock = prompt("Nuevo Stock:");
    const es_devolvible = confirm("¿Es devolvible?") ? 1 : 0;
    const tipo = prompt("Nuevo Tipo de Producto:"); // Nuevo campo tipo

    const response = await fetch(`/modificar/${id_producto}`, {
        method: 'PUT',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({
            marca, nombre, 
            precio_venta: parseFloat(precio_venta), 
            stock: parseInt(stock), 
            es_devolvible,
            tipo // Incluyendo tipo
        })
    });

    if (response.ok) {
        alert('Producto modificado exitosamente');
        location.reload();
    } else {
        alert('Error al modificar producto');
    }
}
