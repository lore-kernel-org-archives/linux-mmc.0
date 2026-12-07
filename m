Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796669875;
	b=r9SlMBU00c+lPC/jUlcHYrfzcK4CwPY0oD63c4SAW6Rs9tvJiwzvKFFY9AwCChTCw95T
	 a661lZx+ieRxoVXTgGOyzKq9aY5amZIt6L63lQL03OLz+STYXp5/Qh+FXbACBI9/53u4S
	 vSzeCO173rsK+nIdIZYZpTmbPAcA42M68SqasGhACJrbjpQEPTxF0/QyalU+gT79z2VF0
	 PfkF+9li/2bqo+LsiLaUEwqNJ+9jEdaEA4p5X6J8zINE3QfE9xrfnrc4lyNjWd41pyrb3
	 bogTsZzKFmX3MFPOSRGE64p8Wsa7SyySHns8eNNLYlluOYaSxrx83Q1929pkdF68iRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796669875;
	h=DMARC-Filter:Received:From:Content-Type:Content-Transfer-Encoding:
	 Mime-Version:Subject:Message-Id:Date:Cc:To:X-Mailer:X-HM-Tid:
	 X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=zmRKG8CSmWcaRJWFGRa6wlKZ8XGp3szBDhEji2bFP4s=;
	b=tnwF+89vennVOMY394BOiekvzEU/zx50CGMIIcbcoDFbiN+8QDkKyBH+zIdRvW8nWPTY
	 s1R/T3qbxFR1/NFzIRTs+Waub1UzSv4HlIWUnoPpdjDpG3EZp7NR4kyuGa5QrW+2odX2H
	 L7UGiCY/is8YJqm17qjB4ofb0wrWmzhwUtgw04fifLSweoPxLfPGA7yaQqM1WLbtYik6i
	 WYAOxElmsd6cK2D29SY5blMYIk0AlExxFA4dqhf5EdK7nsgn67mgJ8Q01TUd8wDg+8Sih
	 GZW5Z6kU460lDUU44pZJvL3FquPHWPuiglt9QKeYV/Y2VFKXiU5Vz3lEaGhxDZQjXkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=TNtpmnP2;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43A4F606A31D;
	Mon,  7 Dec 2026 18:57:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43A4F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=TNtpmnP2
Received: from smtpclient.apple (unknown [IPV6:240e:305:1b9d:c001:b47a:e9f6:978c:2c06])
	by smtp.qiye.163.com (Hmail) with ESMTP id 700a4b399;
	Tue, 8 Dec 2026 02:57:51 +0800 (GMT+08:00)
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
Subject: [PATCH] mmc: rtsx_usb_sdmmc: init led_work before LED registration
Message-Id: <719DC5A6-41EA-4493-80AF-9BF372F7C8C5@stu.pku.edu.cn>
Date: Tue, 8 Dec 2026 02:57:41 +0800
Cc: linux-kernel@vger.kernel.org
To: Ulf Hansson <ulfh@kernel.org>,
 Sean Rhodes <sean@starlabs.systems>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 linux-mmc@vger.kernel.org
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-HM-Tid: 0aa251de953f03a1kunm3cbd9f1812634d
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCS0kZVhlJS0wZTxoeSxkeHVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJT0seQUhLTkFKGUIfQRhLS0pBGU9MGkEeQh1NQUJMQxhBSR
	hLTVlXWRYaDxIVHRRZQVlPS0hVSktJSE5DQ1VKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
	b=TNtpmnP2jwIGDR39Dkg7Z05as8yMg/mDMHRKyFES5ou08XaAqLDzQHJPlETDa9mluengXhO+wjjN4P+aRiA+y8tVpQTz4y4iyyLxbIpXUS3TurNFMB6sbgt//OST+k/90QDCW1afo21V79rnO+dUmAJifeXp99EW1GvT7kEVLFs=; c=relaxed/relaxed; s=default; d=stu.pku.edu.cn; v=1;
	bh=zmRKG8CSmWcaRJWFGRa6wlKZ8XGp3szBDhEji2bFP4s=;
	h=date:mime-version:subject:message-id:from;

