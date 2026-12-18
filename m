Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797626634;
	b=gv2lolPciY+1FFeoWf0MWc3xhJhwDpd+RCek8YMszmy0m2LOjyTWySTKj5o/tMOs+ftb
	 9Kui5MZld0D06Fzw6Pob0iR43OPleZNIq38S3QL6dxx2rbK8cHmlkLfDS7Gl2Bf392LOB
	 qb5h1qR6mBgbbXFQsdGIznujeqQQP+i15NhZNBMDsguvvIcm4Mwsbn4Iz/9baq7thjsea
	 U1U1koAfayd+hQeo9KLqaLL1gwc9/Wr3iZ0XHK7zHJO8C/BQUDxWzQi4Du93QQjSqmVaF
	 3Jy2w5hS0P8XdHvQZ2lV5od0no3VRQI4R1XOhcMgNkmJXcpaBr6s3/+lcd3LtcArZOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797626634;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=jvYmkVAdJMAu2r2WGFTSAspNKXEidNF/eZc5ZUaexRw=;
	b=Wh8s/2r1oU5uCcvV2c7S21B4dHP7AY1Gr6J+k0WGlm6wJMAKCdjqgZxM2dR56kCUQtJR
	 B/fnDACV8myR3+k/pdI8p7MEfYLZwoOZZzqQO3CrrshWklCJyoG091EFMZa+OOU2vcO0N
	 zELz/aMuBEzQddByXQ702RY7vJC1rethN+z7Tty0GIr4V4KUAn54pafGLx/FApozCSyK7
	 nDATHWqunJQA3vSBW/j3HhaG33SQ4AJ8CLLF/95i3VxlosVeMsnbQ4mtuo8FdYmTGE4rT
	 kFRV9x53Uzv6L+3ftP2PV+sC6bMB4k29ybixgrmIE4K4vIrEEnICPg8emxM5inYbYeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=L682pwSU;
	arc=none smtp.remote-ip=209.85.216.100
