Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797626639;
	b=u/9Vliub356RiLWcsyViRqkNJ5iTOpGSE8dvnwJVpgKQwp9LHPgA/iwthwzDFDeCs6Nh
	 k0hv+IF9RAQYu5WOREpPecUZjCU2FK/mIQopVInieDIIzGa5y5cXemuna6JTRVX/oNP/z
	 ZsLgJGQS1g8SV7zKgvT/sYwLV8CFmgdc/YlWZXOKHVJov1fY4z4tuUIWhck4liB/YNrUq
	 75QZD6s/9wnkNJlljroeKW2gPM0E+vSDJQEwfxV2SBZ1XvgEhLDVXxBhuhBtoLGJUs+dM
	 iPATqeLDgsbJxmXzABwB3SWbRYqTTg6ffnP39sq7iXUuZBdFFp1g6RcFR7dg4KT0eSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797626639;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=G6seFCpUw2j4rihVDnjwdyXko2A2ZzxdkLa3u8gGCjg=;
	b=Q/4uemqUSCDuIuobysRh2VnL7fsxZ/VOrd4zuo0cuQpgqj+NWSC9OBvY1T2n+vHXd+AE
	 gc+TmZfSAyP402yXo51MlM4AUWSHO9pjE1kEBDjjg4UJwnquQOYo6hISdagABMMUHpGbu
	 5ZZdHNmBTe2Ys5urtimPjA9Ajx4KxnCGgQH35klRlEeyGkxS2DLxeeSxm+nckBDfsi9KX
	 TBlKf8COrMk2mgeXja7VgLa8qMBOCWlE5HUTnoNtso5xrrmYDz2oxR2ZbNWK4Wtyz7RkY
	 EynlxShEfL+8osus6J89dG6LRclPePzTvIU1BpeEVdCVmZXVBWo8jo/a4Guy0+o1ZOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=THZMPoNm;
	arc=none smtp.remote-ip=209.85.216.97
