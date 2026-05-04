# Terraform AWS Infrastructure

Este archivo Terraform define una infraestructura básica en AWS que incluye una red personalizada, una subred, un grupo de seguridad y una instancia EC2.

## Descripción general

El objetivo de esta configuración es desplegar una máquina virtual EC2 dentro de una VPC propia, permitiendo acceso HTTP por el puerto 80 desde cualquier origen.

## Recursos creados

### Proveedor y región
Se configura AWS como proveedor en la región us-east-1.

### VPC
Se crea una VPC personalizada con:
- CIDR: 192.168.0.0/16
- Nombre: tf-mi_vpc

Esta VPC será la red principal donde se desplegarán los recursos.

### Subred
Se define una subred dentro de la VPC con:
- CIDR: 192.168.0.0/20
- Nombre: tf-mi_subred

### Grupo de seguridad
Se crea un grupo de seguridad que permite tráfico entrante:
- Puerto: 80
- Protocolo: TCP
- Origen: 0.0.0.0/0

Nombre del grupo: mi_gs

### Instancia EC2
Se lanza una instancia EC2 con las siguientes características:
- AMI: ami-0ed094fb1304fd857
- Tipo: t3.micro
- Key Pair: vockey
- IP pública: habilitada
- Subred: mi_subnet
- Grupo de seguridad: gs_migrupo
- Nombre: tf-mi_ec2

## Relación entre recursos

- La VPC actúa como la red base.
- La subred se crea dentro de la VPC.
- El grupo de seguridad se asocia a la VPC.
- La EC2 se despliega dentro de la subred y usa ese grupo de seguridad.

## Requisitos

Antes de ejecutar este código, asegúrate de tener:
- Terraform instalado
- Credenciales de AWS configuradas
- Un key pair llamado vockey en la región indicada

## Uso

1. Inicializar Terraform: `terraform init`
2. Revisar el plan: `terraform plan`
3. Aplicar la infraestructura: `terraform apply`

## Notas

- El puerto 80 queda abierto a Internet, así que no es recomendable para producción sin restricciones adicionales.
- La AMI depende de la región y puede cambiar con el tiempo.
