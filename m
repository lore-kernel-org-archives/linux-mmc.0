Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797370053;
	b=Zaqtx1MenML/Cz4I06Gr9Eks+GwBLHmJmdAS59b5j5NLjjZmRAieiauVT6mBWYTw/Me2
	 g7lj4ybLQCW8WJA5x1+SbbaNt1nkvqobtCMCPBrrFBtV53YxrSIyEwdIPxU0vPGehcnan
	 EWnSJeJ8jwN6F8gDCHM+v/Us7dkie8oEBjYC7BVi8MZVpkcFa8sFQKNFpoyc0NxAzEciU
	 4P3OlWiRGTMwMxkYXtB0JicOqbPuQFyaDTjCQavUC/W23zbkoo+VsptAc7zDXMkd4xgI2
	 +kfZnB9Iyx+YvkNYvEWZQZlPfY33Yj7WpXwmYfqKJF3FOqPxhi0ZYqfczcWEwtG0bTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797370053;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=rnTn81mn9c5WIbDPGOA9e2YYSdPNGTCBkQu2liKrv7Y=;
	b=y+bspHOAG926nz9fT2gQLGHd6oRRy2sgijhWuABXVXbOdT80PAGOOacE7q55uQl7sF21
	 TgJlvC3A83bQ/cZKd53T+ZdiZKnvtgmMVkyyztvX+j1msQtXU/68yUrkdVGEbRXnYI0gj
	 Vrom2yw3kaDJWlMbtRtQrI+xek9UqIESaU77KG9W4rVzaDJMRfwFUhBBL7o3Sihs4orL3
	 XiKtn2+jjThD6Nfktv92zFGwyfMp4HYEKaegu6VNGcVRNdz7KXlpTvQuLFVDcjUqLHsSX
	 Gb7zJNr1bezPCxRiadUsW0XJ0evsb/dIDwyDThgyD0XJTpumbyWvtO5moJkXUjwgY0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=OPeqZTjN;
	arc=none smtp.remote-ip=209.85.215.225
