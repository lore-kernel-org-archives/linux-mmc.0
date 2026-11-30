Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796044128;
	b=32bhP0qZEieSaspyOzht/HfcGHvkT+nAY/HqJD0Aycf/GermZBREr7HIV82AW6r7jRBS
	 G2TC+VEHf03chbcfPtWuhbyWTpLw8Yk0vAxKuuwpx5V6Ebu9VYM5O8hewwKECf7tA/IH6
	 fK1Thca2i78Kddm3bj/HiqbTGHrwGULiQ4oTfewxU5uOm/PEJtKDDKHr5ldZzN757k599
	 fk7IPTYlsC73vgqQ1UKr7FwQByUT4YOg5zGCg97EH7rf1KrKanaEJTqwuSBdioz3HFnyF
	 ZvzLr9YEg4kEv2tAx9NlYUI43l5aKa5Au//E6eou/DFFdGz0sRwIE9bYXV6/7JpEVbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796044128;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=DRW1NwJi4+ZiS52AwgLUjcIbdjA3m2cBqmiOm+uwmLc=;
	b=i+6v+45vcyM/HL2hSJapmMnk1kAebtv0eSXVC9KaJm8vx/DKMPyWV6Eqm+yAVdsO3g7d
	 EcIzya2qmrn70RI5Kg1wGuX7EANyP24JlAC7ws0sjqarGdnqkgIId23futpm3qHx2iEYP
	 C+IQWQjkXQO3LkMAigOTFqz8r0ASO+q/Y2hFGsxzJQNie4FjcE+b0/9YYTpiAdLnIYxep
	 4EqGMoeUsPkd4f2HVypr8a0WRL41XCba7wJrKIZNlPA1dpVuaEH9RxvPosD3yCKiq7Ije
	 3o1rxT/fEwsxK4iI0vVigOSiPbtY2b3JA33m/9wEV35L0L5qIuk+Ht6Rx6oe7r9w8MA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="AlWA/CQt";
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2A1D606A31C;
	Mon, 30 Nov 2026 13:08:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2A1D606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=AlWA/CQt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=DR
	W1NwJi4+ZiS52AwgLUjcIbdjA3m2cBqmiOm+uwmLc=; b=AlWA/CQtbSPmQ0MJrm
	hN/oN9wvohjtJtpUil92ZARNE+d8GJ3BIpvTSln68YmhQTDGRqk2PujqR1mIW+o0
	6FXXMkyP9vn0vpK21ytuKZ8lPbCtxZrifYKUFC4Hu2A2prQgkksMr85am2JrqGSS
	Z//Lys+2LarqaGwzgsjjbcr48=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id _____wCna8skdQ1rW4FmLA--.43163S2;
	Mon, 30 Nov 2026 21:07:49 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: ulfh@kernel.org
Cc: neil.armstrong@linaro.org,
	khilman@baylibre.com,
	jbrunet@baylibre.com,
	martin.blumenstingl@googlemail.com,
	linux-mmc@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	hppiscas@163.com
Subject: [PATCH] mmc: meson-mx-sdhc: select REGMAP_MMIO
Date: Mon, 30 Nov 2026 21:07:46 +0800
Message-ID: <20261130130746.79597-1-hppiscas@163.com>
X-Mailer: git-send-email 2.50.1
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
X-CM-TRANSID:_____wCna8skdQ1rW4FmLA--.43163S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Gr15ZrWftr1UXF45ArW8WFg_yoW8JrWrpF
	4Sg34UArn7t3yYy3Wjya47uFW5uwsFqrWjyr93Ww4Y9Fyq9FyUu3sFqayaqa4UAr4kJF43
	XFy8u3WYyFyDArUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pRZ0eDUUUUU=
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7gWETWsNdSVZXAAA3R

meson-mx-sdhc-mmc.c initializes an MMIO regmap using
devm_regmap_init_mmio(), but MMC_MESON_MX_SDHC does not select
REGMAP_MMIO. The driver can therefore be enabled without the
required register-transport implementation and fail to build.

Select REGMAP_MMIO so the backend is enabled at the linkage level
required by this consumer, rather than relying on another driver to
pull it in.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: e4bf1b0970ef ("mmc: host: meson-mx-sdhc: new driver for the Amlogic Meson SDHC host")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
AI assistance: gpt 5 (patch preparation and review).

 drivers/mmc/host/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/mmc/host/Kconfig b/drivers/mmc/host/Kconfig
index 79bfc42..63e38bc 100644
--- a/drivers/mmc/host/Kconfig
+++ b/drivers/mmc/host/Kconfig
@@ -504,6 +504,7 @@ config MMC_MESON_MX_SDHC
 	depends on (ARM && ARCH_MESON) || COMPILE_TEST
 	depends on COMMON_CLK
 	depends on OF
+	select REGMAP_MMIO
 	help
 	  This selects support for the SDHC Host Controller on
 	  Amlogic Meson6, Meson8, Meson8b and Meson8m2 SoCs.

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244

