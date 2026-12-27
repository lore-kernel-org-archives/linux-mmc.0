Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.87.113
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798391380;
	b=NBors+1SZO/IgXZDVQYx6nZfI6ppLwq8qWN8l+qV2hHkd+FDAgI9Tzi6rmqV89Vs2BHP
	 Uey6pfzaVgnkOjYQOIsCvZBjVZBiUl3Dr7Fv2srKenj007Ly4VkZZ/suFWrLBMnCeRuEF
	 C/mYbfOnSQI3F4qlN6JZN+wZY1GyOhXp/h0TjTW7yhT8AehDWZ01KcpmfgbBJsj+fQRxl
	 I9Uo9T2oUve9Lq/KvasKiseVGUZyCZy/5yyH0JGGmz/d8OTRUb7k5Uj1E76Gf/qwFScY+
	 zfdNSV4eC8UpiGTDuJhAaWaTYoO+44PS0SKoZOXpEkhCIt/JUcinEUNlG4H9ErQSGXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798391380;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:
	 mail-alias-created-date:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Info-Out:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-JNJ;
	bh=1xQijS5D5+uimWnFFyin85FowQsRq3WkkrmrertjjLU=;
	b=u5Yc2bRYuaS4n+ADlXhTwFC/FMW/iBJbjX6FrLbLA2ELJcDBbyszdLXmZSATGpNBTSJx
	 3oJWsr909VghDiQlzNpzVp9GNlvFJ9TnbJvx7cSI8bfOxrnf8H9M4Vuw2dn2hYpAjVV4Y
	 +hAns6m+QMsb1lUx3xng43Tt/OhegDfER/VRXQZ2ViMhUIJ4Plkal6znhISdovOljYCSZ
	 oEzH5Z3araNEwA4Gjhmd8umvPhe9Y0H+JyJhvz05C2MvXwtSXvINYCFWh4ha+KoNY/+xp
	 EhPlDLsYKA02QSScjrxMRhf+I2yBF3IqAh2PbV/G4tHmWSZyFJZZQIfJb82IH1t2PWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=icloud.com;
	spf=pass smtp.mailfrom=icloud.com;
	dkim=pass header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=HlUGxxcA;
	arc=none smtp.remote-ip=57.103.87.113
Received: from outbound.qs.icloud.com (qs-2001k-snip4-11.eps.apple.com [57.103.87.113])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E9B0606A31F
	for <linux-mmc@vger.kernel.org>; Sun, 27 Dec 2026 17:09:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E9B0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=icloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=icloud.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=HlUGxxcA
Received: from outbound.qs.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-east-2d-60-percent-2 (Postfix) with ESMTPS id 5A01F30029EF;
	Sun, 27 Dec 2026 17:09:36 +0000 (UTC)
X-ICL-RepId: 01a2b87a-a967-76e7-9ca7-6c7969b448c3
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=icloud.com; s=1a1hai; t=1798391379; x=1829927379; bh=1xQijS5D5+uimWnFFyin85FowQsRq3WkkrmrertjjLU=; h=From:To:Subject:Date:Message-ID:MIME-Version:Content-Type:x-icloud-hme; b=HlUGxxcA09P/JpukolrqYpF/xSpKnxXkufhxzu4RL3mv+OZkSdrWCY8f4f9Z9QzrElmTSswNh+cNHvOc0UjNhQp0aT0oowy9/rigVj72sKCtkvsQxHIFnOgxCqvsvXQjJ2Mzvn/FAszcV5zAO704IafjDnVtq/g2IhDN5cU/Het3ou0M5To96UGCQon5dRk95I24wPQHUTtoYdTIXDfRS/JDQiA+C+qpD7zCXMTUD1TTxU5m9GkUXM3nC7mt5/asHKPxMQvKf2zkkztQHLRtwLeOxLmw2qWvhD9C+89j77XdEifmeekyDN+FmHal9peSfKR5Z8ZMoNf2OykEDdTlGQ==
mail-alias-created-date: 1798386034529
Received: from localhost (unknown [17.57.155.37])
	by p00-icloudmta-asmtp-us-east-2d-60-percent-2 (Postfix) with ESMTPSA id 0486F300042E;
	Sun, 27 Dec 2026 17:09:33 +0000 (UTC)
From: =?UTF-8?q?Paris=20S=C3=B6zbilir?= <paris.oss@icloud.com>
To: ulfh@kernel.org
Cc: linux-mmc@vger.kernel.org,
	adrian.hunter@intel.com,
	michael@allwinnertech.com