Received: from mail-pg1-f225.google.com (mail-pg1-f225.google.com [209.85.215.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B844606A329
	for <linux-mmc@vger.kernel.org>; Tue, 15 Dec 2026 21:27:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B844606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=OPeqZTjN
Received: by mail-pg1-f225.google.com with SMTP id 41be03b00d2f7-ce1b9b956ecso683472a12.2
        for <linux-mmc@vger.kernel.org>; Tue, 15 Dec 2026 13:27:33 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797370053; x=1797974853;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rnTn81mn9c5WIbDPGOA9e2YYSdPNGTCBkQu2liKrv7Y=;
        b=EOMhKS/fVnaKkGHrzkgcCkYntj4Ll+TfT/XGpEsOFRozWluLe+ewPaq2zo16Rl4MfA
         m8Elbicu4JbL3U5lva88IhmP4twISQhc3Z1mdEJF9TuUTvC5ZhUJQTNKM4VGHQ3UWzQr
         YiffDeZeH1U2uL7zUUIPkIGqxTsw/SB0RDAQgY4IDluWmy5Uh1wyO2n/IRfLSotvl1oY
         f3w/mAskWm6iXQARDRu/7xtuur9oc4p8RO/gyKIgUz5rd50YKRQArwespb+u0bSX5GbE
         J9z9TDHP7S2ZGQ9HjyOEB022MvSye4ikyvJ++5SBuYZVm5smSf3TmSCNF8Qt1QglK7Di
         jnEA==
X-Gm-Message-State: AB4q+uEMxmPeah6+EeHk5PUYlTJ1/57tNRELWYtE2vRDjVYqxPHEPXTi
	CniLOgA2RZJxBZLZs+N1rTea6aPhz0oHPj0EOcZKXUVCWE9nq8jFPNq5flHZxkkp8XtAWiTh+XY
	pcgpq8/zSCaFeTGEjRB3XiGtlmZS4tRUhxBe0RCAqq2qsp4T1ULJIN1d/5RKdLd8t8VWzFvI99+
	EFTLNqtx+sfyLTZMFov0JQfoxCPIXHcomtKiH9QoE7ZOc2wHroWSpLNjPiovhML9ymc0t1rJStB
	XQLRoo9/jJD
X-Gm-Gg: AZFdTZepl1CRiQ/tR1cFj8f0p8VwYxGVyL+GroFAYEEbMOlbNej6/rO1NWyoTCJEP6r
	XQOAg8To1/6BTbmi+iLLcCTPzl0aafM8/so8kGIustU5r0fYlQL4n3eyjxHhAvKG4IccVYF+Snv
	/oEF2X7S81ybYmnyHKG0EHqY/aeAdohhrGiSMARqrGKtngUUYobDqzTIKpYJBrGvUQ72g++ndFP
	Bc1UUXm8iB9ua08YGxjtIkkPxLqrJwLtm+bZYCh9ztcoOc8y1OLOcdxiDDfYfWNhHKX/8hXobnK
	F8lG58yGqONPaBmTwj1yH7B4UqI/9wy0RMsuDvaUbK0rPkM0xKnKxOOv/BCW6wnd5X9CF3PM4Jq
	b/nmPP/lUoavQ1KpnIcZ8bhGWWhL8Nfw56OHewhjjVlvP75CupfDx8OyP
X-Received: by 2002:a17:90b:1f8d:b0:3b0:a37a:230a with SMTP id 98e67ed59e1d1-3b94607909amr587611a91.25.1797370052776;
        Tue, 15 Dec 2026 13:27:32 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com ([144.49.247.127])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b945808d57sm169166a91.0.2026.12.15.13.27.32
        for <linux-mmc@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 15 Dec 2026 13:27:32 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b6202bd4a2so3037936c88.0
        for <linux-mmc@vger.kernel.org>; Tue, 15 Dec 2026 13:27:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797370051; x=1797974851; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rnTn81mn9c5WIbDPGOA9e2YYSdPNGTCBkQu2liKrv7Y=;
        b=OPeqZTjNrut9kEiSN7vk0/oHL+3mtvTYBeGhmP31hBNbHCDpJySTwXt52JBuyZeWJB
         IVaOyg3s8gYTO5/hQfrUnzW5KcMPeSvKR1CjsWj2CsUAyvEkTjbkEDWANM3c9w2nTqFL
         OvD1MFIIZGIOJpg0ijL+SjIpjFt17GlL0Kicc=
X-Received: by 2002:a05:701a:cc1f:10b0:196:e2d0:129 with SMTP id a92af1059eb24-1b8520681b4mr757987c88.2.1797370050670;
        Tue, 15 Dec 2026 13:27:30 -0800 (PST)
X-Received: by 2002:a05:701a:cc1f:10b0:196:e2d0:129 with SMTP id a92af1059eb24-1b8520681b4mr757953c88.2.1797370049684;
        Tue, 15 Dec 2026 13:27:29 -0800 (PST)
Received: from mail.broadcom.net ([192.19.144.250])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b783dc76c5sm6121651c88.0.2026.12.15.13.27.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 13:27:28 -0800 (PST)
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
Subject: [PATCH v7 1/5] mmc: core: Add panic-context host operations for pstore backends
Date: Tue, 15 Dec 2026 16:27:14 -0500
Message-Id: <20261215212718.4053829-2-kamal.dasu@broadcom.com>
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

A pstore backend that saves crash logs to an eMMC has to write from
panic(), with interrupts disabled and the other CPUs stopped. The normal
request path cannot be used there: mmc_claim_host() and mmc_wait_for_req()
sleep, and a stopped CPU may hold mmc_host->lock.

Add four optional mmc_host_ops callbacks, panic_prepare, panic_request,
panic_poll_completion and panic_complete, which let a host driver quiesce
the controller, start a request without taking locks and complete it by
polling, and mmc_panic_claim_host() and mmc_panic_start_request() to claim
the host and start requests for that I/O. A host that cannot do this leaves
them NULL.

mmc_panic_claim_host() refuses a host that is not runtime active, because
resuming it would sleep, and one whose bus is not powered or whose card is
suspended, as commands would not reach the card. A host that does not use
runtime PM counts as active. It detaches the activity LED and clears the
retune state, so that no lock is taken and no retune is started, and calls
->panic_prepare(), which has to switch off the command queue engine and any
in-flight work without taking locks. Only if that succeeds, and the command
queue engine is off, does it claim the host, by setting claimed, claim_cnt
and claimer and clearing ongoing_mrq without taking host->lock.

A host with a command queue engine switches it off in ->panic_prepare()
with the new optional ->cqe_panic_off() of struct mmc_cqe_ops, and
mmc_host->panic_cqe_tasks tells the backend that tasks may still be
queued in the card.

The first user is the mmcpstore driver added later in this series.

Signed-off-by: Kamal Dasu <kamal.dasu@broadcom.com>
---
 drivers/mmc/core/core.c  | 87 ++++++++++++++++++++++++++++++++++++++++
 include/linux/mmc/host.h | 42 +++++++++++++++++++
 2 files changed, 129 insertions(+)

diff --git a/drivers/mmc/core/core.c b/drivers/mmc/core/core.c
index 9b1de79fe95a..1d0e3a8c8678 100644
--- a/drivers/mmc/core/core.c
+++ b/drivers/mmc/core/core.c
@@ -862,6 +862,93 @@ void mmc_release_host(struct mmc_host *host)
 }
 EXPORT_SYMBOL(mmc_release_host);
 
+/**
+ * mmc_panic_claim_host - force-claim a host in panic context
+ * @host: mmc host to claim
+ *
+ * Claims @host without taking mmc_host->lock, which a stopped CPU may hold,
+ * and lets the host driver quiesce the controller through ->panic_prepare().
+ * The activity LED is detached, as triggering it may take locks too. The host
+ * is claimed only if this returns 0.
+ *
+ * Runtime PM cannot be resumed from here, so a host that is not runtime
+ * active is refused instead, and so is a host whose bus is not powered or
+ * whose card is suspended, as commands would not reach the card.
+ *
+ * Return: 0 on success, -EBUSY if the host cannot be used, or the error
+ * returned by ->panic_prepare().
+ */
+int mmc_panic_claim_host(struct mmc_host *host)
+{
+	int ret;
+
+	if (!host)
+		return -ENODEV;
+
+	if (!host->ops->panic_prepare || !host->ops->panic_request ||
+	    !host->ops->panic_poll_completion || !host->ops->panic_complete)
+		return -EOPNOTSUPP;
+
+	if (!pm_runtime_active(mmc_dev(host)))
+		return -EBUSY;
+
+	if (host->ios.power_mode != MMC_POWER_ON)
+		return -EBUSY;
+
+	if (!host->card || mmc_card_suspended(host->card))
+		return -EBUSY;
+
+	host->led = NULL;
+	host->panic_cqe_tasks = false;
+	mmc_retune_clear(host);
+
+	ret = host->ops->panic_prepare(host);
+	if (ret)
+		return ret;
+
+	/* A command queue engine that is still on cannot take legacy requests */
+	if (host->cqe_on)
+		return -EBUSY;
+
+	WRITE_ONCE(host->claimed, 1);
+	host->claimer = &host->default_ctx;
+	host->claimer->task = current;
+	WRITE_ONCE(host->claim_cnt, 1);
+	WRITE_ONCE(host->ongoing_mrq, NULL);
+
+	return 0;
+}
+EXPORT_SYMBOL(mmc_panic_claim_host);
+
+/**
+ * mmc_panic_start_request - start a request on a host claimed for panic I/O
+ * @host: mmc host, claimed with mmc_panic_claim_host()
+ * @mrq: request to start
+ *
+ * Unlike mmc_start_request() it does not retune, trigger the LED or switch
+ * off the command queue engine, and the host starts it through
+ * ->panic_request() without taking locks. The caller waits for it with
+ * ->panic_poll_completion() and then calls ->panic_complete().
+ *
+ * Return: 0 if the request was handed to the host, or a negative errno if
+ * it is invalid. An error of the host starting it is in the command of @mrq.
+ */
+int mmc_panic_start_request(struct mmc_host *host, struct mmc_request *mrq)
+{
+	int err;
+
+	mrq->done = NULL;
+
+	err = mmc_mrq_prep(host, mrq);
+	if (err)
+		return err;
+
+	host->ops->panic_request(host, mrq);
+
+	return 0;
+}
+EXPORT_SYMBOL(mmc_panic_start_request);
+
 /*
  * This is a helper function, which fetches a runtime pm reference for the
  * card device and also claims the host.
diff --git a/include/linux/mmc/host.h b/include/linux/mmc/host.h
index 3c0ea74e3e35..6c11aabd2ea1 100644
--- a/include/linux/mmc/host.h
+++ b/include/linux/mmc/host.h
@@ -273,6 +273,36 @@ struct mmc_host_ops {
 	 * negative errno in case of a failure or zero for success.
 	 */
 	int	(*uhs2_control)(struct mmc_host *host, enum sd_uhs2_operation op);
+
+	/*
+	 * Optional ops for pstore backends that write during a panic. They are
+	 * called with interrupts disabled and other CPUs stopped, and must not
+	 * sleep, take any lock (a stopped CPU may hold it) or arm timers and
+	 * work items. A host that cannot meet that leaves them NULL.
+	 *
+	 * @panic_prepare: called by mmc_panic_claim_host() before the first
+	 *	panic request. Switch off the command queue engine, terminate or
+	 *	reset in-flight work and leave the controller ready for a new
+	 *	request. Returns 0, or a negative errno if it cannot be used, in
+	 *	which case the host is not claimed.
+	 * @panic_request: start @mrq, called by mmc_panic_start_request(). It
+	 *	has no return value, so a failure to start is reported in the
+	 *	error of the command of @mrq.
+	 * @panic_poll_completion: wait for @mrq by polling the controller,
+	 *	including the busy phase of a command with a busy response.
+	 *	Returns true if it completed without error, with the response in
+	 *	the command. Otherwise returns false and sets the error of the
+	 *	command and data of @mrq.
+	 * @panic_complete: called after @panic_poll_completion to release the
+	 *	request's DMA mapping and clear the request state so that another
+	 *	request can be started.
+	 */
+	int	(*panic_prepare)(struct mmc_host *host);
+	void	(*panic_request)(struct mmc_host *host, struct mmc_request *mrq);
+	bool	(*panic_poll_completion)(struct mmc_host *host,
+					 struct mmc_request *mrq);
+	void	(*panic_complete)(struct mmc_host *host,
+				  struct mmc_request *mrq);
 };
 
 struct mmc_cqe_ops {
@@ -293,6 +323,14 @@ struct mmc_cqe_ops {
 	 * to deal with that.
 	 */
 	void	(*cqe_off)(struct mmc_host *host);
+	/*
+	 * Optional, for pstore backends that write during a panic. Like
+	 * ->cqe_off(), but called with interrupts disabled and other CPUs
+	 * stopped, so it must not sleep, take any lock or read the time. Sets
+	 * mmc_host->panic_cqe_tasks if tasks may still be queued in the card.
+	 * Returns 0, or a negative errno if the CQE cannot be switched off.
+	 */
+	int	(*cqe_panic_off)(struct mmc_host *host);
 	/*
 	 * Wait for all CQE tasks to complete. Return an error if recovery
 	 * becomes necessary.
@@ -569,6 +607,7 @@ struct mmc_host {
 	int			cqe_qdepth;
 	bool			cqe_enabled;
 	bool			cqe_on;
+	bool			panic_cqe_tasks; /* tasks may be queued in the card */
 
 	/* Inline encryption support */
 #ifdef CONFIG_MMC_CRYPTO
@@ -761,4 +800,7 @@ int mmc_send_abort_tuning(struct mmc_host *host, u32 opcode);
 int mmc_get_ext_csd(struct mmc_card *card, u8 **new_ext_csd);
 int mmc_read_tuning(struct mmc_host *host, unsigned int blksz, unsigned int blocks);
 
+int mmc_panic_claim_host(struct mmc_host *host);
+int mmc_panic_start_request(struct mmc_host *host, struct mmc_request *mrq);
+
 #endif /* LINUX_MMC_HOST_H */
-- 
2.34.1

