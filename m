Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796943914;
	b=gwoR/Rqt4Az6CoyTx2JQASgxshOANo3LnYQiRSsQvo1GLG/ZGbmvvudOWfGP8apBrB0o
	 Qkqpf9eAdev/ruxJjfYBLPOPKQpoKuTQwDG3XvO9gXw1Wn9Pn/eiaKrwZKRS/6EZpYB0q
	 BUnWthrGwAmuDe7hfEaKGG3WPIC4TWnW6FfcWxTgc7QRYtpahuf1gD/UrvSQ8t+6HHshq
	 DKqldo57RsAOebPhW+7t2Pw2sISWmpsICKbdk5Tsj2Vm6We4pE8k6KgGxO9klzLEX/sec
	 mCj43bJq/Z34UjaY2rhNOBi9+CHP5gqkR4HjawQm3ra6uDi+FeOlVb6piawok75GARw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796943914;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=Qw/aZdN0p9j1rVFGqkpDhaY+/GuhB8MgGpefduqZgcM=;
	b=UXf71QQuwbRg7wOVEsqHikFNhjPMORq27gqub7MUSrQJwmbk/d0VmBdQcH3JZ4Gmq3cG
	 VBNV38KP0j6nVlWH9NJTpkfHRTes9qltCsRFCc+8dXJ8jreAbWz3G9ils6fESEdvLw79Q
	 V91BmLvWlWya6q60Htd8S+av79PeagKcMHt50IuxXUPGvVx5vuhh9kwa21ypBdf2waaOZ
	 pQCKTUeZE9UMAb65dv8ENGRghMLU1mgJfTR4P5KunRIcQ67WXj0mCFW32m9OMxlzaIdpi
	 IHtY/ofyymROezKuVKeC/Be54USjoAvlz4/CEIgFvWYdAgBjGhd9bdzt6YgklNqpqtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=TdIeGgwK;
	arc=none smtp.remote-ip=209.85.210.225
