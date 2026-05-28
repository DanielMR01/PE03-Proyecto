# Práctica PE03 - Proyecto Web con Arquitectura de Tres Capas

Este proyecto consiste en el despliegue automatizado de una aplicación web escalable utilizando tres máquinas virtuales separadas para garantizar un entorno profesional. Todo se levanta automáticamente con Vagrant y scripts en Bash[cite: 2].

---

## 🖥️ Direcciones IP y Servicios

* **Servidor Frontend (frontend):**
    * **IP Privada:** 192.168.56.10[cite: 2]
    * **Servicios:** Nginx (servidor de archivos estáticos)[cite: 4]
    * **Acceso desde Windows:** http://localhost:8080[cite: 2]

* **Servidor Backend (backend):**
    * **IP Privada:** 192.168.56.20[cite: 2]
    * **Servicios:** Node.js (versión 18.x)[cite: 3]

* **Servidor de Base de Datos (mongo):**
    * **IP Privada:** 192.168.56.30[cite: 2]
    * **Servicios:** MongoDB (Base de datos NoSQL)[cite: 5]

---

## ⚙️ Características Técnicas

1. **Aprovisionamiento:** Cada máquina se configura automáticamente mediante scripts en Bash[cite: 2].
2. **Red Privada:** Las máquinas están aisladas en la red 192.168.56.0/24 para comunicarse entre sí[cite: 2].
3. **Configuración de Red:** MongoDB se ha ajustado para permitir conexiones externas cambiando su dirección de escucha (`bind_ip`) a `0.0.0.0`[cite: 5].

---

## 🛠️ Detalles de los Scripts

* **Frontend (`frontend.sh`):** Actualiza el sistema e instala Nginx[cite: 4].
* **Backend (`backend.sh`):** Configura Node.js desde los repositorios oficiales[cite: 3].
* **Base de Datos (`mongo.sh`):** Instala MongoDB y habilita el acceso remoto para el backend[cite: 5].

---

## 🚀 Cómo Lanzar el Entorno

Para arrancar el escenario completo, ejecuta en la terminal:

    vagrant up

---

## Autor: Daniel Marchante Rodrigáñez
## Curso: 2º ASIR - CNV