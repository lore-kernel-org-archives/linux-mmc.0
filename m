Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797521959;
	b=IQNHHucAwYM720hobYOf4CyCyvlTTr/VXZHSGzosGOE6sCbUYcQXZLqjoZn6Zugxz6P5
	 8K7h5LWStdQ+OVWX/A1/YsNmgPuiBF8csUGj/9G/AMuDSfy3TSPQLMSmnKvA85veJW5FN
	 YBthE9hUIbP9rNLQcr6ODOOnNUxO4C6TVK6PBzoAxCS15+3UCTXRirbz/lShJ2pb30cOD
	 77dpOWcAuiXGdWBv4PShB1rqc6mFlf2XVKPpc51HLa7CinKc2E10lgQIXH/qzu94S13OT
	 2Iooa01GfUp3FLVR/grgNoXkwKyjXTmODNw3yfX1ZIRmmaKaDhkwzBWCJYWYjXz8gmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797521959;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=AFtp0kPWIgOrahLHv7ferkSNI3AtfYAkPbWmxcVtwMw=;
	b=E0jcsDi1ovjt7920QoyvNF/99vgo3k8+4himROvM3nfoL7eMQYxKc9y1Oyy4g0l1ACIP
	 z98y831txswfB5cimLEsTydSztkZdKIM2Isufxt+C2Sbjd//4BeifJfAMvJZXUznYxn7F
	 IJCT526q6Ng1wxUAcXRZ0cCNWOfIaWn3EGvluBR0JDsoH6c6RYLfKFTkC8PltANKVzHV1
	 Nvhcxja46rVJCoRbs/BUnfQ4a3iiW+l4oNR7ZzfXbvl9gZbOe6vg80leh0FKnaOxUvdDc
	 cHD8NY0Au5xsoK4QdUmB+70iKuORXpNDPnRJfTnIi9v2V3lYVPo8gMdAjfr9L9LKKGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZK8yD9gM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11A61606A32D;
	Thu, 17 Dec 2026 15:39:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZK8yD9gM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 10A751F000DD;
	Thu, 17 Dec 2026 15:39:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797521958;
	bh=AFtp0kPWIgOrahLHv7ferkSNI3AtfYAkPbWmxcVtwMw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZK8yD9gMCrF2yVIP8TZOQ1SH0dFtfkC/d/Uh3LacSHH3iGMX6PnM1+U63aIjrF3re
	 kr6rUUuYktXXyZkQmxO/Z7S1GKgemD6H6pWqcSHWTrqh1atjE8ILCgw6cMp+pjUweu
	 0qMgvIW4MAjPVbU6yCCHPGf6YQT4OA36YEmkq59YqOrFupAsmoBekv1T7Wbmz75rpD
	 X30nsFaNV/N2hqzwdfUgvy5fmiQ+GtYcyNZNH3vZqoHsxbsZZEdth/Po8WSYx+ManL
	 CQynHZhQy5uNfBYibWvOGgKm5P0R7pckJS88SRFrTCu7CSuoxvufnm1VJweuy+Nx91
	 l+ON25eviUP2Q==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Wolfram Sang <wsa+renesas@sang-engineering.com>,
	Ulf Hansson <ulfh@kernel.org>,
	Paul Mundt <lethal@linux-sh.org>,
	Guennadi Liakhovetski <g.liakhovetski@gmx.de>,
	Chris Ball <cjb@laptop.org>,
	linux-mmc@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 2/4] mmc: renesas_sdhi: Guard DATAEND IRQ unmask in sys DMAC issue work
Date: Thu, 17 Dec 2026 15:38:36 +0000
Message-ID: <20261217153859.3079590-3-lee@kernel.org>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
In-Reply-To: <20261217153859.3079590-1-lee@kernel.org>
References: <20261217153859.3079590-1-lee@kernel.org>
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

renesas_sdhi_sys_dmac_issue_work_fn() calls tmio_mmc_enable_mmc_irqs()
after releasing host->lock and even when host->data is already NULL.
Because tmio_mmc_enable_mmc_irqs() performs a read-modify-write on
host->sdcard_irq_mask, calling it unlocked races with IRQ handlers and
request teardown, and can unmask TMIO_STAT_DATAEND after the transfer
has already finished.

Move tmio_mmc_enable_mmc_irqs() inside the host->data check under
host->lock and switch to spin_lock_irqsave()/spin_unlock_irqrestore(),
keeping dma_async_issue_pending() outside host->lock.

Fixes: 51fc7b2ce74d ("mmc: tmio-mmc: Improve DMA stability on sh-mobile")
Cc: stable@vger.kernel.org
Suggested-by: Wolfram Sang <wsa+renesas@sang-engineering.com>
Signed-off-by: Lee Jones <lee@kernel.org>
---

v1 => v2:
 - Add Suggested-by from Wolfram Sang
 - Update Fixes tag to commit 51fc7b2ce74d ("mmc: tmio-mmc: Improve DMA
   stability on sh-mobile")
 - Rebase onto latest linux-next

 drivers/mmc/host/renesas_sdhi_sys_dmac.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/drivers/mmc/host/renesas_sdhi_sys_dmac.c b/drivers/mmc/host/renesas_sdhi_sys_dmac.c
index 01d728eeb72b..9f7ae4dca097 100644
--- a/drivers/mmc/host/renesas_sdhi_sys_dmac.c
+++ b/drivers/mmc/host/renesas_sdhi_sys_dmac.c
@@ -314,19 +314,20 @@ static void renesas_sdhi_sys_dmac_issue_work_fn(struct work_struct *work)
 {
 	struct tmio_mmc_host *host = from_work(host, work, dma_issue);
 	struct dma_chan *chan = NULL;
+	unsigned long flags;
 
-	spin_lock_irq(&host->lock);
+	spin_lock_irqsave(&host->lock, flags);
 
 	if (host->data) {
 		if (host->data->flags & MMC_DATA_READ)
 			chan = host->chan_rx;
 		else
 			chan = host->chan_tx;
+
+		tmio_mmc_enable_mmc_irqs(host, TMIO_STAT_DATAEND);
 	}
 
-	spin_unlock_irq(&host->lock);
-
-	tmio_mmc_enable_mmc_irqs(host, TMIO_STAT_DATAEND);
+	spin_unlock_irqrestore(&host->lock, flags);
 
 	if (chan)
 		dma_async_issue_pending(chan);
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

