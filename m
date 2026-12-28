Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.65
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798484837;
	b=ha3xwc+BNsdaaYWJhGzvg5LtoN7bU1kQE6844tE0RL57m1toibnNihovkx8wln42x1VR
	 m/nY9BHar9Vw5Uwuaem0NynpKwpi6a08Kpm7xF5GrOuNmF03bPbMIplnCaZINEOHdU0E6
	 q4JStEe0NR2hABP7Gtq5wW0/+biDXa+W0nL25gZJSFbelGRMnbV1WrqNdqJA+0qSrBPvu
	 EOu3ZioCjr6Yig80DgI6+bvaasQ/WX4E0S+xpztTOs/l1+hVLsV2YseFiF/aTn44DOgvb
	 mUK68F6obl0jaVlvuYSSbywf1DlTD8nuz1ZyiFmZMSVVA2vmWUrTmCX4fRTM0l9TkkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798484837;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Nd9voEf6jqDsRmbIbBNRe3r1DhoHxm5/RbkeBgfum6o=;
	b=ou0i7w6sxio7Ag6xYs/U7RIwoT4FgHXhkhY5UVEjZYYq4rsnK5KJaeTTP1nmWcvIn+qu
	 Pguzc9kAqoqCASaCWe7h/2zyrkGs8HUMg/Rw4srjz8+q0P86iNA75leRaqzbijYyvr2Dm
	 t8N/fcKIIEbCh8eI7540uj2XeduOL8DgM4p4FeghqpMaM+KB6dbHBsJh+MigyLDod/Shg
	 Q15qcdmO5BbI/DyTl8bDNGrPR6XG6Bl5amKvaQLgVF7wqowtsJdaS2ATw/KCt/k/NYZg9
	 UD32SDP/8ogmXCGu/DSSpGoXkmBSLV/ZGSmMERsFKyS9XfYfA7VpErGuKog7/8SCx5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NqegJtsR;
	arc=none smtp.remote-ip=209.85.210.65
Received: from mail-ot1-f65.google.com (mail-ot1-f65.google.com [209.85.210.65])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF453606A31F
	for <linux-mmc@vger.kernel.org>; Mon, 28 Dec 2026 19:07:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF453606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NqegJtsR
Received: by mail-ot1-f65.google.com with SMTP id 46e09a7af769-866146dc791so4363243a34.1
        for <linux-mmc@vger.kernel.org>; Mon, 28 Dec 2026 11:07:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798484835; x=1799089635; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Nd9voEf6jqDsRmbIbBNRe3r1DhoHxm5/RbkeBgfum6o=;
        b=NqegJtsRVpEOPzjQd+aZcJb5l1GZKIkwot9/UraPNCzmkX4GfMZhZ1yKlhz6gHwsxo
         OE7L90gmkdaQMIPJv2ArZ6cpgqtTa/gpMeGIn7Z/CigY7HcJMnMOby7jCwotCOF/P2FK
         4fdAGayY9QAIcCxyVVm5DML/dI7ZtJhp8+rYJPDd7ct5a1StWmhh9zmJ9x2ghp/LlF17
         D35DKIGU0NBBCuuwe+SwGfoNcEwpjpU0WarRxyDuTXTLkwzVMpyiomhpZMORYRkcBqJk
         7Ut4J0up+juxHKev1sv6fbiBYeUyV3X3fkeA14xhR1N4yiXm5wK5c5SyHnK4FW+QtL9Z
         5FzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798484835; x=1799089635;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Nd9voEf6jqDsRmbIbBNRe3r1DhoHxm5/RbkeBgfum6o=;
        b=cnfBeAn+k+hrtA0pl20OLOfMfCfyGcSyfP+J2t3AqWB/zPh3BknUHqtCJbMxRRQSno
         fJnyYenTMktadVX3SbdPiwf1rJifk+m5s4vW6UXbOEt4uVB5G9I8iWo3FeCXaOzv6iGi
         GwtVZsJnd+qQfnB1puzRZTfMyVM3psoQgVhhZwvY6NJTOxL1/x+H17UfykwkdSnBVYoL
         ZpQ4XZwVL0Oa72HayMMgMXX41kOV1TbbzxvyeOeq8BpQejmBFR7qrkBySoApgV28M78I
         oOMHrgAIdXZznfJKHUD00UiFDYzscav91MAuWaCKp8UB9VzTdetIZfpS/y6eH/bR9ZLO
         FHkQ==
X-Gm-Message-State: AB4q+uGtO2baY+qZ09bwxJw/cAtUOVMUf8O7KM8foEAnIKf+56lNhr+C
	/GMnWacZYVd9vJagd9uy3bbM5OLDe/nbKuSYtiwLMoBrhCfzmWdDvjOa
