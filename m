Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797370051;
	b=SqMH5aCKJr+zxCh/VZYRCutEF+2tTPqshBxHqnLrXKszQZK89GSsDis16CWPvoSA1nep
	 9n8tIiHfqaxIY5jYuaYb+aOiJnoTokUR1nwXWeYoDRK14dF7Eudwu8luJmFSGwuPH7Sb9
	 b0puzai9I4IgumDJ/QbRNwBryr9OVZrMFwBkneuq4oTkGT63oqlqZRVbf7ZOrF0WnRD3y
	 0hHDGsxehtMIml/AfRjWTZTy+L1429t6PFjoVnlibWPd5M2+6PX1euo6pPInNNRKpiLxu
	 PEe+rt39nmVun6QnobBpcZlBKLtFK+qZU3la4wQoFwTxBLToQbHXUR9koasR8wZZOOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797370051;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=ZMNtqhJORsWfb/qQcro4x1vCmQ1SD8GZocv9Kh4u+W8=;
	b=kldXS83A2LeyZAxb5fJf7GW+dT4PHxGIiAh+vMFRPmbHCsXE2i7U7R9jJA2GNU/ghMG4
	 t766pj2XPp45fDf7G2J7Jh+PbKSY6qkk6STWMGXp2oCmdC+sTr6xhNe/nEs2SBtb0pVlL
	 WlcgzbnSBwuRvAL18wFK6M+OoEN7LB2ci9QcLuSirTuCkE+RCMiARlPlAOrOBiQrQaAC+
	 lhlBxph5zKV9a10NI9ewp5DFUdt7Lq8/wSO7V6oHGirK9Dxf9RQmY+neSuPHmxyyyzNfK
	 JV3DxUCVU1o/XFoWCDLP4MZrl/cCwspo+iC+kx1JdCZGtgke6+GVtUqSJYuGSNkNePw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b="B9/IcLOl";
	arc=none smtp.remote-ip=209.85.216.98
Received: from mail-pj1-f98.google.com (mail-pj1-f98.google.com [209.85.216.98])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8ABF606A31D
	for <linux-mmc@vger.kernel.org>; Tue, 15 Dec 2026 21:27:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8ABF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=B9/IcLOl
Received: by mail-pj1-f98.google.com with SMTP id 98e67ed59e1d1-3b41188c8b9so816815a91.0
        for <linux-mmc@vger.kernel.org>; Tue, 15 Dec 2026 13:27:30 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797370050; x=1797974850;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:dkim-signature:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ZMNtqhJORsWfb/qQcro4x1vCmQ1SD8GZocv9Kh4u+W8=;
        b=m5vv2TrQWsujUCDCLedpQJC+T0l17RdcZQ/PcF2RDcDd+HCT45kQEHGlS7d2b6vlrV
         COQqAficP8qnw+NjY7wTTFEAw0lXE9pgTmy8xZOZ0ERIkwh50giM5d76GKO2N2A9RsR7
         HshGKYMVTpD34GYNtpqpcxVrfFhWQqS3bviIpbHZ331U5G7XmMLe/DM4uerXNhro5Gns
         DzfHvdIDLfjFKwaJ6Y4G+XsEoMXAg0S2VEOf/8Vi+BGtGGMPDEYLKyY45ZT5dOFQrT5t
         KS5e1NQcW6L9PmBfkERpyVyJcwn3NUAWKU/I+WkPrpr2bllGQ22sBJNZxkDwnbb5zfIy
         Ewpw==
X-Gm-Message-State: AB4q+uGXMc/GF7VN3VbKrANb+KMz4GbG+uvxSJUIopjVHfvgYgXodl/f
	TRHFLXhPGuy4Ec+1wHq6OcPjKp1fr1fxFiKI3/3qf6CZDlW89NwszG5BUaAQG42mS8+jeeIDwqv
	7F12loH21X5flFIYxpD2vcmahiiGrS7lIW4Q4bbu8L/DnTELiTlzSrSuIU9gvwqRiCZaXI52du6
	waXQdUNT5V8/BFwr1+7jWrFm8B0NL6V0JwxsFdyyLCSio+G9FE45ByRLsqCpxO8MHopCGXtwmgM
	X6ySbi1WiyF
X-Gm-Gg: AZFdTZer6gzQAlHlQmp4IleEtcDQ/JpmLQWrgRot0pjXj1lQkaxUZ7lBuU9s+8TraDa
	Ri/UKn6xlNGqcN1mATWZzw1VP0cya6dwySSgXX2dnnqASEg5NmE0936xudpBvxFK8LoWR17Gy2G
	kmEgmAXABiqaJXX1pgPXZ/4m6F8enejCY8NCXrvDPO1sWHSL2465YoxieEf+lM8YvaBy0K204wN
	Vw3q8e1h3sZG163fHbAxwUIORta5R29DnowTGxBpzpofUVKc3V2iQFZVg8Ux9emiTTCFvEkt1RY
	oZdu1plu1lT79mD3GDrZSglYq0Ke9WRs1ALp3aPmz1dbHw6YcOMVK2KvBpTuY0gozOaPy++NtA/
	Ei5H44g8b3ofVV/k+DWP2BD0F4Ki1rmU1J935HbU7ouBJKXWBH8GLQM3m8WlL7asr3J18aYFX9L
	e63YLqfnPCLhWpeU7l7DPgXlwOj1OLWvCo
