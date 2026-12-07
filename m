Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796669971;
	b=MLZTwMn9c1HuYfNtoBt8ApaZCTYJkWcl75EE1vbYB2TA2CN5tZz1tPpoUkb3XtyTcOVG
	 8mKqsogRgKiiy6KYtN9JEtr1ZnbQUp9A6UVClrzw+tq/72WEFyZVm/L1rMCuuvo4Pr49c
	 CaRMPLtiM4qpZpX/4E25fvQPi6xN9y8GnUPaBbkBW+TooYovk37tBaj3IZclCGlX0tthI
	 wKjr8sJAaHhhKZ34zqjHlaqeXxzQxSfxZk0Qyu1XCSVRaJYWc7SLp78qUycqwYb9zEg41
	 OfFFi9tJhW8Yh6YTFrEjSuT2gqQVhdSdvirBgts0LNx/B0Gn1bduSsHLLllY7Bkz6Gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796669971;
	h=DMARC-Filter:Received:From:Content-Type:Content-Transfer-Encoding:
	 Mime-Version:Subject:Message-Id:Date:Cc:To:X-Mailer:X-HM-Tid:
	 X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=xZlVGOCYfueD4zUKvp0j582nKgTUlxifNbGL6uTMQ+o=;
	b=nqPoqRC8V3qa182PM1L0rghGN8tFieIvY7OHhdMnlRmDAE+S0Zf85CGuf0h/a21CP1z0
	 vm6ysB5JnKIL1JU1rvKal+TLhJnJ3yTakqd1ZMryHbLdRpHWDqQ80ZqL8iz2ijMZTNXi+
	 sso0oll8aFREKy4xB0NNCWN39c131E891+Fnkt4cN/cLkzsBg76LuOCGVogOcl/Xegct1
	 J9HfN2m05+W5qO8/wikurerQ8RZOnPos47SQ6mMiOpmizwrVnx0c0Dqf/ymDgkyvk+cWO
	 nCYVR2Ty+9qFQg++B2PKPk3hjWr1H7cyXUc+eICEBb1oTb9NgXHdVKgljntI4iHIKyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=B+TZB9cE;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80E02606A31D;
	Mon,  7 Dec 2026 18:59:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80E02606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=B+TZB9cE
Received: from smtpclient.apple (unknown [219.143.180.254])
	by smtp.qiye.163.com (Hmail) with ESMTP id 700a5534d;
	Tue, 8 Dec 2026 02:59:26 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Content-Type: text/plain;
	charset=us-ascii
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: [PATCH] mmc: alcor: init cmd_mutex and timeout_work before requesting
 the IRQ
Message-Id: <55847919-D1CB-4154-B484-85DF557A8553@stu.pku.edu.cn>
Date: Tue, 8 Dec 2026 02:59:15 +0800
Cc: linux-kernel@vger.kernel.org
To: Ulf Hansson <ulfh@kernel.org>,
 Pan Chuang <panchuang@vivo.com>,
 Adrian Hunter <adrian.hunter@intel.com>,
 Oleksij Rempel <o.rempel@pengutronix.de>,
 linux-mmc@vger.kernel.org
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-HM-Tid: 0aa251e0068a03a1kunmf21879b8126442
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDH0gaVkJDQh9PTEIaSB0fHlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSkJVSk9IVUpDS1VJTk9ZV1kWGg8SFR0UWUFZT0tIVUpLSU
	JDQ0xVSktLVUtZBg++
DKIM-Signature: a=rsa-sha256;
	b=B+TZB9cEkY+7mHXFA5RFW5y2pDaEglAgjV4CX+wwz4Xozzgp5k3wIXJinH3Q2KtKDDqSbVUR7oekAAE5IcR49Yf9VoJyNnWQpI6DAIK2caMuDQKwKLz8gO+V8oYcJXYptt3aGPbgt3XRQ4Nm17Wg6O7a0aHimq9gU01t172zsIw=; c=relaxed/relaxed; s=default; d=stu.pku.edu.cn; v=1;
	bh=xZlVGOCYfueD4zUKvp0j582nKgTUlxifNbGL6uTMQ+o=;
	h=date:mime-version:subject:message-id:from;

