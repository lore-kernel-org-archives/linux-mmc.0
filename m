Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797523041;
	b=q0XOjuESFnddhB3mO8V/fXPp4dDSXhX2dV38s6kb604wbRBMXT227sUY79H/3upo5t6k
	 4gbYy9xd55STfqOBnUgYUsRwBNJvrtzPlnmAaYhZeRChrK10s/BG9UnDXPiTKHK8y/nJ/
	 qIcy05nHYru6d3UOLpwlqbcjsCqqbKEKGn7HNa0gbxJHP/uGUDhvLdriKw8E2XPw66s4/
	 etO7qeyfuO1tLZZWcqf/ltH3zMfkiaEjzDMzjWDf38jJEtJO2KL7wBbya4kTDGS8lj22M
	 I6Z7Z93dNGzoqbDHIkASiHOkRAcbKyU4Mf7JHRNEQoPECYkDVAgnuzhAGLyYWHCbKfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797523041;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=9ekC18WL7xarN6bGzE0hW3O9V2YFc3MkDAgmxFUD1/c=;
	b=en6MNvBV/vjtXx0TNRZsf/QhfUq3jcP9+AUTSRNk91U9zFc/gFNil3XVEgfFEmYA9nFf
	 1Fsc7BwuqI3e8FErBHYn1kb/FuJn2lHEdC/6z1rY3FEqIyPkO7mvg6Awc9BqPZR94+4SP
	 lVUxsaeoO202qKLxRUkxI7xZuY8PqZntv4SOF3Shxk5ozfSKTYfmtdjnKGfAf/Q6ke5uI
	 s1mjQzP72H2B5xyBUimb4HuOVzi2oHtdmlM+mfHPTkAq2xBLbgEP9Kb1xtNR9skj9R0Bz
	 8EGsGgGPf0Fd1WZ5EsNF4bOt6Hxt0z/SxSGP+/aEHMKer356/NWDuJl4tIHwDWr+Msw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=RBuJ7HCg;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5A44606A31D;
	Thu, 17 Dec 2026 15:57:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5A44606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=RBuJ7HCg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=9e
	kC18WL7xarN6bGzE0hW3O9V2YFc3MkDAgmxFUD1/c=; b=RBuJ7HCgQL6BUrVYtx
	ni8OJtPBXkm901lexRzxMCABRS9kUFKg4z4tSc+f6IPz1jRyR/BfASi468vxl4GO
	YxY+QkSA5oJadphgn9henYX7w7tbrIEYJd1MmM+gd6dRU5R97rb5NibC/5Zw7aTr
	FElHfnkgHr8R9d70qUqcfvRnI=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g1-3 (Coremail) with SMTP id _____wD3__5FBiRrNH2JPA--.435S3;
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
	stable@vger.kernel.org
Subject: [PATCH v4 2/2] mmc: sdhci-dove: check return value of devm_clk_get_enabled()
Date: Thu, 17 Dec 2026 23:56:52 +0800
Message-ID: <20261217155652.552816-2-zihengw03@163.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217155652.552816-1-zihengw03@163.com>
References: <20261216-division-muck-85748442da43@spud>
 <20261217155652.552816-1-zihengw03@163.com>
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
X-CM-TRANSID:_____wD3__5FBiRrNH2JPA--.435S3
X-Coremail-Antispam: 1Uf129KBjvJXoW7AF47trWkAr1UXrW5KFWfKrg_yoW8Aw4kpa
	nYvrW5KF10gr40krZrWw17u3WFyw1jgFWagr1rGw1Sv3y3GFyYvrZ3CFWFvF4FvrWkGF4F
	g3ZxXF1kJFyDZwUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07j2UDJUUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7Qh3x2skBkiVUwAA3S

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
Compile-tested on x86_64 with CONFIG_COMPILE_TEST=y; not tested on real
hardware.

Fixes: 1ab0d2d79b9a ("mmc: sdhci: enable/disable the clock in sdhci_pltfm_suspend/resume")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
v3 -> v4:
- No changes.

v3: https://lore.kernel.org/r/20261216084636.416904-2-zihengw03@163.com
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

