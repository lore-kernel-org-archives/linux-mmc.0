Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.74.164
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798405430;
	b=sa7DxWYMoymR789/XtpBtxilyTj8gZ5xgNZkv4EhIe+N+W7ZXa0QewK8LhS0Oji2K9OF
	 BSxwwl/dZXfefOXEWrIjmNLGna2P/bTHqrHQVzLdym+li26yjPiSfdxMJvvMiGAVoauB/
	 1MIZpoOPYDPKFqEj4jAB9nK2Mz6sivXheDsBLLJkHUfk+Rh3pVOUiwO6rZbFjMxx2qMqM
	 A58j7UDcul3gscYrZ/kV9DZNnSl+pSWxqJujFUPnpkvy3/4FNvRycmOEal6rg+m57QRV4
	 e3Zf3ViV71Wx1pfJ0nkv7nvy2OvfLRS6VJlJdVC20YqmGae4SxlqoCiAK1Yt/ZrL8Bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798405430;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:
	 mail-alias-created-date:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Info-Out:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-JNJ;
	bh=IUgEQeI9Ko6xEN6rQhBBIA7QZh/D1AgLobXV/APMxFo=;
	b=fAmzrOga+rCcfBScCn4NKO3pLGeue41tbp5TMHGz9rDp+1H7P0R8H/kHuZaOMX9VAcCW
	 YQLaTCacEHrZIWsAHkR7LLwmjag4B3lfszpUEMwhjzox48m3pfyh15HM0hn8lDYBuXrqu
	 sfkKRWWQGgy+VTqLMdhatczULqcApAI/l3SuoRssJ3ocMrGLkTaf1wAy1bDI6OqiF5vLs
	 fiRdfm0+juTR9QXPL2elDVZQBriwRpuSl/A5EZYgWqO1r/1m/eYnHUNzF7Mq9tEKhI7/i
	 cl25RrFX8duaXVvNLU0u0DbZlgmRaqyldQtVgwgeaN/nU9U+QzLF8sNnwSGeEnzbxuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=icloud.com;
	spf=pass smtp.mailfrom=icloud.com;
	dkim=pass header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=b822g9qO;
	arc=none smtp.remote-ip=57.103.74.164
Received: from outbound.ms.icloud.com (ms-2004d-snip4-3.eps.apple.com [57.103.74.164])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88A9A606A31F
	for <linux-mmc@vger.kernel.org>; Sun, 27 Dec 2026 21:03:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88A9A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=icloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=icloud.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=b822g9qO
Received: from outbound.ms.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-west-3a-100-percent-2 (Postfix) with ESMTPS id 5345B1800161;
	Sun, 27 Dec 2026 21:03:47 +0000 (UTC)
X-ICL-RepId: 01a2b951-104d-72ae-85dd-8f451c92a9ea
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=icloud.com; s=1a1hai; t=1798405428; x=1829941428; bh=IUgEQeI9Ko6xEN6rQhBBIA7QZh/D1AgLobXV/APMxFo=; h=From:To:Subject:Date:Message-ID:MIME-Version:Content-Type:x-icloud-hme; b=b822g9qOCdZ5IffZiW2dlr8f8buxLFjL8I7Pz4qgnmir/+Oo+O8zHVOo7hwDQ91zz12yFfmRl0p9J+IJ2LzqF8AFJEb9bkJBn14bussW+gmILzRbdiOz2DmPTGtqQGM+in4XRj0sFB0BMJcbV+LPaJMhY2zQ7SLe1RPI4Jq95xJttG+J+2Qulbh2BDVQu+dWehlfBC87/hSQJSLPcOikIDwrOukz3SlazKvvNnMNP+rAG3bP8cWKU5wPra6QY6Yfk/D9XXkqHkVlT9fcpd5ndnpeKYYGss+3U0jPMFHpXlyqeXNOwTo9pjoLIcdAHfSgkXXtU+qAsEe6/lDB3Aw33g==
mail-alias-created-date: 1798386034529
Received: from localhost (unknown [17.156.208.39])
	by p00-icloudmta-asmtp-us-west-3a-100-percent-2 (Postfix) with ESMTPSA id 72B9A1800120;
	Sun, 27 Dec 2026 21:03:45 +0000 (UTC)
From: =?UTF-8?q?Paris=20S=C3=B6zbilir?= <paris.oss@icloud.com>
To: ulfh@kernel.org
Cc: linux-mmc@vger.kernel.org,
	bvanassche@acm.org,
	adrian.hunter@intel.com,
	michael@allwinnertech.com
