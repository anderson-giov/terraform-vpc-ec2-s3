
# **Infraestructura de Terraform - Proyecto ACME**

Este proyecto utiliza **Terraform** para crear una infraestructura en AWS. A través de módulos reutilizables, se define una arquitectura básica que incluye redes, instancias EC2 y almacenamiento S3.

## **Estructura del Proyecto**

El proyecto está dividido en módulos específicos para organizar los recursos de manera eficiente:

- **`/modules/global/bucket/`**: Contiene la configuración para el bucket S3.
- **`/modules/regional/network/`**: Define la red VPC, subnets, NAT Gateway e Internet Gateway.
- **`/modules/regional/instance/`**: Crea y configura las instancias EC2 (bastion host y servidor privado).

## **Arquitectura y Componentes**

### 1. **Red VPC y Subnets**  
   - **VPC**: Se crea una VPC con un CIDR personalizado.  
   - **Subnets**: Se crean subnets públicas y privadas, distribuidas en dos zonas de disponibilidad (us-east-1a y us-east-1b).
   - **NAT Gateway**: Se configura un NAT Gateway en la subnet pública para que las instancias privadas puedan acceder a Internet.
   - **Internet Gateway**: Se crea un Internet Gateway para permitir la conectividad de las instancias públicas hacia Internet.

### 2. **Instancias EC2**
   - **Bastion Host**: Se crea una instancia EC2 en la subnet pública, configurada para permitir conexiones SSH.
   - **Servidor Privado**: Se crea una instancia EC2 en la subnet privada, a la que se accede exclusivamente desde el bastion host mediante SSH.
   - **Conexión por SSM**: Se habilita la conexión de las instancias EC2 a través de AWS Systems Manager (SSM) para mayor seguridad, sin necesidad de abrir puertos adicionales.

### 3. **Almacenamiento S3**  
   - **Bucket S3**: Se crea un bucket S3 para almacenar el estado remoto de Terraform y otros artefactos.  
   - **Versionado y Bloqueo Público**: Se habilita el versionado y se bloquea el acceso público al bucket para mayor seguridad.

---

## **Módulos Utilizados**

### 1. **Módulo `networking`**
Este módulo define todos los recursos relacionados con la red (VPC, subnets, gateways).

#### **Variables**:
- `vpc_cidr`: CIDR para la VPC.
- `availability_zones`: Zonas de disponibilidad para las subnets.
- `public_subnets`: CIDRs para las subnets públicas.
- `private_subnets`: CIDRs para las subnets privadas.
- `nat_subnet_index`: Índice de la subnet pública donde se crea el NAT Gateway.

#### **Outputs**:
- `vpc_id`: ID de la VPC creada.
- `public_subnet_ids`: IDs de las subnets públicas.
- `private_subnet_ids`: IDs de las subnets privadas.
- `internet_gateway_id`: ID del Internet Gateway.
- `nat_gateway_id`: ID del NAT Gateway.

---

### 2. **Módulo `ec2`**
Este módulo configura las instancias EC2 (bastion host y servidor privado).

#### **Variables**:
- `bastion_ami`: AMI para la instancia bastion.
- `bastion_instance_type`: Tipo de instancia para bastion.
- `private_ami`: AMI para la instancia privada.
- `private_instance_type`: Tipo de instancia para servidor privado.
- `public_subnet_index`: Índice de la subnet pública para el bastion.
- `private_subnet_index`: Índice de la subnet privada para el servidor privado.
- `key_name`: Nombre del key pair para SSH.
- `bastion_allowed_ssh_cidrs`: CIDRs permitidos para acceso SSH al bastion.

#### **Outputs**:
- `bastion_public_ip`: IP pública del bastion.
- `bastion_instance_id`: ID de la instancia bastion.
- `private_instance_id`: ID de la instancia privada.
- `private_instance_private_ip`: IP privada de la instancia privada.

---

### 3. **Módulo `s3`**
Este módulo crea el bucket S3 para almacenar artefactos y gestionar el estado remoto de Terraform.

#### **Variables**:
- `project`: Nombre del proyecto.
- `enable_versioning`: Habilitar versionado en el bucket S3.
- `block_public_acls`: Bloquear ACL públicas.
- `block_public_policy`: Bloquear políticas públicas.
- `ignore_public_acls`: Ignorar ACLs públicas.
- `restrict_public_buckets`: Restringir el acceso público al bucket.

#### **Outputs**:
- `s3_bucket_name`: Nombre del bucket S3.
- `s3_bucket_arn`: ARN del bucket S3.

---

## **Backend Remoto - Terraform State**

La infraestructura de Terraform se gestiona con un estado remoto en S3. Para asegurar la integridad del estado, se usa DynamoDB para **lockeo** y evitar que se realicen cambios simultáneos.

### Configuración de Backend:

El archivo `backend.tf` está configurado para almacenar el archivo `terraform.tfstate` en el bucket `history-terraform` en la ruta `tfstate/terraform.tfstate`.

### Tabla DynamoDB (Opcional):
Se recomienda crear una tabla DynamoDB (`terraform-lock-table`) para manejar el locking del estado remoto, evitando conflictos si varios usuarios o procesos intentan modificar el estado al mismo tiempo.

---

## **Uso del Proyecto**

1. **Inicialización de Terraform**:
   Ejecuta el siguiente comando para inicializar los módulos y configurar el backend:

   ```bash
   terraform init
   ```

2. **Planificación**:
   Para ver un plan de ejecución antes de aplicar cambios, usa:

   ```bash
   terraform plan
   ```

3. **Aplicación**:
   Para aplicar los cambios y crear la infraestructura, ejecuta:

   ```bash
   terraform apply
   ```

---

## **Configuración del Proyecto**

1. **Variables de configuración**:
   Las variables del proyecto, como el nombre del proyecto, las subredes y las instancias, se definen en `dev.tfvars`. Este archivo se usa para personalizar la configuración para distintos entornos (por ejemplo, `dev`, `prod`, etc.).

2. **Archivos de variables y outputs**:
   Cada módulo tiene su propio archivo `variables.tf` para las variables internas, y los outputs correspondientes se exponen en `outputs.tf` para ser utilizados en la raíz.

---

## **Notas**

- **Uso del bucket S3**:  
  El bucket `history-terraform` se utiliza para almacenar el archivo de estado remoto y evitar que el estado local se pierda o corrompa.  
  **Es importante** que este bucket esté configurado con las políticas de acceso adecuadas para garantizar la seguridad.

- **Uso de DynamoDB para locking**:  
  Para evitar corrupción del archivo de estado, se recomienda habilitar el uso de DynamoDB para **lockeo** cuando se trabaja en equipo.

---

Este `README.md` cubre la configuración de la infraestructura, las decisiones clave y cómo aplicar y gestionar el proyecto con Terraform.