Received: from mail-pj1-f97.google.com (mail-pj1-f97.google.com [209.85.216.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81A5B606A32E
	for <linux-mmc@vger.kernel.org>; Fri, 18 Dec 2026 20:43:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81A5B606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=THZMPoNm
Received: by mail-pj1-f97.google.com with SMTP id 98e67ed59e1d1-3b501791bb5so1085314a91.1
        for <linux-mmc@vger.kernel.org>; Fri, 18 Dec 2026 12:43:59 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797626639; x=1798231439;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=G6seFCpUw2j4rihVDnjwdyXko2A2ZzxdkLa3u8gGCjg=;
        b=RB6MZPzxy1Neo6/4gCuIugyx3Tu6Xdt3SGd8yDD6kIcQ/Ljo6O4f/viKEU8fRBZlx9
         8dIBrdXz4b4byVkqGDLSDAWEAMIGrWEjz+c20RCxpQ1YSOqHNPLe4TFx+CNj4Twmg1Gi
         7JzG+BO+oVqezuWE20B7HW52EY9uHsVg5u0fI4BDtihpG4bKgxDa2HJbGuqwISoR8Yf5
         iGG3GGLrw3lOy3X5DdZ0N+Lpuqbv4fECmQrT1x9QLx7rdlsS2sAWzWP4YF03ta5FBoMz
         HHizBymmknqofTu8YTHNJJx30X/Ya24MZt5wImH2lWx9VxQWUhSiQ/sZcYLWmJ5QCJOo
         1Q1Q==
X-Gm-Message-State: AB4q+uGKU2/aSGI0m1wUq7y09/NkkDf4LWIEMGRpehJNp/Lm0/50J6+V
	lcU61qguBWynHeq+8TU48XWdKW0izP9591pB7s+3fqEu7KWCOiXRh6U9XliJUBiz9fDLYIpgsUR
	Er+gX7nlL0/yTjsopOCa/uaNlxqOGuyemNS+O8+ud4sLE2k8VSFAzZEqdqQc6YoFl5Jc+eKSerF
	Q7ZAXfIVb8KgNMeiH3VXV+XjvilPA2LPbuAQdmp7Hbn4rVdvpmvpCI6djUHMUlCo74o/4cQtSwY
	SaSFEZmrf1i
X-Gm-Gg: AZFdTZczL2cn2qXn9i3/fRY1yK1fAO0PUJvbp/UnzusgVt3c0rWTURHvJ31vehPJPcp
	dI4owiGZ6QY632s1NMLP1bxj1oxLSY0vbzgplcmgFBfAzg2aHzTdrxmChlDhW/wY6x4i2NkoX/g
	fsldY1uCXwcquGcD7/Eg9EuYAfoeg3Pskvzyt6aFsyyfxJnL5XKCj63RF840vNAeU57PILbAlrp
	MuSrlyEKmfvNf5UFgN5YX9TgK4PJm91/w5Llqtd9HHUdixmo6HOGXrKSIeTkH7syF+wUEH6ywmA
	ss67gQ0N43r37aqfEnJvIMzaE8DoEmRleXCCBa1M8wNdO0jmbvltu/AtX8h5azqi6U82GOe4DkS
	xmiICnijJFtV7PJslTm3smcAaYXNh990GAAa4Esq8TEo+PgAAb/pWoMnKZJU7O7K6I7p/tmPuYy
	bYXZw5Gn0hlhAVTC+IgBVd382e46Q4N5lZA8lCD4rzDCx1CQ==
X-Received: by 2002:a17:90b:2ec4:b0:3b9:7fac:f578 with SMTP id 98e67ed59e1d1-3b98f46e1d2mr2609892a91.0.1797626638634;
        Fri, 18 Dec 2026 12:43:58 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-122.dlp.protect.broadcom.com. [144.49.247.122])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b9a6a07336sm348506a91.1.2026.12.18.12.43.58
        for <linux-mmc@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Fri, 18 Dec 2026 12:43:58 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b5d5f5190fso1025151c88.1
        for <linux-mmc@vger.kernel.org>; Fri, 18 Dec 2026 12:43:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797626637; x=1798231437; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G6seFCpUw2j4rihVDnjwdyXko2A2ZzxdkLa3u8gGCjg=;
        b=THZMPoNm4vPSRD80RftQHFiqMqgStEan5+T3wz+DpgZ2/kj1wiZ5fToFWP6wjSPlMn
         sYLaAlWxvH8JO6miEV0V3Vee2ac4yY3PVo2fPbA7ujY169KHZgNK5OaZn9//J2NUYPLB
         xtaQI0mmltn2i6+KwbazzyUqQ9q++J4bvZ23c=
X-Received: by 2002:a05:7022:b042:10b0:1be:3e02:fe94 with SMTP id a92af1059eb24-1be9a48a582mr2902493c88.29.1797626636730;
        Fri, 18 Dec 2026 12:43:56 -0800 (PST)
X-Received: by 2002:a05:7022:b042:10b0:1be:3e02:fe94 with SMTP id a92af1059eb24-1be9a48a582mr2902457c88.29.1797626635831;
        Fri, 18 Dec 2026 12:43:55 -0800 (PST)
Received: from mail.broadcom.net ([192.19.144.250])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1bf3f4d4bf2sm6803093c88.13.2026.12.18.12.43.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 12:43:55 -0800 (PST)
From: Kamal Dasu <kamal.dasu@broadcom.com>
To: linux-mmc@vger.kernel.org,
	Ulf Hansson <ulfh@kernel.org>
Cc: Kamal Dasu <kamal.dasu@broadcom.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Kees Cook <kees@kernel.org>,
	Tony Luck <tony.luck@intel.com>,
	"Guilherme G . Piccoli" <gpiccoli@igalia.com>,
	linux-kernel@vger.kernel.org,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>
Subject: [PATCH v8 3/6] mmc: cqhci: Add panic-context CQE off
Date: Fri, 18 Dec 2026 15:43:37 -0500
Message-Id: <20261218204340.226441-4-kamal.dasu@broadcom.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261218204340.226441-1-kamal.dasu@broadcom.com>
References: <20261218204340.226441-1-kamal.dasu@broadcom.com>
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

A pstore backend that writes during a panic has to switch the command
queue engine off before it can send a request that is not a queued one,
but cqhci_off() cannot be used there. It calls the host driver's
->disable(), which takes a lock that a stopped CPU may hold, and it reads
the time to wait for the halt, which can spin forever if a stopped CPU
was updating the timekeeper. It also returns without doing anything
while the CQE is halted for recovery, which leaves it on.

Implement the optional ->cqe_panic_off() as cqhci_panic_off(). It takes
no lock and the wait for the halt is bounded by delays, 500 ms like the
wait for an I/O in flight in sdhci_panic_prepare(). The halt is decided
from the CQHCI_HALT bit, as recovery_halt is set before the recovery work
halts the CQE.

The part that belongs to the host driver, which ->disable() does in
cqhci_off(), is done by the new cqhci_host_ops->panic_disable(), which
must take no lock either. Without it the CQE cannot be switched off in
panic context, as ->disable() may do more than the host controller
library, and cqhci_panic_off() returns -EOPNOTSUPP.

Tasks may still be queued in the card when the CQE is halted. That is
recorded in mmc_host->panic_cqe_tasks, also while a recovery is in
progress, when mmc->cqe_on is already clear, so that the caller can discard
them in the card before it leaves the command queue mode.

Signed-off-by: Kamal Dasu <kamal.dasu@broadcom.com>
---
 drivers/mmc/host/cqhci-core.c | 60 +++++++++++++++++++++++++++++++++++
 drivers/mmc/host/cqhci.h      |  5 +++
 2 files changed, 65 insertions(+)

diff --git a/drivers/mmc/host/cqhci-core.c b/drivers/mmc/host/cqhci-core.c
index a466cd88b043..f7eb5019dcbe 100644
--- a/drivers/mmc/host/cqhci-core.c
+++ b/drivers/mmc/host/cqhci-core.c
@@ -399,6 +399,65 @@ static void cqhci_off(struct mmc_host *mmc)
 	mmc->cqe_on = false;
 }
 
