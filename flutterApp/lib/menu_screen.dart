import 'package:flutter/material.dart';

class MenuScreen extends StatelessWidget {
  const MenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F8FA),
      appBar: AppBar(
        title: const Text('Menú de Vistas (Dev)'),
        backgroundColor: Colors.orange,
        foregroundColor: Colors.white,
        centerTitle: true,
        elevation: 0,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Selecciona una vista para probar:',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 16),

              // Lista de vistas disponibles
              Expanded(
                child: ListView(
                  children: [
                    _buildMenuCard(
                      context,
                      title: 'Resultados de Búsqueda',
                      subtitle:
                          'Vista principal con listado de cooperativas y pasajes',
                      icon: Icons.directions_bus,
                      routeName: '/resultados',
                      color: Colors.orange,
                    ),
                    _buildMenuCard(
                      context,
                      title: 'Pantalla de Pago',
                      subtitle: 'Formulario y confirmación de transacción',
                      icon: Icons.payment,
                      routeName: '/pago',
                      color: Colors.deepOrange,
                    ),
                    _buildMenuCard(
                      context,
                      title: 'Itinerario',
                      subtitle: 'Detalles del viaje y opciones de reserva',
                      icon: Icons.directions_bus,
                      routeName: '/itinerario',
                      color: Colors.orange,
                    ),
                    _buildMenuCard(
                      context,
                      title: 'asientos',
                      subtitle: 'todo sobre los asientos',
                      icon: Icons.directions_bus,
                      routeName: '/asientos',
                      color: Colors.orange,
                    ),
                    _buildMenuCard(
                      context,
                      title: 'pasajeros',
                      subtitle: 'todo sobre los pasajeros',
                      icon: Icons.person,
                      routeName: '/pasajeros',
                      color: Colors.orange,
                    ),
                    /* 
                    // Puedes ir agregando más vistas aquí a medida que las crees:
                    _buildMenuCard(
                      context,
                      title: 'Selección de Asientos',
                      subtitle: 'Mapa interactivo del autobús',
                      icon: Icons.event_seat,
                      routeName: '/asientos',
                      color: Colors.amber,
                    ),
                    */
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // --- COMPONENTE TARJETA DE NAVEGACIÓN ---
  Widget _buildMenuCard(
    BuildContext context, {
    required String title,
    required String subtitle,
    required IconData icon,
    required String routeName,
    required Color color,
  }) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.only(bottom: 14),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        leading: CircleAvatar(
          backgroundColor: color.withOpacity(0.15),
          child: Icon(icon, color: color),
        ),
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
        ),
        subtitle: Text(
          subtitle,
          style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
        ),
        trailing: const Icon(
          Icons.arrow_forward_ios,
          size: 16,
          color: Colors.grey,
        ),
        onTap: () {
          Navigator.pushNamed(context, routeName);
        },
      ),
    );
  }
}
