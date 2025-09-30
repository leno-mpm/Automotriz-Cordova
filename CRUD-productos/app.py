from flask import Flask, render_template, request, redirect, jsonify
import mysql.connector

app = Flask(__name__)

# Configuración de la conexión a la base de datos
def conectar_base_datos():
    return mysql.connector.connect(
        user='root',
        password='tucontraseña',
        host='localhost',
        database='G04',
        port='3306'
    )

# Ruta principal: Mostrar todos los productos
@app.route('/')
def index():
    conexion = conectar_base_datos()
    cursor = conexion.cursor(dictionary=True)
    cursor.execute('SELECT * FROM Producto')
    productos = cursor.fetchall()
    cursor.close()
    conexion.close()
    return render_template('productos.html', productos=productos)

# Ruta para agregar un producto (POST)
@app.route('/agregar', methods=['POST'])
def agregar_producto():
    try:
        datos = request.json
        marca = datos.get('marca')
        nombre = datos.get('nombre')
        precio_venta = datos.get('precio_venta')
        stock = datos.get('stock')
        es_devolvible = datos.get('es_devolvible')
        tipo = datos.get('tipo')  
        if not (marca and nombre and precio_venta and stock is not None and es_devolvible is not None and tipo):
            return jsonify({'error': 'Todos los campos son obligatorios'}), 400

        conexion = conectar_base_datos()
        cursor = conexion.cursor()

        query = """
            INSERT INTO Producto (marca, nombre, precio_venta, stock, es_devolvible, tipo)
            VALUES (%s, %s, %s, %s, %s, %s)
        """
        valores = (marca, nombre, precio_venta, stock, es_devolvible, tipo)
        cursor.execute(query, valores)
        conexion.commit()

        return jsonify({'message': 'Producto agregado exitosamente'}), 201

    except mysql.connector.Error as err:
        return jsonify({'error': f'Error en la base de datos: {str(err)}'}), 400

    except Exception as e:
        return jsonify({'error': f'Error inesperado: {str(e)}'}), 500

    finally:
        cursor.close()
        conexion.close()



# Ruta para eliminar un producto (DELETE)
@app.route('/eliminar/<int:id_producto>', methods=['DELETE'])
def eliminar_producto(id_producto):
    try:
        conexion = conectar_base_datos()
        cursor = conexion.cursor()

        # Deshabilitar la verificación de claves foráneas
        cursor.execute('SET FOREIGN_KEY_CHECKS = 0')

        # Eliminar el producto
        cursor.execute('DELETE FROM Producto WHERE id_producto = %s', (id_producto,))

        # Volver a habilitar la verificación de claves foráneas
        cursor.execute('SET FOREIGN_KEY_CHECKS = 1')

        conexion.commit()
        return jsonify({'message': 'Producto eliminado exitosamente'}), 200

    except mysql.connector.Error as err:
        return jsonify({'error': f'Error en la base de datos: {str(err)}'}), 400

    finally:
        cursor.close()
        conexion.close()


# Ruta para actualizar un producto (PUT)
@app.route('/modificar/<int:id_producto>', methods=['PUT'])
def modificar_producto(id_producto):
    try:
        datos = request.json
        marca = datos.get('marca')
        nombre = datos.get('nombre')
        precio_venta = datos.get('precio_venta')
        stock = datos.get('stock')
        es_devolvible = datos.get('es_devolvible')
        tipo = datos.get('tipo')  # Nuevo campo

        if not (marca and nombre and precio_venta and stock is not None and es_devolvible is not None and tipo):
            return jsonify({'error': 'Todos los campos son obligatorios'}), 400

        conexion = conectar_base_datos()
        cursor = conexion.cursor()

        query = """
            UPDATE Producto
            SET marca = %s, nombre = %s, precio_venta = %s, stock = %s, es_devolvible = %s, tipo = %s
            WHERE id_producto = %s
        """
        valores = (marca, nombre, precio_venta, stock, es_devolvible, tipo, id_producto)
        cursor.execute(query, valores)
        conexion.commit()

        return jsonify({'message': 'Producto modificado exitosamente'}), 200

    except mysql.connector.Error as err:
        return jsonify({'error': f'Error en la base de datos: {str(err)}'}), 400

    except Exception as e:
        return jsonify({'error': f'Error inesperado: {str(e)}'}), 500

    finally:
        cursor.close()
        conexion.close()


if __name__ == '__main__':
    app.run(debug=True)
