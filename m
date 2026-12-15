Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797370056;
	b=M3wXV19VFBvFjrGAkLTfVTLLdXp/nqnFZSqTZwbdFIH+xatd304v+veB/jbhQVqV/knh
	 VeVSavTkEIi+aflCTVQ6C8nF2lC+ZLSJHgKHxebuXmvKaCiZNHm3ZjtCoJci/rQ1Ou6bq
	 SDgEB3TNDk0UeGcejyI8bq168SWzFafz+cjqDvrk97o5r6o6h0aTwOrGOSAcBbOhZRKIy
	 zXQYhE5CioQ7iZkUh4HDtcUZmBjs9shgGg6IQiqqDv5dgfK703A6xi9FURgKpp91ejc1D
	 MKSBce+kb4d0r9s1FFzLyGGWYwt9SuUS3NYIMDS3oYOKBXp7T4MJtxuFuN/UXy/cRaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797370056;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=7d9QWVUOtSz5h6weuBtCdKmBqEM6JkDg8MgO3RQthJY=;
	b=M9HhjshTTuVO/hWlAKZ17E6gpRAUgkoMxwD05ilyV7Ojm8Bz1sDpZgKGkSeFTfbPa/qM
	 +pSTWeDcAbfhzTOK89hZFc9MkJpTDBeiirTESF2PAWKiUVhmYDzvmYR1952YNL2q6Zrqe
	 6LfEpTaFPxHT1OXuLIQNgZkukjIkOHHz3STD5Lvk4I08jR2kzUojdjNkxgAYd3joLno0g
	 hOv1xLw/LvUdCepR/kllhfXtMcktPUwatcFJPBHKCAGXbPEXKpjEFpSSceIeLfIIsSQ+Z
	 SLQ+BPINwkHgby7Uo7NDGy0ydLS/LtIHd23nCorDwA6nq4vDg3YRz91VlJd2AHDwALA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Hxw6c5Ky;
	arc=none smtp.remote-ip=209.85.161.98
Received: from mail-oo1-f98.google.com (mail-oo1-f98.google.com [209.85.161.98])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 867C5606A331
	for <linux-mmc@vger.kernel.org>; Tue, 15 Dec 2026 21:27:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 867C5606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Hxw6c5Ky
Received: by mail-oo1-f98.google.com with SMTP id 006d021491bc7-716b58a4365so714551eaf.3
        for <linux-mmc@vger.kernel.org>; Tue, 15 Dec 2026 13:27:35 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797370054; x=1797974854;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7d9QWVUOtSz5h6weuBtCdKmBqEM6JkDg8MgO3RQthJY=;
        b=oWuHm4dgVIYDf9gbPfTCMrSbej2CfINouoV4HyhLJ+sVpgDjHA9MYr/RgMelFZcMrR
         hinlTljNIMWM378OGUUFcTXN30wDM/kfKziGAkCI1E47NzyA0lY0QLdby5uX6phGSn9e
         Lo9m9oGi94by5mX5dlkNcVoGUSvcRgBkd6x2JsetL3Nbu+w0ePH5ZJa8jBVPEIGp4Y00
         WrIbvJ0/9+8qp3wJy5nZjEf8Vkj9eR/+9golhwYktiPlPNQw7dFUw3E8ml6KnVa6rx1P
         kiY7fWiYCMBaSI5DCXqKP52faccXqwHmNR3UAC6Qkuh9/NXYD+QVFBZEIlC6/p1vRqve
         S54Q==
X-Gm-Message-State: AB4q+uHAWgYzyBmrIWTKRmcza2aJmahLvgGw+ojR80b6/5mCM1AfjWTB
	050S+2rOlRen2SgOhjQTRZdp3E8CM2RjOvvIHUORUdDZnULwXiKVJY+qvJQSua0j5zqFapff6rd
	mKrq3/wCteAe2WsX5QZSs7Ae4PKZbWcJfdqeFJwOCQtZVo5zdbeTJUDafTHbW2GkELLUA4Xa+PO
	bIGbRUBlI0YePY1xKgZbUNTeIYcRBM0MZx2Muq0PTpu9owrMu+wEvj8vP9b15pOAPDHHjTSQYlY
	PkDkir1yUC+
