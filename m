Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=47.88.81.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797512884;
	b=t6e97aVRhfvhT2cxTW3WDY7LHWF25dCDZTje5JO4b24iwHPkrsgurA86F2C2hiJ6TiQC
	 n+pZVaJYYG1RFus1njeol2ve+AHdjkDokg0lstu62tX2pYeoj8PhFPAc8i1RYlK6s82xJ
	 lpDYNq+S4i9Nuy4vW9tCzUabURp1XBFq9ThD5vZxXETdb8VELAQQyo8mtIm7nE8t9g2W4
	 hLbaJlG/VDRGoOwIWP3aKRWrzYSMIp+7aSDna5aNyjvIVX+Nj5VuOjczcW/+nUg8HoxO5
	 LgW+o9kCoc6XQIueq2NOFNxN316wqjLF77LqJOzgZK9yX4/f3LJr4Vc+kJAheVw+npQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797512884;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=4NjdRToy9DsIB02uI14DXl5RraLHPqIXu3TBY0+JCrc=;
	b=nrdkNjfQJAacKB5dY/pih+oASOo9x2Y6DuvAzCDiLul9ISvuem+Z4m8RlIptkxDqpTou
	 +4HvUpQHx6Ce8pSYZPHF78iiRWuMV85Y1HqBUTm0LDMKeWgq/5DaD2X+pFOCtAqWKDQBI
	 tEuJKX/wle0pXUfuc406AG99kGrMXDgiUrDGaHB7T7vcTEYEmpWzoAMDbNpqUO0WlNCBs
	 WiLGMjp6rxSScN1skFnRbRY8DSEeIl7XUp/+NMi1bNC0C0/yyP6O+RG/y/IuAi7SlvvJd
	 1/hfZix40qjuNsFwYjrEDTgOGj+vk5GMZXImFLFxwkvXV7F3dQbwodoy8ZEnkAulD8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rock-chips.com;
	spf=pass smtp.mailfrom=rock-chips.com;
	dkim=pass header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=ipTWG3oK;
	arc=none smtp.remote-ip=47.88.81.158