X-Gm-Gg: AZFdTZdaj4e9wcCoyW14HttayOfV7Acihr26TFS1oia3zI7J4JQkZWVatWM8OzwOAP/
	bVDw/coyCB/BA5ui+XY8QQM5fjyGTnlcS0bf4VxvjNApET1TyMrBCJssg4v6SBTt7noGfUoYr45
	C1N0MkbBO/kJ9s3BA0uKixyJeG3pGgvNyV89eHZVEr9EnenvenL9bVUishyFt+KEywza49bCESc
	Wd5VpSyJaFOy+05k/WWR2frWr7tOaD3ufCs3VfdkLCvjUb227v6wWqGPwssnXAUrum6FaJKAs3j
	46d5Prr9FFUOEZPQYsrfayBBz8p2BnOkQx7yFWEO+eXwrioqFSKPOXbas0Awtn/foaDstXsDUP7
	82uOQ2dzSnDmUiqu2pUda74+6oXd3KYju9BM0CC3vB2gu1NDy7K09Jm4+V/e9acwB74citWCFM3
	kuTyd7Pplfm5qRNTRQjkuLcKiAFGigEBsqVS/CE5XC+X0aPzt4KP68TCS2CsX5gUWYKUWmKWsJe
	9PBjvMh1xdTAfznycZQjifcZshx6dKAXG3S4T5QeHVSs7qFqhLcn2ZNgJqCXdCZvYvMBY/UaAuA
	O6g0CSmBw1eywkKIb60RbXzHB2UiReqvvGIU+NUNIeluqs/IpbII+i6dpo0lDklBNBfgJXlI0tE
	p19cxH5k=
X-Received: by 2002:a05:6808:2202:b0:582:464b:2944 with SMTP id 5614622812f47-5892cc7e118mr12947922b6e.17.1798484835394;
        Mon, 28 Dec 2026 11:07:15 -0800 (PST)
Received: from fedora (c-76-142-242-58.hsd1.tx.comcast.net. [76.142.242.58])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-585664aad72sm20784629b6e.8.2026.12.28.11.07.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 11:07:14 -0800 (PST)
From: Hezekiah Mogere Joseph Mayaka <hmjm081106@gmail.com>
To: Ho Jie Feng <hjf3108@gmail.com>,
	Maxim Levitsky <maximlevitsky@gmail.com>,
	Alex Dubov <oakad@yahoo.com>,
	Ulf Hansson <ulfh@kernel.org>
Cc: linux-mmc@vger.kernel.org,
	Hezekiah Mogere Joseph Mayaka <hmjm081106@gmail.com>
Subject: [PATCH] memstick: bcm577x5: don't queue card detection during removal
Date: Mon, 28 Dec 2026 13:05:55 -0600
Message-ID: <20261228190555.323534-1-hmjm081106@gmail.com>
X-Mailer: git-send-email 2.98.0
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

When the BCM577x5 driver is being removed, it stops and cleans up the
memory card reader while card detection interrupts are still enabled.
This creates a problem because an interrupt can occur after the
workqueue is flushed and schedule a new card-detection task. The driver
may then free the host memory while that task is still waiting to run,
causing it to access memory that has already been freed
(use-after-free).

The fix is to prevent new card-detection tasks from being scheduled once
the host is marked as removing and wait for any running interrupt
handler to finish before removing the host. This ensures all pending
tasks are completed before the memory is freed.

Fixes: f414941f4393 ("memstick: Add Broadcom BCM57765/BCM57785 host driver")
Signed-off-by: Hezekiah Mogere Joseph Mayaka <hmjm081106@gmail.com>
---
 drivers/memstick/host/bcm577x5_ms.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/memstick/host/bcm577x5_ms.c b/drivers/memstick/host/bcm577x5_ms.c
index a08cabe2c9b8..1eab2af0325e 100644
--- a/drivers/memstick/host/bcm577x5_ms.c
+++ b/drivers/memstick/host/bcm577x5_ms.c
@@ -290,7 +290,8 @@ static irqreturn_t bcm577x5_irq(int irq, void *data)
 				dev_info(&dev->pci_dev->dev, "Card inserted\n");
 			else
 				dev_info(&dev->pci_dev->dev, "Card removed\n");
-			memstick_detect_change(dev->host);
+			if (!dev->host->removing)
+				memstick_detect_change(dev->host);
 		}
 
 		ret = IRQ_HANDLED;
@@ -820,6 +821,7 @@ static void bcm577x5_remove(struct pci_dev *pdev)
 	debugfs_remove(dev->debugfs);
 
 	dev->host->removing = true;
+	synchronize_irq(dev->irq);
 	memstick_remove_host(dev->host);
 
 	/* Cancel the work before interrupts are disabled */
-- 
2.98.0