X-Gm-Gg: AZFdTZdsZkwDHzGRuyJDyw0fRILecTYGXOWl3EwbfufJCJrAJZiOR24WtfGCilO4kVO
	RE8Ssd/jaG77Yi3cAYuicN2wqCIcYYUGjOE3LMW1R5E2SO44vUl3GAdoK4i7PEb9k5J4ggmMsM0
	W0M0i2+juAsHdLbbWWyxpx579NsctJRZo6Ob/qiSMpOAYziiCYvgeU5GCaW54MKBJmEcids1QLx
	5ksHOsfLzUNlj95nfa6nR2KZFMUBj4yT9Ti4q8aQZ5xQyZRnPCZFp5cedST/B6gnVuDvhFdtexi
	e0XBcFGw8zMjRZkswfq5zHSWuc59dwl5mWC8Cy9MYXyRID6uesQkU8wxAIn+8JsVY3AELomkw0K
	+GB4TdXUOMz26wyHM1PwoIl8o/GV4DaiHkqlMBmZLthHv4pKq5vv3OOvb
X-Received: by 2002:a05:6820:2d85:20b0:71b:c1a8:b814 with SMTP id 006d021491bc7-71ff3758360mr14025eaf.35.1797370054347;
        Tue, 15 Dec 2026 13:27:34 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com ([144.49.247.127])
        by smtp-relay.gmail.com with ESMTPS id 006d021491bc7-71dfa2b3161sm110913eaf.25.2026.12.15.13.27.34
        for <linux-mmc@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 15 Dec 2026 13:27:34 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b5fdc87a66so2977637c88.1
        for <linux-mmc@vger.kernel.org>; Tue, 15 Dec 2026 13:27:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797370053; x=1797974853; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7d9QWVUOtSz5h6weuBtCdKmBqEM6JkDg8MgO3RQthJY=;
        b=Hxw6c5KyvDxM51QRdHDXbzvFaSK8upvaqTWyie5L63J21j17u8ivfSuytQ6tnq/PJq
         sjlDNMHRIgrjxHDHp34JLWqAB1IHFbb9j2Ykr7mPt7TQvGDO1pi+YklFJC03xrFeDiXV
         0JWKU/qLFlp2+YqtpfD6GWu219uYugaVEbXuU=
X-Received: by 2002:a05:701b:2203:b0:1b7:86d3:3c11 with SMTP id a92af1059eb24-1b8ed53735fmr27661c88.21.1797370052530;
        Tue, 15 Dec 2026 13:27:32 -0800 (PST)
X-Received: by 2002:a05:701b:2203:b0:1b7:86d3:3c11 with SMTP id a92af1059eb24-1b8ed53735fmr27627c88.21.1797370051723;
        Tue, 15 Dec 2026 13:27:31 -0800 (PST)
Received: from mail.broadcom.net ([192.19.144.250])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b783dc76c5sm6121651c88.0.2026.12.15.13.27.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 13:27:31 -0800 (PST)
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
Subject: [PATCH v7 2/5] mmc: sdhci: Implement panic-context write support
Date: Tue, 15 Dec 2026 16:27:15 -0500
Message-Id: <20261215212718.4053829-3-kamal.dasu@broadcom.com>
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

Implement the panic ops for SDHCI controllers that use ADMA and
auto-CMD23, and whose driver uses sdhci_request(). Completion is polled,
so PIO and a CMD23 sent from the interrupt handler cannot work. Other
controllers do not get the ops, and ->panic_prepare() refuses them too.