alcor_pci_sdmmc_drv_probe() requests the threaded IRQ before it
initialises the mutex the irq thread takes and the work initialised next
to it: devm_request_threaded_irq() comes first (alcor.c:1102),
mutex_init(&host->cmd_mutex) and INIT_DELAYED_WORK(&host->timeout_work,
alcor_timeout_timer) only afterwards (alcor.c:1108-1109). host is the
private area of the mmc_host allocated by devm_mmc_alloc_host()
(alcor.c:1087), which is zero-filled, so cmd_mutex has never been
initialised in between.

The IRQ is shared (IRQF_SHARED) and the action is linked before
devm_request_threaded_irq() returns. If an interrupt is delivered in =
this
window and alcor_irq() returns IRQ_WAKE_THREAD, alcor_irq_thread() runs,
and its first statement is mutex_lock(&host->cmd_mutex) (alcor.c:576) on
that zeroed mutex. With CONFIG_DEBUG_MUTEXES=3Dy this is reported during
probe():

  DEBUG_LOCKS_WARN_ON(lock->magic !=3D lock)
  WARNING: kernel/locking/mutex.c:625 at __mutex_lock+0xa42/0x1500, =
CPU#1: irq/26-alcor_sd/80
  CPU: 1 UID: 0 PID: 80 Comm: irq/26-alcor_sd Tainted: G           O     =
   7.3.0 #1 PREEMPT(lazy)
  RIP: 0010:__mutex_lock+0xa49/0x1500
  Call Trace:
   <TASK>
   alcor_irq_thread+0x28/0x640 [alcor]
   irq_thread_fn+0x45/0xb0
   irq_thread+0x275/0x470
   kthread+0x1dc/0x220
   ret_from_fork+0x3ca/0x530
   ret_from_fork_asm+0x1a/0x30
   </TASK>

after which lock debugging is disabled for the rest of the boot
(debug_locks_off()). With CONFIG_DEBUG_MUTEXES=3Dn and
CONFIG_DEBUG_LOCK_ALLOC=3Dn the fast path in __mutex_trylock_fast() only
tests lock->owner; an all-zero mutex reads as unlocked and the =
lock/unlock
pair completes without a diagnostic.

Initialise both before the interrupt is requested. timeout_work is not
reached from alcor_irq_thread(); it is initialised next to cmd_mutex and
moves with it. If devm_request_threaded_irq() fails there is nothing to
undo, as before.

Fixes: c5413ad815a6 ("mmc: add new Alcor Micro Cardreader SD/MMC =
driver")
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---

Tested on v7.3 (x86_64, CONFIG_DEBUG_MUTEXES=3Dy, =
CONFIG_PROVE_LOCKING=3Dy)
with alcor built as a module and no AU6601 hardware: a stub registers =
the
alcor_sdmmc platform device with a fake register block and raises the
interrupt while probe() is between devm_request_threaded_irq() and
mutex_init() (window widened to 1 s with a kretprobe). Before: the
WARNING above in 9/9 boots. After: the WARNING in 0/6 boots. An
interrupt with a zero INT_STATUS (alcor_irq() returns IRQ_NONE) gives no
warning either way. No new build warnings. Not compiled on master.
A reproducer is available privately on request. The unmodified driver =
still
reproduces on v7.4-rc6 (master 292ac9b693fa): 3/3 boots show the same
DEBUG_LOCKS_WARN_ON with the stack at alcor_irq_thread+0x28/0x640 =
[alcor].
---
 drivers/mmc/host/alcor.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/mmc/host/alcor.c b/drivers/mmc/host/alcor.c
index 45528909a758..892a62a19593 100644
--- a/drivers/mmc/host/alcor.c
+++ b/drivers/mmc/host/alcor.c
@@ -1099,15 +1099,15 @@ static int alcor_pci_sdmmc_drv_probe(struct =
platform_device *pdev)
 	alcor_write32(priv, 0, AU6601_REG_INT_ENABLE);
 	alcor_write32(priv, 0, AU6601_MS_INT_ENABLE);
=20
+	mutex_init(&host->cmd_mutex);
+	INIT_DELAYED_WORK(&host->timeout_work, alcor_timeout_timer);
+
 	ret =3D devm_request_threaded_irq(&pdev->dev, priv->irq,
 			alcor_irq, alcor_irq_thread, IRQF_SHARED,
 			DRV_NAME_ALCOR_PCI_SDMMC, host);
 	if (ret)
 		return ret;
=20
-	mutex_init(&host->cmd_mutex);
-	INIT_DELAYED_WORK(&host->timeout_work, alcor_timeout_timer);
-
 	alcor_init_mmc(host);
 	alcor_hw_init(host);
=20
--=20
2.43.0