Subject: [PATCH] mmc: core: Stop card detection before devices are shut down
Date: Sun, 27 Dec 2026 20:09:11 +0300
Message-ID: <20261227170911.424618-1-paris.oss@icloud.com>
X-Mailer: git-send-email 2.98.0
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDA2OCBTYWx0ZWRfX2tqYKP5dgLmS
 +a0ZoRQDv2sK2VIrBcEe6POesbIOaOpyHkibObeHqT/L8BKxRIIWvOs13HfB95m2VO0HwzBNbx1
 J85K5qzueFS0aX18biBkrF1X4d0MJAAE1v5KSfWIuDmyJVl+834dEB+rq2tHcAOpAq8ujc1Jvin
 WUulOZ6Enhnnadhg+qVLvETTSR2n+nCf4zNNeDdOBXHXFGwyJxMBvfEjZiYyqyj2zijZf+NBrx5
 5GFbK+4dns/Vo3FBwUIO291UDAQUPXfF2U4TyRN0kqyaWc4cQpnb9iVKcl1n//WsY/inkgPK4dO
 RrqBjPGMNpv4w5ZiJgvf7yiSMK8SVOvXiyl3H7UJiVKxX3knolzBgFKoFvTf7c=
X-Authority-Info-Out: v=2.4 cv=YpOa1IYX c=1 sm=1 tr=0 ts=6b314651
 cx=c_apl:c_pps:t_out a=bsP7O+dXZ5uKcj+dsLqiMw==:117
 a=bsP7O+dXZ5uKcj+dsLqiMw==:17 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=M51BFTxLslgA:10 a=x7bEGLp0ZPQA:10 a=F800Xm4j85IA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=Lz8lNifEoAKVmCoaIBl5:22 a=EPDU2cQNRbYHwGr9Fgaz:22
 a=VwQbUJbxAAAA:8 a=6Ujbnq6iAAAA:8 a=QyXUC8HyAAAA:8 a=v3ZZPjhaAAAA:8
 a=b3q5CnHjoz4fLYO_yh0A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=-sNzveBoo8RYOSiOai2t:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDA2OCBTYWx0ZWRfXxt+wgUGxcsXP
 iMg4rUxKnzzweJW5iXpR9JQc7dLkptfZWDDjb4mp+pxUboDxI029V6CVrR7IXGNzuKSwG62dXry
 sZjEsnd901sayEG4/nDBdTf0FxfVxk0=
X-Proofpoint-GUID: p2Wot-GncS24BZjrnfznukjEvyJGWtHE
X-Proofpoint-ORIG-GUID: p2Wot-GncS24BZjrnfznukjEvyJGWtHE
X-JNJ: AAAAAAAB8JetoePFT9DN8Kfy9EqaInYKhJ93Wc43ofHDSBW10YPCOvOo8WUyEVo1JI1lks
 a1R96mX+kNqWO+nBH188MdvMxg/cYENzkoXdddI0M+9xFQIajPTGy9ghliKp3LBI2cQLV5
 4ZzXMt3PgBmr6+YEAijwuHL1YFUKM5MTQqh7HeuNA6NY8AzT6LBF9Ty4H7Via8Sy7/PsJa
 dmRmp5glDKj9kHds0kErpNQ+EkO1z+fYJuucRXMnwEbr3f/HMC5f/W3+rSh9FjtRjhTHbu
 CaLR1ciCHA545F2gqP9DwzJ6DJ1PKD/cHiRa08iFqraAw3da43vs0fVs7Ib8pRfByxTwGC
 RJStM7KwinasnC3Loy/qrFePL5G+0OKe0DqiC6n7kvrNBDTClXA9NVneAguYXxXi5Fmyoo
 2Ft88WVW6nOxJmAfmw9vQE0Ls8w05i1z5rkjrEGW5QT66jTqKPX3c/lmh0jyq/iICB8Fjf
 Hyubj1ue7urmk69JhBxrFOzMJtgV67ssnme1kuq05T3q9z+rqpCRCWy5V31lALl2qWwb81
 fxruaZXC8DXKIAknE0fboHdzWuv1ft7qyC3vGitLRTVmSVwmRo0t0oEN/5HP0l5GZOLScb
 3gh/8Z/2hu/GzyEIQ+1P8NJXp7FouBbUx5X5mqD5aMAqmu6gZpyHnmXJi8tA7Jx1IZOBZe
 2aPe6OV7bmH90c2no7pHlIk3L2iBz0NQo+MwaOUYSfTfERi5nHU+jkYr7of2OHPvb3AyPK
 j1pZfIGgBQtN1L9MCpgxzMVlh2Gk8spM1sUHDrPljZxz8GnewNHM7VYV7m3rXODocoy9FY
 6VjCCfWDP1xI/xf+PD1cwlx8GLPT3+KMI5mheOeBJuCtJV0RVwMqv7vpBXKU1ftwvNhAF+
 MOICUPnNbxtfXFZA4QwVxHvPf+yxxY6cGWa+paxbn7YVaBFin+zbP5+FPqQUm2WKWkSbI8
 C2AMDlm/75OJCVUYuFVg7j3O1b0W7Dx2/ya5HLetjsa8RMqebKpBfsesAxNU4YuAibovrp
 C/4NrjeQLooEaH3WOsufNjXmCiiJUmYMlyPP+JyincSMA4za0tzt9GjcLIUr03ajbzmVJA
 32a4E94mQW4d6W6e5PFdpTj6hgINzHEmBBasji30U55O4TH/xacf32DIOimpHrPEN41SwT
 VxmdSNpKBm0hqkyWEuVREhn4nogMAMmxaGNjDxI9MhzTA=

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

