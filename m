Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797403069;
	b=pMGIe8/z5ingtqaMMMBZ8Omt+zC2nW0pT05Xs8AyFfkbTaYm4NVb10Wz9royIdDSrt7i
	 QZDw/dR1mj5otHsPADcxGQi+0/TrlodVYZTGIB5D+zzqRV9hxgtRU0ZvG+YaGjYrDxw3W
	 1kOZfvKZ5cH0vZ6isfJ/WDFGwSLGteBazge5fd6JbJh6XW634oIxvUKomkoaaolKZkUzw
	 oV5YDdGgMhISiF5U88Q7XLTHAlMQDaKkfW/j8Ks+1gckMUsjvwmwHoR61T4GmeB1xErWX
	 MkxaewR62PRg7MEimOnSNltYIISRn7XQTzWECKmUQVL6AvRUS8UeT9qwtZWywVm7YOw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797403069;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=3SHC6W3m5wxJdz5GGDftXz72TJzbnn6T/QDM+oQfbMY=;
	b=5V7UR2YoDUaVOZKZAhFjIkCAd9WZMXB0TaBqhsTJ9Azpwfz4SiT6slmBRXrYNl5sIRoC
	 m5QZzJ+qu7Z9Ji3zCG+UPjrBP1XIDIxGkvBfZx50fJdq1nFVPBGTp6jDPEaOEukj5EcnA
	 qzikjKigu3DXmGhhJa2sHXd4PMdfoCB/rpdsFDt8rZBSTdxvPhEADChDAhlJfU6DAKFsa
	 ZbkNUUBADeXczDZd5cll14i4gmlPZg282IgGDXRMuK84bAlvhlBp9zVyx8zDIqFTqfbxj
	 yuSC9ZQA+epEuU+TTgXqmfbSy2obaeHwwD5SVTPSNXhu+/zIvl0eFnfi2nXKrLn+3iA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U5M7sA9f;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49C94606A31D;
	Wed, 16 Dec 2026 06:37:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U5M7sA9f
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797403068;
	b=L4XVYuJpXJqAUXrAsc2+tIQMXULSrTPJktvvcr4E2sjVzdaCVdWJ+pkN8LYr4NFQQKxw
	 WC9WTEWxhVCruO0bILkppHvKPz5u+jc/brhuxvCW/U4gIqZdlr7lYPa5p8jYpyKRLIbJY
	 bE+b1cYng3UXY/5a0gBuOKkvQLkjyz4yf83hPU4kcUcikwpRJis4jA+8beotyFlPcgj1c
	 eyri04clslpHGLnGME65Ov0s7WUVajZluTGeu3As7BVAMDUjTE2KPlv5PCWa4EWIN1zn3
	 OqV8glMuqYFuKvO0fsoj5tm2uDqj0r2AuBqJM0liue4aLlSC8Sibg/czOYrAa1XTmQw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797403068;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=3SHC6W3m5wxJdz5GGDftXz72TJzbnn6T/QDM+oQfbMY=;
	b=0oYrukqFvZuuOu8N8c3Wb0CPf0/rOubucrtJLm+DVVxS5QUh25PZamehkKBdLuAyLuhE
	 Kn9nPyX1XWrgGxe8MR8u2Lzi/sZinTgR9ANRY2At9ObgQEQTSzE7BMnNJellrqxP8s3jV
	 I7RCVTtPSj88562kFIFIPryXIRGQyBYqtexkbvGxcp0qhq/wNfT0MwxciUZ3W/JVCARvm
	 NhmoqRhXQPp59z5aGs/6GItNZg7jFy4CKxLxGFlIhjsnnHxeMND76U0/ssuk2ORF0qPDs
	 mzU9OAdgbTVe5RYxVFdNtowB4PK27UWFSU9XSBKjEe5l8vH5VySsXjH3cSr6uQ00NiQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6817D1F01562;
	Wed, 16 Dec 2026 06:37:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797403068;
	bh=3SHC6W3m5wxJdz5GGDftXz72TJzbnn6T/QDM+oQfbMY=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=U5M7sA9foB1jhs6ckveI5WgMWd65SidSj3wT417kDvL2JKzscDvP7/hT3uTm7WoTa
	 WEfr3MF581RC9Ftx7JwQ4THLK58c/QzkOI5OA0b2FPPQtiTLm1gNdMHiB63jm2ZSH1
	 rRa5IY+3bldxMxKB5hfFa9rB6P4wzCUZxrQ1pZspz/8TgiOMCll6iEw85DYAps38+R
	 Cy3cteS0ElhoEMsWg4yIQ1fpfpLpnwqQp9Lv7hZzJk4AcIAS47SIld7j5x47en7tND
	 6xbClcCpqpK1ItEO5gEXt6ZRQIejdmmHR8JhdQ9NhXsOcIrnhx8ijmu3q+/ItSR4qA
	 cDIdtw8NOOTTA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B815654522;
	Wed, 16 Dec 2026 06:37:47 +0000 (UTC)