The panic path takes no lock, arms no timer and queues no work, as a
stopped CPU may hold the lock or be inside the timer or workqueue code.

  sdhci_panic_prepare(): refuse a dead or runtime suspended controller,
  switch off the command queue engine, give an in-flight request a
  bounded time to finish, mask the interrupt signal so that sdhci_irq()
  cannot run while the request is polled, reset the CMD and DATA lines
  through ->reset, then restore the status enables, clear the latched
  interrupt status and the software request state. A command queue
  engine that is on is switched off with ->cqe_panic_off(), see the
  cqhci patch, and the host is refused if it cannot.

  sdhci_panic_request(): start the request like sdhci_request(), but
  without host->lock, the LED, timers and work items, waiting for the
  inhibit bits with delays only. A failure is reported in the command.

  sdhci_panic_poll_completion(): poll the interrupt status for the
  response and for the end of the data phase, which also ends the busy
  phase of a command with a busy response, except that a command with a
  busy response but no data completes at the response on controllers with
  SDHCI_QUIRK_NO_BUSY_IRQ. Errors are any of the error bits. It reads the
  response and sets the command and data errors on failure or timeout,
  after resetting the CMD and DATA lines, and an idle controller without
  an error counts as done. The interrupt signal is kept masked, as
  starting a request with data enables it again.

  sdhci_panic_complete(): release the request's DMA mapping, clear the
  latched status and the software request state so that another request
  can be started.

Vendor drivers can add their own controller handling through the new
sdhci_ops->panic_prepare() hook, which is called after the reset.

sdhci_reset() counts delays instead of reading the time in panic
context, as ktime_get() can spin forever if a stopped CPU was updating
the timekeeper. The software timeout timers are not armed while a panic
is in progress, as panic I/O is bounded by the polling loop instead.

Signed-off-by: Kamal Dasu <kamal.dasu@broadcom.com>
---
 drivers/mmc/host/sdhci.c | 270 +++++++++++++++++++++++++++++++++++++++
 drivers/mmc/host/sdhci.h |   7 +
 2 files changed, 277 insertions(+)

diff --git a/drivers/mmc/host/sdhci.c b/drivers/mmc/host/sdhci.c
index 18aca84834fb..b70c57963100 100644
--- a/drivers/mmc/host/sdhci.c
+++ b/drivers/mmc/host/sdhci.c
@@ -15,6 +15,7 @@
 #include <linux/ktime.h>
 #include <linux/highmem.h>
 #include <linux/io.h>
+#include <linux/iopoll.h>
 #include <linux/module.h>
 #include <linux/dma-mapping.h>
 #include <linux/slab.h>
@@ -214,6 +215,23 @@ void sdhci_reset(struct sdhci_host *host, u8 mask)
 			sdhci_runtime_pm_bus_off(host);
 	}
 
+	/*
+	 * In panic context ktime_get() may spin forever, if a stopped CPU was
+	 * updating the timekeeper, so count delays instead.
+	 */
+	if (panic_in_progress()) {
+		int i;
+
+		for (i = 0; i < 10000; i++) {
+			if (!(sdhci_readb(host, SDHCI_SOFTWARE_RESET) & mask))
+				return;
+			udelay(10);
+		}
+		pr_err("%s: Reset 0x%x never completed.\n",
+		       mmc_hostname(host->mmc), (int)mask);
+		return;
+	}
+
 	/* Wait max 100 ms */
 	timeout = ktime_add_ms(ktime_get(), 100);
 
@@ -507,6 +525,10 @@ static inline void sdhci_led_deactivate(struct sdhci_host *host)
 void sdhci_mod_timer(struct sdhci_host *host, struct mmc_request *mrq,
 		     unsigned long timeout)
 {
+	/* A stopped CPU may be inside the timer code; panic I/O is bounded by polling */
+	if (panic_in_progress())
+		return;
+
 	if (sdhci_data_line_cmd(mrq->cmd))
 		mod_timer(&host->data_timer, timeout);
 	else
@@ -3075,6 +3097,237 @@ static void sdhci_card_event(struct mmc_host *mmc)
 	spin_unlock_irqrestore(&host->lock, flags);
 }
 