Received: from mail-pf1-f225.google.com (mail-pf1-f225.google.com [209.85.210.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E518606A692
	for <linux-mmc@vger.kernel.org>; Thu, 10 Dec 2026 23:05:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E518606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=TdIeGgwK
Received: by mail-pf1-f225.google.com with SMTP id d2e1a72fcca58-8e0efd1bd5aso16456b3a.3
        for <linux-mmc@vger.kernel.org>; Thu, 10 Dec 2026 15:05:13 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796943913; x=1797548713;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Qw/aZdN0p9j1rVFGqkpDhaY+/GuhB8MgGpefduqZgcM=;
        b=w8upJ4OfqbabMZ7jIRJyv81wr5FC/sU+LwV3qY/j1yClqTntuzSTEDWHICHf4wqgP9
         Y+9IDk5MUB5Owv0VCqsq7HNLHTy1Xtxxig/Fq6ut2m5TQW0X7VILRnXYvLp0PyrM7V+2
         tNKVpCj5lHHInOfQEQ1IZWq7f1b8y3OQK2nMn6cxt5UuguZFRioKjY1A5EyKCuIxyw9U
         c4AibYvcbQ7V0QmvKJuLpq3V67PfYBGlWihCJE+GLkodmoAllaYJMKK7oiZsmt/gHZW4
         UzYHtEdIsIevknlQp+dWQBcSUOiZvmTPSglgqUBHPhoL+Yq6D0EwvgBmB4D1vXabOxid
         uK4Q==
X-Gm-Message-State: AB4q+uFrOTanl/3v4uqS/kbBKZNWQrIZ0a+At3XOY+ed9wLcxLehtdXj
	/CCw7/13tcy/SQPtbTpeIi2Twy/3mjCO+XivUBZo1lP5TMQFHKZOFw9HNvADAGJvcDzRP6DtJbH
	vL2qLhIRXfWVjo1qCdgipN3N2Y2ShWf7Z7H1o94yEvvi2KwMgeC0G+1fBbJfz2BQYEAjKbTQjOi
	oSdu7RPNFqmR6KCwOLpx0kW8y/D/riXh/ui5SgmbVbhvsDFJi/z4twsLOkQ3PmzVXdFHuitMHEH
	yZB+Jgwe0q4
X-Gm-Gg: AZFdTZep+k12oMvhXIyK2sasILf5Ywh1kj4qxQE0vatEhy000i028aoKW9ulEIYIe+L
	wrz0le/sgQU76/IgwNNaeec6QMdQSAyNv+FtfmD+qDoec/smfv5js/22eAvSwl41f0KgnjC2l78
	OaFdnblX7o7WnG0WkBhN/poxoC238FqBBNy7ZUx7sU/aPff6YpBxrF+rydDRe6Mpq/T6bzz1liv
	7PyeQCXtBLL1lJI/zk92//WJbrhA20LbkvaTG+bjDnCmvnuPx1gC6dyVHWwa86Nh3gchTmA9XDP
	WC5IAdTc+6yb5iSiSXUtHCrhb5wixTlPTYt7/6JKvvk5sloFt13A6YUWDci3yS9N0HPln+XYXU5
	Zk5t7fg9aKgKYdfBD9KRcuz9I2Ep8aCTSx//ESy6zKYPr/6hbk8SSvRs4bRszyu/KpQPQaOf5Pl
	5Muzgoh2GwV76RJ3TpyWlKHLlrgtU8ydpPDSU=
X-Received: by 2002:a17:90b:3bce:b0:3b8:a67d:ba5f with SMTP id 98e67ed59e1d1-3b8ba6e1024mr379209a91.15.1796943912708;
        Thu, 10 Dec 2026 15:05:12 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-125.dlp.protect.broadcom.com. [144.49.247.125])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b8beffc6a0sm76687a91.4.2026.12.10.15.05.12
        for <linux-mmc@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 10 Dec 2026 15:05:12 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-386a0f79047so76727eec.1
        for <linux-mmc@vger.kernel.org>; Thu, 10 Dec 2026 15:05:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796943911; x=1797548711; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Qw/aZdN0p9j1rVFGqkpDhaY+/GuhB8MgGpefduqZgcM=;
        b=TdIeGgwKMgtOnRnDYLIcc/8OhzBy1eCycObqA1+7iolKVlHQlDQKldXHOw3SL9aOJQ
         DE43fpazgohBQcXg9Y+my/cDM3PZ7FNquUX/2PIutN9S/hjepz4GDUKtUsIVdCOc04vy
         0uAdKK+GbyE8A2qg/Sq62MPVhMlVCRCp1TPyM=
X-Received: by 2002:a05:7300:b90b:b0:386:b5ce:4627 with SMTP id 5a478bee46e88-389e3683e07mr610741eec.30.1796943910732;
        Thu, 10 Dec 2026 15:05:10 -0800 (PST)
X-Received: by 2002:a05:7300:b90b:b0:386:b5ce:4627 with SMTP id 5a478bee46e88-389e3683e07mr610687eec.30.1796943909662;
        Thu, 10 Dec 2026 15:05:09 -0800 (PST)
Received: from mail.broadcom.net ([192.19.144.250])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e434677fsm895462eec.0.2026.12.10.15.05.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 15:05:09 -0800 (PST)
From: Kamal Dasu <kamal.dasu@broadcom.com>
To: linux-mmc@vger.kernel.org,
	Ulf Hansson <ulfh@kernel.org>
Cc: Kamal Dasu <kamal.dasu@broadcom.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Kees Cook <kees@kernel.org>,
	Tony Luck <tony.luck@intel.com>,
	"Guilherme G . Piccoli" <gpiccoli@igalia.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH v6 4/4] mmc: core: Add MMC pstore backend driver
Date: Thu, 10 Dec 2026 18:04:57 -0500
Message-Id: <fd67a93e58b61e8e3129d5e7d743e7b471918290.1796941054.git.kamal.dasu@broadcom.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1796941054.git.kamal.dasu@broadcom.com>
References: <cover.1796941054.git.kamal.dasu@broadcom.com>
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

Add mmcpstore, a pstore/zone backend that stores kernel crash logs,
console and pmsg data on a partition of a non-removable eMMC.

pstore_blk can attach to an mmc block device, but it has no
panic_write and its write path returns -EBUSY once interrupts are
disabled, so nothing is saved from panic(). mmcpstore provides
panic_write and builds its own requests instead of going through the
block layer.

Reads and writes in normal context, such as recovery, pmsg and
console, use mmc_get_card() and mmc_wait_for_req(). They disable the
command queue engine and switch to the user area through the block
driver for the access, so its record of the current partition stays
correct. Partial blocks at either end of a transfer go through a
one-block bounce buffer, and the rest is transferred directly. Writes
use CMD23 with forced programming so that they bypass the eMMC cache.
A write from atomic context returns -EBUSY, so that pstore_zone retries
it from its workqueue.

Panic writes claim the host with mmc_panic_claim_host(), leave the
card's command queue mode, select the user area if needed, checking
the card's status after each switch, and poll for completion through
the host's panic ops. Neither the card nor the host can be resumed from
there, so the driver holds a runtime PM reference on the card and on
the host controller while it is registered. A panic write is skipped if
either is suspended anyway. The driver also keeps the partition open
while it is registered, so the partition cannot be deleted or claimed
by a filesystem underneath it. The card is left with the
command queue off and the user area selected, as the system is about
to reboot.

