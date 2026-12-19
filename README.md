# PPPoE-д суурилсан кампус сүлжээний туршилтын тохиргоо

Бакалаврын судалгааны ажил: «VPN туннелд суурилан байгууллагын дотоод сүлжээг дэд хэсгүүдэд хуваах ба хянах шийдэл боловсруулах», Б.Өсөхбаяр, МУИС, 2026.

GNS3 дээрх 3 түвшинт топологийн (EdgeR, Core, Distribution, 2 PPPoE сервер, MikroTik CHR) тохиргоо.

| Хавтас | Агуулга |
|---|---|
| `cisco/` | EdgeR (Cisco 7200), CoreSW1, DistSW1 (IOSv-L2). CoreSW2, DistSW2-ийн ялгааг тайлбар мөрөнд заасан |
| `bng/` | PPPoE сервер (Ubuntu Server, accel-ppp): netplan, accel-ppp.conf, chap-secrets, nftables |
| `mikrotik/` | LAB401 (RouterOS 7). LAB402, LAB302-д дугаарыг сольж ашиглана |

Нууц үгийг `LAB401_PASS`, `ADMIN_PASS` гэх мэт орлуулагчаар бичсэн. Бодит нууц үгийг энд бүү оруул.