+/* As long as sdhci_panic_prepare() waits for an I/O in flight: 500 ms */
+#define CQHCI_PANIC_OFF_TRIES 50000
+
+/*
+ * Switch the CQE off in panic context, see cqhci_off(). It takes no lock and
+ * reads no time, as a stopped CPU may hold the lock or be updating the
+ * timekeeper. The part that belongs to the host driver, which ->disable()
+ * does in cqhci_off(), is done by its ->panic_disable(). Without it the CQE
+ * cannot be switched off here, as ->disable() may do more than the host
+ * controller library, and -EOPNOTSUPP is returned.
+ *
+ * While a recovery is in progress mmc->cqe_on is already clear, but tasks may
+ * still be queued in the card, so that case is handled as well.
+ */
+static int cqhci_panic_off(struct mmc_host *mmc)
+{
+	struct cqhci_host *cq_host = mmc->cqe_private;
+	bool was_on = mmc->cqe_on;
+	int i;
+
+	if (!cq_host->enabled)
+		return 0;
+
+	if (!was_on && !cq_host->recovery_halt && !cq_host->qcnt)
+		return 0;
+
+	if (!cq_host->ops->panic_disable)
+		return -EOPNOTSUPP;
+
+	/* Tasks that are still queued have to be discarded in the card */
+	mmc->panic_cqe_tasks = cq_host->qcnt > 0;
+
+	cq_host->ops->panic_disable(mmc);
+
+	/*
+	 * Look at the hardware, not at recovery_halt, which is set before the
+	 * recovery work halts the CQE.
+	 */
+	if (!cqhci_halted(cq_host)) {
+		cqhci_writel(cq_host, cqhci_readl(cq_host, CQHCI_CTL) | CQHCI_HALT,
+			     CQHCI_CTL);
+
+		for (i = 0; i < CQHCI_PANIC_OFF_TRIES; i++) {
+			if (cqhci_halted(cq_host))
+				break;
+			udelay(10);
+		}
+		if (i == CQHCI_PANIC_OFF_TRIES)
+			return -EBUSY;
+	}
+
+	if (was_on && cq_host->ops->post_disable)
+		cq_host->ops->post_disable(mmc);
+
+	mmc->cqe_on = false;
+
+	return 0;
+}
+
 static void cqhci_disable(struct mmc_host *mmc)
 {
 	struct cqhci_host *cq_host = mmc->cqe_private;
@@ -1128,6 +1187,7 @@ static const struct mmc_cqe_ops cqhci_cqe_ops = {
 	.cqe_request = cqhci_request,
 	.cqe_post_req = cqhci_post_req,
 	.cqe_off = cqhci_off,
+	.cqe_panic_off = cqhci_panic_off,
 	.cqe_wait_for_idle = cqhci_wait_for_idle,
 	.cqe_timeout = cqhci_timeout,
 	.cqe_recovery_start = cqhci_recovery_start,
diff --git a/drivers/mmc/host/cqhci.h b/drivers/mmc/host/cqhci.h
index 8fbbc48c3f85..f14a161ebe64 100644
--- a/drivers/mmc/host/cqhci.h
+++ b/drivers/mmc/host/cqhci.h
@@ -290,6 +290,11 @@ struct cqhci_host_ops {
 				 u64 *data);
 	void (*pre_enable)(struct mmc_host *mmc);
 	void (*post_disable)(struct mmc_host *mmc);
+	/*
+	 * Like ->disable(), for panic context: must take no lock, as a stopped
+	 * CPU may hold it. Without it the CQE cannot be switched off there.
+	 */
+	void (*panic_disable)(struct mmc_host *mmc);
 	void (*set_tran_desc)(struct cqhci_host *cq_host, u8 **desc,
 			      dma_addr_t addr, int len, bool end, bool dma64);
 #ifdef CONFIG_MMC_CRYPTO
-- 
2.34.1

