Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797583769;
	b=rqAlFtcVzB8HYSWPXvlTUAkFvPbq5Lo7CShXNLc3MPSDS9KOI6UfJYYFhAU0To3GoPsF
	 /58/w/fsAqQxzmYLONgtbi817VBEFi2B4DYv3adVdbm6FXAchaAW0T+k0IDEAANhujB0z
	 Yest3jsOS54A6XoLazLQ/OBNo60yHedhJvRIpnbX0uP7lSE8sOyielfOvzb9v4tiLKiR7
	 yJLYyFt2G6BT3vo8BOPLRMcOaZWCmLHArOsXegqtgz03V8s/KtbS0HypzN0jlbeI7XOS9
	 5mDIdXt2QNOcYDTnHpGBIQSA31mIdGRnxlV/9ZVSf5pBPhZGEEDLaHHLNlm8SdaVmsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797583769;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Message-ID:
	 Date:X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=XXyPkD+KJItk1qwwKGngEkxXJS/ZB40TGIpRXVpoTJA=;
	b=jiWLOW/IUFPTaL6e013xkr3UXDz9VLA7rJdnysPFxfKgkwKPY3p3QLWNmTMcE1OgEgZn
	 0GJFYvY1ZkNspv9PGIvsJsXMrYYpoRnZv5GDHmpBZgDs+SqAuHg3pyzT8tDDtMm2FH0FE
	 yhBT0CT/UznZCwyozeVWWQJJOzjXqubB2dijRC+pQSA41TEkLjx1Tb1MoX1G0Sb26huKa
	 oxsPX7rptcZyxRIdYOfZxyZ+lKLinNoAC7pN6B8THneiIk8oea2YlKVht4N4E1+XGlFNM
	 096WVs1sw852/snIhPWfQ6Xy3buglfXmhTr+L4sJxe7heJLO1yqkV0xfPaG9ldt90Jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CFE3E606A33B;
	Fri, 18 Dec 2026 08:49:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFE3E606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:
	Message-ID:Date; bh=XXyPkD+KJItk1qwwKGngEkxXJS/ZB40TGIpRXVpoTJA=;
	b=wvJ87CFaX/GR6QVIJ/Qouh9qhsvUkSez7NS5NULNT4whVK5iEPnhgW4UXUjEm4
	uKbCNw8twAUQfpKZaDe/V+lvMwmDsj948Q0DG4WVhOto8T4MXxG1rrCIc33UXL+2
	aRjy2aPjGblqJ4YkvGfDHjDQIFrTlST5C7x/oBkdQNfGo=
Received: from [127.0.0.1] (unknown [113.200.174.23])
	by hzbj-edu-front-3.icoremail.net (Coremail) with UTF8SMTPA id BbQMCkAGrbWQ8yRrT2MJAA--.9108S2;
	Fri, 18 Dec 2026 16:49:21 +0800 (CST)
From: XinCheng Wang <26031212453@stu.xidian.edu.cn>
To: Maxim Levitsky <maximlevitsky@gmail.com>,
    Alex Dubov <oakad@yahoo.com>,
    Ulf Hansson <ulfh@kernel.org>
Cc: linux-mmc@vger.kernel.org,
    stable@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    Bin Yu <byu@xidian.edu.cn>,
    Shuo Qin <23159100078@stu.xidian.edu.cn>
Subject: [PATCH] memstick: r592: Drain media detection before stopping the I/O
 thread
Message-ID: <179758374452.5948.15760684650236246534@stu.xidian.edu.cn>
Date: Fri, 18 Dec 2026 16:49:04 +0800
X-CM-TRANSID:BbQMCkAGrbWQ8yRrT2MJAA--.9108S2
X-Coremail-Antispam: 1UD129KBjvJXoW7Kr1Utr4rAw13uF1UWw1xXwb_yoW8Kw1Dpa
	95Ga43u34ktF48Ar47Jw4UAF90yr1xJay5KryDK34fZwn3KrsYyFy0ga47ua45Cr95CFW2
	qF45Jr4ku3yDGFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9l14x267AKxVW8JVW5JwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
	rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK02
	1l84ACjcxK6xIIjxv20xvE14v26r4j6ryUM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4j
	6F4UM28EF7xvwVC2z280aVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_Gr
	1j6F4UJwAac4AC62xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40E
	FcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUGVWUXwAv7VC2z280aVAFwI0_Gr
	0_Cr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcVAKI48JM4x0x7Aq67IIx4CEVc8vx2IE
	rcIFxwCY1x0262kKe7AKxVWUAVWUtwCY02Avz4vE14v_GFyl42xK82IYc2Ij64vIr41l4I
	8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AK
	xVWUGVWUWwC2zVAF1VAY17CE14v26r1q6r43MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcV
	AFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r4j6F4UMIIF0xvE42xK8VAvwI8I
	cIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r
	4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjfU06pBDUUUU
X-CM-SenderInfo: yswqjiqsrskkut6v33wo0lvxldqovvfxof0/1tbiAgULBWsj9+GLDAAAsQ
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list

KASAN reported a use-after-free in try_to_wake_up() during PCI
removal. The memstick media checker can still call r592_submit_req()
after kthread_stop() has dropped the last reference to the I/O thread.

Shut down the detection timer so that the interrupt handler cannot
rearm it. Keep the I/O thread and DMA interrupts available while
memstick_remove_host() flushes detection work and unregisters the card.
Stop the thread only after that has finished.

Host removal also powers off the card. Drop the redundant power-off
and the manual request loop, which would otherwise run after the card
has been unregistered.

Fixes: 926341250102 ("memstick: add driver for Ricoh R5C592 card reader")
Cc: stable@vger.kernel.org
Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: XinCheng Wang <26031212453@stu.xidian.edu.cn>
---

Notes (rev67a):
    The report came from QEMU fuzzing. Codex assisted with reviewing
    the crash logs, preparing the fix and drafting the changelog.
    Validation is limited to builds and static review. The original
    failure has not been retested on the patched kernel.

 drivers/memstick/host/r592.c | 14 +++-----------
 1 file changed, 3 insertions(+), 11 deletions(-)

diff --git a/drivers/memstick/host/r592.c b/drivers/memstick/host/r592.c
index 605b2265536fbc8d1b25fe8702cd4afbb0bdfe8a..d3fcad69891bdeeea5e9aad35424e7a6d7afa379 100644
--- a/drivers/memstick/host/r592.c
+++ b/drivers/memstick/host/r592.c
@@ -821,20 +821,12 @@ static int r592_probe(struct pci_dev *pdev, const struct pci_device_id *id)
 
 static void r592_remove(struct pci_dev *pdev)
 {
-	int error = 0;
 	struct r592_device *dev = pci_get_drvdata(pdev);
 
-	/* Stop the processing thread.
-	That ensures that we won't take any more requests */
-	kthread_stop(dev->io_thread);
-	timer_delete_sync(&dev->detect_timer);
-	r592_enable_device(dev, false);
-
-	while (!error && dev->req) {
-		dev->req->error = -ETIME;
-		error = memstick_next_req(dev->host, &dev->req);
-	}
+	/* Keep the request thread alive until media detection has drained. */
+	timer_shutdown_sync(&dev->detect_timer);
 	memstick_remove_host(dev->host);
+	kthread_stop(dev->io_thread);
 
 	if (dev->dummy_dma_page)
 		dma_free_coherent(&pdev->dev, PAGE_SIZE, dev->dummy_dma_page,
-- 
2.34.1

