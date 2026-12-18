Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797626638;
	b=lRCsdswYpQFtXU5Pn8sgXbHq4bkH3chMT6Ets69yTAybCRWxKUKp3yClH3FS63i3qwEz
	 GOu7MOh91k6tj5EoaF0S+KYchZ/otXQQBzrObfOM8j3ExQFKVTErp5GzGsFjs1G9w0o55
	 ZxQ9OQm1O04SSzyWfr94fU31Jkc+sun63ZlYWQhxKjJXfjbKPKHC0v0TrzU6wmPp8/G8/
	 C2yj9nv3cMN0zz+nD4+LiBpC5KF5BhoNJSlRFPyfPCQ/NkIswp6Ej23VDtOfbeBkW8H5K
	 O49HuHICblp+doO5APVQknBKd5pp5twZQ/bPhZsSZOPEqDE3w0g7jCBtHfL58Mn7A2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797626638;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=5x4BvWrbMNO/Zs96R0LPJTq3wYYxbM0/920wgtqbVc4=;
	b=p0WVB9UYzOvnKM057F3AUZUeHMaGUZUugF/v/TLNIjxoViRV/Efb0Nlt3tKmZjHAEANu
	 ydvCN3+UD2T8cUNEUdRkpjy72qkyHonfNqqzGt3TDlzrLrRA2iGX0pIO8zFtxkydzKloI
	 xy6lmnTVgA7ICM+6oMMdHWxwttRwX4grvfsgoRK2ADEDUjY4FGIdYoqsOJaN07WkRyJfz
	 u1uB6CQd3kChWjWvxaUa86TAQcYluoLva4t/OMfY3/bORaPqn8JLIc6BuBaQ3ixOfKFTr
	 JDwKHCAL08PWAZWT8Kv3OAciU01okt3ZYX7mBk0qH3xtV+3txf04mu++Nzh3occGVcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=BG5ejG+T;
	arc=none smtp.remote-ip=209.85.161.100