Stop card detection from a reboot notifier instead. It runs before
device_shutdown() takes any device lock, so a running mmc_rescan() can
finish, and no new one can start afterwards.

Simply not waiting for mmc_rescan() was proposed in [1]. The concern in
review was that the card could then be powered off while mmc_rescan() is
still using it. It also leaves the NULL pointer dereference in place: with
that patch, 29 of 108 shutdowns with mmc_spi still oopsed.

Keep the call to __mmc_stop_host() in mmc_bus_shutdown(). It now normally
returns right away, but it still stops card detection for a host that was
added too late for the notifier.

Tested in QEMU only, by removing the card at varying times around power
off, one VM per try. Failed shutdowns:

                              before               after
  SD card, mmc_spi            32 hung, 34 oopsed   0 of 108
                              of 108
  SD card, sdhci-pci          2 hung, 9 oopsed     0 of 60
                              of 60
  eMMC, sdhci-pci             4 hung, 1 oopsed     0 of 60
                              of 60

There was no measurable change in the time a shutdown takes. SDIO, as in
the report in [1], was not tested.

Claude Code (Claude Opus 5.6) was used to analyse the problem and to
write the patch, the tests and this changelog.

Fixes: 87a0d90fcd31 ("mmc: core: Further prevent card detect during shutdown")
Cc: stable@vger.kernel.org
Reported-by: Michael Wu <michael@allwinnertech.com>
Link: https://lore.kernel.org/r/20251015060714.67558-1-michael@allwinnertech.com [1]
Suggested-by: Adrian Hunter <adrian.hunter@intel.com>
Signed-off-by: Paris Sözbilir <paris.oss@icloud.com>
---
 drivers/mmc/core/host.c  | 20 ++++++++++++++++++++
 include/linux/mmc/host.h |  1 +
 2 files changed, 21 insertions(+)

diff --git a/drivers/mmc/core/host.c b/drivers/mmc/core/host.c
index 238850a65..ac65bcefc 100644
--- a/drivers/mmc/core/host.c
+++ b/drivers/mmc/core/host.c
@@ -16,6 +16,7 @@
 #include <linux/pagemap.h>
 #include <linux/export.h>
 #include <linux/leds.h>
+#include <linux/reboot.h>
 #include <linux/slab.h>
 
 #include <linux/mmc/host.h>
@@ -661,6 +662,20 @@ static int mmc_validate_host_caps(struct mmc_host *host)
 	return 0;
 }
 
+/*
+ * Stop card detection before device_shutdown() takes any device locks. A
+ * running mmc_rescan() may need the lock of the card device to remove the card,
+ * so waiting for it from the shutdown callback of the card would deadlock.
+ */
+static int mmc_host_reboot_notify(struct notifier_block *nb,
+				  unsigned long action, void *data)
+{
+	struct mmc_host *host = container_of(nb, struct mmc_host, reboot_nb);
+
+	__mmc_stop_host(host);
+	return NOTIFY_DONE;
+}
+
 /**
  *	mmc_add_host - initialise host hardware
  *	@host: mmc host
@@ -686,6 +701,9 @@ int mmc_add_host(struct mmc_host *host)
 	mmc_add_host_debugfs(host);
 
 	mmc_start_host(host);
+
+	host->reboot_nb.notifier_call = mmc_host_reboot_notify;
+	register_reboot_notifier(&host->reboot_nb);
 	return 0;
 }
 
@@ -701,6 +719,8 @@ EXPORT_SYMBOL(mmc_add_host);
  */
 void mmc_remove_host(struct mmc_host *host)
 {
+	unregister_reboot_notifier(&host->reboot_nb);
+
 	mmc_stop_host(host);
 
 	mmc_remove_host_debugfs(host);
diff --git a/include/linux/mmc/host.h b/include/linux/mmc/host.h
index 3c0ea74e3..e57c7b4e2 100644
--- a/include/linux/mmc/host.h
+++ b/include/linux/mmc/host.h
@@ -508,6 +508,7 @@ struct mmc_host {
 
 	int			rescan_disable;	/* disable card detection */
 	int			rescan_entered;	/* used with nonremovable devices */
+	struct notifier_block	reboot_nb;	/* stops card detection at reboot */
 
 	bool			can_retune;	/* re-tuning can be used */
 	bool			retune_now;	/* do re-tuning at next req */
-- 
2.98.0

