Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797370057;
	b=jTmgBZuY3PfQQUG8Y/dk8J9S1RJxBnuNKc2fzINJTUbYuIC3YXGYKWvLvcjR0tGaCIPK
	 2naVuR7x85UZkLW5o/SQblP0/vMYIM5XKo+Xe0hEXKTOuD+kjC3Q3gadYHcArqvOIK/FR
	 KpIEbCUpXo1+cLT0uPko5ZuS71mVCxekXieUR62FfWY6WTo1a4nwJ1MrNHknyeVOvRCx6
	 oYrXBaMVtcEUoFtvCEFF+nXcecz/V99aCLfQsMm5Yh5oDGLBYr8IkIybxozBhPD/LYw7A
	 p0hETvou7yRWo+dVUhJ5fdOqiImmhlMBjz3GJoKm0wbODJt/XD4d9xmM5UCERzpOtxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797370057;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=vK1Uu/g8UqPMcPoFijijjye5NveHWvT2L0NUZP0dAoE=;
	b=zydQE4HIgflWDuB6p89hBCBwUCieShldDmM0COFVxblSFIgBNlGN5vZSGtHTnUgce5h9
	 w7ua2N2zC6QZDtg7tZUYY1ywQ9+ZQQrMAoiguIZqfUrafSlhpqaqWKk2KDNosFJf+4raC
	 dIMPxjpQsSwSXILY+XM/lhpP+lzJgPaB1x0xrqzLlN+emqXUieRkFa6JK19S+aIH60RAM
	 dPBz7tu9EUMKHrK1KIqiFSdsH3bMaiiGoGJLb0UQp/9MUTI/fPGhhpC2F3u/5KN7GYhZG
	 yTzJ85XdyNLzU3j77TtPiU6onVaguVY39ZWZSKHJbPzzg7Vdn8GkWKEoQHmkzmnI+bQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Gp1itdAI;
	arc=none smtp.remote-ip=209.85.214.228
