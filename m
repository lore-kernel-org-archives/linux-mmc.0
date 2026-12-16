Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797410838;
	b=ZDL7UnBxXHKbWrgDZNC6/59ZtaFUECZUzBnoncVPWXlbcym/lvWcdSERfsAMUXmw1Hyw
	 ezMbQpSrUfJht7uaNr4DvMdXo+W+xh1k9VYVsuf6ONztU1nUuzLQJoK8ZyPG4MeWo26nW
	 h4oBwLdSBmVBwontp+csB8hKU7b1hhB/oPRjmIL18kSgDpuGPyCfXUqPKCQDEfSrMuCmp
	 FMC83pKHSAJzN7LIvMJG7lv3LjzhJ+3qrWV5hOIVDGBOVxt46BAlJrYawxZP8O8ZKPoAO
	 Pes7EYByHgQTGNFu1sEvBAO0efH3kXzKY2LtgxEyh7eZLT0CHfS2CdpOh3gG04V2QTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797410838;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=uGohlw9wQ78yRlJq7+lXTXTX9BUOZSB4YlacMFwD8Jw=;
	b=tF+oFJWRwMLqGUeK5wy6BcQJJb8h1Lff6SPV5/LpWrLEGdipXPMMlK6/vkQxnchwCt8W
	 QLLJSzMzWVq8qQDxwZgwGjtr4HVhQqC/6c3bfypKwivAa1Rk1wcep+wnkzR/3Kcpg9oOl
	 biJHdE7NrKC9RILabT8382YN962XDd9nplaKjeBLfX5yHnIJUD6gOcs/C3ntV32IBhYQ9
	 0qWuyzOcrSw/s4jpUihQjavW2BLgtmmlCW0OLN5cHT1z3HQpf/oZV7Us8RlLt1SvyNN4Z
	 VYt6oqY0bDDPHJVYhGKPMKZeQWMI9SQA8qkEFsIT3dzOG/wDLlV4e80GUyZ8xqlHYDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=eDmU92WR;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 463FF606A329;
	Wed, 16 Dec 2026 08:47:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 463FF606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=eDmU92WR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=uG
	ohlw9wQ78yRlJq7+lXTXTX9BUOZSB4YlacMFwD8Jw=; b=eDmU92WRB0qlhtmduG
	T7t8IWaPybadW+kdUZtYC2ZS3N9l838N/nBHXRa11+5LOfRJd4WAuXkVVoqdD0Pb
	T49Yfs5tHQVKQsiqhvBJusrHseVNgloFDcpp1vNa9RVBA2Cm+ECPAKNmRPAmgFvM
	XX6Z6Y0pT7paNSBbDvMBsMyzQ=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzsmtp2 (Coremail) with SMTP id PSgvCgCH7BvsTyJrX9q3LQ--.7114S2;
	Wed, 16 Dec 2026 16:46:37 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Ulf Hansson <ulfh@kernel.org>,
	Adrian Hunter <adrian.hunter@intel.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-mmc@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Subject: [PATCH v3 1/2] dt-bindings: mmc: marvell,dove-sdhci: make clocks required
Date: Wed, 16 Dec 2026 16:46:35 +0800
Message-ID: <20261216084636.416904-1-zihengw03@163.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:PSgvCgCH7BvsTyJrX9q3LQ--.7114S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7uF4xKw1UZr1rArWfJrWUArb_yoW8Gr4fpF
	47Cr1UJr1qqr15ua9rK3WIkFya9w1qga12grs8Ar17AFsxuF9avrWSy3sYgF98GrWkuFWS
	vFyrWr1FqasFyw7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07Uq385UUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7g5ywmsiT+6Q5gAA3O

Both Marvell Dove SDHCI controller nodes in
arch/arm/boot/dts/marvell/dove.dtsi have provided the clocks property
since commit 5b03df9ace68 ("ARM: dove: switch to DT clock providers"),
and the binding example already includes clocks.

Mark clocks as a required property in the schema.

Suggested-by: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
v2 -> v3:
- Split out a DT binding patch marking clocks as required for
  marvell,dove-sdhci, as requested by Ulf Hansson.

v2: https://lore.kernel.org/r/20261204093013.1769384-1-zihengw03@163.com
v1: https://lore.kernel.org/r/20261204091221.1768503-1-zihengw03@163.com
 Documentation/devicetree/bindings/mmc/marvell,dove-sdhci.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/mmc/marvell,dove-sdhci.yaml b/Documentation/devicetree/bindings/mmc/marvell,dove-sdhci.yaml
index 7c9c652ad..8c070e5ec 100644
--- a/Documentation/devicetree/bindings/mmc/marvell,dove-sdhci.yaml
+++ b/Documentation/devicetree/bindings/mmc/marvell,dove-sdhci.yaml
@@ -31,6 +31,7 @@ required:
   - compatible
   - reg
   - interrupts
+  - clocks
 
 unevaluatedProperties: false
 

base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa
-- 
2.43.0

