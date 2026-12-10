Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796943906;
	b=y6kLUtrx3luK+Og6arWaxxHChnKvfmE1g5Xt/j1Y39MO/IV/tzhfo6o88O0/gUCzo6T+
	 EnpgY6RQAqNQXnG7eCRa6xOgla//EuEPAmz6gDpNCKPFh5Z06FbGlP3yTP5pnTHXe67Yo
	 r+1wHJWuukSi4z62noBjWBBbK1RtggjjHzw/7Ny77Sqq7YNrP/Urwkb3UIGNyLfss2pYK
	 8+Ro7MgYd41vG5dCPTgOZMiVHkLb5NL4pbIlJwG3JNZ8IrRm4JtKHGcm6NH0kzRTq+I30
	 4okv1aI7Fm/OAaKdiysC/8Nj3hiYQc2Ind8JkBODZ3G1ulQEDRj1EmaC25WoVz2bdsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796943906;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=Ynpw89hxsqFoRNKYGznpMNXcYGgwFmHqjyGtShKbjbI=;
	b=z0xgbJQTXXpvhtnwy+IxCn+C51+tXIVxSAGwsZi9t9cIQH+hYsNwBpEO6SpWuzrMKBJh
	 CXWRFUU7tSbBQawCLTFCqGWUJEdVuEDdRXfAzCTisn9KoSiC8zc4T7qnMrxD6C0UgoPC3
	 kVem6ZqJhHrm8HBYI0sppnnGZ8asONll7MfQPJtDAR7+58iN4HCNKOku776qCT6naoG/S
	 wIF7exbe3JDJK4OgR0JMytt3AzSqjK5juyvbb7bGBNvckEQdrqW7qy6IRuVvmnYehmPDS
	 06Dl2Y0fyOSBf/S3IyxX9Osndx3R2XCJyJ4AkY1Lzc9QOmTK0FJLle9oCQiIEh7wbfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=YL6NNqfK;
	arc=none smtp.remote-ip=209.85.210.225
