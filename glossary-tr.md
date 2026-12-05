# Technical terms — kısa Türkçe açıklamalar

| English term | Türkçe açıklama |
|---|---|
| Infrastructure as Code (IaC) | Altyapının kod dosyalarında tanımlanması. |
| VPC | AWS içindeki mantıksal özel ağ; kampüsün genel ağı gibi. |
| Subnet | VPC içindeki ağ bölümü; kampüsteki ayrı bina ağı gibi. |
| Security Group (SG) | Ağ arayüzlerine bağlı, bağlantı durumunu izleyen trafik kuralları. |
| SG reference | IP listesi yerine başka bir güvenlik grubunu kaynak/hedef olarak kullanmak. |
| Network ACL (NACL) | Subnet sınırındaki kurallar; gidiş ve dönüş ayrı değerlendirilir. |
| Stateful / stateless | Bağlantının durumunu izleyen / her trafik yönünü ayrı değerlendiren. |
| Least privilege | Yalnızca ihtiyaç duyulan yetkileri vermek. |
| IAM Role | Uygun kimliğin üstlenebildiği izinler; uzun ömürlü kullanıcı anahtarı değildir. |
| Policy Simulator | İzin politikasının kararını simüle eden araç; gerçek sunucu testi değildir. |
| TOTP MFA | Zamana bağlı tek kullanımlık kodla ikinci doğrulama adımı. |
| CloudTrail Event history | Yakın dönem AWS yönetim işlemlerinin geçmişi; paket kaydı değildir. |
| VPC Flow Logs | Ağ trafiğine ilişkin bağlantı metaverileri; paket içeriğini kaydetmez. |
| Terraform state / import | Terraform'un kaynak eşleştirme kaydı / mevcut kaynağı bu kayda bağlama. |
| No changes | İncelenen planın değişiklik önermemesi; her zaman güvenli olmak demek değildir. |
| Finding / remediation / retest | Bulgu / düzeltme / düzeltmeden sonra yeniden kontrol. |
| EICE | Public IPv4 olmadan EC2 yönetim bağlantısı için kullanılan endpoint. |
| Cleanup | Deneme kaynaklarını kaldırma ve kalanları doğrulama. |
| Evidence provenance | Bir kanıtın nereden ve nasıl elde edildiği. |
| Credit consumption | Krediden düşen kullanım; cepten ödenen tutarla aynı şey değildir. |
