Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796376634;
	b=Wh6R6lMZ+dC2ZzELQ6aBMh9tTD8VQOFscaU+zwgHDCjTO+yz5veqj8AqbiZAnO/3Rst0
	 gYG/5WTgKkk/22ajJTpiCpycGJaf0bgdifnYQ9AfOHnfhBvGGh2iWoI04x6O+cfPrX31A
	 usCN2RDrq59IAXQSs8g5rXgh5PggMaHsJ3jpWkxACM8bDfAJiqDr1pK0/U2TCJOvGYxxs
	 r1FR8UWuXE4YdsAZkCjC3thAfT/LaJWPQQo3Nmixdgm9VizrzyOA/FfLr9YeFBAB8f081
	 HIB+u2jD3he2wYbMkWedDmAi1C4avbwdWK/1CCOTq0Exgv+AzXfEbnSbFnwWcrnf0VA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796376634;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=rs8YLiGvdxirB/aQmJ76VbjgMKtGBm6WkCmW7+oOFw4=;
	b=XDl/s4n/cfvbY0MgQZaJ7dbfILz3ztFyvCufWMxYQPE2SS7cQ3YdVxopnT+HzppFUZAf
	 oWwT1uLG2U/4s547/cZ+whdgZxpr8C64tWOisuEhczbAV3FkSHrh8X529GDKsP5/xxoxW
	 3GtVPc4nPATMmDqkuQIVUWEHk5eVJXS2UuhkLqs4bfAflbCNiEJMHzFGgM3P0q2uGQhpV
	 Iik2Jl3tPkYMSDJcflUtwyQanQZz9X9lR1OCN3usADYiECTaLQ5k6ylON+1wTQFqYkk4Q
	 COejVSdndzOEIZDoefo1aTR+B95skfL+FXqgOr+u0KcM+FD1CsSDt7+Sze6YodJ6ZKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=TgaHjlGa;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8C37606A322;
	Fri,  4 Dec 2026 09:30:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8C37606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=TgaHjlGa
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=rs
	8YLiGvdxirB/aQmJ76VbjgMKtGBm6WkCmW7+oOFw4=; b=TgaHjlGaAdDNbXNYc7
	BMUpVX9SUCtLY4s6HRd6orskadfrfvEQmpZtEH011g9v9TtBgdf6VOlLB0eZARKz
	ihRVHNK9aAyMSqT0np+hIi/S1AbMb8Fj3zLe+1AvzgFTkvStUcDs9hSGTPEKTB5B
	U/XoRiWa97Pzq7tfhK2AXSGeg=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g1-2 (Coremail) with SMTP id _____wD3H3sniBJrOZwUMg--.24872S2;
	Fri, 04 Dec 2026 17:30:16 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Adrian Hunter <adrian.hunter@intel.com>,
	Ulf Hansson <ulfh@kernel.org>
Cc: stable@vger.kernel.org,
	linux-mmc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] mmc: sdhci-dove: handle optional clock errors from devm_clk_get_optional_enabled()
Date: Fri,  4 Dec 2026 17:30:13 +0800
Message-ID: <20261204093013.1769384-1-zihengw03@163.com>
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
X-CM-TRANSID:_____wD3H3sniBJrOZwUMg--.24872S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7AF4rurW8Xr18AFW3JF4xJFb_yoW8urW8pa
	n5JrWFgryxWrWFkrZxWw18ZF1Fkr4jgFW5Wry5Gw1fZay3CrW5trZ2kFyFvF1FvrWktrnY
	g3W7XF1kAa4Du3JanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jC7KsUUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7QiL22sSiCjPNAAA3X

sdhci_dove_probe() assigns the return value of devm_clk_get_enabled()
to pltfm_host->clk without checking IS_ERR(). If the clock is missing or
fails to acquire, an ERR_PTR is stored in pltfm_host->clk while probe
still returns 0.

Because sdhci_dove_driver uses sdhci_pltfm_pmops, sdhci_pltfm_resume()
later passes pltfm_host->clk directly to clk_prepare_enable(). Unlike
clk_disable_unprepare(), clk_prepare() and clk_enable() only guard
against NULL and dereference clk->core on an ERR_PTR.

Use devm_clk_get_optional_enabled() so an absent clock resolves to NULL
(safely ignored by clk helpers) and return PTR_ERR() on genuine errors.

Found by LLM-assisted static analysis. Compile-tested on x86_64.

Fixes: 1ab0d2d79b9a ("mmc: sdhci: enable/disable the clock in sdhci_pltfm_suspend/resume")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
Changes in v2:
- Point Fixes: to 1ab0d2d79b9a ("mmc: sdhci: enable/disable the clock in
  sdhci_pltfm_suspend/resume") and clarify that clk_prepare_enable() in
  sdhci_pltfm_resume() (not clk_disable_unprepare() in suspend)
  dereferences an ERR_PTR (reported by Sashiko AI review).
- No code changes.

v1: https://lore.kernel.org/r/20261204091221.1768503-1-zihengw03@163.com

 drivers/mmc/host/sdhci-dove.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/mmc/host/sdhci-dove.c b/drivers/mmc/host/sdhci-dove.c
index dbfaee4a5..76fb2b5a3 100644
--- a/drivers/mmc/host/sdhci-dove.c
+++ b/drivers/mmc/host/sdhci-dove.c
@@ -75,7 +75,9 @@ static int sdhci_dove_probe(struct platform_device *pdev)
 		return PTR_ERR(host);
 
 	pltfm_host = sdhci_priv(host);
-	pltfm_host->clk = devm_clk_get_enabled(&pdev->dev, NULL);
+	pltfm_host->clk = devm_clk_get_optional_enabled(&pdev->dev, NULL);
+	if (IS_ERR(pltfm_host->clk))
+		return PTR_ERR(pltfm_host->clk);
 
 	ret = mmc_of_parse(host->mmc);
 	if (ret)

base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa
-- 
2.43.0