Received: from mail-pj1-f100.google.com (mail-pj1-f100.google.com [209.85.216.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA7A7606A337
	for <linux-mmc@vger.kernel.org>; Fri, 18 Dec 2026 20:43:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA7A7606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=L682pwSU
Received: by mail-pj1-f100.google.com with SMTP id 98e67ed59e1d1-3b95ca1837dso1077501a91.3
        for <linux-mmc@vger.kernel.org>; Fri, 18 Dec 2026 12:43:53 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797626633; x=1798231433;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:dkim-signature:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=jvYmkVAdJMAu2r2WGFTSAspNKXEidNF/eZc5ZUaexRw=;
        b=001FCUlh/nOh+dgQ1Knt0vJimyjKsGcVypG+uZHZk/wzbuxc8DBnGNS500IeOJWeSm
         hXDQGC4AOg7c7kCIQFwcDDvKOPqKBFYHU41zR3nHjpxW1rIFaEkEFgUyPH8OPwjsbq4i
         EnKB/uYrJQJth+5E67CZk2Qv/f6hnSjvUk2JtVMmAwF7BEFLsRfngVygMzHkB7oQ25nw
         pUIsD9KXy1pYjuN2qKnppfxmAqbSPzfh2qizVbBUJCudYm6qLGllwYBHyAhFmT94KF12
         XG2ofYNmR3oQ7QRjdVE89nr1QJja0qKO0W7QrTUFwb1nxOELXZ9bBrj/MlgPL2NaTtsv
         2mCg==
X-Gm-Message-State: AB4q+uE8gdC51oTpR/O3CNnNeMqsO3baIX0lOSjrRjIUHlorK9oBvzCC
	Qje+oC7X/kWJTC8j1Z2n1pKWzWplJU0EC1W8EQOhj8KdnSRNUxmdmbLJU0mID+Vg2gMHOldSC9K
	hcOPAXqPch14yrGV5VpVLhaR5YRsC0lW5AOcb2+sC/dituuZbxxft3G6qzEtwaU0o9W9I9aVk+e
	qogV/8oAB0iqNdmih8uM6F4uhTPSczRPo3kNNHS82raEZnl9uvlbG+hKeNoUbfi09HvX6f7kEb7
	4SPqHfGB8MI
X-Gm-Gg: AZFdTZeQUXYbW+FFa/9VBZsYU2E5yphd5X7biGbm8pVIlgjcBfOTYx+FpPu7uUyfPSp
	5DfcWYOAAuZbmou8Q02fMXgVRnCFFIpqYue1uSswJCc4/Iwa4v+9WqI+JXjbO+dV2tIBCUTDgN5
	qghbF8GtY1h480reXWBvw7caT/KbKiCjNPGM6mejEJyKu/MjP629QSYXieDO1Cuq+q2OI/8/s/F
	Z7CWyEuiWVHanLVNn4xlHV0bzM9f6n6tA7Dn/p6K70jZ2OM8WSXwm9h0mj9RbhOzmOTcOdVNfNK
	XzTzWWbdu1MbxJo1TVYoMXVFO01HtEsoG9Qcs5tHnatkkOPX+Ih864/XfS3X28CUL83RraQXuMD
	3a8oSHO/83002KEWoBLbwlpT6HHlnVTuwjRkYp6NokiEiLhcXX0YcCwOi0nUsnIy5d9yllRDt4y
	+NcUwOVUIld5uL0WstXr5fIHBNubMC3HIX3EoDDd1e3lY=
X-Received: by 2002:a17:90b:3143:b0:3b5:35eb:5e88 with SMTP id 98e67ed59e1d1-3b9702026e7mr5159823a91.27.1797626633077;
        Fri, 18 Dec 2026 12:43:53 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-94.dlp.protect.broadcom.com. [144.49.247.94])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b98939993csm788925a91.0.2026.12.18.12.43.52
        for <linux-mmc@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Fri, 18 Dec 2026 12:43:53 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b6202bd4a2so5291009c88.0
        for <linux-mmc@vger.kernel.org>; Fri, 18 Dec 2026 12:43:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797626631; x=1798231431; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jvYmkVAdJMAu2r2WGFTSAspNKXEidNF/eZc5ZUaexRw=;
        b=L682pwSUTYKjGMMYNEq/J/cNFtVewJ/0pezNts76Qa6sDeakZ49w6gQMZLc69WamDa
         w9gs32ifG0IVE76w20rEXdHvrIIc7VSJhRusxa8CEsBUw25bKioY7cGIOHUROHXZpyJZ
         CaNG464PvMuoW/S0s5eE998Ip4eZ6F+LzxBHM=
X-Received: by 2002:a05:7022:b14f:20b0:1b5:d483:8351 with SMTP id a92af1059eb24-1bc0acc8857mr6890621c88.14.1797626631001;
        Fri, 18 Dec 2026 12:43:51 -0800 (PST)
X-Received: by 2002:a05:7022:b14f:20b0:1b5:d483:8351 with SMTP id a92af1059eb24-1bc0acc8857mr6890579c88.14.1797626630143;
        Fri, 18 Dec 2026 12:43:50 -0800 (PST)
Received: from mail.broadcom.net ([192.19.144.250])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1bf3f4d4bf2sm6803093c88.13.2026.12.18.12.43.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 12:43:49 -0800 (PST)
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
Subject: [PATCH v8 0/6] mmc: Add pstore backend for crash dump storage on eMMC
Date: Fri, 18 Dec 2026 15:43:34 -0500
Message-Id: <20261218204340.226441-1-kamal.dasu@broadcom.com>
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
eMMC, and can write from panic().

A panic write cannot use the block layer, as it sleeps and a stopped CPU
may hold the locks it needs. The backend therefore builds its own
requests and completes them by polling, with help from the host driver:
patch 1 adds the panic host ops, patch 2 implements them for SDHCI,
patch 3 for CQHCI, patch 4 allows them in sdhci-brcmstb, patch 5 adds a
card event notifier to the block driver and patch 6 is the backend.
Hosts that do not implement the ops, or use the command queue without a
->panic_disable(), are refused at registration.

Changes in v8 (addressing v7 review):
- SDHCI panic ops are opt-in: a driver sets sdhci_host->panic_write, as
  its register accessors, reset and CQE code must not take locks or read
  the time. sdhci-brcmstb does (patch 4). Hosts with quirks the panic
  path does not handle are refused.
- CQHCI: cqhci_panic_off() needs the host's ->panic_disable(), halts
  from the CQHCI_HALT bit and waits up to 500 ms for it. It also handles
  tasks that are still queued while a recovery is in progress.
- SDHCI: the controller is put back in legacy mode (default IRQs, no
  tuning) in ->panic_prepare(), a request that falls back to PIO fails,
  a controller that does not reset is marked dead and its DMA buffer is
  left mapped, and a poll timeout is no longer reported as success.
- Core: mmc_panic_claim_host() rejects a gated clock, a removed card and
  a host that is tuning, and keeps panic_cqe_tasks across retries.
- Backend: CMDQ is disabled after the user area is selected, write
  errors are picked up after programming, the card is quiesced before a
  panic write, forced programming needs eMMC 4.5, the partition is
  verified after opening and checked against its live size, and the host
  runtime PM reference is kept when runtime PM is not enabled yet.
- Known limitation: the DMA mapping is still done in panic context, so
  hosts behind an IOMMU are refused and hosts that need SWIOTLB bouncing
  are not supported.

Tested on an arm64 STB board (sdhci-brcmstb, eMMC) with the command
queue engine on and off: kmsg panic dump (sysrq crash) and pmsg recovered
after reboot, also after an S3 suspend/resume cycle.

Kamal Dasu (6):
  mmc: core: Add panic-context host operations for pstore backends
  mmc: sdhci: Implement panic-context write support
  mmc: cqhci: Add panic-context CQE off
  mmc: sdhci-brcmstb: Switch off the CQE for panic writes
  mmc: block: Add a card event notifier
  mmc: core: Add MMC pstore backend driver

 MAINTAINERS                      |    6 +
 drivers/mmc/core/Kconfig         |   17 +
 drivers/mmc/core/Makefile        |    1 +
 drivers/mmc/core/block.c         |  108 +++
 drivers/mmc/core/block.h         |   29 +
 drivers/mmc/core/core.c          |   98 +++
 drivers/mmc/core/mmcpstore.c     | 1146 ++++++++++++++++++++++++++++++
 drivers/mmc/host/cqhci-core.c    |   60 ++
 drivers/mmc/host/cqhci.h         |    5 +
 drivers/mmc/host/sdhci-brcmstb.c |    2 +
 drivers/mmc/host/sdhci.c         |  301 ++++++++
 drivers/mmc/host/sdhci.h         |    9 +
 include/linux/mmc/host.h         |   44 ++
 13 files changed, 1826 insertions(+)
 create mode 100644 drivers/mmc/core/mmcpstore.c

-- 
2.34.1

