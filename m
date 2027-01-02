Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.209.128.229
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798851237;
	b=CISbgGY7M6iYJr1Nuvj0vI1+s23ayWNkOMtkbijMd9/EgmBgd1hBdWMQ+k03EYsYcRTw
	 DgE+GC7hPjw2bfUuMGy3QZuTq9C32rWheljs3z662DCv0eeBy8hTSUQZOep245+d3pe5R
	 j5G37M5W1tUgg+KCvbaesw+Ov30RJYJhTD9teulN/Ne9f1j1VWyH4wolQ+ss72YP5Qeo7
	 PQBrBmld4R6IaQp7hymUV7ZJJCSQobgeYAMycMn7jTmy9O/HVzRSS8I//COV174Daibtg
	 5ikD+FPTrj0yfpmAKKVcUgxyUAgf+D0Ivoh43PxFVv4EuCnhBWF9yp8RMucilpHwksA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798851237;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=8DOE1YUo9NqAVvVyeirHBbPaDcB8jKdyvDdRELbS7jM=;
	b=g8x84B8smddOX6qNkRNHgKw/KundWFhw6gRn3ALp3BEH8d9b0/f1Ap20kzbh9YC+Bq08
	 yzYlF/m1SgVyCLIonqKhPd6tFZibGZ2HdoebU84R330QWIyNqjq+vdES29zwcJyldxLHk
	 O95/xRhDCxzVGxvCo5YEEe09VttiDsSH6WOvf/LWRJKG9L9y9BRar8EzH7Q+iWyUv4D/J
	 V9DpYJi11C/XVRtXFIwpNiuHWAQ8e8hAHyzG6VDQLgK33AkZWTs3zj36Pf/72fwUebScL
	 xfuWNKReIi2YSBwPZb5GxpK/D5kwrsjugtOJiyHqz23m6krOXhnriDbc0MFSbFv1uvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rock-chips.com;
	spf=pass smtp.mailfrom=rock-chips.com;
	dkim=pass header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=KKGetuvq;
	arc=none smtp.remote-ip=103.209.128.229
Received: from mail-m128229.netease.com (mail-m128229.netease.com [103.209.128.229])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 156D4606A685
	for <linux-mmc@vger.kernel.org>; Sat,  2 Jan 2027 00:53:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 156D4606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=KKGetuvq
Received: from localhost.localdomain (unknown [61.154.14.87])
	by smtp.qiye.163.com (Hmail) with ESMTP id 72fac5fb0;
	Sat, 2 Jan 2027 08:53:45 +0800 (GMT+08:00)
From: Shawn Lin <shawn.lin@rock-chips.com>
To: Ulf Hansson <ulfh@kernel.org>
Cc: linux-mmc <linux-mmc@vger.kernel.org>,
	Jaehoon Chung <jh80.chung@samsung.com>,
	Shawn Lin <shawn.lin@rock-chips.com>,
	kernel test robot <lkp@intel.com>
Subject: [PATCH] mmc: dw_mmc: Annotate dw_mci_wd_arm() with __must_hold()
Date: Sat,  2 Jan 2027 08:53:16 +0800
Message-Id: <20270102005316.776511-1-shawn.lin@rock-chips.com>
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
X-HM-Tid: 0aa2d3e3668e03a4kunm8c6e89c726b43c
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDT0JLVhgaTk8fH0pMTR9DTVYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ0xZV1kWGg8SFR0UWUFZT0tIVUpLSU
	9PT0hVSktLVUpCS0tZBg++
DKIM-Signature: a=rsa-sha256;
	b=KKGetuvqTlIRZQ+lssXtn+U/LWoSUYQvgIzEpbH33WLOefiaSd419yb+D1yXvBbzFxso6mQNZjtHqR75ygD7CZCTNIkKzpnvdir5eTN8mEGx0OcIE54U/JacCuCT1bHBM+tbTFOjsvzyegFpSEcLTG5ZP/QjV0v7gSH3iFzVbqc=; c=relaxed/relaxed; s=default; d=rock-chips.com; v=1;
	bh=8DOE1YUo9NqAVvVyeirHBbPaDcB8jKdyvDdRELbS7jM=;
	h=date:mime-version:subject:message-id:from;

dw_mci_wd_arm() asserts that host->irq_lock is held via
lockdep_assert_held(), but lacks the __must_hold() annotation required
by the context analysis, triggering a coccinelle warning:

  drivers/mmc/host/dw_mmc.c:97:1-20: dw_mci_wd_arm() asserts
  &host->irq_lock is held but lacks __must_hold(&host->irq_lock) or
  __must_hold_shared(&host->irq_lock)

Add the annotation so sparse can verify that all callers hold the lock.

Fixes: ce0043b9a30287 ("mmc: dw_mmc: add central watchdog and convert CTO onto it")
Reported-by: kernel test robot <lkp@intel.com>
Closes: https://lore.kernel.org/oe-kbuild-all/20270101182359.yV7AoEPU-lkp@intel.com/
Signed-off-by: Shawn Lin <shawn.lin@rock-chips.com>
---

 drivers/mmc/host/dw_mmc.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/mmc/host/dw_mmc.c b/drivers/mmc/host/dw_mmc.c
index 24caae7e8303..64b1fded990d 100644
--- a/drivers/mmc/host/dw_mmc.c
+++ b/drivers/mmc/host/dw_mmc.c
@@ -96,6 +96,7 @@ static void dw_mci_wd_deliver(struct dw_mci *host, unsigned long events)
 static void dw_mci_wd_arm(struct dw_mci *host, unsigned long ms,
 			  unsigned long already, unsigned long events,
 			  unsigned long states)
+	__must_hold(&host->irq_lock)
 {
 	lockdep_assert_held(&host->irq_lock);
 
-- 
2.25.1