Received: from mail-pf1-f225.google.com (mail-pf1-f225.google.com [209.85.210.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A3ED606A31A
	for <linux-mmc@vger.kernel.org>; Thu, 10 Dec 2026 23:05:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A3ED606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=YL6NNqfK
Received: by mail-pf1-f225.google.com with SMTP id d2e1a72fcca58-8dc85e3adb1so95261b3a.0
        for <linux-mmc@vger.kernel.org>; Thu, 10 Dec 2026 15:05:05 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796943905; x=1797548705;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:dkim-signature:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Ynpw89hxsqFoRNKYGznpMNXcYGgwFmHqjyGtShKbjbI=;
        b=FGZYMV8q3XwlzaSz6bBSoKCSh7weRkENZgqlH6ddJigx+LCr8rCKR6jW+PHDDI6ICF
         E93UROIyZpIUFy7e3TPsH5g7No+dTOfmleYFINL4+huEJRPN6M87204KckHkDfSs4xia
         6gTw8BgoZGfOU6fU5f9b+5W1hhMtNcBJGhhkxSyhHuB3Aq3h4qVnmh7Kl4xI4fsJxz97
         RMkcon669VWn+61bXLXV96vdooqkVWS03BFSSeK04WUl2MUbZE4u1R6XFTe2vmYkuKfa
         73VOSk7FnEmWroUnQ0sHk74MqmCi7LXRRvnz8N3n+cCMLvoY4+5ioD/QllV3AkEZu8fq
         v/VQ==
X-Gm-Message-State: AB4q+uFTitnj1Q+m5eCkaBkbSEitQZ7t8hvmIdgQVjKHjYE2rOwVBFvS
	+eXm7PrJttPja7ysrnBUF2eXC4A/gHieaeFe8apBq5vp6PrUZCUanBKVX/BSTLXNO7gfsfSe2fo
	jTPw5L6s43+36jItbCwXrHUKIYcLjkjAcOHg8CekRzXUZGlhAdKUSwx260q+6kLufeXhJchivEE
	lLAKuHrS6rX/pA8/EbqXXTSCreWjd6wHwEDO+w12kV1iWageFZ7j1HDmzfW3uOHPZxXMFYBWXpp
	UXc4Fkf/ju4
X-Gm-Gg: AZFdTZfE8JYZjDdG41Bu7mQVuvjSGbwzV7WKndWX675X6JqiQ57Zp394s3b5jJLLZqp
	F9s6MbpJPE6YIT3HV/3wKslELDuMHeimOfIembnqO8pft2SA+XyH0cthsqi1yej1vL9lNo48nEP
	dJ0xFpNdbqgCarPw6zFqCZJcYDLoMCDLahrcmqfUU8eDuW2aX0AQlrMu6jfnZ+D1UjrwVoKs5Yy
	sqZc0RZHgDsbq87jdyJJLY9VEAVWLUZNhxLX/SHMB7Chm0G0MfnXiLHfqOhaj4s4i+EXzmsH7Nm
	ffqFHgPkk5aq/1lKiIlpHipulXWV7+Nr8iZXjPhwQd5AdKgxmzI8K5dxrscIh8maK54Za9FtLoe
	/0S67bhTmiF1nmbypKswU3kIm2uo2CMPDcSxq11H3ORdfqA0VWtnmac9xPxntAAdio6lCY0ay1O
	/AR73m7tty/SpUJim2WF0MZQ6vg55kbpxIu6g=
X-Received: by 2002:a17:90b:568f:b0:3b8:23d1:bb48 with SMTP id 98e67ed59e1d1-3b8ba8818d6mr465932a91.49.1796943904741;
        Thu, 10 Dec 2026 15:05:04 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-125.dlp.protect.broadcom.com. [144.49.247.125])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b8beffc62fsm74444a91.3.2026.12.10.15.05.04
        for <linux-mmc@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 10 Dec 2026 15:05:04 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38531c1a566so613785eec.1
        for <linux-mmc@vger.kernel.org>; Thu, 10 Dec 2026 15:05:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796943903; x=1797548703; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ynpw89hxsqFoRNKYGznpMNXcYGgwFmHqjyGtShKbjbI=;
        b=YL6NNqfKZevrk1fBkb2Ex3KWr1+9noj+AtOgS3DThezO88ZL5JWbZJSdj1kY63uYXQ
         N7J8p+pdwXZmA1dpFuWJlv4Zaso6RpSSjpyi4e9Fc3azhx5kjF6vY3NKxRwtFsTD2TrJ
         i4zhCDo/p0wlHaht+k+GTgJAUeo+FBSHEWyjc=
X-Received: by 2002:a05:7301:410c:b0:386:9b72:274 with SMTP id 5a478bee46e88-389e3666941mr652075eec.39.1796943903172;
        Thu, 10 Dec 2026 15:05:03 -0800 (PST)
X-Received: by 2002:a05:7301:410c:b0:386:9b72:274 with SMTP id 5a478bee46e88-389e3666941mr652027eec.39.1796943902319;
        Thu, 10 Dec 2026 15:05:02 -0800 (PST)
Received: from mail.broadcom.net ([192.19.144.250])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e434677fsm895462eec.0.2026.12.10.15.05.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 15:05:01 -0800 (PST)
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
Subject: [PATCH v6 0/4] mmc: Add pstore backend for crash dump storage on eMMC
Date: Thu, 10 Dec 2026 18:04:53 -0500
Message-Id: <cover.1796941054.git.kamal.dasu@broadcom.com>
X-Mailer: git-send-email 2.34.1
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

This series adds mmcpstore, a pstore/zone backend that stores kernel
crash logs, console and pmsg data on a partition of a non-removable
eMMC, and that can write from panic().

Problem and why a dedicated backend (Adrian's questions on v5)

pstore_blk can attach to an mmc block device, but it has no panic_write
and its write path returns -EBUSY once interrupts are disabled, so
nothing is saved when the system panics. A panic write cannot go
through the block layer either: it sleeps, and a stopped CPU may hold
the locks it needs. A backend therefore has to build its own requests
and complete them by polling, with the other CPUs stopped, which needs
help from the host driver. That is why this is split into core panic
host ops, an SDHCI implementation, and the backend.

How the obstacles Adrian listed are handled:
- Device in use: normal-context I/O uses mmc_get_card() and
  mmc_wait_for_req(). The panic path force-claims the host with
  mmc_panic_claim_host() without taking host->lock, which a stopped CPU
  may hold, and ->panic_prepare() gives an in-flight request a bounded
  time to finish before the controller is reset.
- Device and controller runtime suspended: neither can be resumed from
  panic context, so the driver holds a runtime PM reference on the card
  and on the host controller while it is registered, and a panic write
  is skipped if either is suspended anyway. mmc_panic_claim_host()
  refuses a runtime suspended host.
- System power management transition: writes are blocked between
  PM_*_PREPARE and PM_POST_*, after waiting for I/O that was already
  admitted.
- Switching partitions: the user area is selected through the block
  driver, so that its record of the current partition stays correct. The
  driver keeps the partition open, so it cannot be deleted or claimed
  by a filesystem underneath it.
- Command queue: normal requests disable the command queue engine for
  the access and enable it again afterwards. The panic path leaves the
  card's command queue mode before it writes.
- Tuning and retune: mmc_panic_claim_host() clears the retune state, so
  that mmc_start_request() cannot start a retune. The LED is detached
  as well, as triggering it may take locks.
- Reset, recovery, or a panic that originates in the mmc subsystem: this
  is best effort only. ->panic_prepare() reinitialises host->lock if it
  is held and resets the CMD and DATA lines, but a controller that is
  wedged may still fail the write.
- Operational state afterwards: normal-context requests restore the
  command queue. After a panic write the card is left with the
  command queue off and the user area selected, as the system is about
  to reboot.

Only non-removable cards on hosts that implement the panic ops are
supported, which currently means SDHCI controllers using ADMA and
auto-CMD23.

Changes in v6:
- Patch 1: mmc_panic_claim_host() refuses a host that is runtime
  suspended, as the runtime PM status is checked instead of
  pm_runtime_active(), which is true when runtime PM is disabled. It
  detaches the LED, clears the retune state and does not claim the host
  if ->panic_prepare() fails.
- Patch 2: ->panic_prepare() masks the interrupt signal so that
  sdhci_irq() cannot run while the request is polled, and goes through
  ->reset to reset the CMD and DATA lines. The poll resets the lines
  after an error or timeout, and does not wait for DATA_END on a
  command with a busy response but no data when
  SDHCI_QUIRK_NO_BUSY_IRQ is set. The DMA mapping is released on
  completion.
- Patch 3: replaces the mmc_blk_get_card_by_name() lookup helper with a
  card event notifier, which reports MMC_BLK_CARD_ADDED and
  MMC_BLK_CARD_REMOVED, so that a backend cannot miss a removal or use a
  card whose probe failed. The lifetime of the notifier data is
  documented.
- Patch 4: reworked on top of the notifier instead of the builtin
  probe/remove hooks and the lookup by name. It can be built in or as a
  module, takes runtime PM references on the card and the host
  controller, keeps the partition open, checks the card status after
  switches and writes, drains admitted I/O around system PM
  transitions, and unregisters at reboot.
- Several of the changes above address issues found by Sashiko AI
  review.

Previous submissions and related work:
  RFC v1: https://lore.kernel.org/linux-mmc/20221216212738.7928-1-kdasu.kdev@gmail.com/
  RFC v2: https://lore.kernel.org/linux-mmc/20221222185948.12717-1-kdasu.kdev@gmail.com/
  v3: https://lore.kernel.org/linux-mmc/20260319185705.1516950-1-kamal.dasu@broadcom.com/
  v4: https://lore.kernel.org/linux-mmc/20260320203249.1965044-1-kamal.dasu@broadcom.com/
  v5: https://lore.kernel.org/linux-mmc/20260422205053.3392395-1-kamal.dasu@broadcom.com/
  Marvell MMC pstore attempt (2020):
    https://lore.kernel.org/linux-mmc/20201207115753.21728-1-bbudiredla@marvell.com/
  pstore/blk documentation:
    https://www.kernel.org/doc/html/latest/admin-guide/pstore-blk.html

Kamal Dasu (4):
  mmc: core: Add panic-context host operations for pstore backends
  mmc: sdhci: Implement panic-context write support
  mmc: block: Add a card event notifier
  mmc: core: Add MMC pstore backend driver

 MAINTAINERS                  |   6 +
 drivers/mmc/core/Kconfig     |  17 +
 drivers/mmc/core/Makefile    |   1 +
 drivers/mmc/core/block.c     |  98 +++++
 drivers/mmc/core/block.h     |  27 ++
 drivers/mmc/core/core.c      |  47 ++
 drivers/mmc/core/mmcpstore.c | 818 +++++++++++++++++++++++++++++++++++
 drivers/mmc/host/sdhci.c     | 163 ++++++-
 drivers/mmc/host/sdhci.h     |   6 +
 include/linux/mmc/host.h     |  29 ++
 10 files changed, 1211 insertions(+), 1 deletion(-)
 create mode 100644 drivers/mmc/core/mmcpstore.c

-- 
2.34.1

