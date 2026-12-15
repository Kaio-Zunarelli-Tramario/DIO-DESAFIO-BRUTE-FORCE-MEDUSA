# Configuração da Rede Host-Only (VirtualBox)

Rede isolada usada no laboratório — **sem acesso à internet**.

## Criar a rede
`Arquivo → Ferramentas → Gerenciador de Rede → Host-only → Criar`

| Parâmetro | Valor de exemplo |
|-----------|------------------|
| Nome      | vboxnet0 |
| IPv4      | 192.168.56.1 |
| Máscara   | 255.255.255.0 |
| Servidor DHCP | Habilitado (opcional) |

## Em cada VM
`Configurações → Rede → Adaptador 1`
- **Conectado a:** Rede somente de host (host-only)
- **Nome:** vboxnet0

## IPs sugeridos
| Máquina | IP |
|---------|-----|
| Kali Linux (atacante) | 192.168.56.101 |
| Metasploitable 2 (alvo) | 192.168.56.102 |

## Validar
```bash
nmap -sn 192.168.56.0/24
ping -c 3 192.168.56.102
```
