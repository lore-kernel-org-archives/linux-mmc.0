Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797626646;
	b=3xLJWKmkAR4spBm9BNNDdk9nujn0PL0rDppmQAZWTXypOVtEHNt3vQ9Rmxs+A89Bczdh
	 8dgDmJg+tQxlKP+0SMcfSEQ/YsAhXRberXoL3efnPgIjLPrI/bnU55+tTD+8HRdkV4iPT
	 yPOXpnJXj5lBaigD6qkKejDSE8vpSP7J8B49tDauKoD+1eFkzxnAwZdMqu/x7nUneG0hX
	 JU1W5/puFkC25eD/+lYkXwRx7FYo5R3OvJ+XerK17IFqrz1NjMQzQE4t62M8eCf0hbLEi
	 WwZMNyhYsr4RleLDPx50uzYzcU73R2rRDxnfbI9DsAJUOlHwCdoYL4xCXSuCSq2s5fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797626646;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=VdKqFqYOhRkjEf8rpIxOFguNMsLBEXymQ8CkmcipMRk=;
	b=FblZTGPjTtNs3j0YN/kcwhiql1uYYXSV2dliUasRHGa8Yb/8Tb3gOSBD7t/U25K+xQVy
	 Ji5Qx7AWI1CLixdS7TYaUsSc3OX5PvQv9+Am7jKBS25SoL5mKmFGTJkUGsjRGld+9PGzs
	 n/re19oTHcbco19+kSQ8u4JSjMdAe8dIp83xvShjfS8j+hBpKf70YCrwTS30MBeawHWXv
	 gxG1jm+TMXjIsQgLFtX3Bg4P1c+ww4CnHdF3uyEJD46h1ZiCcHPUzWTSHcxUEaDlKqAdb
	 g2YzMPtBoS1TApFLDqPGac5nyYVswXGZ07Z9Ptq9RPLc3Ru5zWy98ORSpGbtvHxoc9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=fw3Yendd;
	arc=none smtp.remote-ip=209.85.216.99
Received: from mail-pj1-f99.google.com (mail-pj1-f99.google.com [209.85.216.99])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8880D60A260A
	for <linux-mmc@vger.kernel.org>; Fri, 18 Dec 2026 20:44:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8880D60A260A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=fw3Yendd
Received: by mail-pj1-f99.google.com with SMTP id 98e67ed59e1d1-3b95681ea37so1254818a91.2
        for <linux-mmc@vger.kernel.org>; Fri, 18 Dec 2026 12:44:05 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797626645; x=1798231445;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VdKqFqYOhRkjEf8rpIxOFguNMsLBEXymQ8CkmcipMRk=;
        b=tPVxMy0REsS85h2SG4iugOsDUC0nysf1mMqAttomrOHVampaDcdw2pGL4nlTzx22jl
         2uLQctyBtuDExW951klAwI2brRFAeUA9zpJ+XPn8H1zwXWZYjQJRTT2874vgHNiG94N7
         HxAaOeBvqL+WMrg9HElSOTWFTr+oyhAhJXYFwDXGd8rXOH0+OXgiMsEc9fUn6vawwDI1
         BmIEB5wSV33Wy7S+oZ+6Ve8bTN8lIR+q9U48xS19iM1SN0HKCld3Mb9jxao9Tc/t63iJ
         Pv63VYhrbmDY5FsjeiNRFg6yMjkSiDw84rhDCG8L+cUpDXVw+uPpE02JWFJ4uHxcPgLV
         INFA==
X-Gm-Message-State: AB4q+uEehE+b/PGrb5tv7OB+S6jAQn9o0i4YiYkhNA40rKPSxi9KTguW
	5lvGzW7/hfmi0L423YbATZws0RszyPYcRP6UXmlCtxZc9yVXKKRdsJSa9tlo9mMM62kzIgV7Yl4
	nmR1IAYI/r6GHW4LF8qpQaYRDJOWpdejuFm6jUp4QrXPBhaEZwhYrYYfh+V5e1h8nuIvJr3Ysv3
	ijEDyD+bRbyxnCuWcIwcSGcluryzQYkLBqC0dDaFgpNoxaHz4AGxiKUMSmp4Lj0dIhb5QKM28kl
	2lO7uqEnV4b
X-Gm-Gg: AZFdTZfhiPiJKCSrziIjSDcJES7cdfBJ1E+5GQS2IbzoEIw4aiEi93JGE4RSmjl1xEm
	9FtLiJOIr5NHcQF6UEUaOxdzo746wPlqgfCpbIW0RiQk7NIKqvMmOkdjHDj4kpcvQv3h/X1Qa+t
	3/DcK4t79LISB9rDCXTNqzzgvOOIQf7skL9+QYMSqicHwowW7KlmQWharxHvehviy9oFmzqdLSP
	uwHRrc0ANdVgXJ1ZyhmEmGWgErpfQO6LRi+sIkS7y7k8/EjF4ZhcVDuzBqZOXs7DxqMA111goDi
	UzA8cD08lFeSf2u+ncg2b8Fic5BeX0IqFjgbK7W2zp3xx5jm9kA9CB16RrBUib/Q+YU3qrIRXNM
	P6N+Vi8RiHlauDvfdgQyTyZdpGhcroVCEelCfhf61UrKwiuLj/zgV9ETzmjgd/53czXxSHRUaKl
	iOihfbFFljMPj2deLWaUVlc8MwiESoa/iCvSun4y0O
X-Received: by 2002:a17:90b:2782:b0:3b3:fc1f:a5c1 with SMTP id 98e67ed59e1d1-3b97017812cmr5106525a91.28.1797626644736;
        Fri, 18 Dec 2026 12:44:04 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-6.dlp.protect.broadcom.com. [144.49.247.6])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b98db35042sm660668a91.2.2026.12.18.12.44.04
        for <linux-mmc@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Fri, 18 Dec 2026 12:44:04 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-38a3ad5fcb9so2204188eec.1
        for <linux-mmc@vger.kernel.org>; Fri, 18 Dec 2026 12:44:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797626643; x=1798231443; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VdKqFqYOhRkjEf8rpIxOFguNMsLBEXymQ8CkmcipMRk=;
        b=fw3Yendd5FCF/srDdaKJrJejxCytisZV2oXx6oSxQk8I5jMULeyGBttP0CKVWqQ7W0
         XbBnUHpYeArzrdR+FS6ipEPCpSncpL34XZpg5zfM1CHN4hzds7YpWwhWNqpnuilekbDs
         xxpjc8ViMnDpd/P2f+J36ik7t3uKKib0DofY4=
X-Received: by 2002:a05:693c:a782:20b0:38a:81bf:26c1 with SMTP id 5a478bee46e88-38a81bf27f4mr3612610eec.31.1797626642625;
        Fri, 18 Dec 2026 12:44:02 -0800 (PST)
X-Received: by 2002:a05:693c:a782:20b0:38a:81bf:26c1 with SMTP id 5a478bee46e88-38a81bf27f4mr3612560eec.31.1797626641548;
        Fri, 18 Dec 2026 12:44:01 -0800 (PST)