Subject: [PATCH v2 1/2] mmc: core: Stop card detection before devices are shut down
Date: Mon, 28 Dec 2026 00:03:27 +0300
Message-ID: <20261227210328.774104-2-paris.oss@icloud.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261227210328.774104-1-paris.oss@icloud.com>
References: <20261227210328.774104-1-paris.oss@icloud.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDA4MyBTYWx0ZWRfX1KBXwiiRDos9
 ZAxoucEp3QZ0dGsC/RrqoiNiE22nNigq5oq3lQbS+h+3002D18W7/dzSewiJAIE89pRxXBF4lXH
 zgV3tAh9nKrweUWGUd3rr1Nr98QZOcc=
X-Authority-Info-Out: v=2.4 cv=HKNWhYtv c=1 sm=1 tr=0 ts=6b317d33
 cx=c_apl:c_pps:t_out a=kRaGL2Q7qLiahLf3O6OaIA==:117
 a=kRaGL2Q7qLiahLf3O6OaIA==:17 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=M51BFTxLslgA:10 a=x7bEGLp0ZPQA:10 a=F800Xm4j85IA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=AZoGnDOZhPiq548KR6q9:22 a=6pjilUagrR-x8BKHJBT4:22
 a=VwQbUJbxAAAA:8 a=6Ujbnq6iAAAA:8 a=QyXUC8HyAAAA:8 a=N54-gffFAAAA:8
 a=v3ZZPjhaAAAA:8 a=x9V32qzu6Th7TP2ULLwA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=-sNzveBoo8RYOSiOai2t:22
X-Proofpoint-ORIG-GUID: Thx_naMPRs9CRS3V2fclcAuJP81fMl5x
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDA4MyBTYWx0ZWRfX0qFN06gnLeLR
 NbdLSK+4jPqrJFjEdGAC29A7hCtN9R3SN8RZUIDO/Qm/o3+nfkBsdR3zHFHKVNedICdVCXN+fdt
 WF+sK2mAce4Epm1vXqbu/pHjjB0n6D6fVrgQgknp7w/5NdQG9ZYpOzOV0qVY+o0I1KMbuJnncwW
 mU2L9TYeDxGSb3QWxwsdeYj+S0/rvbsVR7uj78dBF1U28KuZ9oDogR2LbVvCN8tvV/+1lNPBb9H
 IGAcJvmAFHWOCUkHFcrBoW4X5saQyYpycao2MNpQUt9J0tdZTPmQ9GMCJ2d53IjcXVeI+L9WiSZ
 wmDXaPiQOsCyUAQgynEwm+KrTHki0j17RqZE1G1kNk7d3RndeZnC62Xt4k5MFg=
X-Proofpoint-GUID: Thx_naMPRs9CRS3V2fclcAuJP81fMl5x
X-JNJ: AAAAAAABVxsDT+lbKE5CldfZ+tGsvEADGRjAbx2zkWG+42e4cWxxfaud+AQhkchXOGan4T
 sks6ibMJ3LM2YzESHN4ljJ0QkqERGBqh7bAo54qClnaaZ9TgIqCpGfbvUVIieNRe+EJq/p
 mnsPEP91ojOoN499FxYoZAl4ZZDtpUVZWk2yQ8KseHzPknpYLwY8eLIRnGsy+FRRH8Jq13
 VC4BFw707ZHHvv+5UQa1xAp301DGhLCewdIa6EnJ5+bOwUbblwo5YDvNvqejatGL9wUP6T
 Sqj4XfurI5dpDZmlQ6sNxBXcZ0MS8Q7fCgVm/Wl0UIvSYZIsi3jLodjnepEnbRami6KFll
 PejauYXV6p+kQ0kHTuvmxvW90L4iM9EVeGO7k9dawZq1tOb+fMZzUGBH8P3WUt/MJCXttE
 9hTz2p4WE6qP/eBuoo7Y36CrJOcRapqFh0C2Qi2aNfSItgCxdZBMVjY4AhOD3JdoTxSI5K
 jA92wLwa3vquCRcJf6xcaesj78IJH5iAHqeEyWojYtAAFK6hatGAGMDsaSGkAQUkBxSwI0
 FAGIXIbPI4mMbsgKSWkVavjAfPrmptTo+ZwLx898fJFzbAQ2gPKsr29KY62fYU/MD7c7VI
 qtHYdHUuRXrqf5JiBDm7u368bR0W9xQqtvEdkVy/4zJcDEvIQsHczfTyM8tSpXkFf4ZGm/
 2GfldX92zkQ9l3T6nDXuwOjdVZQxxONEON7yuWqfxWWcWEbccu36rbjvBKSWbLmx8Rz/zX
 7k8FnKqlM/sxwtx08Z17cH3c9XMrCoM5j7DdmfRL6faA4YDYGuzgeacnfUvE+kszJaxtEX
 KrdN89wl1c9Il3KF1P2BpkDSTj8N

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
can finish. A host may still be added after that, as device_shutdown()
only then waits for asynchronous probing. Hence also set a flag that keeps
mmc_start_host() from enabling card detection.