rtsx_usb_sdmmc_drv_probe() registers the LED class device before it
initializes the work item that serves it:

  err =3D led_classdev_register(mmc_dev(mmc), &host->led);
  ...
  INIT_WORK(&host->led_work, rtsx_usb_update_led);

Once the class device exists, a write to its brightness attribute
(mode 0644, owned by root) calls rtsx_usb_led_control(), which does
schedule_work(&host->led_work).  If that happens before INIT_WORK(),
host->led_work is still all zeros and __queue_work() rejects it:

  ------------[ cut here ]------------
  WARNING: kernel/workqueue.c:2432 at __queue_work+0x83f/0x970, CPU#0: =
sh/94
  Modules linked in: rtsx_usb_sdmmc kprobe_widen(O) rtsx_stub(O) =
rtsx_usb mfd_core
  CPU: 0 UID: 0 PID: 94 Comm: sh Tainted: G           O        7.3.0 #1 =
PREEMPT(lazy)
  RIP: 0010:__queue_work+0x83f/0x970
  Call Trace:
   <TASK>
   queue_work_on+0x7c/0x80
   brightness_store+0xc8/0x130
   kernfs_fop_write_iter+0x1d7/0x280
   vfs_write+0x602/0x7d0
   ksys_write+0xc9/0x160
   do_syscall_64+0x116/0x5f0
   entry_SYSCALL_64_after_hwframe+0x77/0x7f
  </TASK>
  ---[ end trace 0000000000000000 ]---

The work is not queued.
rtsx_usb_led_control() is missing from the trace because it tail-calls
schedule_work().

Between led_classdev_register() returning and INIT_WORK() there is only
the error check, so the window is short: the write has to land there.

Call INIT_WORK() first.  The work item depends on nothing but host and
on rtsx_usb_update_led(), both available at that point.

Fixes: c7f6558d84af ("mmc: Add realtek USB sdmmc host driver")
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
Tested on v7.3 (KASAN and lockdep), driver built as a module.  probe(),
run on a stub platform device, was stalled for 1 s right after
led_classdev_register() with a kretprobe and 255 was written to
/sys/class/leds/mmc0::/brightness from the other CPU: the WARNING above
in 3/3 runs without this change, in 0/2 runs with it.  On master
(d14d00a5fea1) the patch was applied with git am and checked with
checkpatch --strict only; it is not built there.  On v7.4-rc6
(292ac9b693fa) the unmodified in-tree driver still reproduces: 3/3
runs hit the same WARNING, at kernel/workqueue.c:2527.  The reproducer =
is
available on request.
---
 drivers/mmc/host/rtsx_usb_sdmmc.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/mmc/host/rtsx_usb_sdmmc.c =
b/drivers/mmc/host/rtsx_usb_sdmmc.c
index b77c1ee8618a..c72b91895d5b 100644
--- a/drivers/mmc/host/rtsx_usb_sdmmc.c
+++ b/drivers/mmc/host/rtsx_usb_sdmmc.c
@@ -1417,11 +1417,12 @@ static int rtsx_usb_sdmmc_drv_probe(struct =
platform_device *pdev)
 	host->led.default_trigger =3D mmc_hostname(mmc);
 	host->led.brightness_set =3D rtsx_usb_led_control;
=20
+	INIT_WORK(&host->led_work, rtsx_usb_update_led);
+
 	err =3D led_classdev_register(mmc_dev(mmc), &host->led);
 	if (err)
 		dev_err(&(pdev->dev),
 				"Failed to register LED device: %d\n", =
err);
-	INIT_WORK(&host->led_work, rtsx_usb_update_led);
=20
 #endif
 	ret =3D mmc_add_host(mmc);