Received: from mail.broadcom.net ([192.19.144.250])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1bf3f4d4bf2sm6803093c88.13.2026.12.18.12.43.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 12:44:01 -0800 (PST)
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
Subject: [PATCH v8 6/6] mmc: core: Add MMC pstore backend driver
Date: Fri, 18 Dec 2026 15:43:40 -0500
Message-Id: <20261218204340.226441-7-kamal.dasu@broadcom.com>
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

Add mmcpstore, a pstore/zone backend that stores kernel crash logs, console
and pmsg data on a partition of a non-removable eMMC.

pstore_blk can attach to an mmc block device, but it has no panic_write and
its write path returns -EBUSY once interrupts are disabled, so nothing is
saved from panic(). mmcpstore provides panic_write and builds its own
requests instead of going through the block layer.

Reads and writes in normal context, such as recovery, pmsg and console, use
mmc_get_card() and mmc_wait_for_req(). They disable the command queue
engine and switch to the user area through the block driver for the access,
so its record of the current partition stays correct. Partial blocks at
either end of a transfer go through a one-block bounce buffer, and the rest
is transferred directly. Writes use CMD23 with forced programming so that
they bypass the eMMC cache. A write from atomic context returns -EBUSY, so
that pstore_zone retries it from its workqueue.

Panic writes claim the host with mmc_panic_claim_host(), leave the card's
command queue mode, select the user area if needed, checking the card's
status after each switch, and start and poll requests through the host's
panic ops, which take no locks. Tasks that the card still has queued are
discarded before it leaves the command queue mode. Writes wait for the card
to finish programming and check its status. Neither the card nor the host
can be resumed from there, so the driver holds a runtime PM reference on
the card and on the host controller while it is registered. A panic write
is skipped if either is suspended anyway. The driver also keeps the
partition open exclusively while it is registered, so the partition cannot
be deleted or claimed by a filesystem underneath it, and a read-only
partition is refused. Whole blocks are transferred directly only from a DMA
aligned buffer, and the claim of the card and the command queue handling is
done once per transfer. The card is left with the command queue off and the
user area selected, as the system is about to reboot.

The driver can be built in or as a module. It learns about the card from
the MMC_BLK_CARD_ADDED event, which a module also gets for cards that were
probed before it loaded, and unregisters on MMC_BLK_CARD_REMOVED. It holds
a reference on the card while it is registered. It only supports
non-removable cards on hosts that implement the panic ops, which currently
means SDHCI controllers using ADMA and auto-CMD23 and not behind an IOMMU.
Forced programming is only requested for eMMC 4.5 and later. After a system
resume the card and the host controller are resumed before writes are
allowed again. Writes are blocked between PM_*_PREPARE and PM_POST_*, after
waiting for I/O that was already admitted, and the backend is unregistered
at reboot so that printk.always_kmsg_dump does not hang the shutdown.

Example, built in, on the kernel command line:

  pstore_blk.blkdev=/dev/mmcblk1p5 pstore_blk.kmsg_size=64 \
      pstore_blk.pmsg_size=32

Example, as modules:

  modprobe pstore_blk blkdev=/dev/mmcblk1p5 kmsg_size=64 pmsg_size=32
  modprobe mmcpstore

sector_offset= and sector_count= select a range within the partition. After
a panic and reboot the dump is available with:

  mount -t pstore none /sys/fs/pstore

Limitation: a panic write maps its buffer for DMA, which takes locks with
an IOMMU or SWIOTLB bounce buffers that a stopped CPU may hold. Hosts
behind an IOMMU are refused when the backend registers. Other hosts need
to do direct DMA, as the ones that allow panic writes do. Mapping the
buffer beforehand would remove the restriction.

Signed-off-by: Kamal Dasu <kamal.dasu@broadcom.com>
---
 MAINTAINERS                  |    6 +
 drivers/mmc/core/Kconfig     |   17 +
 drivers/mmc/core/Makefile    |    1 +
 drivers/mmc/core/mmcpstore.c | 1146 ++++++++++++++++++++++++++++++++++
 4 files changed, 1170 insertions(+)
 create mode 100644 drivers/mmc/core/mmcpstore.c

diff --git a/MAINTAINERS b/MAINTAINERS
index 4c827e30138c..b1e71e73f389 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -19113,6 +19113,12 @@ F:	drivers/mmc/
 F:	include/linux/mmc/
 F:	include/uapi/linux/mmc/
 
+MULTIMEDIA CARD (MMC) PSTORE BACKEND
+M:	Kamal Dasu <kamal.dasu@broadcom.com>
+L:	linux-mmc@vger.kernel.org
+S:	Maintained
+F:	drivers/mmc/core/mmcpstore.c
+
 MULTIPLEXER SUBSYSTEM
 M:	Peter Rosin <peda@lysator.liu.se>
 S:	Odd Fixes
diff --git a/drivers/mmc/core/Kconfig b/drivers/mmc/core/Kconfig
index 03061b1045a8..8b42f2a87f12 100644
--- a/drivers/mmc/core/Kconfig
+++ b/drivers/mmc/core/Kconfig
@@ -23,6 +23,23 @@ config PWRSEQ_SD8787
 	  This driver can also be built as a module. If so, the module
 	  will be called pwrseq_sd8787.
 
+config MMC_PSTORE
+	tristate "MMC pstore backend support"
+	depends on MMC_BLOCK && PSTORE
+	select PSTORE_BLK
+	help
+	  Use a partition of a non-removable eMMC as a pstore backend, so
+	  that kernel crash logs, console and pmsg data survive a reboot.
+
+	  The partition is selected with the pstore_blk.blkdev parameter.
+	  Crash dumps are written with polled I/O from the panic path, which
+	  needs a host driver that implements the panic ops, currently SDHCI
+	  controllers using ADMA and auto-CMD23.
+
+	  This can also be built as a module, called mmcpstore.
+
+	  If unsure, say N.
+
 config PWRSEQ_SIMPLE
 	tristate "Simple HW reset support for MMC"
 	default y
diff --git a/drivers/mmc/core/Makefile b/drivers/mmc/core/Makefile
index 0fa4abada538..10391df170de 100644
--- a/drivers/mmc/core/Makefile
+++ b/drivers/mmc/core/Makefile
@@ -18,3 +18,4 @@ obj-$(CONFIG_MMC_BLOCK)		+= mmc_block.o
 mmc_block-objs			:= block.o queue.o
 obj-$(CONFIG_MMC_TEST)		+= mmc_test.o
 mmc_core-$(CONFIG_MMC_CRYPTO)	+= crypto.o