Received: from mail-pl1-f228.google.com (mail-pl1-f228.google.com [209.85.214.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C386606A33C
	for <linux-mmc@vger.kernel.org>; Tue, 15 Dec 2026 21:27:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C386606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Gp1itdAI
Received: by mail-pl1-f228.google.com with SMTP id d9443c01a7336-2f402a5e13bso7320265ad.0
        for <linux-mmc@vger.kernel.org>; Tue, 15 Dec 2026 13:27:37 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797370056; x=1797974856;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vK1Uu/g8UqPMcPoFijijjye5NveHWvT2L0NUZP0dAoE=;
        b=ne/GQIFa4VbsKw9s/LXTNvSkZj7F2//QTu77Tvmb6MJnNvyHeYXCFSTj9Xzoi8f9+v
         8zwx6+QZWtbbtBhZlqrgbpoKYRTIYRmPjafIT1NLzyg49bex6VJ+4TAAkEV2PA/gXk7A
         5O++LdQGyVx2C3ss4pfufrVJ7udpnaQaDeT9EWSwY1bMKX5NbF2omtXbLvlZoLMGP6zr
         8Ts/tM7zo/uCHwtxkP/3VuWjVachYzIe6WKW4CwNpJbrNGsNKWAV7rwTqukdzCjIhSPM
         TPPvynJPgnqr9KpaXsp+zrZzJbzwpdX1UZWQcTcgBY/y3OsMYvocHahocEMoQrt566Dl
         4Zyg==
X-Gm-Message-State: AB4q+uGbOqgLpJ2yDu6TAnrz09Gbxu7eeGdVBB/r2qnam0GyKxbj5PLP
	+OhkwFBps46SVDP5e0gsnx2qd8pc0tGDT/5r0R9xP6JX6+r3yOqoA0RwYV72EeougOGbdM+7/ZH
	MtYz9yz70Egu7tjgtXkU2DSWuOO2yNAohR8qnokfF54+2faLX8tj4WzaG/ZX14tZyLvSRVxaMDF
	NnFe8E6f9WBMafG4JyEkRGcOcX9kxs2ZnCnZwxYfL5erq/vr37KitLgbDIVPaHqQ1dwfN1FhPVQ
	ec02ZATYcQZ
X-Gm-Gg: AZFdTZfQg4BVj6Z09qoDxQg3YNNoNZF/4zmE7z7Lw05PoE8FAav/TMFnocmrLZ5ANpQ
	qKXsdKJTd01yDPmlzBI5PTeKxxbasnrtpulGamOSwMRMyj/kfkYiXx4dbev99GgniYaDbxNWuMJ
	I4IBHj9xr2BMhAQxd+i34qdYGlyInTB3Psk0x/ppRhU4pDTiHSIrMUVYtKqGVZ0TLVo1G/IfIhs
	Zn1a9Clr57G+E7FynEP9X0o3+gKa+r8WOGx8tTGm1bKrlcn0Plz4C1F10haRnlaHoHDt4Nza3HZ
	qZtfO0jt66nHhtlXDxwJoFAIW14vWEVxqA4/yuZcswDrX4hF/QDUaXGWIGy/yNi5etHOM1CT9n3
	aJ/yuBsl34XTw4fbwVQWfoNJhprFPVa4N486QNn2URlobQSrk+gdZ7AKanwhG6Dx/Zvro+Y1aRb
	8eFB/DRGkeeu0G0X2ZCASPmqPuQcMZh9Dq
X-Received: by 2002:a17:903:37d0:b0:2f3:fe85:1a0 with SMTP id d9443c01a7336-2f521246ebfmr2269445ad.27.1797370056430;
        Tue, 15 Dec 2026 13:27:36 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-20.dlp.protect.broadcom.com. [144.49.247.20])
        by smtp-relay.gmail.com with ESMTPS id d9443c01a7336-2f509a2e0a8sm1242615ad.15.2026.12.15.13.27.36
        for <linux-mmc@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 15 Dec 2026 13:27:36 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b5d5f27b91so1017139c88.1
        for <linux-mmc@vger.kernel.org>; Tue, 15 Dec 2026 13:27:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797370055; x=1797974855; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vK1Uu/g8UqPMcPoFijijjye5NveHWvT2L0NUZP0dAoE=;
        b=Gp1itdAIiWsqxly7CbrhJidTYOZ35X1f9BhBstF2JmwIAgAAdfgDmov7Qx9NhbFiTf
         G74vZwX1I8DFBI66krdUVQWkZ4ZoK8fev1eIvLtK8MCv0UCc2dzBQPBSZMAdrwNdJAkg
         AaHSGSj8Dluclv5drPwU63w209vPMbOoSEY4o=
X-Received: by 2002:a05:7022:b195:10b0:1b5:4b48:b9fb with SMTP id a92af1059eb24-1b8eaf72de1mr39800c88.5.1797370054524;
        Tue, 15 Dec 2026 13:27:34 -0800 (PST)
X-Received: by 2002:a05:7022:b195:10b0:1b5:4b48:b9fb with SMTP id a92af1059eb24-1b8eaf72de1mr39752c88.5.1797370053566;
        Tue, 15 Dec 2026 13:27:33 -0800 (PST)
Received: from mail.broadcom.net ([192.19.144.250])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b783dc76c5sm6121651c88.0.2026.12.15.13.27.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 13:27:33 -0800 (PST)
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
Subject: [PATCH v7 3/5] mmc: cqhci: Add panic-context CQE off
Date: Tue, 15 Dec 2026 16:27:16 -0500
Message-Id: <20261215212718.4053829-4-kamal.dasu@broadcom.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261215212718.4053829-1-kamal.dasu@broadcom.com>
References: <20261215212718.4053829-1-kamal.dasu@broadcom.com>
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
no lock and the wait for the halt is bounded by delays. A CQE that is
halted for recovery is not halted again. A host driver that has work of
its own to do can set the optional cqhci_host_ops->panic_disable(),
which must take no lock either.

Tasks may still be queued in the card when the CQE is halted. That is
recorded in mmc_host->panic_cqe_tasks, so that the caller can discard
them in the card before it leaves the command queue mode.

Signed-off-by: Kamal Dasu <kamal.dasu@broadcom.com>
---
 drivers/mmc/host/cqhci-core.c | 44 +++++++++++++++++++++++++++++++++++
 drivers/mmc/host/cqhci.h      |  6 +++++
 2 files changed, 50 insertions(+)

diff --git a/drivers/mmc/host/cqhci-core.c b/drivers/mmc/host/cqhci-core.c
index a466cd88b043..3f21acb8e6ec 100644
--- a/drivers/mmc/host/cqhci-core.c
+++ b/drivers/mmc/host/cqhci-core.c
@@ -399,6 +399,49 @@ static void cqhci_off(struct mmc_host *mmc)
 	mmc->cqe_on = false;
 }
 
