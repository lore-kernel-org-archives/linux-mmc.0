Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797521951;
	b=p1Q0TKefuNiV+qVBAT+pG54XFu2udjPBgxR/wPKbp4Qab4LLFYRrWGrseaGo0io1GrY2
	 O39GY/cWRKh5YRGoFtt0V1sqlkWSmhGDyTqCBAcCKYRfToXweG97QWdZEBMnC8WSPoLyP
	 e/lfFgMcvbz9lTJ3V4f66NLvwLoZRxuf+cHWE2L81Ss52Ebn3LGJIaG6VdvQwy1pv8NHE
	 geWnIoOASmVorv7gmIFzrcgOsqW7rhGJXvPxIXs2FYlzjKNIBBXEof0r7Eq9TVC3QDRF6
	 JwEtE/OK0PCsVAfIMScEqn9uVlbf/Ktau8sdn05ufH+k3zqZZA5UyMM4jc1RGmHZcQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797521951;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=TyDgMtq4mP28d58Gn/8FMpe5W8cu/afpNhbgEb7frBw=;
	b=qLWVLYZN/WIboUsC4Sks+nLjtih/G3XYCbbKDiHP5y5LlC7HLQ+sYouRzpnb5rnpadpS
	 vzMGML35bfyyzfrMrLG+CwGXrnwWNPRz+Q+naZiAhjXpPnQahcoSNi+sFacK2OLLunlvz
	 9QhrR5zmmTXnrgWsnxubhWtEdJwh3dG5RdU90PAIwobvIqwqaqfjoKVrVyTNPwJFmf6oL
	 k0g7xSny5i8YgCHxnL2+275k7X4tV7n1Xwyb7ee5rvzwFXoetBNuHvqedtOXtKTWRSd+H
	 c5wz7k5Cnqf+3s2TLsh0XmeXvsgeCrrrGo+sq0YkEj1xHhefZy0/hy75CEwetGpQ7eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nZ2p8z8n;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8614606A31D;
	Thu, 17 Dec 2026 15:39:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nZ2p8z8n
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2907E1F000D9;
	Thu, 17 Dec 2026 15:39:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797521951;
	bh=TyDgMtq4mP28d58Gn/8FMpe5W8cu/afpNhbgEb7frBw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nZ2p8z8njm1ejC4ri0Go8sd+BGVZO0zr3gMW11tqdBVKtJ/MJ5JWMufLFCO7JEmV1
	 jLJ8X5gwqI8zbIAnkJm6ASFyvPRjDl4pscrt4m3exf0/ZSwDjpJuEPfywUAavSo9ua
	 KS/8wnj57Q+ehGVRPohB4Kh6OV5MCF4ltuW9o9veIxtFguDuBDY/tkWeNtexppBeOh
	 vfDaXJVNFfL95iqAlktXWE/vih+pvf+QBtQVBs85geSoJ7XhlaQE2SId77T+4lYOx1
	 8Sp7zBcVw/B5OnlgCZpyMMpuwXUkQIORzQjvE4XUPnF2dynN5X8sWd5JTeDq5SPiVw
	 lqiA2Mcwa0wMw==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Wolfram Sang <wsa+renesas@sang-engineering.com>,
	Ulf Hansson <ulfh@kernel.org>,
	Biju Das <biju.das.jz@bp.renesas.com>,
	linux-mmc@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 1/4] mmc: renesas_sdhi: Guard host->cmd access in internal DMAC issue work
Date: Thu, 17 Dec 2026 15:38:35 +0000
Message-ID: <20261217153859.3079590-2-lee@kernel.org>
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

renesas_sdhi_internal_dmac_issue_work_fn() dereferences host->cmd and
enables TMIO_STAT_DATAEND without holding host->lock.  If a concurrent
interrupt or error path completes the request and clears host->cmd, this
results in a NULL pointer dereference or a corrupted IRQ mask.

Protect host->cmd and tmio_mmc_enable_mmc_irqs() under host->lock with
spin_lock_irqsave()/spin_unlock_irqrestore(), and bail out if host->cmd
is NULL.

Fixes: c330601c9c93 ("mmc: renesas_sdhi: take DMA end interrupts into account")
Closes: https://sashiko.dev/#/bug/linux-57271e16-2f7e-4151-a686-57ab2474fe6f
Cc: stable@vger.kernel.org
Tested-by: Biju Das <biju.das.jz@bp.renesas.com>
Signed-off-by: Lee Jones <lee@kernel.org>
---

v1 => v2:
 - Fold Tested-by from Biju Das
 - Cite renesas_sdhi_internal_dmac_issue_work_fn() accurately and drop
   stale sibling note from commit message
 - Rebase onto latest linux-next

 drivers/mmc/host/renesas_sdhi_internal_dmac.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/mmc/host/renesas_sdhi_internal_dmac.c b/drivers/mmc/host/renesas_sdhi_internal_dmac.c
index 247577e6e8ec..6b7ac077025d 100644
--- a/drivers/mmc/host/renesas_sdhi_internal_dmac.c
+++ b/drivers/mmc/host/renesas_sdhi_internal_dmac.c
@@ -500,6 +500,13 @@ static void renesas_sdhi_internal_dmac_issue_work_fn(struct work_struct *work)
 {
 	struct tmio_mmc_host *host = from_work(host, work, dma_issue);
 	struct renesas_sdhi *priv = host_to_priv(host);
+	unsigned long flags;
+
+	spin_lock_irqsave(&host->lock, flags);
+	if (!host->cmd) {
+		spin_unlock_irqrestore(&host->lock, flags);
+		return;
+	}
 
 	tmio_mmc_enable_mmc_irqs(host, TMIO_STAT_DATAEND);
 
@@ -512,6 +519,7 @@ static void renesas_sdhi_internal_dmac_issue_work_fn(struct work_struct *work)
 		if (test_bit(SDHI_DMA_END_FLAG_ACCESS, &priv->dma_priv.end_flags))
 			queue_work(system_bh_wq, &priv->dma_priv.dma_complete);
 	}
+	spin_unlock_irqrestore(&host->lock, flags);
 }
 
 static bool renesas_sdhi_internal_dmac_complete(struct tmio_mmc_host *host)
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