Received: from mail-m81158.netease.com (mail-m81158.netease.com [47.88.81.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74F99606A31D
	for <linux-mmc@vger.kernel.org>; Thu, 17 Dec 2026 13:07:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74F99606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=ipTWG3oK
Received: from localhost.localdomain (unknown [61.154.14.87])
	by smtp.qiye.163.com (Hmail) with ESMTP id 714fba204;
	Thu, 17 Dec 2026 21:07:50 +0800 (GMT+08:00)
From: Shawn Lin <shawn.lin@rock-chips.com>
To: Ulf Hansson <ulfh@kernel.org>
Cc: linux-mmc <linux-mmc@vger.kernel.org>,
	Shawn Lin <shawn.lin@linux.dev>,
	Shawn Lin <shawn.lin@rock-chips.com>
Subject: [PATCH] docs: mmc: sdio-function-drivers: document OOB IRQs and system wakeup
Date: Thu, 17 Dec 2026 21:07:30 +0800
Message-Id: <20261217130730.2846375-1-shawn.lin@rock-chips.com>
X-Mailer: git-send-email 2.25.1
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
X-HM-Tid: 0aa2841dbb7803a4kunm9edd1106c5fe4
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCHklMVh1IHU1JTB5OQkxKH1YVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ0xZV1kWGg8SFR0UWUFZT0tIVUpLSU
	JDQ0xVSktLVUtZBg++
DKIM-Signature: a=rsa-sha256;
	b=ipTWG3oKULKnyt+gUEqATuOY1sfU9MPv4ONpj5ThpyK2Y/h3unL6VXESMSTNErRKdlcrscuStbLVdTOo5nL9n0h+kDxU0Ey1p2ButPidRiuY1Z06iPsWVQ8JeoYN2I1DyLIoKIL1Vtgx8riQGZFgHdObUh1LkeidcT/EMZtVNkU=; c=relaxed/relaxed; s=default; d=rock-chips.com; v=1;
	bh=4NjdRToy9DsIB02uI14DXl5RraLHPqIXu3TBY0+JCrc=;
	h=date:mime-version:subject:message-id:from;

From: Shawn Lin <shawn.lin@linux.dev>

A few points were left out of the initial SDIO function driver guide:

- Mention that SDIO functions may use out-of-band interrupts instead of
  the DAT1-based interrupt, and that the function driver is responsible
  for handling them while following the MMC core expectations.
- Recommend implementing struct dev_pm_ops in the function driver and
  describe mmc_sdio_pre_suspend() as legacy behaviour.
- Elaborate on the requirements for supporting system wakeup IRQs, for
  both the in-band DAT1 interrupt and an out-of-band wakeup IRQ.
- Add the wfx SDIO driver as a reference for wakeup handling.

Signed-off-by: Shawn Lin <shawn.lin@linux.dev>
Signed-off-by: Shawn Lin <shawn.lin@rock-chips.com>
---

 .../driver-api/mmc/sdio-function-drivers.rst  | 72 ++++++++++++++++---
 1 file changed, 62 insertions(+), 10 deletions(-)

diff --git a/Documentation/driver-api/mmc/sdio-function-drivers.rst b/Documentation/driver-api/mmc/sdio-function-drivers.rst
index 0482ecc556bc..5e4cd814bfb5 100644
--- a/Documentation/driver-api/mmc/sdio-function-drivers.rst
+++ b/Documentation/driver-api/mmc/sdio-function-drivers.rst
@@ -180,23 +180,73 @@ and it must not sleep. Consequently it must not call
 sleeps. If more work is needed, hand it over to a workqueue and signal
 it from the handler.
 
-``->remove()`` should release the interrupt with ``sdio_release_irq()``.
-If a driver leaves its handler registered, ``sdio_bus_remove()`` warns
-("did not remove its interrupt handler") and force-releases it.
+Some SDIO functions use out-of-band interrupts instead of the DAT1-based
+interrupt, for example a dedicated GPIO or a separate IRQ line. Such
+interrupts are handled entirely by the function driver and do not use
+``sdio_claim_irq()``. This works fine as long as the function driver
+takes full responsibility for the out-of-band interrupt, including its
+masking, acknowledgment and power management/wakeup handling, and
+otherwise plays along with the expectations of the MMC core. Note that
+the card-side interrupt generation may still have to be enabled through
+the CCCR IENx register with ``sdio_f0_writeb()``, depending on the card
+or firmware.
+
+For an in-band interrupt, ``->remove()`` should release the handler with
+``sdio_release_irq()``. If a driver leaves its handler registered,
+``sdio_bus_remove()`` warns ("did not remove its interrupt handler") and
+force-releases it. Out-of-band users must instead free the IRQ they
+requested (for example with ``devm_free_irq()``) and undo any card-side
+interrupt enable changes they made.
 
 Power management
 ================
 
 The core suspends and resumes the SDIO card as a whole. Function
-drivers may implement ``struct dev_pm_ops`` and assign it to the
-``drv.pm`` member of ``struct sdio_driver``. Both ``->suspend`` and
-``->resume`` must be provided: otherwise ``mmc_sdio_pre_suspend()``
-tears the whole card down on removable hosts so it can be re-detected,
+drivers should implement ``struct dev_pm_ops`` and assign it to the
+``drv.pm`` member of ``struct sdio_driver``, providing both ``->suspend``
+and ``->resume``. ``mmc_sdio_pre_suspend()`` exists mostly to support
+legacy behavior: if a function driver does not provide these callbacks,
+it removes the entire card on removable hosts so it can be re-detected,
 and only warns on non-removable ones.
 
-To support wakeup from a suspended host controller, check
-``sdio_get_host_pm_caps()`` and call ``sdio_set_host_pm_flags()`` with
-``MMC_PM_KEEP_POWER`` or ``MMC_PM_WAKE_SDIO_IRQ`` as appropriate.
+To support suspend and wakeup, the function driver should, in its
+``->suspend`` callback, request only flags returned by
+``sdio_get_host_pm_caps()`` through ``sdio_set_host_pm_flags()``:
+
+- ``MMC_PM_KEEP_POWER`` keeps the card powered during suspend so that it
+  can preserve its state and/or signal wakeup.
+- ``MMC_PM_WAKE_SDIO_IRQ`` asks the host controller to use the SDIO DAT1
+  interrupt as a wakeup source.
+
+``MMC_PM_KEEP_POWER`` is needed whenever the card must stay powered
+across suspend, even if wakeup is not enabled. Wakeup IRQ setup should
+be gated on ``device_may_wakeup()``.
+
+For an in-band wakeup IRQ, the driver must keep its ``sdio_claim_irq()``
+handler registered, request ``MMC_PM_KEEP_POWER`` and, when wakeup is
+enabled, ``MMC_PM_WAKE_SDIO_IRQ``. If the host does not advertise
+``MMC_PM_WAKE_SDIO_IRQ``, DAT1-based wakeup is not supported and the
+driver should report an error rather than pretend it works. Whenever the
+handler stays registered, ``MMC_PM_KEEP_POWER`` is mandatory because
+``mmc_sdio_suspend()`` warns about claimed SDIO IRQs without it. For an
+out-of-band wakeup IRQ the driver handles wakeup itself, typically by
+enabling the IRQ as a wakeup source with ``enable_irq_wake()`` in
+``->suspend`` and disabling it in ``->resume``, while still requesting
+``MMC_PM_KEEP_POWER`` if the card must stay powered for the wakeup
+source to work.
+
+To let userspace control wakeup via the device's ``power/wakeup``
+attribute, the function driver should mark the device as wakeup capable
+with ``device_set_wakeup_capable()``. If it supports the
+``wakeup-source`` DT property, it should read it and enable wakeup with
+``device_init_wakeup()`` accordingly.
+
+If the driver does not request ``MMC_PM_KEEP_POWER``, the core powers
+the card off during suspend and reinitializes it with
+``mmc_sdio_reinit_card()`` on resume; the function driver then only
+needs to restore its own device state in ``->resume``. Failing system
+suspend (for example with ``-EOPNOTSUPP``) aborts the whole suspend
+transition and is generally not the right response.
 
 Reference drivers
 =================
@@ -207,6 +257,8 @@ These existing drivers are good reading material:
    probe/remove, CMD53 transfers from DMA-able buffers, and interrupt
    handling.
  - ``drivers/net/wireless/ti/wl1251/sdio.c`` - shows power management.
+ - ``drivers/net/wireless/silabs/wfx/bus_sdio.c`` - shows system wakeup
+   handling with in-band and out-of-band IRQs.
  - ``drivers/net/wireless/broadcom/brcm80211/brcmfmac/bcmsdh.c`` - a
    full featured driver with block mode transfers; the retuning helpers
    are used in ``.../brcmfmac/sdio.c``.
-- 
2.25.1