+#define SDHCI_PANIC_POLL_COUNT		4000
+#define SDHCI_PANIC_POLL_DELAY_US	250
+#define SDHCI_PANIC_DRAIN_TRIES		50000
+#define SDHCI_PANIC_INHIBIT_TRIES	1000
+
+static int sdhci_panic_reset_lines(struct sdhci_host *host)
+{
+	sdhci_do_reset(host, SDHCI_RESET_CMD | SDHCI_RESET_DATA);
+	if (sdhci_readb(host, SDHCI_SOFTWARE_RESET) &
+	    (SDHCI_RESET_CMD | SDHCI_RESET_DATA))
+		return -ETIMEDOUT;
+
+	return 0;
+}
+
+static void sdhci_panic_clear_state(struct sdhci_host *host)
+{
+	host->cmd = NULL;
+	host->data = NULL;
+	host->data_cmd = NULL;
+	host->mrqs_done[0] = NULL;
+	host->mrqs_done[1] = NULL;
+}
+
+/*
+ * Completion is polled, so keep sdhci_irq() away from the controller and do
+ * not leave latched status behind. sdhci_set_transfer_irqs() writes the
+ * signal enable again whenever a request with data is started.
+ */
+static void sdhci_panic_quiesce_irqs(struct sdhci_host *host)
+{
+	sdhci_writel(host, 0, SDHCI_SIGNAL_ENABLE);
+	sdhci_writel(host, SDHCI_INT_ALL_MASK, SDHCI_INT_STATUS);
+}
+
+/**
+ * sdhci_panic_prepare - quiesce the controller for panic-context I/O
+ * @mmc: MMC host
+ *
+ * Gives an in-flight request a bounded time to finish, masks the interrupt
+ * signal so that sdhci_irq() cannot run while the request is polled, resets
+ * the CMD and DATA lines through ->reset, restores the status enables, clears
+ * latched interrupt status and the software request state. A command queue
+ * engine that is on is switched off with ->cqe_panic_off(), which the CQE
+ * driver has to support.
+ *
+ * host->lock is never taken, as a stopped CPU, or the panicking one, may hold
+ * it.
+ *
+ * Return: 0 on success, -EOPNOTSUPP if the controller lacks ADMA or
+ * auto-CMD23 (completion is polled without the IRQ handler) or its driver
+ * has its own ->request, -EBUSY if the controller is dead, runtime
+ * suspended or the command queue engine cannot be switched off, -ETIMEDOUT if
+ * the reset did not complete.
+ */
+int sdhci_panic_prepare(struct mmc_host *mmc)
+{
+	struct sdhci_host *host = mmc_priv(mmc);
+	int ret, i;
+
+	if (!(host->flags & SDHCI_USE_ADMA) ||
+	    !(host->flags & SDHCI_AUTO_CMD23) ||
+	    mmc->ops->request != sdhci_request)
+		return -EOPNOTSUPP;
+
+	if ((host->flags & SDHCI_DEVICE_DEAD) || host->runtime_suspended)
+		return -EBUSY;
+
+	if (mmc->cqe_on) {
+		if (!mmc->cqe_ops->cqe_panic_off)
+			return -EOPNOTSUPP;
+
+		ret = mmc->cqe_ops->cqe_panic_off(mmc);
+		if (ret)
+			return ret;
+		if (mmc->cqe_on)
+			return -EBUSY;
+
+		/* What sdhci_cqe_disable() does, without host->lock */
+		sdhci_set_default_irqs(host);
+		host->cqe_on = false;
+	}
+
+	for (i = 0; i < SDHCI_PANIC_DRAIN_TRIES; i++) {
+		if (!(sdhci_readl(host, SDHCI_PRESENT_STATE) &
+		      (SDHCI_CMD_INHIBIT | SDHCI_DATA_INHIBIT)))
+			break;
+		udelay(10);
+	}
+
+	sdhci_writel(host, 0, SDHCI_SIGNAL_ENABLE);
+
+	ret = sdhci_panic_reset_lines(host);
+
+	sdhci_writel(host, host->ier, SDHCI_INT_ENABLE);
+	sdhci_panic_quiesce_irqs(host);
+	sdhci_panic_clear_state(host);
+
+	if (host->ops->panic_prepare)
+		host->ops->panic_prepare(host);
+
+	return ret;
+}
+EXPORT_SYMBOL_GPL(sdhci_panic_prepare);
+
+/**
+ * sdhci_panic_request - start a request in panic context
+ * @mmc: MMC host
+ * @mrq: request to start
+ *
+ * Like sdhci_request(), but takes no lock and arms no timer or work item.
+ * The controller was drained and reset by sdhci_panic_prepare(), so waiting
+ * for the inhibit bits is bounded and uses delays only. A failure is reported
+ * in the command of @mrq.
+ */
+void sdhci_panic_request(struct mmc_host *mmc, struct mmc_request *mrq)
+{
+	struct sdhci_host *host = mmc_priv(mmc);
+	int i;
+
+	/* A manual CMD23 is sent by the interrupt handler */
+	if (sdhci_manual_cmd23(host, mrq)) {
+		mrq->cmd->error = -EOPNOTSUPP;
+		return;
+	}
+
+	for (i = 0; i < SDHCI_PANIC_INHIBIT_TRIES; i++) {
+		if (sdhci_send_command(host, mrq->cmd))
+			return;
+		udelay(10);
+	}
+
+	mrq->cmd->error = -EIO;
+}
+EXPORT_SYMBOL_GPL(sdhci_panic_request);
+
+static bool sdhci_panic_fail(struct sdhci_host *host, struct mmc_request *mrq,
+			     int err)
+{
+	mrq->cmd->error = err;
+	if (mrq->data)
+		mrq->data->error = err;
+	sdhci_panic_reset_lines(host);
+	sdhci_panic_quiesce_irqs(host);
+
+	return false;
+}
+
+/**
+ * sdhci_panic_poll_completion - poll the controller until @mrq completes
+ * @mmc: MMC host
+ * @mrq: request that was started with sdhci_panic_request()
+ *
+ * Waits for the end of the data phase, which also ends the busy phase of a
+ * command with a busy response, and for the response. Controllers with
+ * SDHCI_QUIRK_NO_BUSY_IRQ never raise the end of the data phase for a command
+ * with a busy response but no data, which completes at the response.
+ * Sets the command and data error codes of @mrq on failure.
+ *
+ * Return: true if the request completed without error, false otherwise.
+ */
+bool sdhci_panic_poll_completion(struct mmc_host *mmc, struct mmc_request *mrq)
+{
+	struct sdhci_host *host = mmc_priv(mmc);
+	u32 done = SDHCI_INT_RESPONSE;
+	u32 status;
+	int i;
+
+	if (mrq->cmd->error)
+		return false;
+
+	if (mrq->data ||
+	    ((mrq->cmd->flags & MMC_RSP_BUSY) &&
+	     !(host->quirks & SDHCI_QUIRK_NO_BUSY_IRQ)))
+		done |= SDHCI_INT_DATA_END;
+
+	/* The request has been started, which writes the signal enable again */
+	sdhci_writel(host, 0, SDHCI_SIGNAL_ENABLE);
+
+	for (i = 0; i < SDHCI_PANIC_POLL_COUNT; i++) {
+		status = sdhci_readl(host, SDHCI_INT_STATUS);
+
+		if (status & SDHCI_INT_ERROR_MASK)
+			return sdhci_panic_fail(host, mrq, -EIO);
+
+		if ((status & done) == done) {
+			sdhci_writel(host, status, SDHCI_INT_STATUS);
+			if ((mrq->cmd->flags & MMC_RSP_PRESENT) &&
+			    !(mrq->cmd->flags & MMC_RSP_136))
+				mrq->cmd->resp[0] = sdhci_readl(host, SDHCI_RESPONSE);
+			return true;
+		}
+
+		udelay(SDHCI_PANIC_POLL_DELAY_US);
+	}
+
+	/*
+	 * Like the polling this was built on, accept an idle controller
+	 * without an error as done, for a controller that does not raise all
+	 * the status bits waited for above.
+	 */
+	status = sdhci_readl(host, SDHCI_INT_STATUS);
+	if (!(status & SDHCI_INT_ERROR_MASK) &&
+	    !(sdhci_readl(host, SDHCI_PRESENT_STATE) &
+	      (SDHCI_CMD_INHIBIT | SDHCI_DATA_INHIBIT))) {
+		sdhci_writel(host, status, SDHCI_INT_STATUS);
+		if ((mrq->cmd->flags & MMC_RSP_PRESENT) &&
+		    !(mrq->cmd->flags & MMC_RSP_136))
+			mrq->cmd->resp[0] = sdhci_readl(host, SDHCI_RESPONSE);
+		return true;
+	}
+
+	return sdhci_panic_fail(host, mrq, -ETIMEDOUT);
+}
+EXPORT_SYMBOL_GPL(sdhci_panic_poll_completion);
+
+/**
+ * sdhci_panic_complete - clear controller state after a panic-context request
+ * @mmc: MMC host
+ * @mrq: completed request
+ */
+void sdhci_panic_complete(struct mmc_host *mmc, struct mmc_request *mrq)
+{
+	struct sdhci_host *host = mmc_priv(mmc);
+
+	sdhci_request_done_dma(host, mrq);
+	sdhci_panic_quiesce_irqs(host);
+	sdhci_panic_clear_state(host);
+}
+EXPORT_SYMBOL_GPL(sdhci_panic_complete);
+
 static const struct mmc_host_ops sdhci_ops = {
 	.request	= sdhci_request,
 	.post_req	= sdhci_post_req,
@@ -3090,6 +3343,10 @@ static const struct mmc_host_ops sdhci_ops = {
 	.execute_tuning			= sdhci_execute_tuning,
 	.card_event			= sdhci_card_event,
 	.card_busy	= sdhci_card_busy,
+	.panic_prepare			= sdhci_panic_prepare,
+	.panic_request			= sdhci_panic_request,
+	.panic_poll_completion		= sdhci_panic_poll_completion,
+	.panic_complete			= sdhci_panic_complete,
 };
 
 /*****************************************************************************\
@@ -4548,6 +4805,19 @@ int sdhci_setup_host(struct sdhci_host *host)
 		DBG("Auto-CMD23 unavailable\n");
 	}
 
+	/*
+	 * Panic I/O is polled, so it needs ADMA and auto-CMD23, and it starts
+	 * requests with sdhci_panic_request(), which only matches sdhci_request().
+	 */
+	if (!(host->flags & SDHCI_USE_ADMA) ||
+	    !(host->flags & SDHCI_AUTO_CMD23) ||
+	    mmc->ops->request != sdhci_request) {
+		host->mmc_host_ops.panic_prepare = NULL;
+		host->mmc_host_ops.panic_request = NULL;
+		host->mmc_host_ops.panic_poll_completion = NULL;
+		host->mmc_host_ops.panic_complete = NULL;
+	}
+
 	/*
 	 * A controller may support 8-bit width, but the board itself
 	 * might not have the pins brought out.  Boards that support
diff --git a/drivers/mmc/host/sdhci.h b/drivers/mmc/host/sdhci.h
index 98c1fe20bfcd..ca05fe25c394 100644
--- a/drivers/mmc/host/sdhci.h
+++ b/drivers/mmc/host/sdhci.h
@@ -724,6 +724,7 @@ struct sdhci_ops {
 	void    (*dump_vendor_regs)(struct sdhci_host *host);
 	void	(*dump_uhs2_regs)(struct sdhci_host *host);
 	void    (*uhs2_pre_detect_init)(struct sdhci_host *host);
+	void	(*panic_prepare)(struct sdhci_host *host);
 };
 
 #ifdef CONFIG_MMC_SDHCI_IO_ACCESSORS
@@ -906,6 +907,12 @@ void sdhci_switch_external_dma(struct sdhci_host *host, bool en);
 void sdhci_set_data_timeout_irq(struct sdhci_host *host, bool enable);
 void __sdhci_set_timeout(struct sdhci_host *host, struct mmc_command *cmd);
 
+int sdhci_panic_prepare(struct mmc_host *mmc);
+void sdhci_panic_request(struct mmc_host *mmc, struct mmc_request *mrq);
+bool sdhci_panic_poll_completion(struct mmc_host *mmc,
+				 struct mmc_request *mrq);
+void sdhci_panic_complete(struct mmc_host *mmc, struct mmc_request *mrq);
+
 #if defined(CONFIG_DYNAMIC_DEBUG) || \
 	(defined(CONFIG_DYNAMIC_DEBUG_CORE) && defined(DYNAMIC_DEBUG_MODULE))
 #define SDHCI_DBG_ANYWAY 0
-- 
2.34.1

