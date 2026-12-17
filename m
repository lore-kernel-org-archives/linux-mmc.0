Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797523048;
	b=Zvp2GXSi4wjhy0Jb0Urws+JLxfZf3J/wNqXcRIGtWyuW8KB/H9tYO7ysijhF/0lk0MED
	 buoMsM8ERc/K24oYz9X3WqjTa3RfYLC5yEtzVqbDnl37Y+UvDMrZILjMyNLSIUXjhcSk/
	 tPYB2hGEAs/4d755A2olociySJWBfQPcDEsPyVBq667NBqptnMnpkbhvMUInbguIqgtXG
	 /97WBX9mLkmYCWiBcmfcrAIpFFCJ7gejNOVP97RhmzhrPlfmdSH+qweEbdnoe07zdNsOJ
	 oNcWep/QXx3uIWXoEVVDjcIBY576diWH3mnmdmEzgaYz98qGRiGhY7YgQdYMMUREmcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797523048;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=ONsqEeeDCfbkRX4nKRl1ZRYcQmst3T4fx1mNeKA4ZZw=;
	b=hoFiPWA2HCVNEp/j34wWPYYhp4rH1DiJ+p/EeHydzgLylk1l1/CqTLO8+d7rCe0OoKGb
	 NSqWcNfuqX31AJDHalL2ksSRBjqTJbdBH7Z/ghsRmIDxSlex+Cyfe9X6sL5jGsQU5P/kd
	 Jb/Z4sDcCUa7CNYtbQCeDt1sUs4taHJ/NJZUa6pRhhDsCuFaEUqqTAmV9/PfN5Qghp1MY
	 EOMAqmge2GP20vzpA5OdoNPmvPOQSTv43gaA50p/tS5LcTv9qZhUpicrNCWWLh4hwyrx9
	 AFuGQ7G5BWn48F6NjdKnSQJsxZFFsg6dv5St137Gn5+8A98ePXrIM0eWpnh3wjXpgFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=F+39ca3z;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB0D5606A32C;
	Thu, 17 Dec 2026 15:57:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB0D5606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=F+39ca3z
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=ON
	sqEeeDCfbkRX4nKRl1ZRYcQmst3T4fx1mNeKA4ZZw=; b=F+39ca3zyzRj5qCgzF
	fwLZqojkBPMWhloVsdWK9KxRj1f5g6ZyizxSv8ibpO/7hU581djKM8B1Ow6POsk/
	N8t6dMmKBgUeFp6P0gxbpF+jmP+26ZqPKPBqe7UPpS/k4IEmhUl5hKbeZfA6JrUh
	vKlPGZ44qxRaQgxFkrYoNz0u8=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g1-3 (Coremail) with SMTP id _____wD3__5FBiRrNH2JPA--.435S2;
	Thu, 17 Dec 2026 23:56:55 +0800 (CST)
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
Subject: [PATCH v4 1/2] dt-bindings: mmc: marvell,dove-sdhci: make clocks required
Date: Thu, 17 Dec 2026 23:56:51 +0800
Message-ID: <20261217155652.552816-1-zihengw03@163.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216-division-muck-85748442da43@spud>
References: <20261216-division-muck-85748442da43@spud>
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
X-CM-TRANSID:_____wD3__5FBiRrNH2JPA--.435S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7urWDGw43CFyxJFy7Jr1xGrg_yoW8WryxpF
	W7Cr4UGr1qqryruaykK3Wxua42gw1DW3W2gr4kJr1xJF45WF9YvF4Sk3sYgF98GFZ7uFZa
	vry8WF1rta4qvw7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UDcTdUUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7Qd2xmskBkeVPgAA3-

The Marvell Dove SDHCI controller requires its gated peripheral clock
to be enabled in order to operate and cannot function without a clock
input. Both controller nodes in arch/arm/boot/dts/marvell/dove.dtsi
have provided the clocks property since commit 5b03df9ace68
("ARM: dove: switch to DT clock providers"), and the binding example
already includes clocks.

Mark clocks as a required property in the schema.

Suggested-by: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
v3 -> v4:
- Explain the hardware requirement for the clock rather than justifying
  the schema change solely from existing in-tree dtsi usage
  (Conor Dooley).

v3: https://lore.kernel.org/r/20261216084636.416904-1-zihengw03@163.com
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

