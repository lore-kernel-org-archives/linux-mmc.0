Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.79.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798457286;
	b=wH+E9+T3JJg1FyFwtSaPmXc9O6/HjUwQM0PWQ41eJMl8kDXPdM/WlPg6MH3JrTJkj5rH
	 PFjRqTKY4gE3tDgVc+QMAeAuslSlwrGb6tRzQ9uPEYAHcJArCBUqWDC43HoSzjISgzfUn
	 lmO+ACFS5YIj09a6juC3iOoo1dCtoioj7pAxuBBlPfeKKhF6xyT3k5cxB8SO+wJbPsTYA
	 FCg3h80xMSgFDSbLIY6FpOwj3DAl9Z3Vald5j+mcf8yFoRT+DijCCxaB38X+qO7dxKTQ8
	 oz5fRPPb0uvAAeXoY0SIaV/wsAERP3WCltB7e/GrOLUdalQz0BbCpibNwPp4CE1r/VQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798457286;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:
	 mail-alias-created-date:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Info-Out:X-JNJ;
	bh=1EB322PX1BTSy/0qyUJfZlINGcXLs5L3d+ml52P1DpU=;
	b=A1YfJas3hgApwSmg+Su4f+plJmlEIlmVY9Y6BtQqB1PICCgDVCtzwyEdYYdSyHd9yOgW
	 RsKGLr+spXob3rhVVMsgNyJkBq1U/pe23sBTM2HIUVx0l8Fmf4G3laX/zzYwPop07x9Fo
	 Nn5twffXgfO9T4go+15t8RHDv9/l/WSbw8WtpDnXzx6C5COY0y4VUoX58LnNVPABIuPvT
	 Cd+ipQit3RdI1srg3CDjRhGsaxZxIy2MqO/vtIAfYUmD/k0CCOwCQts5VN0rKwa/ep369
	 PuiiCI8ONqhwxmpl9GXtoKT4BRC2Dtm4kBuZE3aQIVbl+m/bhH11MrEotscOllsjF+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=icloud.com;
	spf=pass smtp.mailfrom=icloud.com;
	dkim=pass header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=0kP425Hm;
	arc=none smtp.remote-ip=57.103.79.123