From: Alexandre Rapaille via B4 Relay <devnull+arapaille.atlr-engineering.com@kernel.org>
Date: Wed, 16 Dec 2026 07:37:50 +0100
Subject: [PATCH] mmc: sdhci-msm: resume the controller before removing the
 host
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261216-sdhci-msm-remove-rpm-v1-1-57d8069574a4@atlr-engineering.com>
X-B4-Tracking: v=1; b=H4sIAL0xImsC/yWMywrCMBBFf6XM2gETNRZ/RbrIY2oizYOMFqH03
 010eS73nA2YaiCG27BBpTVwyKmBOAxgvU4PwuAagzxKJaS4IDtvA0aOWCnmlbCWiONJXYUie6b
 RQlNLpTl8ftn79Gd+myfZV2/1h9FMaKpO1vdpLrKVcZECl6wd7PsXXpISX5oAAAA=
X-Change-ID: 20261215-sdhci-msm-remove-rpm-836716ec4e8c
To: Adrian Hunter <adrian.hunter@intel.com>, Ulf Hansson <ulfh@kernel.org>
Cc: Pramod Gurav <pramod.gurav@linaro.org>, 
 Georgi Djakov <djakov@kernel.org>, linux-mmc@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, stable@vger.kernel.org, 
 Alexandre Rapaille <arapaille@atlr-engineering.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797403069; l=1915;
 i=arapaille@atlr-engineering.com; s=20261118; h=from:subject:message-id;
 bh=20zjOfzMmHB+ELTi96Or0AL1TCEAG0i/uMmARFsoOZU=;
 b=ZOzR/HGI01BB5XcL471PrmUk5ve/lf7X9EwPKhWGmDIt5fQOvJtNOJcIwqlOLLEC41Slo3KUs
 YG3rlHeFYKnCz9zf7jHsgs9NF6c0HfUK8NWzFjUDqA0u09l7SaWOT3h
X-Developer-Key: i=arapaille@atlr-engineering.com; a=ed25519;
 pk=xskH/sIiNU/aZCeGeBB1TK/AuiG3MXlX0m2wMlbMl08=
X-Endpoint-Received: by B4 Relay for
 arapaille@atlr-engineering.com/20261118 with auth_id=1560
X-Original-From: Alexandre Rapaille <arapaille@atlr-engineering.com>
Reply-To: arapaille@atlr-engineering.com
Content-Transfer-Encoding: 7bit

From: Alexandre Rapaille <arapaille@atlr-engineering.com>

The driver core drops its runtime PM reference before ->remove(), so an
idle host can be suspended, clocks off, when sdhci_msm_remove() reads
SDHCI_INT_STATUS and resets the controller. On msm8974 this unclocked
access warm-resets the SoC.

Take the runtime PM reference first.

Fixes: 67e6db113c90 ("mmc: sdhci-msm: Add pm_runtime and system PM support")
Cc: stable@vger.kernel.org
Signed-off-by: Alexandre Rapaille <arapaille@atlr-engineering.com>
---
Tested on a Fairphone 2 (msm8974) with next-20261127, whose sdhci-msm.c
is identical to next-20261214. The test unbinds and rebinds the driver
of the empty, polled SD slot every 0.5 s: without the patch the board
reset within 5 s in 3 runs out of 3; with it, 3 runs of 10 minutes
(1574 cycles) completed with no reset and no warning.
---
 drivers/mmc/host/sdhci-msm.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/mmc/host/sdhci-msm.c b/drivers/mmc/host/sdhci-msm.c
index 32b1bcba47d6..58c7aa52165a 100644
--- a/drivers/mmc/host/sdhci-msm.c
+++ b/drivers/mmc/host/sdhci-msm.c
@@ -2925,12 +2925,13 @@ static void sdhci_msm_remove(struct platform_device *pdev)
 	struct sdhci_host *host = platform_get_drvdata(pdev);
 	struct sdhci_pltfm_host *pltfm_host = sdhci_priv(host);
 	struct sdhci_msm_host *msm_host = sdhci_pltfm_priv(pltfm_host);
-	int dead = (readl_relaxed(host->ioaddr + SDHCI_INT_STATUS) ==
-		    0xffffffff);
+	int dead;
 
+	pm_runtime_get_sync(&pdev->dev);
+
+	dead = (readl_relaxed(host->ioaddr + SDHCI_INT_STATUS) == 0xffffffff);
 	sdhci_remove_host(host, dead);
 
-	pm_runtime_get_sync(&pdev->dev);
 	pm_runtime_disable(&pdev->dev);
 	pm_runtime_put_noidle(&pdev->dev);
 

---
base-commit: 18bc3012f24ca15c0650f707cbaf55e49d3d64f8
change-id: 20261215-sdhci-msm-remove-rpm-836716ec4e8c

Best regards,
--  
Alexandre Rapaille <arapaille@atlr-engineering.com>


