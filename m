Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796375559;
	b=kGTk6LPYKAfiwaNLScE1qJ0vVGTkgCasskls8yuNo5/dn2FP4tGUfktOCkez1tZjMUz6
	 mMYhUWSGEypFhM3aKYYeZ1gP3fgnpXLMye6SOC/zTwJf/ia0G8Jwundmy1hMSbVx2EjK4
	 I9z3SGw68luiOwHAQgd3M6O+Wz3YE4T/zu3T8hbHNxyeOWJPdv1kOop3gy1xo3lsET6BK
	 XKVKx8bggBsc9Yc/OvL4tY8Rm5NB8DTaUiIKEYEENPXrr6HxxW5w+5ufU3yGK3Z42Dnz2
	 bbolYwGzpoY36MfiPMb8v06dHUJIFtr8zYTq2kIaQPNowyYLXMbNhv1sDILU6tFv61w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796375559;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=4f5pmFpZRE7red2TZe97uxqqyctT/r2vDOKwHlLMHXs=;
	b=HQqsMFpxKIlwGQI0905fhsiCdHrZoyjYLHps0+ich8JbkHXGiDnXJ2ubJ1zALHAao7Du
	 8vEtA5gSeFBxexf7oW27jLQJ3PK0PF0u65vLU65b5ewvfd/qIGa2FblnpqYxJ4iv0ROv4
	 A+6Cw6yLeT0E1d6CcFLc7FrcI4xpT8QvhBAEUBW3nKkmsihdPfwcS1HxT7nCOXK8Te1mU
	 PHjm7lkxoGTTC7KPcHhnDfvnlFEdl6r8r7fdcPURXbPDfhJvVuhkKjXEOqWrbKlKl5oQS
	 4nI4X6cis5DQgHU/E4k7NGnbuggF6TevaB2lJLE34P+wov73UFPBXvvd9/x0dUH4tPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=bu8vy5kD;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10868606A333;
	Fri,  4 Dec 2026 09:12:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10868606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=bu8vy5kD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=4f
	5pmFpZRE7red2TZe97uxqqyctT/r2vDOKwHlLMHXs=; b=bu8vy5kD8p+KEVmNhA
	UlftZFyIpyRRD0I8EtrPs10Br7aLiNIW3b7up7ZGHCfqiq683+rbiHOy/Ecxm8Dd
	e4nmd/14wldVaI1Qx/Ud+Rx/w1pkUq9ru3GkMmOKrTD0Oo2cyhVAtXXNr6WHn7p6
	Juel/7c4bndUyChUfMQ/IKwdc=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g1-2 (Coremail) with SMTP id _____wD3_5b3gxJrWX4RMg--.27603S2;
	Fri, 04 Dec 2026 17:12:23 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Adrian Hunter <adrian.hunter@intel.com>,
	Ulf Hansson <ulfh@kernel.org>
Cc: stable@vger.kernel.org,
	linux-mmc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] mmc: sdhci-dove: handle optional clock errors from devm_clk_get_optional_enabled()
Date: Fri,  4 Dec 2026 17:12:21 +0800
Message-ID: <20261204091221.1768503-1-zihengw03@163.com>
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
X-CM-TRANSID:_____wD3_5b3gxJrWX4RMg--.27603S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7AF4ruryxtryfJF18JF47urg_yoW8WFWDpa
	n3JFZ0gr1xWrWFkrZ8Xw1kZ3WrCr1jgFW5Gry5Ww1fZa13GFW5trZ3CFWFvF40vrWktrsY
	g3WfXF1UCa4DCaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jAuciUUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7Rh+zmsSg-jzNQAA3B

sdhci_dove_probe() assigns the return value of devm_clk_get_enabled()
to pltfm_host->clk without checking IS_ERR(). If the clock is missing or
fails to acquire, an ERR_PTR is stored in pltfm_host->clk while probe
still returns 0.

Because sdhci_dove_driver uses sdhci_pltfm_pmops, sdhci_pltfm_suspend()
and sdhci_pltfm_resume() later pass pltfm_host->clk directly to
clk_disable_unprepare() and clk_prepare_enable(), which only guard against
NULL and dereference clk->core on an ERR_PTR.

Use devm_clk_get_optional_enabled() so an absent clock resolves to NULL
(safely ignored by clk helpers) and return PTR_ERR() on genuine errors.

Found by LLM-assisted static analysis. Compile-tested on x86_64.

Fixes: 6a4a34a413d8 ("mmc: sdhci-dove: remove the unneeded error check")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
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

