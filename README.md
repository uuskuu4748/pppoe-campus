# PPPoE-д суурилсан кампус сүлжээний туршилтын тохиргоо

Бакалаврын судалгааны ажил: «VPN туннелд суурилан байгууллагын дотоод сүлжээг дэд хэсгүүдэд хуваах ба хянах шийдэл боловсруулах», Б.Өсөхбаяр, МУИС, 2026.

GNS3 дээр симуляцын орчинд туршсан 3 tier network архитектурыг ашиглан байгуулсан топологийн төхөөрөмжийн (EdgeR, Core, Distribution, 2 PPPoE сервер, MikroTik CHR) тохиргоо.

| Хавтас | Агуулга |
|---|---|
| `cisco/` | EdgeR (Cisco 7200), CoreSW1, DistSW1 (IOSv-L2). CoreSW2, DistSW2-ийн ялгааг тайлбар мөрөнд заасан |
| `bng/` | PPPoE сервер (Ubuntu Server, accel-ppp): netplan, accel-ppp.conf, chap-secrets, nftables |
| `mikrotik/` | LAB401 (RouterOS 7)-ын тохиргоог жишээ болгон оруулсан |