The notifier waits for a running mmc_rescan(), which may be probing a card
driver that waits for firmware from user space. Give it a low priority, so
that the notifier of the firmware loader cancels such a request first.

Keep the existing calls to __mmc_stop_host() as a fallback. Another
notifier may fail and end the chain before this one is called, like the
one of a watchdog that can't be stopped. The deadlock is then still
possible, as it is today.

Some host drivers may still queue the detect work from their own card
detect interrupt. mmc_rescan() then returns without doing anything, but
the work must not be pending when the host is freed, so let
__mmc_stop_host() cancel it on every call. As it can now run at the same
time as mmc_handle_undervoltage(), protect it with a mutex.

Simply not waiting for mmc_rescan() was proposed in [1]. The concern in
review was that the card could then be powered off while mmc_rescan() is
still using it. It also leaves the NULL pointer dereference in place: with
that patch, 29 of 108 shutdowns with mmc_spi still oopsed.

Tested in QEMU only, by removing the card at varying times around power
off, one VM per try. Failed shutdowns:

                              before               after
  SD card, mmc_spi            32 hung, 34 oopsed   0 of 108
                              of 108
  SD card, sdhci-pci          2 hung, 9 oopsed     0 of 60
                              of 60
  eMMC, sdhci-pci             4 hung, 1 oopsed     0 of 60
                              of 60

A host that is added late only failed with delays added to widen the
race: 12 of 14 before, 0 of 28 after. SDIO, as in the report in [1], was
not tested.

Claude Code (Claude Opus 5.6) was used to analyse the problem and to
write the patch, the tests and this changelog.

Fixes: 87a0d90fcd31 ("mmc: core: Further prevent card detect during shutdown")
Cc: stable@vger.kernel.org
Reported-by: Michael Wu <michael@allwinnertech.com>
Link: https://lore.kernel.org/r/20251015060714.67558-1-michael@allwinnertech.com [1]
Suggested-by: Adrian Hunter <adrian.hunter@intel.com>
Suggested-by: Bart Van Assche <bvanassche@acm.org>
Signed-off-by: Paris Sözbilir <paris.oss@icloud.com>
---
 drivers/mmc/core/bus.c  |  1 +
 drivers/mmc/core/core.c | 38 +++++++++++++++++++++++++++++++-------
 drivers/mmc/core/core.h |  1 +
 drivers/mmc/core/host.c | 38 +++++++++++++++++++++++++++++++++++++-
 4 files changed, 70 insertions(+), 8 deletions(-)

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
index 9b1de79fe..c9fe13350 100644
--- a/drivers/mmc/core/core.c
+++ b/drivers/mmc/core/core.c
@@ -2355,13 +2355,32 @@ void mmc_rescan(struct work_struct *work)
 		mmc_schedule_delayed_work(&host->detect, HZ);
 }
 
+/* Serializes starting and stopping card detection, for all hosts */
+static DEFINE_MUTEX(mmc_detect_lock);
+static bool mmc_shutting_down;
+
+/* From now on, mmc_start_host() leaves card detection disabled */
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
 
 	host->f_init = max(min(freqs[0], host->f_max), host->f_min);
+
+	mutex_lock(&mmc_detect_lock);
+	if (mmc_shutting_down) {
+		mutex_unlock(&mmc_detect_lock);
+		return;
+	}
 	host->rescan_disable = 0;
+	mutex_unlock(&mmc_detect_lock);
 
 	if (power_up) {
 		mmc_claim_host(host);
@@ -2375,15 +2394,20 @@ void mmc_start_host(struct mmc_host *host)
 
 void __mmc_stop_host(struct mmc_host *host)
 {
-	if (host->rescan_disable)
-		return;
-
-	if (host->slot.cd_irq >= 0) {
-		mmc_gpio_set_cd_wake(host, false);
-		disable_irq(host->slot.cd_irq);
+	mutex_lock(&mmc_detect_lock);
+	if (!host->rescan_disable) {
+		if (host->slot.cd_irq >= 0) {
+			mmc_gpio_set_cd_wake(host, false);
+			disable_irq(host->slot.cd_irq);
+		}
+		host->rescan_disable = 1;
 	}
+	mutex_unlock(&mmc_detect_lock);
 
-	host->rescan_disable = 1;
+	/*
+	 * Host drivers may still queue the work, which then does nothing. Hence
+	 * cancel it on every call, as the host may be about to be freed.
+	 */
 	cancel_delayed_work_sync(&host->detect);
 }
 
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