+obj-$(CONFIG_MMC_PSTORE)	+= mmcpstore.o
diff --git a/drivers/mmc/core/mmcpstore.c b/drivers/mmc/core/mmcpstore.c
new file mode 100644
index 000000000000..9472e6b0f9d5
--- /dev/null
+++ b/drivers/mmc/core/mmcpstore.c
@@ -0,0 +1,1146 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * MMC pstore backend for non-removable cards (eMMC), built on pstore/zone.
+ */
+
+#define pr_fmt(fmt) "mmcpstore: " fmt
+
+#include <linux/blkdev.h>
+#include <linux/ctype.h>
+#include <linux/delay.h>
+#include <linux/dma-mapping.h>
+#include <linux/iommu.h>
+#include <linux/kernel.h>
+#include <linux/math64.h>
+#include <linux/module.h>
+#include <linux/mutex.h>
+#include <linux/notifier.h>
+#include <linux/pm_runtime.h>
+#include <linux/pstore_blk.h>
+#include <linux/pstore_zone.h>
+#include <linux/reboot.h>
+#include <linux/scatterlist.h>
+#include <linux/slab.h>
+#include <linux/suspend.h>
+#include <linux/mmc/card.h>
+#include <linux/mmc/host.h>
+#include <linux/mmc/mmc.h>
+
+#include "block.h"
+#include "card.h"
+#include "core.h"
+#include "mmc_ops.h"
+
+#define MMC_PSTORE_SECTOR_SIZE		512
+#define MMC_PSTORE_DATA_TIMEOUT_NS	2000000000U
+#define MMC_PSTORE_DEVICE_NAME_SIZE	32
+#define MMC_PSTORE_DEV_PREFIX		"/dev/"
+#define MMC_PSTORE_BUSY_POLL_US		100
+#define MMC_PSTORE_BUSY_TIMEOUT_MS	1000
+
+static unsigned long part_sect_ofs;
+module_param_named(sector_offset, part_sect_ofs, ulong, 0444);
+MODULE_PARM_DESC(sector_offset, "Sector offset within partition to start pstore storage");
+
+static unsigned long part_sect_cnt;
+module_param_named(sector_count, part_sect_cnt, ulong, 0444);
+MODULE_PARM_DESC(sector_count, "Number of sectors to use for pstore storage");
+
+enum mmcpstore_state {
+	MMCPSTORE_STATE_UNREGISTERED,
+	MMCPSTORE_STATE_READY,
+	MMCPSTORE_STATE_SUSPENDED,
+};
+
+/**
+ * struct mmcpstore_context - MMC pstore context
+ * @dev: pstore device info for registration
+ * @card: MMC card backing the pstore partition
+ * @bdev_file: open file of the partition, held while registered so that it
+ *	cannot be deleted or claimed by a filesystem
+ * @start_sect: first sector of the pstore area on the card
+ * @size: size of the pstore area in bytes
+ * @gran: access granularity in bytes, the logical block size of the disk
+ * @lock: serializes normal-context I/O and use of @buffer
+ * @buffer: one-block bounce buffer for unaligned accesses
+ * @host_pm_held: a runtime PM reference is held on the host controller, which
+ *	is not the case if it does not use runtime PM
+ * @state: driver state, changed under mmcpstore_global_lock
+ *
+ * The context is static so that a writer still running when the card goes
+ * away only ever sees an unregistered state, never freed memory.
+ */
+struct mmcpstore_context {
+	struct pstore_device_info dev;
+	struct mmc_card *card;
+	struct file *bdev_file;
+	sector_t start_sect;
+	sector_t size;
+	unsigned int gran;
+	struct mutex lock; /* serializes normal-context I/O and @buffer */
+	char *buffer;
+	bool host_pm_held;
+	enum mmcpstore_state state;
+};
+
+static struct mmcpstore_context mmcpstore_cxt = {
+	.lock = __MUTEX_INITIALIZER(mmcpstore_cxt.lock),
+};
+
+static DEFINE_MUTEX(mmcpstore_global_lock);
+/* A system PM transition is underway, under mmcpstore_global_lock */
+static bool mmcpstore_pm_busy;
+/* The module is being unloaded, under mmcpstore_global_lock */
+static bool mmcpstore_exiting;
+
+static bool mmcpstore_ready(struct mmcpstore_context *cxt)
+{
+	return READ_ONCE(cxt->state) == MMCPSTORE_STATE_READY;
+}
+
+static int mmcpstore_request_error(struct mmc_request *mrq)
+{
+	if (mrq->sbc && mrq->sbc->error)
+		return mrq->sbc->error;
+	if (mrq->cmd->error)
+		return mrq->cmd->error;
+	if (mrq->data && mrq->data->error)
+		return mrq->data->error;
+
+	/* The card reports its own errors in the R1 response */
+	if (R1_STATUS(mrq->cmd->resp[0]))
+		return -EIO;
+
+	return 0;
+}
+
+static int mmcpstore_panic_run(struct mmc_host *host, struct mmc_request *mrq)
+{
+	int ret;
+
+	ret = mmc_panic_start_request(host, mrq);
+	if (ret)
+		return ret;
+
+	/* A request that could not be started has its error set */
+	host->ops->panic_poll_completion(host, mrq);
+	host->ops->panic_complete(host, mrq);
+
+	return mmcpstore_request_error(mrq);
+}
+
+static int mmcpstore_panic_wait_ready(struct mmc_card *card, u32 *status)
+{
+	int loops = MMC_PSTORE_BUSY_TIMEOUT_MS * 1000 / MMC_PSTORE_BUSY_POLL_US;
+	int i, ret;
+
+	for (i = 0; i < loops; i++) {
+		struct mmc_request mrq = {};
+		struct mmc_command cmd = {};
+
+		cmd.opcode = MMC_SEND_STATUS;
+		cmd.arg = card->rca << 16;
+		cmd.flags = MMC_RSP_R1 | MMC_CMD_AC;
+		mrq.cmd = &cmd;
+
+		ret = mmcpstore_panic_run(card->host, &mrq);
+		if (ret)
+			return ret;
+
+		if ((cmd.resp[0] & R1_READY_FOR_DATA) &&
+		    R1_CURRENT_STATE(cmd.resp[0]) != R1_STATE_PRG) {
+			if (status)
+				*status = cmd.resp[0];
+			return 0;
+		}
+		udelay(MMC_PSTORE_BUSY_POLL_US);
+	}
+
+	return -ETIMEDOUT;
+}
+
+static int mmcpstore_panic_switch(struct mmc_card *card, u8 index, u8 value)
+{
+	struct mmc_request mrq = {};
+	struct mmc_command cmd = {};
+	u32 status;
+	int ret;
+
+	cmd.opcode = MMC_SWITCH;
+	cmd.arg = (MMC_SWITCH_MODE_WRITE_BYTE << 24) | (index << 16) |
+		  (value << 8) | EXT_CSD_CMD_SET_NORMAL;
+	cmd.flags = MMC_RSP_R1B | MMC_CMD_AC;
+	mrq.cmd = &cmd;
+
+	ret = mmcpstore_panic_run(card->host, &mrq);
+	if (ret)
+		return ret;
+
+	ret = mmcpstore_panic_wait_ready(card, &status);
+	if (ret)
+		return ret;
+
+	return status & R1_SWITCH_ERROR ? -EIO : 0;
+}
+
+static void mmcpstore_setup_request(struct mmcpstore_context *cxt,
+				    struct mmc_request *mrq,
+				    struct mmc_command *cmd,
+				    struct mmc_command *sbc,
+				    struct mmc_data *data,
+				    struct scatterlist *sg, char *buf,
+				    size_t size, loff_t sect_offset, bool write)
+{
+	struct mmc_card *card = cxt->card;
+	u32 blocks = size / MMC_PSTORE_SECTOR_SIZE;
+	sector_t sect = cxt->start_sect + sect_offset;
+
+	/*
+	 * Always the multiple block opcodes, as that is what makes the
+	 * controller send the CMD23 that carries the forced programming bit.
+	 */
+	cmd->opcode = write ? MMC_WRITE_MULTIPLE_BLOCK : MMC_READ_MULTIPLE_BLOCK;
+	data->flags = write ? MMC_DATA_WRITE : MMC_DATA_READ;
+
+	cmd->arg = mmc_card_is_blockaddr(card) ? sect : sect * MMC_PSTORE_SECTOR_SIZE;
+	cmd->flags = MMC_RSP_R1 | MMC_CMD_ADTC;
+
+	/*
+	 * Forced programming (bit 24) makes writes bypass the eMMC cache. The
+	 * bit is reserved before eMMC 4.5.
+	 */
+	sbc->opcode = MMC_SET_BLOCK_COUNT;
+	sbc->arg = blocks | ((write && card->ext_csd.rev >= 6) ? BIT(24) : 0);
+	sbc->flags = MMC_RSP_R1 | MMC_CMD_AC;
+	mrq->sbc = sbc;
+
+	data->blksz = MMC_PSTORE_SECTOR_SIZE;
+	data->blocks = blocks;
+	sg_init_one(sg, buf, size);
+	data->sg = sg;
+	data->sg_len = 1;
+	mrq->cmd = cmd;
+	mrq->data = data;
+
+	mmc_set_data_timeout(data, card);
+	data->timeout_ns = MMC_PSTORE_DATA_TIMEOUT_NS;
+}
+
+/*
+ * Stops the transfer and discards the tasks that are still queued in the
+ * card, like mmc_cqe_recovery(), which leaving the command queue mode
+ * would be refused for. Best effort, the switch that follows tells whether it
+ * worked. The status is read twice to clear what the commands left in it.
+ */
+static void mmcpstore_panic_discard_queue(struct mmc_card *card)
+{
+	struct mmc_host *host = card->host;
+	struct mmc_request mrq = {};
+	struct mmc_command cmd = {};
+
+	cmd.opcode = MMC_STOP_TRANSMISSION;
+	cmd.flags = MMC_RSP_R1B | MMC_CMD_AC;
+	mrq.cmd = &cmd;
+	mmcpstore_panic_run(host, &mrq);
+
+	/* CMD48 is illegal while the card is still programming */
+	mmcpstore_panic_wait_ready(card, NULL);
+
+	memset(&mrq, 0, sizeof(mrq));
+	memset(&cmd, 0, sizeof(cmd));
+	cmd.opcode = MMC_CMDQ_TASK_MGMT;
+	cmd.arg = 1; /* Discard the entire queue */
+	cmd.flags = MMC_RSP_R1B | MMC_CMD_AC;
+	mrq.cmd = &cmd;
+	mmcpstore_panic_run(host, &mrq);
+
+	mmcpstore_panic_wait_ready(card, NULL);
+	mmcpstore_panic_wait_ready(card, NULL);
+	host->panic_cqe_tasks = false;
+}
+
+/*
+ * A transfer that was interrupted by the panic may have left the card in the
+ * data or receive state, or with error bits that are reported by the next
+ * response. Read them out and stop the transfer, errors are ignored.
+ */
+static void mmcpstore_panic_quiesce(struct mmc_card *card)
+{
+	struct mmc_request mrq = {};
+	struct mmc_command cmd = {};
+	int i;
+
+	for (i = 0; i < 2; i++) {
+		memset(&mrq, 0, sizeof(mrq));
+		memset(&cmd, 0, sizeof(cmd));
+		cmd.opcode = MMC_SEND_STATUS;
+		cmd.arg = card->rca << 16;
+		cmd.flags = MMC_RSP_R1 | MMC_CMD_AC;
+		mrq.cmd = &cmd;
+		mmcpstore_panic_run(card->host, &mrq);
+	}
+
+	if (R1_CURRENT_STATE(cmd.resp[0]) == R1_STATE_DATA ||
+	    R1_CURRENT_STATE(cmd.resp[0]) == R1_STATE_RCV) {
+		memset(&mrq, 0, sizeof(mrq));
+		memset(&cmd, 0, sizeof(cmd));
+		cmd.opcode = MMC_STOP_TRANSMISSION;
+		cmd.flags = MMC_RSP_R1B | MMC_CMD_AC;
+		mrq.cmd = &cmd;
+		mmcpstore_panic_run(card->host, &mrq);
+	}
+
+	mmcpstore_panic_wait_ready(card, NULL);
+}
+
+static int mmcpstore_request_panic(struct mmcpstore_context *cxt,
+				   struct mmc_request *mrq)
+{
+	struct mmc_card *card = cxt->card;
+	u8 config = card->ext_csd.part_config & ~EXT_CSD_PART_CONFIG_ACC_MASK;
+	int ret;
+
+	if (!card->ext_csd.cmdq_en)
+		mmcpstore_panic_quiesce(card);
+
+	if (card->ext_csd.cmdq_en) {
+		if (card->host->panic_cqe_tasks)
+			mmcpstore_panic_discard_queue(card);
+
+		ret = mmcpstore_panic_switch(card, EXT_CSD_CMDQ_MODE_EN, 0);
+		if (ret)
+			return ret;
+		card->ext_csd.cmdq_en = false;
+	}
+
+	if (card->ext_csd.part_config & EXT_CSD_PART_CONFIG_ACC_MASK) {
+		ret = mmcpstore_panic_switch(card, EXT_CSD_PART_CONFIG, config);
+		if (ret)
+			return ret;
+		card->ext_csd.part_config = config;
+	}
+
+	ret = mmcpstore_panic_run(card->host, mrq);
+	if (ret)
+		return ret;
+
+	/* Programming has to finish before the next request, or a reset */
+	if (mrq->data->flags & MMC_DATA_WRITE)
+		return mmcpstore_panic_wait_ready(card, NULL);
+
+	return 0;
+}
+
+/*
+ * Claims the card and gets it ready for the whole of a normal-context
+ * transfer: the user area selected and the command queue off, which is
+ * restored by mmcpstore_normal_end().
+ */
+static int mmcpstore_normal_begin(struct mmcpstore_context *cxt,
+				  bool *cqe_disabled)
+{
+	struct mmc_card *card = cxt->card;
+	int ret;
+
+	mmc_get_card(card, NULL);
+
+	if (card->ext_csd.cmdq_en) {
+		ret = mmc_cmdq_disable(card);
+		if (ret)
+			goto put_card;
+		*cqe_disabled = true;
+		card->reenable_cmdq = true;
+	}
+
+	ret = mmc_blk_select_user_area(card);
+	if (ret)
+		goto reenable;
+
+	/* Leaving the RPMB partition enables the command queue again */
+	if (card->ext_csd.cmdq_en) {
+		ret = mmc_cmdq_disable(card);
+		if (ret)
+			goto reenable;
+		*cqe_disabled = true;
+		card->reenable_cmdq = true;
+	}
+
+	return 0;
+
+reenable:
+	if (*cqe_disabled && !card->ext_csd.cmdq_en && mmc_cmdq_enable(card))
+		pr_err("failed to re-enable the command queue\n");
+put_card:
+	mmc_put_card(card, NULL);
+	return ret;
+}
+
+static void mmcpstore_normal_end(struct mmcpstore_context *cxt,
+				 bool cqe_disabled)
+{
+	struct mmc_card *card = cxt->card;
+
+	if (cqe_disabled && !card->ext_csd.cmdq_en && mmc_cmdq_enable(card))
+		pr_err("failed to re-enable the command queue\n");
+	mmc_put_card(card, NULL);
+}
+
+/*
+ * Let programming finish and pick up its errors, which mmc_poll_for_busy()
+ * does not report for MMC_BUSY_IO. The card is claimed.
+ */
+static int mmcpstore_wait_programmed(struct mmc_card *card)
+{
+	unsigned long timeout = jiffies +
+				msecs_to_jiffies(MMC_PSTORE_BUSY_TIMEOUT_MS);
+	u32 status;
+	int ret;
+
+	do {
+		ret = mmc_send_status(card, &status);
+		if (ret)
+			return ret;
+		if (R1_STATUS(status))
+			return -EIO;
+		if ((status & R1_READY_FOR_DATA) &&
+		    R1_CURRENT_STATE(status) != R1_STATE_PRG)
+			return 0;
+		usleep_range(500, 1000);
+	} while (time_before(jiffies, timeout));
+
+	return -ETIMEDOUT;
+}
+
+/* The card is claimed, see mmcpstore_normal_begin() */
+static int mmcpstore_request_normal(struct mmcpstore_context *cxt,
+				    struct mmc_request *mrq)
+{
+	struct mmc_card *card = cxt->card;
+	int ret;
+
+	mmc_wait_for_req(card->host, mrq);
+	ret = mmcpstore_request_error(mrq);
+	if (ret || !(mrq->data->flags & MMC_DATA_WRITE))
+		return ret;
+
+	return mmcpstore_wait_programmed(card);
+}
+
+static int mmcpstore_do_request_one(struct mmcpstore_context *cxt, char *buf,
+				    size_t size, loff_t sect_offset,
+				    bool write, bool panic)
+{
+	struct mmc_request mrq = {};
+	struct mmc_command cmd = {};
+	struct mmc_command sbc = {};
+	struct mmc_data data = {};
+	struct scatterlist sg;
+
+	mmcpstore_setup_request(cxt, &mrq, &cmd, &sbc, &data, &sg, buf, size,
+				sect_offset, write);
+
+	if (panic)
+		return mmcpstore_request_panic(cxt, &mrq);
+
+	return mmcpstore_request_normal(cxt, &mrq);
+}
+
+/* Transfers whole blocks, split as the block layer is bypassed */
+static int mmcpstore_do_request(struct mmcpstore_context *cxt, char *buf,
+				size_t size, loff_t sect_offset, bool write,
+				bool panic)
+{
+	struct mmc_host *host = cxt->card->host;
+	size_t max_chunk = min3((size_t)host->max_req_size,
+				(size_t)host->max_seg_size,
+				(size_t)host->max_blk_count * MMC_PSTORE_SECTOR_SIZE);
+	size_t offset = 0;
+	int ret;
+
+	max_chunk = ALIGN_DOWN(max_chunk, cxt->gran);
+	if (!max_chunk)
+		return -EINVAL;
+
+	while (offset < size) {
+		size_t chunk = min(size - offset, max_chunk);
+
+		ret = mmcpstore_do_request_one(cxt, buf + offset, chunk,
+					       sect_offset + offset / MMC_PSTORE_SECTOR_SIZE,
+					       write, panic);
+		if (ret)
+			return ret;
+		offset += chunk;
+	}
+
+	return 0;
+}
+
+/* Reads or writes part of the block starting at @blk_start */
+static int mmcpstore_partial(struct mmcpstore_context *cxt, char *buf,
+			     size_t len, loff_t blk_start, size_t in_off,
+			     bool write, bool panic)
+{
+	int ret;
+
+	ret = mmcpstore_do_request(cxt, cxt->buffer, cxt->gran,
+				   blk_start / MMC_PSTORE_SECTOR_SIZE, false, panic);
+	if (ret)
+		return ret;
+
+	if (!write) {
+		memcpy(buf, cxt->buffer + in_off, len);
+		return 0;
+	}
+
+	memcpy(cxt->buffer + in_off, buf, len);
+
+	return mmcpstore_do_request(cxt, cxt->buffer, cxt->gran,
+				    blk_start / MMC_PSTORE_SECTOR_SIZE, true, panic);
+}
+
+/*
+ * Whole blocks one at a time through the bounce buffer, for a @buf that is
+ * not aligned for DMA: a cache line shared with the caller's data could be
+ * invalidated under it.
+ */
+static int mmcpstore_bounce(struct mmcpstore_context *cxt, char *buf,
+			    size_t size, loff_t sect_offset, bool write,
+			    bool panic)
+{
+	size_t off;
+	int ret;
+
+	for (off = 0; off < size; off += cxt->gran) {
+		loff_t sect = sect_offset + off / MMC_PSTORE_SECTOR_SIZE;
+
+		if (write)
+			memcpy(cxt->buffer, buf + off, cxt->gran);
+
+		ret = mmcpstore_do_request(cxt, cxt->buffer, cxt->gran, sect,
+					   write, panic);
+		if (ret)
+			return ret;
+
+		if (!write)
+			memcpy(buf + off, cxt->buffer, cxt->gran);
+	}
+
+	return 0;
+}
+
+static bool mmcpstore_dma_aligned(const char *buf)
+{
+	return IS_ALIGNED((unsigned long)buf,
+			  max_t(unsigned int, 4, dma_get_cache_alignment()));
+}
+
+static u32 mmcpstore_mod(u64 val, u32 div)
+{
+	return do_div(val, div);
+}
+
+/*
+ * Transfers an arbitrary range: a partial block at each end through the
+ * bounce buffer, and the whole blocks in between directly.
+ */
+static int __mmcpstore_rw(struct mmcpstore_context *cxt, char *buf,
+			  size_t size, loff_t offset, bool write, bool panic)
+{
+	size_t head = mmcpstore_mod(offset, cxt->gran);
+	size_t tail;
+	size_t done = 0;
+	int ret;
+
+	if (head) {
+		size_t len = min(size, cxt->gran - head);
+
+		ret = mmcpstore_partial(cxt, buf, len, offset - head, head,
+					write, panic);
+		if (ret)
+			return ret;
+		done = len;
+	}
+
+	tail = (size - done) % cxt->gran;
+	if (size - done > tail) {
+		size_t len = size - done - tail;
+		loff_t sect = (offset + done) / MMC_PSTORE_SECTOR_SIZE;
+
+		if (mmcpstore_dma_aligned(buf + done))
+			ret = mmcpstore_do_request(cxt, buf + done, len, sect,
+						   write, panic);
+		else
+			ret = mmcpstore_bounce(cxt, buf + done, len, sect,
+					       write, panic);
+		if (ret)
+			return ret;
+		done = size - tail;
+	}
+
+	if (tail)
+		return mmcpstore_partial(cxt, buf + done, tail, offset + done,
+					 0, write, panic);
+
+	return 0;
+}
+
+static int mmcpstore_rw(struct mmcpstore_context *cxt, char *buf, size_t size,
+			loff_t offset, bool write, bool panic)
+{
+	bool cqe_disabled = false;
+	int ret;
+
+	if (!size)
+		return 0;
+
+	/* pstore_zone hands over unchecked offsets and sizes */
+	if (offset < 0 || size > SSIZE_MAX || size > cxt->size ||
+	    offset > cxt->size - size)
+		return -EINVAL;
+
+	/* The partition may have been resized under us */
+	if ((u64)(cxt->start_sect - file_bdev(cxt->bdev_file)->bd_start_sect) *
+	    MMC_PSTORE_SECTOR_SIZE + offset + size >
+	    bdev_nr_bytes(file_bdev(cxt->bdev_file)))
+		return -EINVAL;
+
+	if (panic)
+		return __mmcpstore_rw(cxt, buf, size, offset, write, panic);
+
+	ret = mmcpstore_normal_begin(cxt, &cqe_disabled);
+	if (ret)
+		return ret;
+
+	ret = __mmcpstore_rw(cxt, buf, size, offset, write, panic);
+	mmcpstore_normal_end(cxt, cqe_disabled);
+
+	return ret;
+}
+
+static ssize_t mmcpstore_read_zone(char *buf, size_t size, loff_t offset)
+{
+	struct mmcpstore_context *cxt = &mmcpstore_cxt;
+	int ret;
+
+	mutex_lock(&cxt->lock);
+	if (mmcpstore_ready(cxt))
+		ret = mmcpstore_rw(cxt, buf, size, offset, false, false);
+	else
+		ret = -ENODEV;
+	mutex_unlock(&cxt->lock);
+
+	if (ret == -EIO || ret == -ETIMEDOUT)
+		return -ENOMSG;
+
+	return ret ?: size;
+}
+
+static ssize_t mmcpstore_write_common(const char *buf, size_t size,
+				      loff_t offset, bool panic)
+{
+	struct mmcpstore_context *cxt = &mmcpstore_cxt;
+	int ret;
+
+	if (!panic)
+		mutex_lock(&cxt->lock);
+
+	if (mmcpstore_ready(cxt))
+		ret = mmcpstore_rw(cxt, (char *)buf, size, offset, true, panic);
+	else
+		ret = -ENODEV;
+
+	if (!panic)
+		mutex_unlock(&cxt->lock);
+
+	return ret ?: size;
+}
+
+/*
+ * pstore_zone retries from its workqueue when a write returns -EBUSY, which
+ * is how console writes from atomic context are deferred.
+ */
+static ssize_t mmcpstore_write(const char *buf, size_t size, loff_t offset)
+{
+	if (in_interrupt() || irqs_disabled())
+		return -EBUSY;
+
+	return mmcpstore_write_common(buf, size, offset, false);
+}
+
+static ssize_t mmcpstore_panic_write(const char *buf, size_t size, loff_t offset)
+{
+	struct mmcpstore_context *cxt = &mmcpstore_cxt;
+	struct mmc_card *card = cxt->card;
+	ssize_t ret;
+
+	if (!mmcpstore_ready(cxt))
+		return -ENODEV;
+
+	if (pm_runtime_status_suspended(&card->dev) ||
+	    !pm_runtime_active(&card->dev)) {
+		pr_emerg("card is runtime suspended, panic write skipped\n");
+		return -EBUSY;
+	}
+
+	ret = mmc_panic_claim_host(card->host);
+	if (ret) {
+		pr_emerg("cannot use host for panic write: %zd\n", ret);
+		return ret;
+	}
+
+	ret = mmcpstore_write_common(buf, size, offset, true);
+	if (ret < 0) {
+		pr_emerg("panic write failed: %zd\n", ret);
+		return ret;
+	}
+
+	if (mmcpstore_panic_wait_ready(card, NULL)) {
+		pr_emerg("card not ready after panic write\n");
+		return -EIO;
+	}
+
+	return ret;
+}
+
+/*
+ * Split "[/dev/]mmcblkXpY" into the disk name and partition number (-1 if
+ * @devname names a whole disk).
+ */
+static int mmcpstore_parse_devname(const char *devname, char *base,
+				   size_t base_size, int *partno)
+{
+	const char *p = devname;
+	const char *sep;
+	size_t len;
+	int n;
+
+	if (strstarts(p, MMC_PSTORE_DEV_PREFIX))
+		p += strlen(MMC_PSTORE_DEV_PREFIX);
+
+	len = strlen(p);
+	*partno = -1;
+
+	sep = strrchr(p, 'p');
+	if (sep && sep > p && isdigit(sep[-1]) && isdigit(sep[1]) &&
+	    !kstrtoint(sep + 1, 10, &n)) {
+		len = sep - p;
+		*partno = n;
+	}
+
+	if (len >= base_size)
+		return -ENAMETOOLONG;
+
+	memcpy(base, p, len);
+	base[len] = '\0';
+
+	return 0;
+}
+
+/*
+ * Find the partition in the gendisk rather than through /dev, which may not
+ * have the node yet when the card is probed. This also covers partitions
+ * numbered beyond the disk's minors, which get extended device numbers.
+ */
+static struct file *mmcpstore_open_bdev(struct gendisk *disk, int partno)
+{
+	struct block_device *part, *bdev;
+	struct file *file;
+	dev_t devt = 0;
+
+	rcu_read_lock();
+	part = xa_load(&disk->part_tbl, partno);
+	if (part)
+		devt = part->bd_dev;
+	rcu_read_unlock();
+	if (!devt)
+		return ERR_PTR(-ENODEV);
+
+	/* A holder makes the open exclusive, so no filesystem can claim it */
+	file = bdev_file_open_by_dev(devt, BLK_OPEN_READ | BLK_OPEN_WRITE,
+				     &mmcpstore_cxt, NULL);
+	if (IS_ERR(file))
+		return file;
+
+	/* An extended minor may have been reused since it was looked up */
+	bdev = file_bdev(file);
+	if (bdev->bd_disk != disk || bdev_partno(bdev) != partno) {
+		bdev_fput(file);
+		return ERR_PTR(-ENODEV);
+	}
+
+	return file;
+}
+
+static int mmcpstore_apply_sector_range(struct mmcpstore_context *cxt)
+{
+	sector_t sectors = cxt->size / MMC_PSTORE_SECTOR_SIZE;
+	u32 unit = cxt->gran / MMC_PSTORE_SECTOR_SIZE;
+
+	if (!part_sect_ofs && !part_sect_cnt)
+		return 0;
+
+	if (!part_sect_cnt || part_sect_ofs >= sectors ||
+	    part_sect_cnt > sectors - part_sect_ofs ||
+	    mmcpstore_mod(part_sect_ofs, unit) ||
+	    mmcpstore_mod(part_sect_cnt, unit)) {
+		pr_err("invalid sector range %lu+%lu for a %llu sector partition\n",
+		       part_sect_ofs, part_sect_cnt, (u64)sectors);
+		return -EINVAL;
+	}
+
+	cxt->start_sect += part_sect_ofs;
+	cxt->size = (sector_t)part_sect_cnt * MMC_PSTORE_SECTOR_SIZE;
+
+	return 0;
+}
+
+/* Caller holds mmcpstore_global_lock */
+static int mmcpstore_register(struct mmc_card *card, const char *devname,
+			      struct gendisk *disk, int partno)
+{
+	struct mmcpstore_context *cxt = &mmcpstore_cxt;
+	struct mmc_host *host = card->host;
+	struct pstore_blk_config conf = {};
+	struct block_device *bdev;
+	struct file *bdev_file;
+	int ret;
+
+	if (!(host->caps & MMC_CAP_NONREMOVABLE) || !mmc_card_mmc(card) ||
+	    !(host->caps & MMC_CAP_CMD23) || !mmc_card_can_cmd23(card) ||
+	    mmc_card_blk_no_cmd23(card) ||
+	    !host->ops->panic_prepare || !host->ops->panic_request ||
+	    !host->ops->panic_poll_completion || !host->ops->panic_complete) {
+		dev_info(&card->dev, "not usable for pstore\n");
+		return -EOPNOTSUPP;
+	}
+
+	/* Mapping a panic buffer behind an IOMMU takes locks */
+	if (device_iommu_mapped(mmc_dev(host))) {
+		dev_info(&card->dev, "not usable for pstore behind an IOMMU\n");
+		return -EOPNOTSUPP;
+	}
+
+	/* Partition 0 is the whole disk, which has the partition table */
+	if (partno <= 0)
+		return -EINVAL;
+
+	bdev_file = mmcpstore_open_bdev(disk, partno);
+	if (IS_ERR(bdev_file)) {
+		dev_warn(&card->dev, "cannot open %s for writing: %ld\n",
+			 devname, PTR_ERR(bdev_file));
+		return PTR_ERR(bdev_file);
+	}
+
+	bdev = file_bdev(bdev_file);
+	if (bdev_read_only(bdev)) {
+		dev_warn(&card->dev, "%s is read-only\n", devname);
+		ret = -EROFS;
+		goto err_bdev;
+	}
+
+	/* A panic write cannot resume the card or the host, so keep them active */
+	ret = pm_runtime_resume_and_get(&card->dev);
+	if (ret)
+		goto err_bdev;
+
+	/*
+	 * A host that does not use runtime PM, or that has not enabled it yet,
+	 * is active, but the reference has to stay for when it is enabled.
+	 */
+	pm_runtime_get_noresume(mmc_dev(host));
+	ret = pm_runtime_resume(mmc_dev(host));
+	if (ret < 0 && ret != -EACCES) {
+		pm_runtime_put_noidle(mmc_dev(host));
+		goto err_card_pm;
+	}
+	ret = 0;
+	cxt->host_pm_held = true;
+
+	cxt->card = card;
+	cxt->bdev_file = bdev_file;
+	get_device(&card->dev);
+	cxt->start_sect = bdev->bd_start_sect;
+	cxt->size = bdev_nr_bytes(bdev);
+	cxt->gran = max_t(unsigned int, bdev_logical_block_size(bdev),
+			  MMC_PSTORE_SECTOR_SIZE);
+
+	ret = mmcpstore_apply_sector_range(cxt);
+	if (ret)
+		goto err_card;
+
+	ret = pstore_blk_get_config(&conf);
+	if (ret)
+		goto err_card;
+
+	if (cxt->size < (u64)conf.kmsg_size + conf.pmsg_size +
+			conf.console_size + conf.ftrace_size) {
+		dev_err(&card->dev, "pstore area too small: %llu bytes\n",
+			(u64)cxt->size);
+		ret = -EINVAL;
+		goto err_card;
+	}
+
+	cxt->buffer = kmalloc(cxt->gran, GFP_KERNEL);
+	if (!cxt->buffer) {
+		ret = -ENOMEM;
+		goto err_card;
+	}
+
+	/*
+	 * The sizes, the reason, the name and the owner of the zones are set
+	 * by pstore_blk when the device is registered.
+	 */
+	memset(&cxt->dev, 0, sizeof(cxt->dev));
+	if (conf.kmsg_size)
+		cxt->dev.flags |= PSTORE_FLAGS_DMESG;
+	if (conf.pmsg_size)
+		cxt->dev.flags |= PSTORE_FLAGS_PMSG;
+	if (conf.console_size)
+		cxt->dev.flags |= PSTORE_FLAGS_CONSOLE;
+	if (conf.ftrace_size)
+		cxt->dev.flags |= PSTORE_FLAGS_FTRACE;
+
+	cxt->dev.zone.read = mmcpstore_read_zone;
+	cxt->dev.zone.write = mmcpstore_write;
+	cxt->dev.zone.panic_write = mmcpstore_panic_write;
+	/* total_size is an unsigned long, pstore_zone limits it further */
+	cxt->dev.zone.total_size = min_t(u64, cxt->size, ULONG_MAX);
+
+	/*
+	 * Registration triggers recovery reads, which need a ready context.
+	 * A system PM transition that is underway keeps the backend suspended
+	 * until it is over.
+	 */
+	WRITE_ONCE(cxt->state, mmcpstore_pm_busy ? MMCPSTORE_STATE_SUSPENDED :
+						   MMCPSTORE_STATE_READY);
+
+	ret = register_pstore_device(&cxt->dev);
+	if (ret) {
+		dev_err(&card->dev, "failed to register pstore device: %d\n", ret);
+		WRITE_ONCE(cxt->state, MMCPSTORE_STATE_UNREGISTERED);
+		kfree(cxt->buffer);
+		cxt->buffer = NULL;
+		goto err_card;
+	}
+
+	dev_info(&card->dev, "pstore on %s: %llu KB at sector %llu\n", devname,
+		 (u64)cxt->size / 1024, (u64)cxt->start_sect);
+
+	return 0;
+
+err_card:
+	put_device(&card->dev);
+	if (cxt->host_pm_held) {
+		pm_runtime_put(mmc_dev(host));
+		cxt->host_pm_held = false;
+	}
+err_card_pm:
+	pm_runtime_put(&card->dev);
+err_bdev:
+	bdev_fput(bdev_file);
+	cxt->bdev_file = NULL;
+	cxt->card = NULL;
+	return ret;
+}
+
+/* Caller holds mmcpstore_global_lock */
+static void mmcpstore_unregister_locked(void)
+{
+	struct mmcpstore_context *cxt = &mmcpstore_cxt;
+	struct file *bdev_file;
+
+	if (cxt->state == MMCPSTORE_STATE_UNREGISTERED)
+		return;
+
+	/* Flushes dirty zones, so the context must still be ready */
+	unregister_pstore_device(&cxt->dev);
+	WRITE_ONCE(cxt->state, MMCPSTORE_STATE_UNREGISTERED);
+
+	/* Wait for a writer that got in before the state change */
+	mutex_lock(&cxt->lock);
+	kfree(cxt->buffer);
+	cxt->buffer = NULL;
+	if (cxt->host_pm_held) {
+		pm_runtime_put(mmc_dev(cxt->card->host));
+		cxt->host_pm_held = false;
+	}
+	pm_runtime_put(&cxt->card->dev);
+	put_device(&cxt->card->dev);
+	bdev_file = cxt->bdev_file;
+	cxt->bdev_file = NULL;
+	cxt->card = NULL;
+	mutex_unlock(&cxt->lock);
+
+	/* Releases the exclusive claim, which has to be done synchronously */
+	bdev_fput(bdev_file);
+}
+
+static void mmcpstore_card_add(struct mmc_card *card, struct gendisk *disk)
+{
+	struct pstore_blk_config conf = {};
+	char base[MMC_PSTORE_DEVICE_NAME_SIZE];
+	int partno;
+
+	if (pstore_blk_get_config(&conf) || !conf.device[0])
+		return;
+
+	if (mmcpstore_parse_devname(conf.device, base, sizeof(base), &partno) ||
+	    strcmp(base, disk->disk_name))
+		return;
+
+	mutex_lock(&mmcpstore_global_lock);
+	if (!mmcpstore_exiting &&
+	    mmcpstore_cxt.state == MMCPSTORE_STATE_UNREGISTERED)
+		mmcpstore_register(card, conf.device, disk, partno);
+	mutex_unlock(&mmcpstore_global_lock);
+}
+
+static void mmcpstore_card_remove(struct mmc_card *card)
+{
+	mutex_lock(&mmcpstore_global_lock);
+	if (mmcpstore_cxt.card == card)
+		mmcpstore_unregister_locked();
+	mutex_unlock(&mmcpstore_global_lock);
+}
+
+static int mmcpstore_blk_notifier(struct notifier_block *nb,
+				  unsigned long event, void *data)
+{
+	struct mmc_blk_event_data *ev = data;
+
+	if (event == MMC_BLK_CARD_ADDED)
+		mmcpstore_card_add(ev->card, ev->disk);
+	else if (event == MMC_BLK_CARD_REMOVED)
+		mmcpstore_card_remove(ev->card);
+
+	return NOTIFY_OK;
+}
+
+static struct notifier_block mmcpstore_blk_nb = {
+	.notifier_call = mmcpstore_blk_notifier,
+};
+
+/*
+ * The card and the host controller are runtime suspended by a system
+ * suspend, and a panic write cannot resume them, so do that afterwards.
+ */
+static int mmcpstore_resume_devices(struct mmcpstore_context *cxt)
+{
+	int ret;
+
+	ret = pm_runtime_resume(&cxt->card->dev);
+	if (ret < 0)
+		return ret;
+
+	ret = pm_runtime_resume(mmc_dev(cxt->card->host));
+	/* A host that does not use runtime PM is always active */
+	if (ret < 0 && ret != -EACCES)
+		return ret;
+
+	return 0;
+}
+
+static int mmcpstore_pm_notifier(struct notifier_block *nb,
+				 unsigned long action, void *unused)
+{
+	struct mmcpstore_context *cxt = &mmcpstore_cxt;
+
+	mutex_lock(&mmcpstore_global_lock);
+	switch (action) {
+	case PM_SUSPEND_PREPARE:
+	case PM_HIBERNATION_PREPARE:
+	case PM_RESTORE_PREPARE:
+		mmcpstore_pm_busy = true;
+		if (cxt->state == MMCPSTORE_STATE_READY) {
+			WRITE_ONCE(cxt->state, MMCPSTORE_STATE_SUSPENDED);
+			/* Let I/O that was already admitted finish */
+			mutex_lock(&cxt->lock);
+			mutex_unlock(&cxt->lock);
+		}
+		break;
+	case PM_POST_SUSPEND:
+	case PM_POST_HIBERNATION:
+	case PM_POST_RESTORE:
+		mmcpstore_pm_busy = false;
+		/* The backend may have been registered after PM_*_PREPARE */
+		if (cxt->state != MMCPSTORE_STATE_UNREGISTERED) {
+			WRITE_ONCE(cxt->state, MMCPSTORE_STATE_SUSPENDED);
+			if (!mmcpstore_resume_devices(cxt))
+				WRITE_ONCE(cxt->state, MMCPSTORE_STATE_READY);
+		}
+		break;
+	}
+	mutex_unlock(&mmcpstore_global_lock);
+
+	return NOTIFY_OK;
+}
+
+static struct notifier_block mmcpstore_pm_nb = {
+	.notifier_call = mmcpstore_pm_notifier,
+	.priority = INT_MAX,
+};
+
+/* Avoids hanging at shutdown when printk.always_kmsg_dump=1 */
+static int mmcpstore_reboot_notifier(struct notifier_block *nb,
+				     unsigned long action, void *data)
+{
+	mutex_lock(&mmcpstore_global_lock);
+	mmcpstore_unregister_locked();
+	mutex_unlock(&mmcpstore_global_lock);
+
+	return NOTIFY_DONE;
+}
+
+static struct notifier_block mmcpstore_reboot_nb = {
+	.notifier_call = mmcpstore_reboot_notifier,
+};
+
+static int __init mmcpstore_init(void)
+{
+	int ret;
+
+	ret = register_reboot_notifier(&mmcpstore_reboot_nb);
+	if (ret)
+		return ret;
+
+	ret = register_pm_notifier(&mmcpstore_pm_nb);
+	if (ret)
+		goto err_reboot;
+
+	/* Cards that are already probed are reported before this returns */
+	ret = mmc_blk_register_notifier(&mmcpstore_blk_nb);
+	if (ret)
+		goto err_pm;
+
+	return 0;
+
+err_pm:
+	unregister_pm_notifier(&mmcpstore_pm_nb);
+err_reboot:
+	unregister_reboot_notifier(&mmcpstore_reboot_nb);
+	return ret;
+}
+
+static void __exit mmcpstore_exit(void)
+{
+	/*
+	 * Flush and unregister while the block notifier is still registered. A
+	 * card that is removed meanwhile waits in its REMOVED event for the
+	 * lock, so it stays bound to the block driver until the flush is done.
+	 */
+	mutex_lock(&mmcpstore_global_lock);
+	mmcpstore_exiting = true;
+	mmcpstore_unregister_locked();
+	mutex_unlock(&mmcpstore_global_lock);
+
+	mmc_blk_unregister_notifier(&mmcpstore_blk_nb);
+	unregister_pm_notifier(&mmcpstore_pm_nb);
+	unregister_reboot_notifier(&mmcpstore_reboot_nb);
+}
+
+module_init(mmcpstore_init);
+module_exit(mmcpstore_exit);
+
+MODULE_AUTHOR("Kamal Dasu <kamal.dasu@broadcom.com>");
+MODULE_DESCRIPTION("MMC pstore backend driver for non-removable cards (eMMC)");
+MODULE_LICENSE("GPL");
-- 
2.34.1