Received: from mail-oo1-f100.google.com (mail-oo1-f100.google.com [209.85.161.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDFE3606A695
	for <linux-mmc@vger.kernel.org>; Fri, 18 Dec 2026 20:43:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDFE3606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=BG5ejG+T
Received: by mail-oo1-f100.google.com with SMTP id 006d021491bc7-71d96a19c28so1021607eaf.0
        for <linux-mmc@vger.kernel.org>; Fri, 18 Dec 2026 12:43:57 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797626637; x=1798231437;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5x4BvWrbMNO/Zs96R0LPJTq3wYYxbM0/920wgtqbVc4=;
        b=v8xInr5YIdLAZeN6wRt4eg9VJuL1Qu7Vq8z8zwMt3QTeNLXZOsADfe8nga/aIUEmy3
         szSh/x0Ha3LjnuZSiRTDQle3MA00cpEZzfQ9moqCUHy7V8uWWKmSWvQp5LJQr+8Kxxh6
         0SDPjhkbVHZ3Z3U9KfimlJT2BCmRK47RWd13cC5B8WnSZ6kY0D6vlXyfCch3YkyWGWE4
         2l2dCE/vi/mHgxuXQToqofWAhQ2l5kJqJZ79uIVUOah3KPdQKcd5ZtizLEsMDMyZBm3k
         5OUPNedDcoj6eBvRc6TVD/1GHHvU1WfAYWnqNhtdRZw5NtaLn3NM2T1KJJUCPKyqjsst
         zcew==
X-Gm-Message-State: AB4q+uGSsYsqSHB4motoxzomoRP5OaO+l2dmB4L7p3fWEMBKPvQFAtuz
	zXKYFQCsGOne5cjFvSAJYDI8NCAIrbQfIgLQs2bjWGd4j7N67FWru6eQOR8cU8FjUTv2eXBfFbU
	c1H2T9n8hyZ0A9PejTDzFyNWizXdu+mUKEkzRaPbhpAw10HXsU80JGSn0FZVf0JCgvDyG0BW3mR
	9yFYOFq7yfrMUN8qQ7UOULDQmxsddVQr5cg5ghXE6QT1ihiwalhDgPdWQlsc69zqCJF6PJve26d
	o9LQuq1DsFZ
X-Gm-Gg: AZFdTZeKQHqgGvolOtKD6Az4QhQSbWmw474D38oFoew8ION3mTuxIdZLAvaCEHPu6qB
	TYmejWnL5P2Q2XS9ZUHMPvAnZTMjnvxqis1yBfKMCo/7sNaimYLTvPSbAwP57APbcRhv1yaTnXq
	I1DRmQT2uv6OsTVVyJCG0ED6p7swioCdaz9J1AfjWAbbA25fKMFGC+PbdkiFiaW0QzHGwnMuQ5q
	0JCB56WAk2wf6PGw1loAbUoGZ1Oti6yemXIcfj8SfMLCQ22+N8GGW6u6avs2OM85XHgr/h7oB9s
	xi/wf6vR8wiRTW0aaTdOIuyfry4itJY+7h3kFQURiHjNX1xf1Wg6SoaI84lswMjY3K0zbQdj7hU
	8YQYcb3YWl+otmySzmAaS+lGkhogi9ZqtC2JeJqecZ0ziTjcCWT9Lh6iZx7q9EdFBh/3aoyDBWO
	AB+bPCg0MBo6CgeOaBL97ercgEw0uJ5Mzsvi2LpqGsiqrP8A==
X-Received: by 2002:a05:6820:3496:b0:70a:347e:4e9f with SMTP id 006d021491bc7-725d5423308mr3601604eaf.59.1797626636584;
        Fri, 18 Dec 2026 12:43:56 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-122.dlp.protect.broadcom.com. [144.49.247.122])
        by smtp-relay.gmail.com with ESMTPS id 586e51a60fabf-50caec8099csm90286fac.1.2026.12.18.12.43.56
        for <linux-mmc@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Fri, 18 Dec 2026 12:43:56 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-383ec96a7deso3126902eec.1
        for <linux-mmc@vger.kernel.org>; Fri, 18 Dec 2026 12:43:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797626635; x=1798231435; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5x4BvWrbMNO/Zs96R0LPJTq3wYYxbM0/920wgtqbVc4=;
        b=BG5ejG+T7x5QqmtahgFOghSJpt1ysTo5ysDRRcueBvnbT3SZqItk+UWxV9qvTPo6Gt
         Eva9sfSUrgdM/DkNyOc5tSdKM/RAMXCXYxShRq1dcYgPiZb1rzRpub+Gy8GFbYDDqoel
         8FAIwBUALMmT4kUzij5rBdQh3E/nPUNrU35e0=
X-Received: by 2002:a05:701a:cc03:20b0:1b7:75a2:eaf with SMTP id a92af1059eb24-1bc07b7020dmr6655616c88.10.1797626634785;
        Fri, 18 Dec 2026 12:43:54 -0800 (PST)
X-Received: by 2002:a05:701a:cc03:20b0:1b7:75a2:eaf with SMTP id a92af1059eb24-1bc07b7020dmr6655565c88.10.1797626633909;
        Fri, 18 Dec 2026 12:43:53 -0800 (PST)
Received: from mail.broadcom.net ([192.19.144.250])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1bf3f4d4bf2sm6803093c88.13.2026.12.18.12.43.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 12:43:53 -0800 (PST)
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
Subject: [PATCH v8 2/6] mmc: sdhci: Implement panic-context write support
Date: Fri, 18 Dec 2026 15:43:36 -0500
Message-Id: <20261218204340.226441-3-kamal.dasu@broadcom.com>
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

Implement the panic ops for SDHCI controllers that use ADMA and
auto-CMD23, and whose driver uses sdhci_request() and sets
sdhci_host->panic_write, as its register accessors, reset and CQE code
must not take locks or read the time either. Completion is polled, so
PIO and a CMD23 sent from the interrupt handler cannot work. Other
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
  after resetting the CMD and DATA lines. The interrupt signal is kept
  masked, as starting a request with data enables it again.

  sdhci_panic_complete(): release the request's DMA mapping, clear the
  latched status and the software request state so that another request
  can be started.

Vendor drivers can add their own controller handling through the new
sdhci_ops->panic_prepare() hook, which is called after the reset.

sdhci_reset() counts delays instead of reading the time in panic
context, as ktime_get() can spin forever if a stopped CPU was updating
the timekeeper. The software timeout timers are not armed while a panic
is in progress, as panic I/O is bounded by the polling loop instead.

Limitation: the data is mapped for DMA in sdhci_panic_request() and
unmapped in sdhci_panic_complete(), which takes locks when the mapping
goes through an IOMMU or SWIOTLB bounce buffers, and a stopped CPU may
hold them. This is accepted for the drivers that opt in with
sdhci_host->panic_write, which do direct 64-bit DMA, and the backend
refuses hosts behind an IOMMU.

Signed-off-by: Kamal Dasu <kamal.dasu@broadcom.com>
---
 drivers/mmc/host/sdhci.c | 301 +++++++++++++++++++++++++++++++++++++++
 drivers/mmc/host/sdhci.h |   9 ++
 2 files changed, 310 insertions(+)

diff --git a/drivers/mmc/host/sdhci.c b/drivers/mmc/host/sdhci.c
index 18aca84834fb..b91a37df8b02 100644
--- a/drivers/mmc/host/sdhci.c
+++ b/drivers/mmc/host/sdhci.c
@@ -214,6 +214,23 @@ void sdhci_reset(struct sdhci_host *host, u8 mask)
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
 
@@ -507,6 +524,10 @@ static inline void sdhci_led_deactivate(struct sdhci_host *host)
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
@@ -3075,6 +3096,246 @@ static void sdhci_card_event(struct mmc_host *mmc)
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
+	if (mmc->cqe_ops) {
+		if (!mmc->cqe_ops->cqe_panic_off) {
+			if (mmc->cqe_on)
+				return -EOPNOTSUPP;
+		} else {
+			ret = mmc->cqe_ops->cqe_panic_off(mmc);
+			if (ret)
+				return ret;
+		}
+		if (mmc->cqe_on)
+			return -EBUSY;
+	}
+
+	for (i = 0; i < SDHCI_PANIC_DRAIN_TRIES; i++) {
+		if (!(sdhci_readl(host, SDHCI_PRESENT_STATE) &
+		      (SDHCI_CMD_INHIBIT | SDHCI_DATA_INHIBIT)))
+			break;
+		udelay(10);
+	}
+
+	/*
+	 * Legacy requests need the status enables of a controller that is not
+	 * in CQE mode, whatever state the CQE was left in, and no tuning.
+	 */
+	host->cqe_on = false;
+	sdhci_set_default_irqs(host);
+	sdhci_reset_tuning(host);
+
+	sdhci_writel(host, 0, SDHCI_SIGNAL_ENABLE);
+
+	ret = sdhci_panic_reset_lines(host);
+
+	sdhci_writel(host, host->ier, SDHCI_INT_ENABLE);
+	sdhci_panic_quiesce_irqs(host);
+	sdhci_panic_clear_state(host);
+
+	if (!ret && host->ops->panic_prepare)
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
+ *
+ * The data is mapped for DMA here and unmapped by sdhci_panic_complete().
+ * That takes locks when the mapping goes through an IOMMU or a bounce buffer
+ * (SWIOTLB), which a stopped CPU may hold. It is accepted for the hosts that
+ * allow panic writes, which do direct 64-bit DMA, and the backend refuses
+ * hosts behind an IOMMU. Mapping the buffer beforehand is a possible
+ * extension.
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
+		if (sdhci_send_command(host, mrq->cmd)) {
+			/* Writing the transfer IRQs unmasked the signal again */
+			sdhci_writel(host, 0, SDHCI_SIGNAL_ENABLE);
+
+			/* The data would be moved by PIO, which is not polled */
+			if (mrq->data && !(host->flags & SDHCI_REQ_USE_DMA))
+				mrq->cmd->error = -EIO;
+			return;
+		}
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
+
+	/* A controller that does not reset may still be using the DMA buffer */
+	if (sdhci_panic_reset_lines(host))
+		host->flags |= SDHCI_DEVICE_DEAD;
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
+		return sdhci_panic_fail(host, mrq, mrq->cmd->error);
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
+	/* The DMA buffer is not released if the controller did not stop */
+	if (!(host->flags & SDHCI_DEVICE_DEAD))
+		sdhci_request_done_dma(host, mrq);
+	sdhci_panic_quiesce_irqs(host);
+	sdhci_panic_clear_state(host);
+}
+EXPORT_SYMBOL_GPL(sdhci_panic_complete);
+
 static const struct mmc_host_ops sdhci_ops = {
 	.request	= sdhci_request,
 	.post_req	= sdhci_post_req,
@@ -3090,6 +3351,10 @@ static const struct mmc_host_ops sdhci_ops = {
 	.execute_tuning			= sdhci_execute_tuning,
 	.card_event			= sdhci_card_event,
 	.card_busy	= sdhci_card_busy,
+	.panic_prepare			= sdhci_panic_prepare,
+	.panic_request			= sdhci_panic_request,
+	.panic_poll_completion		= sdhci_panic_poll_completion,
+	.panic_complete			= sdhci_panic_complete,
 };
 
 /*****************************************************************************\
@@ -4001,6 +4266,21 @@ void sdhci_cqe_disable(struct mmc_host *mmc, bool recovery)
 }
 EXPORT_SYMBOL_GPL(sdhci_cqe_disable);
 
+/*
+ * sdhci_cqe_disable() for panic context, without host->lock, which a stopped
+ * CPU may hold. The controller is reset afterwards by sdhci_panic_prepare().
+ * For the ->panic_disable() of CQHCI host drivers whose ->disable() is
+ * sdhci_cqe_disable().
+ */
+void sdhci_cqe_panic_disable(struct mmc_host *mmc)
+{
+	struct sdhci_host *host = mmc_priv(mmc);
+
+	sdhci_set_default_irqs(host);
+	host->cqe_on = false;
+}
+EXPORT_SYMBOL_GPL(sdhci_cqe_panic_disable);
+
 bool sdhci_cqe_irq(struct sdhci_host *host, u32 intmask, int *cmd_error,
 		   int *data_error)
 {
@@ -4548,6 +4828,27 @@ int sdhci_setup_host(struct sdhci_host *host)
 		DBG("Auto-CMD23 unavailable\n");
 	}
 
+	/*
+	 * Panic I/O is polled, so it needs ADMA and auto-CMD23, and it starts
+	 * requests with sdhci_panic_request(), which only matches sdhci_request().
+	 * The driver has to allow it, as its register accessors, reset and
+	 * CQE code must not take locks or read the time either, and it has to
+	 * do without the quirks that the panic path does not handle.
+	 */
+	if (!host->panic_write ||
+	    !(host->flags & SDHCI_USE_ADMA) ||
+	    !(host->flags & SDHCI_AUTO_CMD23) ||
+	    mmc->ops->request != sdhci_request ||
+	    (host->quirks & (SDHCI_QUIRK_RESET_AFTER_REQUEST |
+			     SDHCI_QUIRK_CLOCK_BEFORE_RESET)) ||
+	    (host->quirks2 & (SDHCI_QUIRK2_HOST_NO_CMD23 |
+			      SDHCI_QUIRK2_DISABLE_HW_TIMEOUT))) {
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
index 98c1fe20bfcd..9caeb8c3271e 100644
--- a/drivers/mmc/host/sdhci.h
+++ b/drivers/mmc/host/sdhci.h
@@ -590,6 +590,7 @@ struct sdhci_host {
 	bool preset_enabled;	/* Preset is enabled */
 	bool pending_reset;	/* Cmd/data reset is pending */
 	bool irq_wake_enabled;	/* IRQ wakeup is enabled */
+	bool panic_write;	/* Panic writes allowed, set before setup */
 	bool v4_mode;		/* Host Version 4 Enable */
 	bool use_external_dma;	/* Host selects to use external DMA */
 	bool always_defer_done;	/* Always defer to complete requests */
@@ -724,6 +725,7 @@ struct sdhci_ops {
 	void    (*dump_vendor_regs)(struct sdhci_host *host);
 	void	(*dump_uhs2_regs)(struct sdhci_host *host);
 	void    (*uhs2_pre_detect_init)(struct sdhci_host *host);
+	void	(*panic_prepare)(struct sdhci_host *host);
 };
 
 #ifdef CONFIG_MMC_SDHCI_IO_ACCESSORS
@@ -891,6 +893,7 @@ static inline void sdhci_runtime_resume_host(struct sdhci_host *host, int soft_r
 
 void sdhci_cqe_enable(struct mmc_host *mmc);
 void sdhci_cqe_disable(struct mmc_host *mmc, bool recovery);
+void sdhci_cqe_panic_disable(struct mmc_host *mmc);
 bool sdhci_cqe_irq(struct sdhci_host *host, u32 intmask, int *cmd_error,
 		   int *data_error);
 
@@ -906,6 +909,12 @@ void sdhci_switch_external_dma(struct sdhci_host *host, bool en);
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

