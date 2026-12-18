Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797626636;
	b=JvYBYNH2cBqPW+Me/ONPMs7p4fx7hOmgGY0BD0KatMiFm/urYTbXCojd0Xsr6//qdDMr
	 240aoTz73jyLTDCrkrBPCEuZWFIS92FmN3bO3VeHvxPbzahw/sy+NSkO0VakM1Bh9pmgu
	 R8QNJW7W+vQYFG8jZSIBx1xFsesgeNVaczheqvMgmqxuQFfphsF+014hOgTwqirdJwwRm
	 YHDNNytTBQtWxQi/682sxAIOBHQeVgam99FC4ZP6UxjM70cYE+k2C51opXpeuGvfYxZOr
	 M9RtBgnjwrmjtECm2z+du9U78WmJlg0x2fpZisZVlOk8Q6Rc3s4xHhsoeRjLXqhGTfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797626636;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=KSjfOExvjNxdgb75sTw/z6uzTarUIt2S18DXQ58UhqA=;
	b=HQLfhvmA5mjUzrFZ6TxbuuXTOwlRNZ0N2plf+UwurBy9xDSliVnBlmH23OYPROR2xoRb
	 pT9cSXFrP4W9fb4TpV4OEzY0Y7aQFZr0WCbc1XUnwQZ7MYw4W3E49o0rMOFLDbUb94y0K
	 DDsi0aeL2T1iyfG2nCbkeAiTl2bkrlPT1Fs7gwsducS6M1OEDPUs/oMBVFOGuGJYgwAHa
	 kRy4SaTHj/Lu26+kFBcnibEcVLcOuq9zT8+Kc3rcIvt5STTgm3PueN1bGbvKJygn4cwoX
	 00QNhWe+6ZVQ0KyN3QCddgiEnVwWgp1OOdjgcPf9ueBTxxPSF4I2SJICtXo+bkuX7mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=KyzKouSK;
	arc=none smtp.remote-ip=74.125.82.97