+#define CQHCI_PANIC_OFF_TRIES 1000
+
+/*
+ * Switch the CQE off in panic context, see cqhci_off(). It takes no lock and
+ * reads no time, as a stopped CPU may hold the lock or be updating the
+ * timekeeper. A host driver that has more to do than its host controller
+ * library does it in the optional ->panic_disable().
+ */
+static int cqhci_panic_off(struct mmc_host *mmc)
+{
+	struct cqhci_host *cq_host = mmc->cqe_private;
+	int i;
+
+	if (!cq_host->enabled || !mmc->cqe_on)
+		return 0;
+
+	/* Tasks that are still queued have to be discarded in the card */
+	mmc->panic_cqe_tasks = cq_host->qcnt > 0;
+
+	if (cq_host->ops->panic_disable)
+		cq_host->ops->panic_disable(mmc);
+
+	/* A CQE that is in recovery has been halted already */
+	if (!cq_host->recovery_halt) {
+		cqhci_writel(cq_host, CQHCI_HALT, CQHCI_CTL);
+
+		for (i = 0; i < CQHCI_PANIC_OFF_TRIES; i++) {
+			if (cqhci_read_ctl(cq_host) & CQHCI_HALT)
+				break;
+			udelay(1);
+		}
+		if (i == CQHCI_PANIC_OFF_TRIES)
+			return -EBUSY;
+	}
+
+	if (cq_host->ops->post_disable)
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
@@ -1128,6 +1171,7 @@ static const struct mmc_cqe_ops cqhci_cqe_ops = {
 	.cqe_request = cqhci_request,
 	.cqe_post_req = cqhci_post_req,
 	.cqe_off = cqhci_off,
+	.cqe_panic_off = cqhci_panic_off,
 	.cqe_wait_for_idle = cqhci_wait_for_idle,
 	.cqe_timeout = cqhci_timeout,
 	.cqe_recovery_start = cqhci_recovery_start,
diff --git a/drivers/mmc/host/cqhci.h b/drivers/mmc/host/cqhci.h
index 8fbbc48c3f85..1070bf3075b0 100644
--- a/drivers/mmc/host/cqhci.h
+++ b/drivers/mmc/host/cqhci.h
@@ -290,6 +290,12 @@ struct cqhci_host_ops {
 				 u64 *data);
 	void (*pre_enable)(struct mmc_host *mmc);
 	void (*post_disable)(struct mmc_host *mmc);
+	/*
+	 * Optional, like ->disable() for work that is specific to the host
+	 * driver, in panic context: must take no lock, as a stopped CPU may
+	 * hold it.
+	 */
+	void (*panic_disable)(struct mmc_host *mmc);
 	void (*set_tran_desc)(struct cqhci_host *cq_host, u8 **desc,
 			      dma_addr_t addr, int len, bool end, bool dma64);
 #ifdef CONFIG_MMC_CRYPTO
-- 
2.34.1