The driver can be built in or as a module. It learns about the card
from the MMC_BLK_CARD_ADDED event, which a module also gets for cards
that were probed before it loaded, and unregisters on
MMC_BLK_CARD_REMOVED. It holds a reference on the card while it is
registered. It only supports non-removable cards on hosts that
implement the panic ops, which currently means SDHCI controllers using
ADMA and auto-CMD23. Writes are blocked between PM_*_PREPARE and
PM_POST_*, after waiting for I/O that was already admitted, and the
backend is unregistered at reboot so that printk.always_kmsg_dump does
not hang the shutdown.

Example, built in, on the kernel command line:

  pstore_blk.blkdev=/dev/mmcblk1p5 pstore_blk.kmsg_size=64 \
      pstore_blk.pmsg_size=32

Example, as modules:

  modprobe pstore_blk blkdev=/dev/mmcblk1p5 kmsg_size=64 pmsg_size=32
  modprobe mmcpstore

sector_offset= and sector_count= select a range within the partition.
After a panic and reboot the dump is available with:

  mount -t pstore pstore /sys/fs/pstore

Signed-off-by: Kamal Dasu <kamal.dasu@broadcom.com>
---
 MAINTAINERS                  |   6 +
 drivers/mmc/core/Kconfig     |  17 +
 drivers/mmc/core/Makefile    |   1 +
 drivers/mmc/core/mmcpstore.c | 818 +++++++++++++++++++++++++++++++++++
 4 files changed, 842 insertions(+)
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
index 000000000000..d2a79ee99509
--- /dev/null
+++ b/drivers/mmc/core/mmcpstore.c
@@ -0,0 +1,818 @@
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
+#include <linux/kernel.h>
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
+	enum mmcpstore_state state;
+};
+
+static struct mmcpstore_context mmcpstore_cxt = {
+	.lock = __MUTEX_INITIALIZER(mmcpstore_cxt.lock),
+};
+
+static DEFINE_MUTEX(mmcpstore_global_lock);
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
+	return 0;
+}
+
+static int mmcpstore_panic_run(struct mmc_host *host, struct mmc_request *mrq)
+{
+	int ret;
+
+	mrq->done = NULL;
+	ret = mmc_start_request(host, mrq);
+	if (ret)
+		return ret;
+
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
+			return (cmd.resp[0] & (R1_ERROR | R1_CC_ERROR)) ?
+				-EIO : 0;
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
+	/* Forced programming (bit 24) makes writes bypass the eMMC cache */
+	sbc->opcode = MMC_SET_BLOCK_COUNT;
+	sbc->arg = blocks | (write ? BIT(24) : 0);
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
+static int mmcpstore_request_panic(struct mmcpstore_context *cxt,
+				   struct mmc_request *mrq)
+{
+	struct mmc_card *card = cxt->card;
+	u8 config = card->ext_csd.part_config & ~EXT_CSD_PART_CONFIG_ACC_MASK;
+	int ret;
+
+	if (card->ext_csd.cmdq_en) {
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
+	return mmcpstore_panic_run(card->host, mrq);
+}
+
+static int mmcpstore_request_normal(struct mmcpstore_context *cxt,
+				    struct mmc_request *mrq)
+{
+	struct mmc_card *card = cxt->card;
+	bool cqe_disabled = false;
+	int ret = 0;
+
+	mmc_get_card(card, NULL);
+
+	if (card->ext_csd.cmdq_en) {
+		ret = mmc_cmdq_disable(card);
+		if (ret)
+			goto put_card;
+		cqe_disabled = true;
+		card->reenable_cmdq = true;
+	}
+
+	ret = mmc_blk_select_user_area(card);
+	if (!ret) {
+		mmc_wait_for_req(card->host, mrq);
+		ret = mmcpstore_request_error(mrq);
+	}
+
+	if (cqe_disabled && !card->ext_csd.cmdq_en && mmc_cmdq_enable(card))
+		pr_err("failed to re-enable the command queue\n");
+put_card:
+	mmc_put_card(card, NULL);
+	return ret;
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
+ * Transfers an arbitrary range: a partial block at each end through the
+ * bounce buffer, and the whole blocks in between directly.
+ */
+static int mmcpstore_rw(struct mmcpstore_context *cxt, char *buf, size_t size,
+			loff_t offset, bool write, bool panic)
+{
+	loff_t end = offset + size;
+	size_t head = offset % cxt->gran;
+	size_t tail;
+	size_t done = 0;
+	int ret;
+
+	if (end > cxt->size)
+		return -EINVAL;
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
+		ret = mmcpstore_do_request(cxt, buf + done, size - done - tail,
+					   (offset + done) / MMC_PSTORE_SECTOR_SIZE,
+					   write, panic);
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
+	if (!pm_runtime_active(&card->dev)) {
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
+	struct block_device *part;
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
+	return bdev_file_open_by_dev(devt, BLK_OPEN_READ | BLK_OPEN_WRITE,
+				     NULL, NULL);
+}
+
+static int mmcpstore_apply_sector_range(struct mmcpstore_context *cxt)
+{
+	sector_t sectors = cxt->size / MMC_PSTORE_SECTOR_SIZE;
+	sector_t unit = cxt->gran / MMC_PSTORE_SECTOR_SIZE;
+
+	if (!part_sect_ofs && !part_sect_cnt)
+		return 0;
+
+	if (!part_sect_cnt || part_sect_ofs >= sectors ||
+	    part_sect_cnt > sectors - part_sect_ofs ||
+	    part_sect_ofs % unit || part_sect_cnt % unit) {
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
+	struct pstore_blk_config conf = {};
+	struct block_device *bdev;
+	struct file *bdev_file;
+	int ret;
+
+	if (!(card->host->caps & MMC_CAP_NONREMOVABLE) || !mmc_card_mmc(card) ||
+	    !(card->host->caps & MMC_CAP_CMD23) ||
+	    !card->host->ops->panic_prepare ||
+	    !card->host->ops->panic_poll_completion ||
+	    !card->host->ops->panic_complete) {
+		dev_info(&card->dev, "not usable for pstore\n");
+		return -EOPNOTSUPP;
+	}
+
+	if (partno < 0)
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
+	cxt->card = card;
+	cxt->bdev_file = bdev_file;
+	get_device(&card->dev);
+	/* A panic write cannot resume the card or the host, so keep them active */
+	pm_runtime_get_sync(&card->dev);
+	pm_runtime_get_sync(mmc_dev(card->host));
+	cxt->start_sect = bdev->bd_start_sect;
+	cxt->size = bdev_nr_bytes(bdev);
+	cxt->gran = max_t(unsigned int, bdev_logical_block_size(bdev),
+			  MMC_PSTORE_SECTOR_SIZE);
+
+	ret = mmcpstore_apply_sector_range(cxt);
+	if (ret)
+		goto err_card;
+
+	strscpy(conf.device, devname, sizeof(conf.device));
+	conf.max_reason = KMSG_DUMP_PANIC;
+	ret = pstore_blk_get_config(&conf);
+	if (ret)
+		goto err_card;
+
+	if (cxt->size < conf.kmsg_size + conf.pmsg_size + conf.console_size +
+			conf.ftrace_size) {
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
+	cxt->dev.zone.total_size = cxt->size;
+	cxt->dev.zone.kmsg_size = conf.kmsg_size;
+	cxt->dev.zone.pmsg_size = conf.pmsg_size;
+	cxt->dev.zone.console_size = conf.console_size;
+	cxt->dev.zone.ftrace_size = conf.ftrace_size;
+	cxt->dev.zone.max_reason = conf.max_reason;
+	cxt->dev.zone.name = "mmcpstore";
+	cxt->dev.zone.owner = THIS_MODULE;
+
+	/* Registration triggers recovery reads, which need a ready context */
+	WRITE_ONCE(cxt->state, MMCPSTORE_STATE_READY);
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
+	pm_runtime_put(mmc_dev(card->host));
+	pm_runtime_put(&card->dev);
+	put_device(&card->dev);
+	fput(cxt->bdev_file);
+	cxt->bdev_file = NULL;
+	cxt->card = NULL;
+	return ret;
+}
+
+/* Caller holds mmcpstore_global_lock */
+static void mmcpstore_unregister_locked(void)
+{
+	struct mmcpstore_context *cxt = &mmcpstore_cxt;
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
+	pm_runtime_put(mmc_dev(cxt->card->host));
+	pm_runtime_put(&cxt->card->dev);
+	put_device(&cxt->card->dev);
+	fput(cxt->bdev_file);
+	cxt->bdev_file = NULL;
+	cxt->card = NULL;
+	mutex_unlock(&cxt->lock);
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
+	if (mmcpstore_cxt.state == MMCPSTORE_STATE_UNREGISTERED)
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
+		if (cxt->state == MMCPSTORE_STATE_SUSPENDED)
+			WRITE_ONCE(cxt->state, MMCPSTORE_STATE_READY);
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
+	mmc_blk_unregister_notifier(&mmcpstore_blk_nb);
+	unregister_pm_notifier(&mmcpstore_pm_nb);
+	unregister_reboot_notifier(&mmcpstore_reboot_nb);
+
+	mutex_lock(&mmcpstore_global_lock);
+	mmcpstore_unregister_locked();
+	mutex_unlock(&mmcpstore_global_lock);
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