X-Received: by 2002:a17:90b:35c7:b0:3b0:d0c5:c110 with SMTP id 98e67ed59e1d1-3b9461a0704mr657518a91.56.1797370050102;
        Tue, 15 Dec 2026 13:27:30 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-20.dlp.protect.broadcom.com. [144.49.247.20])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b945e3c2dbsm158330a91.1.2026.12.15.13.27.29
        for <linux-mmc@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 15 Dec 2026 13:27:30 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b77be1cc6dso1084006c88.0
        for <linux-mmc@vger.kernel.org>; Tue, 15 Dec 2026 13:27:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797370048; x=1797974848; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZMNtqhJORsWfb/qQcro4x1vCmQ1SD8GZocv9Kh4u+W8=;
        b=B9/IcLOlUkA1BL4CiAiUFzvhyCGUzU+4qrsNI0pvH8MrKFCdF5nxww0FEuUJ/Jlaof
         MlqLQuSpnys+q7b2qeJ+wdv0tSvBdbGN0jR8Cz6XkyuhBpj83R3aBwH2xb0/UwipoeKn
         g9EirHsWdABFpNqOj4U52q/L8yE7Z1cDlmBX8=
X-Received: by 2002:a05:701a:cc44:10b0:1ae:b906:7733 with SMTP id a92af1059eb24-1b85922fd61mr718993c88.23.1797370048200;
        Tue, 15 Dec 2026 13:27:28 -0800 (PST)
X-Received: by 2002:a05:701a:cc44:10b0:1ae:b906:7733 with SMTP id a92af1059eb24-1b85922fd61mr718955c88.23.1797370047375;
        Tue, 15 Dec 2026 13:27:27 -0800 (PST)
Received: from mail.broadcom.net ([192.19.144.250])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b783dc76c5sm6121651c88.0.2026.12.15.13.27.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 13:27:26 -0800 (PST)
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
Subject: [PATCH v7 0/5] mmc: Add pstore backend for crash dump storage on eMMC
Date: Tue, 15 Dec 2026 16:27:13 -0500
Message-Id: <20261215212718.4053829-1-kamal.dasu@broadcom.com>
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
patch 3 for CQHCI, patch 4 adds a card event notifier to the block
driver and patch 5 is the backend. Hosts that do not implement the ops
(or use the command queue without a way to switch it off) are refused at
registration. Controller drivers are not touched by this series.

Changes in v7 (addressing v6 review):
- The panic write path is now lock-free: new ->panic_request() and
  ->panic_poll_completion() ops start and poll a request using only
  udelay(), without host->lock, timers or ktime.
- New patch 3 switches the CQE off from panic context (halt it and
  discard queued tasks), as CQE requests cannot be polled. It needs no
  change in controller drivers.
- ->panic_prepare() refuses hosts that are runtime suspended, not using
  ADMA/auto-CMD23 or with a custom request op.
- Fix 32-bit build failure (u64 modulo) reported by the kernel test
  robot.
- Check R1 status errors after writes and switches, handle unaligned
  buffers, reject overflowing offsets, use an exclusive bdev holder.
- Fix an unload race between the block notifier and the pstore device.
- Known limitation: the DMA mapping is still done in panic context, so
  hosts behind an IOMMU are refused and hosts that need SWIOTLB bouncing
  are not supported.

Tested on an arm64 STB board (sdhci-brcmstb, eMMC) with the command
queue engine enabled: kmsg panic dump (sysrq crash) and pmsg recovered
after reboot, also after an S3 suspend/resume cycle.

Kamal Dasu (5):
  mmc: core: Add panic-context host operations for pstore backends
  mmc: sdhci: Implement panic-context write support
  mmc: cqhci: Add panic-context CQE off
  mmc: block: Add a card event notifier
  mmc: core: Add MMC pstore backend driver

 MAINTAINERS                   |    6 +
 drivers/mmc/core/Kconfig      |   17 +
 drivers/mmc/core/Makefile     |    1 +
 drivers/mmc/core/block.c      |  103 ++++
 drivers/mmc/core/block.h      |   27 +
 drivers/mmc/core/core.c       |   87 +++
 drivers/mmc/core/mmcpstore.c  | 1051 +++++++++++++++++++++++++++++++++
 drivers/mmc/host/cqhci-core.c |   44 ++
 drivers/mmc/host/cqhci.h      |    6 +
 drivers/mmc/host/sdhci.c      |  270 +++++++++
 drivers/mmc/host/sdhci.h      |    7 +
 include/linux/mmc/host.h      |   42 ++
 12 files changed, 1661 insertions(+)
 create mode 100644 drivers/mmc/core/mmcpstore.c

-- 
2.34.1