Received: from outbound.st.icloud.com (st-2005j-snip4-11.eps.apple.com [57.103.79.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C60AA606A31F
	for <linux-mmc@vger.kernel.org>; Mon, 28 Dec 2026 11:28:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C60AA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=icloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=icloud.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=0kP425Hm
Received: from outbound.st.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-east-1a-60-percent-4 (Postfix) with ESMTPS id A2B881800110;
	Mon, 28 Dec 2026 11:28:03 +0000 (UTC)
X-ICL-RepId: 01a2bc68-5425-7132-91c3-a2bf12c83c74
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=icloud.com; s=1a1hai; t=1798457284; x=1829993284; bh=1EB322PX1BTSy/0qyUJfZlINGcXLs5L3d+ml52P1DpU=; h=From:To:Subject:Date:Message-ID:MIME-Version:Content-Type:x-icloud-hme; b=0kP425Hm1rDacuT7F76TauleZtZmzQVZ2i7lzUpQdoq80CqYOB7oSjmrqpyQmDrPktcQGfSO0svluVlz99L2vVYREpcRJ/5fY1PYSTaWRLadWea6QNFWAmzLb/6PkJul4ISeE1d4KdPPNLrC8o02ttug6TslanrF0JXjqcCf2rwmkXKDf93mxzD3SOA8m/A4LcizinmZWGJ4TSDzuUxhblKp7p29nTtKRts9QtLtt0HCG5Vg73oOKX5X6AWhsRP/nH54rYwkflgJffWvwEGGP4ITB1aeIGWCmamF1jSCRc2HQHgUyLRTuMHc7Z9jDFxhDri1NPFUa7W/xF7LNAuyaA==
mail-alias-created-date: 1798386034529
Received: from localhost (unknown [17.156.216.30])
	by p00-icloudmta-asmtp-us-east-1a-60-percent-4 (Postfix) with ESMTPSA id 598A0180041A;
	Mon, 28 Dec 2026 11:28:01 +0000 (UTC)
From: =?UTF-8?q?Paris=20S=C3=B6zbilir?= <paris.oss@icloud.com>
To: ulfh@kernel.org
Cc: linux-mmc@vger.kernel.org,
	bvanassche@acm.org,
	adrian.hunter@intel.com,
	o.rempel@pengutronix.de,
	michael@allwinnertech.com
Subject: [PATCH v3 2/3] mmc: core: Stop card detection before devices are shut down
Date: Mon, 28 Dec 2026 14:27:30 +0300
Message-ID: <20261228112731.489460-3-paris.oss@icloud.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261228112731.489460-1-paris.oss@icloud.com>
References: <20261228112731.489460-1-paris.oss@icloud.com>
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDA0NCBTYWx0ZWRfXzqNnD8UeX5em
 vkY0L1kwWHkVc+cLATvARR/HhLm4NbeCNxy06MedqIjRJrikM7+ocTjbpxZDqpI/f7GAjD0jidc
 zzAKIERruze8a2IWERWw96qWmEk1idc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDA0NCBTYWx0ZWRfXyyQVrxJAhv8C
 t2uNNF7hkWedqXSYbSS60DOtrB4GWI9K/vwIh77PdQ3+PERtN1Sm1KWEkdLeBq1yWMzeVuzl/7x
 ed6Fv+/sN6gfERcTTyBqeuDXS4Nc0UlatwQUMZAWRyzT44hSJoC2fR1Bmmph934Dn9P7HjzhPfP
 j34LTcpQB2269vyX+UWNn5wkDrLwOEKShG22p7IMDwdFqpbaKwXiTTndZkMd6f1hSim006H/Tht
 doeAHAi6rDd2RpPg+FCKBvggmSaUyQIKGzCBzTWXWF7d1r2RNWgNAICAjhnvhbpI+qzUCqfltvE
 XKkhTY4Rdvmevq+bCcuXiAJQNFRd/a0kDssJ37NvSb+MGOpDdd4xBw6PIse5jI=
X-Proofpoint-GUID: e7X47wHZLXVxndYbMPZUlgGY7w8kW6JA
X-Proofpoint-ORIG-GUID: e7X47wHZLXVxndYbMPZUlgGY7w8kW6JA
X-Authority-Info-Out: v=2.4 cv=FcSiV5+6 c=1 sm=1 tr=0 ts=6b3247c4
 cx=c_apl:c_pps:t_out a=oyWFxbOnq+dmhQrAPgaJYA==:117
 a=oyWFxbOnq+dmhQrAPgaJYA==:17 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=M51BFTxLslgA:10 a=x7bEGLp0ZPQA:10 a=F800Xm4j85IA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=wbbCu9YnSpm8ZdSLOl1R:22 a=AAKO-It69yxVJjVG_j8g:22
 a=VwQbUJbxAAAA:8 a=6Ujbnq6iAAAA:8 a=QyXUC8HyAAAA:8 a=N54-gffFAAAA:8
 a=v3ZZPjhaAAAA:8 a=ZxdnlhYvVTAPuditzBQA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=-sNzveBoo8RYOSiOai2t:22
X-JNJ: AAAAAAABlSTNTbfY/K6kT8rIh7UDTSCvT5UKr6o1FHY0vHntpJLlwFNQ7G0n5zJUJryL/n
 GJJxQ30AgTTH05JSfn2A/iDkHwhXdve+c5uwpDMfNQ1crKhJNtFICSe+YPJT4d4VJbBt4r
 P4f4OR6bTf+2lJ+Yft8D/Z9l+Z/8hx4m5oTjYQDkiICuCD+IVBQKk9YCyu5kRwxWWjAIrs
 YsCb40BOq6mzdA64oS+QIEAGQlG+boWsOCp9xjmatVQxKmHaIS2fQfLzbpKnbVr65Oh5ag
 DTfypPUWBI7IBa8jcYkKRFjoaPiTZNvWEYpQnLHQHDbx1e5my8WqihJrGdrPYBezFScsDL
 YmKwzb4I5t8AE0Irx9azDsFe9a7w8eDkAh4/6tLrCTb4Yd9f1dbw76YNFNqe/7iyI1og1Y
 /xccnFyMkjrRCEkU+pcoRkf6eTRtfzlwXKvYQkgfu4NNcTPOe9wI+H3bB2Tf9r7TH4q1+5
 36n5QC4zrMtuk7F8dKj2eCIrGgYRUMbvFOnJr9P0ZXzvn8HaSJgQrWenrhCiadwPJl1cfH
 I3REHd1EY0JQSDNh0VrezgohD105AGgUn6EQAciuA5IHWa+elHTfPmcXKYclEYl5KjT9xP
 uYtXg0EbNTC8YPjorLySZonAXQgeFtdFbenjCL5lfAFyT5BNjO8vcFS7qiqG71ub962t0G
 z97Nf95b/AqtAHBARrdIjS5japNKjXZ8uZj2HJbNEmbWnmbCr5WEegqlrGE4wSZcyzLLh/
 IcwNpbvrjOMCg2XLuxNwSsSCbMyodSE7vCspY6gqCiGoyUUutMTEnNgF1O0kLINvFGrOGR
 GwGGNAcsaK3DG8/DiwIQAGYa0wEp3NKBZ5tfMafbCjVqIECiZXxd

mmc_bus_shutdown() waits for a running mmc_rescan() while the driver core
holds the device lock of the card. If mmc_rescan() has just found that
the card is gone, it needs that lock in device_del() to remove the card,
and the system hangs at power off or restart:

  init                              kworker
  device_shutdown()                 mmc_rescan()
    device_lock(card)                 mmc_sd_detect()
    mmc_bus_shutdown()                  mmc_remove_card()
      cancel_delayed_work_sync()          device_del()
        waits for mmc_rescan()              device_lock(card)

If the lock is taken slightly later, there is no deadlock, but
mmc_rescan() has cleared host->bus_ops by the time the wait is over, and
mmc_bus_shutdown() dereferences a NULL pointer.

This is in the MMC core and does not depend on the host controller. It
was first seen with mmc_spi, and then reproduced with an SD card and an
eMMC on a standard PCI SD host controller (sdhci-pci).

Stop card detection on all hosts from a reboot notifier instead. It runs
before device_shutdown() takes any device lock, so a running mmc_rescan()
can finish.

A host may still be added while the notifier runs or after it, as
device_shutdown() only then waits for asynchronous probing. Hence also
set a flag that keeps mmc_start_host() from enabling card detection. Let
mmc_start_host() check it before mmc_power_up(), which would be pointless
during shutdown, and again after it, as mmc_power_up() sleeps. The second
check and enabling card detection share one lock. __mmc_stop_host() then
either undoes all of it, or runs first and none of it happens.

The notifier waits for a running mmc_rescan(), which may be probing a card
driver that waits for firmware from user space. Give it a low priority, so
that the notifier of the firmware loader cancels such a request first.

Keep the existing calls to __mmc_stop_host() as a fallback. Another
notifier may fail and end the chain before this one is called, like the
one of a watchdog that can't be stopped. The deadlock is then still
possible, as it is today.

Some host drivers may still queue the detect work from their own card
detect interrupt. Read rescan_disable under the same lock in mmc_rescan(),
which then returns without touching the card. The lock also protects
__mmc_stop_host() against mmc_handle_undervoltage(), which can now call it
at the same time.

Simply not waiting for mmc_rescan() was proposed in [1]. The concern in
review was that the card could then be powered off while mmc_rescan() is
still using it. It also leaves the NULL pointer dereference in place: with
that patch, 29 of 108 shutdowns with mmc_spi still oopsed.

Tested in QEMU only. Each VM aimed to pause the kernel at another
statement of the code involved, while the card was removed and the system
was powered off. Before, 86 of 361 such shutdowns hung and 36 oopsed
(sdhci-pci only). With this series, none of 411 with sdhci-pci and 423
with mmc_spi did. Another 360 shutdowns at varying times after the start
of mmc_rescan(), without such pauses, also completed. SDIO, as in the
report in [1], was not tested.

Claude (Opus 5.6) was used to analyse the problem and to write the patch,
the tests and this changelog.

Fixes: 87a0d90fcd31 ("mmc: core: Further prevent card detect during shutdown")
Cc: stable@vger.kernel.org
Reported-by: Michael Wu <michael@allwinnertech.com>
Link: https://lore.kernel.org/r/20251015060714.67558-1-michael@allwinnertech.com [1]
Suggested-by: Adrian Hunter <adrian.hunter@intel.com>
Suggested-by: Bart Van Assche <bvanassche@acm.org>
Signed-off-by: Paris Sözbilir <paris.oss@icloud.com>
---
 drivers/mmc/core/bus.c  |  1 +
 drivers/mmc/core/core.c | 47 +++++++++++++++++++++++++++++++++++++++--
 drivers/mmc/core/core.h |  1 +
 drivers/mmc/core/host.c | 38 ++++++++++++++++++++++++++++++++-
 4 files changed, 84 insertions(+), 3 deletions(-)

diff --git a/drivers/mmc/core/bus.c b/drivers/mmc/core/bus.c
index 92ad39c0c..cc2bea658 100644
--- a/drivers/mmc/core/bus.c
+++ b/drivers/mmc/core/bus.c
@@ -150,6 +150,7 @@ static void mmc_bus_shutdown(struct device *dev)
 	if (dev->driver && drv->shutdown)
 		drv->shutdown(card);
 
+	/* Fallback, in case mmc_host_reboot_notify() was not called */
 	__mmc_stop_host(host);
 
 	if (host->bus_ops->shutdown) {
diff --git a/drivers/mmc/core/core.c b/drivers/mmc/core/core.c
index 57caf4d94..b4b0b320c 100644
--- a/drivers/mmc/core/core.c
+++ b/drivers/mmc/core/core.c
@@ -2268,13 +2268,24 @@ int mmc_card_alternative_gpt_sector(struct mmc_card *card, sector_t *gpt_sector)
 }
 EXPORT_SYMBOL(mmc_card_alternative_gpt_sector);
 
+/*
+ * Serializes starting and stopping card detection, for all hosts. Protects
+ * mmc_shutting_down and host->rescan_disable.
+ */
+static DEFINE_MUTEX(mmc_detect_lock);
+static bool mmc_shutting_down;
+
 void mmc_rescan(struct work_struct *work)
 {
 	struct mmc_host *host =
 		container_of(work, struct mmc_host, detect.work);
+	bool disabled;
 	int i;
 
-	if (host->rescan_disable)
+	mutex_lock(&mmc_detect_lock);
+	disabled = host->rescan_disable;
+	mutex_unlock(&mmc_detect_lock);
+	if (disabled)
 		return;
 
 	/* If there is a non-removable card registered, only scan once */
@@ -2355,13 +2366,27 @@ void mmc_rescan(struct work_struct *work)
 		mmc_schedule_delayed_work(&host->detect, HZ);
 }
 
+void mmc_block_host_start(void)
+{
+	mutex_lock(&mmc_detect_lock);
+	mmc_shutting_down = true;
+	mutex_unlock(&mmc_detect_lock);
+}
+
 void mmc_start_host(struct mmc_host *host)
 {
 	bool power_up = !(host->caps2 &
 			 (MMC_CAP2_NO_PRESCAN_POWERUP | MMC_CAP2_SD_UHS2));
+	bool shutting_down;
 
 	host->f_init = max(min(freqs[0], host->f_max), host->f_min);
-	host->rescan_disable = 0;
+
+	/* Don't power up a slot that would not be used anymore */
+	mutex_lock(&mmc_detect_lock);
+	shutting_down = mmc_shutting_down;
+	mutex_unlock(&mmc_detect_lock);
+	if (shutting_down)
+		return;
 
 	if (power_up) {
 		mmc_claim_host(host);
@@ -2369,12 +2394,29 @@ void mmc_start_host(struct mmc_host *host)
 		mmc_release_host(host);
 	}
 
+	/*
+	 * The reboot notifier may run at any time. Hence enable card detection
+	 * in one step, for __mmc_stop_host() to undo, or leave it disabled.
+	 */
+	mutex_lock(&mmc_detect_lock);
+	if (mmc_shutting_down) {
+		mutex_unlock(&mmc_detect_lock);
+		if (power_up) {
+			mmc_claim_host(host);
+			mmc_power_off(host);
+			mmc_release_host(host);
+		}
+		return;
+	}
+	host->rescan_disable = 0;
 	mmc_gpiod_request_cd_irq(host);
 	_mmc_detect_change(host, 0, false);
+	mutex_unlock(&mmc_detect_lock);
 }
 
 void __mmc_stop_host(struct mmc_host *host)
 {
+	mutex_lock(&mmc_detect_lock);
 	if (!host->rescan_disable) {
 		if (host->slot.cd_irq >= 0) {
 			mmc_gpio_set_cd_wake(host, false);
@@ -2382,6 +2424,7 @@ void __mmc_stop_host(struct mmc_host *host)
 		}
 		host->rescan_disable = 1;
 	}
+	mutex_unlock(&mmc_detect_lock);
 
 	/* The caller may use the card, so wait even if already disabled */
 	cancel_delayed_work_sync(&host->detect);
diff --git a/drivers/mmc/core/core.h b/drivers/mmc/core/core.h
index d3a2ff00b..b4d5981b4 100644
--- a/drivers/mmc/core/core.h
+++ b/drivers/mmc/core/core.h
@@ -83,6 +83,7 @@ static inline void mmc_delay_us(unsigned int us)
 }
 
 void mmc_rescan(struct work_struct *work);
+void mmc_block_host_start(void);
 void mmc_start_host(struct mmc_host *host);
 void __mmc_stop_host(struct mmc_host *host);
 void mmc_stop_host(struct mmc_host *host);
diff --git a/drivers/mmc/core/host.c b/drivers/mmc/core/host.c
index 238850a65..24975aecf 100644
--- a/drivers/mmc/core/host.c
+++ b/drivers/mmc/core/host.c
@@ -14,6 +14,7 @@
 #include <linux/idr.h>
 #include <linux/of.h>
 #include <linux/pagemap.h>
+#include <linux/reboot.h>
 #include <linux/export.h>
 #include <linux/leds.h>
 #include <linux/slab.h>
@@ -98,13 +99,48 @@ static const struct class mmc_host_class = {
 	.pm		= pm_ptr(&mmc_host_class_dev_pm_ops),
 };
 
+static int mmc_host_stop_detect(struct device *dev, void *data)
+{
+	__mmc_stop_host(cls_dev_to_mmc_host(dev));
+	return 0;
+}
+
+/*
+ * mmc_rescan() may need device locks that device_shutdown() holds, so stop card
+ * detection before device_shutdown() runs. This waits for a running scan, which
+ * may be probing a card driver that loads firmware. Hence use a low priority, to
+ * let the notifier of the firmware loader cancel such a request first.
+ */
+static int mmc_host_reboot_notify(struct notifier_block *nb,
+				  unsigned long action, void *data)
+{
+	mmc_block_host_start();
+	class_for_each_device(&mmc_host_class, NULL, NULL, mmc_host_stop_detect);
+	return NOTIFY_DONE;
+}
+
+static struct notifier_block mmc_host_reboot_nb = {
+	.notifier_call = mmc_host_reboot_notify,
+	.priority = -1,
+};
+
 int mmc_register_host_class(void)
 {
-	return class_register(&mmc_host_class);
+	int err;
+
+	err = class_register(&mmc_host_class);
+	if (err)
+		return err;
+
+	err = register_reboot_notifier(&mmc_host_reboot_nb);
+	if (err)
+		class_unregister(&mmc_host_class);
+	return err;
 }
 
 void mmc_unregister_host_class(void)
 {
+	unregister_reboot_notifier(&mmc_host_reboot_nb);
 	class_unregister(&mmc_host_class);
 }
 
-- 
2.98.0