Received: from mail-dl1-f97.google.com (mail-dl1-f97.google.com [74.125.82.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8D4E606A68C
	for <linux-mmc@vger.kernel.org>; Fri, 18 Dec 2026 20:43:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8D4E606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=KyzKouSK
Received: by mail-dl1-f97.google.com with SMTP id a92af1059eb24-1c00498b961so1104222c88.0
        for <linux-mmc@vger.kernel.org>; Fri, 18 Dec 2026 12:43:55 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797626635; x=1798231435;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KSjfOExvjNxdgb75sTw/z6uzTarUIt2S18DXQ58UhqA=;
        b=yR7/+UjawAM/46m4z86sUHddx0PRFepdMfXMR7TrkG+mCZ2m+I3aN/OHt1qJ1TTy/D
         UuehQp+8Xnc71ERKHcZx0iMCm7GDbHoy0Xjpj23a26lpQsPHP0JkGYwDDRHtYDnldowy
         vZHl+Z8fg/RUGbWlU43T7LiNZexObd7ZlYzCdnnUdBq8x2bDS4f3HnK51Gj5qJv/i2qQ
         +RoV2Z751GMvupUUmHi5U2p4xE9fslG8ldQcNKM6ki9jKKz9z03n+Y5hxkCYPiqXfdCp
         N7VlhTQNbJpL5px+D58xMe9IpK4nPczeSqKp5Cnf9YW2pmGxxZllW0Oyo00RD6L2V2YA
         q32w==
X-Gm-Message-State: AB4q+uGKEZY5DNNj3nlO1VX/sgQ3ZVIqc6IF0N7PDEdP7XayNiuZFPp2
	giaQArBfnyTXJSleLR636uPTnb8t2dVj+mhE1eUwlAIfnJMvG4fES0gURlwT6MSdVWGY6vZTaaZ
	dTPuc23IzK7z7p6aJVhBvRmBLooQCq+GIWLnbCsxsgwp7/hlG3/zOPah3z4aOmAbmti78NUJA7n
	7e45Q34Ip3IWbOg5t1Gpr9wzuQ9LXDELN3cPqRa2NhaN6D4kvdfiK1fPrCfbB7eJg/qrl3S1JvL
	bmDNSWxy92B
X-Gm-Gg: AZFdTZdo0ItqeGMiy5TgnELvcJ28+rAC4X48SIp9dNEjK9O9PflMF23bW0McHqjpuYF
	sNWGLolXUVpBHCLpiScCMXZWRSouV6e1tiWyMb3i0C5jeQ4Bylu6zpJcyB9D/eeAyy5X4ik9p3F
	xOhRqkFqB5jVecD9GMi2Z1Om9sR9pnuguWQFbwDk19+hK3QYS4cQmPMc4dGqW9yeOECJhQmen66
	Pt/KHQU9KxIyOUlPfQvfwK9IlhxH/tfFQGCQ1LJB/+ZfDeFeefq4/YFDdmgicbOmyAibCq8+UEt
	dzB62IiFlzy8ORT87V+JPpEbTUve6xLeUDQr+LP/A/7baR9rPXCF4aAI3fDd7re4ElShmv3Ijjk
	OGYu4OvEhJDwUFT0RKP4+lefvCjTYY6uLfGl0dj4Q0dyJkyXHlWhU5ww3d5c2kQr6pZbft3QHDi
	1hB8sEWV/1E/7XYPbyBDyqzkRWLfxBxrF630PQswpKeN0=
X-Received: by 2002:a05:7300:2d04:b0:38a:65f0:2bc with SMTP id 5a478bee46e88-38a72653d90mr8809278eec.30.1797626634812;
        Fri, 18 Dec 2026 12:43:54 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-94.dlp.protect.broadcom.com. [144.49.247.94])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-38a602715f0sm820421eec.10.2026.12.18.12.43.54
        for <linux-mmc@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Fri, 18 Dec 2026 12:43:54 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-139b62317d0so7167629c88.0
        for <linux-mmc@vger.kernel.org>; Fri, 18 Dec 2026 12:43:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797626633; x=1798231433; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KSjfOExvjNxdgb75sTw/z6uzTarUIt2S18DXQ58UhqA=;
        b=KyzKouSK34gzsKM1yNpDcnX94aT8WMIZJFadvW+pIofdgv1cEbK1mUYMz/0AV0PbbE
         2Uyx7K2+vXWyFRlxQgMMMq4XQFpGULLuUMB3fEdEJGXZ6SCFa08/+ixStCtvSJcSP/xQ
         KgGI59E55deYUDjnyz2h2tUT6+mg7E/ptqFZ8=
X-Received: by 2002:a05:7022:b197:20b0:1b0:4272:4282 with SMTP id a92af1059eb24-1bc0acc8538mr6408963c88.17.1797626632791;
        Fri, 18 Dec 2026 12:43:52 -0800 (PST)
X-Received: by 2002:a05:7022:b197:20b0:1b0:4272:4282 with SMTP id a92af1059eb24-1bc0acc8538mr6408915c88.17.1797626631916;
        Fri, 18 Dec 2026 12:43:51 -0800 (PST)
Received: from mail.broadcom.net ([192.19.144.250])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1bf3f4d4bf2sm6803093c88.13.2026.12.18.12.43.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 12:43:51 -0800 (PST)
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
Subject: [PATCH v8 1/6] mmc: core: Add panic-context host operations for pstore backends
Date: Fri, 18 Dec 2026 15:43:35 -0500
Message-Id: <20261218204340.226441-2-kamal.dasu@broadcom.com>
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
 drivers/mmc/core/core.c  | 98 ++++++++++++++++++++++++++++++++++++++++
 include/linux/mmc/host.h | 44 ++++++++++++++++++
 2 files changed, 142 insertions(+)

diff --git a/drivers/mmc/core/core.c b/drivers/mmc/core/core.c
index 9b1de79fe95a..fab7b5b9dcbc 100644
--- a/drivers/mmc/core/core.c
+++ b/drivers/mmc/core/core.c
@@ -862,6 +862,104 @@ void mmc_release_host(struct mmc_host *host)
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
+	if (host->ios.power_mode != MMC_POWER_ON || !host->ios.clock)
+		return -EBUSY;
+
+	if (!host->card || mmc_card_suspended(host->card) ||
+	    mmc_card_removed(host->card))
+		return -EBUSY;
+
+	/* A panic in the middle of tuning leaves the host and card mismatched */
+	if (mmc_doing_tune(host))
+		return -EBUSY;
+
+	/*
+	 * host->panic_cqe_tasks is left alone, as a panic write is retried and
+	 * ->panic_prepare() may have switched the CQE off for an earlier try.
+	 */
+	host->led = NULL;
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
+	if (!host->card || mmc_card_removed(host->card))
+		return -ENOMEDIUM;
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
index 3c0ea74e3e35..d6dc8597e54d 100644
--- a/include/linux/mmc/host.h
+++ b/include/linux/mmc/host.h
@@ -273,6 +273,38 @@ struct mmc_host_ops {
 	 * negative errno in case of a failure or zero for success.
 	 */
 	int	(*uhs2_control)(struct mmc_host *host, enum sd_uhs2_operation op);
+
+	/*
+	 * Optional ops for pstore backends that write during a panic. They are
+	 * called with interrupts disabled and other CPUs stopped, and must not
+	 * sleep, take any lock (a stopped CPU may hold it), read the time or
+	 * arm timers and work items. A host that cannot meet that leaves them
+	 * NULL. That includes mapping the data for DMA, which takes locks with
+	 * an IOMMU or a bounce buffer.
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
@@ -293,6 +325,14 @@ struct mmc_cqe_ops {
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
@@ -569,6 +609,7 @@ struct mmc_host {
 	int			cqe_qdepth;
 	bool			cqe_enabled;
 	bool			cqe_on;
+	bool			panic_cqe_tasks; /* tasks may be queued in the card */
 
 	/* Inline encryption support */
 #ifdef CONFIG_MMC_CRYPTO
@@ -761,4 +802,7 @@ int mmc_send_abort_tuning(struct mmc_host *host, u32 opcode);
 int mmc_get_ext_csd(struct mmc_card *card, u8 **new_ext_csd);
 int mmc_read_tuning(struct mmc_host *host, unsigned int blksz, unsigned int blocks);
 
+int mmc_panic_claim_host(struct mmc_host *host);
+int mmc_panic_start_request(struct mmc_host *host, struct mmc_request *mrq);
+
 #endif /* LINUX_MMC_HOST_H */
-- 
2.34.1

