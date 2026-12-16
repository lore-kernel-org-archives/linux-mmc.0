Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797410827;
	b=AKk4no9Ed8L+e56K8vakbAJvkQXU1UFkZBfonKAwlFOwLVH211L67VEjRp6uMoRWTsIs
	 GZ+ZqGmsVikvH/QT6QsbuzUWjVZ3xbAcF6mrWMNPWZ7/Ska/F2Vm7YJMbPKiIfzfYUsNE
	 HXAlYx/clW3o37qylDVGeFHdimuoI4EnLzFNhXo4KT3WzpnSgj4a4/NRvMvPMwuUC7z3H
	 ED6/tFC6E9/tcsFhDF/qYe9I98F3OLjBQ20WwHo/KzBa/RQc0V++SgNtS5WRAgx07mDGL
	 uAkq5TCsQTeV5lnBw1raJW/TnGtY2bgMVrWWF15kerTYoWKHxSWqh2fy5/KYOoSqkiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797410827;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=7JGmyhVTg2x8f/FMa8bMEJ30TIQU68tEUGo6BJ6/L7s=;
	b=csgKXK3sYYu5xsTR3G0WEVQl15dI0Mo59ManyWTH5ItF8VfL3JwVfu9iCNbhhts5gZLI
	 ZQyAJp/EoGda+4XMR198vc5m6BVh4NiwkBkXYDMWSVdqw0UtZQCY17nHibwmFIpjMw0+u
	 NGmFnHiQ3WbcnVD0RHqd36A9YnKBKWEy63FuAUEqIHMnDDFukFycj/vpG2mPiZgI3tYiw
	 qkDhWaW3++xSbVGBqgpPSHvO7ZNw1g6mmyUyNzmOUd3U7mjlskky3HrdZmYFpCVGn1KFU
	 MGYtSloXIRjuui2n8vfn2TaSRN2DEkWwbw6ZdBaXmH/bqzVJhUbz8K90k8I92YQdHlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=krnALOXi;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84DDD606A31F;
	Wed, 16 Dec 2026 08:47:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84DDD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=krnALOXi
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=7J
	GmyhVTg2x8f/FMa8bMEJ30TIQU68tEUGo6BJ6/L7s=; b=krnALOXi3Ji+LFjtSf
	XblbI1wAeOV0He9IHpLFNbMGLKXD/4UdUivtRD5fX1LTufubQm7um4Jw2CN2vP3D
	tZt7OM0ww46UF2/w6/+D+uxspDhibDGsrK6UUVTgJOg54nQhzNbaqwTJWsS9BGo1
	D7Ma2D0vooayIqJjhXDcTaiQg=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzsmtp2 (Coremail) with SMTP id PSgvCgCH7BvsTyJrX9q3LQ--.7114S3;
	Wed, 16 Dec 2026 16:46:39 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Ulf Hansson <ulfh@kernel.org>,
	Adrian Hunter <adrian.hunter@intel.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-mmc@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 2/2] mmc: sdhci-dove: check return value of devm_clk_get_enabled()
Date: Wed, 16 Dec 2026 16:46:36 +0800
Message-ID: <20261216084636.416904-2-zihengw03@163.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216084636.416904-1-zihengw03@163.com>
References: <20261216084636.416904-1-zihengw03@163.com>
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
X-CM-TRANSID:PSgvCgCH7BvsTyJrX9q3LQ--.7114S3
X-Coremail-Antispam: 1Uf129KBjvJXoW7AF47trWkAr1UXrW5KFWfKrg_yoW8CF4rpa
	n5trW5Kr18XrW0krZrWw1xuF1Fyr4jgFW5Wr1rGw1Svay3GFWYyrZ3CFWFvF4FvrWkGr1r
	W3W7XF1DJa4Duw7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07j2v38UUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7Q9ywmsiT++S-QAA3U

sdhci_dove_probe() assigns the return value of devm_clk_get_enabled()
to pltfm_host->clk without checking IS_ERR(). If acquiring the clock
fails, an ERR_PTR is stored in pltfm_host->clk while probe still
returns 0.

Because sdhci_dove_driver uses sdhci_pltfm_pmops, sdhci_pltfm_resume()
later passes pltfm_host->clk directly to clk_prepare_enable(). Unlike
clk_disable_unprepare(), clk_prepare() and clk_enable() only guard
against NULL and dereference clk->core on an ERR_PTR.

Since the clock is required by the marvell,dove-sdhci binding, propagate
PTR_ERR(pltfm_host->clk) when IS_ERR() is true.

Found by LLM-assisted static analysis.
Compile-tested on x86_64 with CONFIG_COMPILE_TEST=y.

Fixes: 1ab0d2d79b9a ("mmc: sdhci: enable/disable the clock in sdhci_pltfm_suspend/resume")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
v2 -> v3:
- Keep devm_clk_get_enabled() instead of devm_clk_get_optional_enabled()
  and propagate PTR_ERR(pltfm_host->clk) on IS_ERR(), matching the
  required clocks binding (Ulf Hansson).

v2: https://lore.kernel.org/r/20261204093013.1769384-1-zihengw03@163.com
v1: https://lore.kernel.org/r/20261204091221.1768503-1-zihengw03@163.com
 drivers/mmc/host/sdhci-dove.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/mmc/host/sdhci-dove.c b/drivers/mmc/host/sdhci-dove.c
index dbfaee4a5..39258abde 100644
--- a/drivers/mmc/host/sdhci-dove.c
+++ b/drivers/mmc/host/sdhci-dove.c
@@ -76,6 +76,8 @@ static int sdhci_dove_probe(struct platform_device *pdev)
 
 	pltfm_host = sdhci_priv(host);
 	pltfm_host->clk = devm_clk_get_enabled(&pdev->dev, NULL);
+	if (IS_ERR(pltfm_host->clk))
+		return PTR_ERR(pltfm_host->clk);
 
 	ret = mmc_of_parse(host->mmc);
 	if (ret)
-- 
2.43.0

