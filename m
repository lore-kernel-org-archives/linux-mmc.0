Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=24.110.104.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797762581;
	b=uUXje/wIE6GOX2VuSTB4tjOMhmXb214GRgOWp9Zd19HJOUnPiXDASCB5Iwr2qwVyEfZX
	 zUnVhUVluS30CzD49CaJ2hQrkDsgVcmtpUeRhqlwQ2tUNhFiybl0gQwKOvbw50q6KMMNG
	 JYOSkoYHuZRuKly+xAXPCm1KWeguZkgFdta1qMQTAhjv6V5IJxR4PhuFKjRoGCqrZfWve
	 bCukimFdiPpSVVYid17IKQa/++gVnVklE4eltVD7VorNW1ZlVAqm2bhIzDU5cbKjZa2XR
	 wk1P29K2HDrcV5JbviJVq7N84A5Ea/gDW0V3MNFbTpbtqWakZoEjXsWJFRnw5AYW+8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797762581;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-ID:X-Mailer:
	 In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:
	 Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID:
	 X-SES-Outgoing;
	bh=QzIQpCRslh810JeKDU1SF9jvysiqqhcWxq9vFN/DnHE=;
	b=F8R+TPGWCgdRKbYwrMF8oJeSi3qJxN8l1eYQE6emoLSfH4l0cp+bn2vlVIi5gMXRHcAb
	 pfBO96+MIuH7uHDCP6p2ac/ER38z8NHYNLpU8tCRF5dZqjtOH6jmobyl+hKLnGS0xLlRZ
	 0bscHbp5M4iM3X2i/pWYzLOq+CRF/6sGQMiEKM8CNT1pZLonzblqdF81HH75t8rRqaTM4
	 xVlda25A0gmVAZ8c6q1g+ly8LVCpskMHKCe0JkSo+YULf1lNMxfZ5wtM18EgmpJahbHld
	 e5DNHxEGzSQpId0XJxLCk8x8ea9qH0a587Ci74jWPV/53ecaTNzW6+cNZE/lEI5ioiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=agentmail.to;
	spf=pass smtp.mailfrom=mail.agentmail.to;
	dkim=pass header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b=Ovrp8cBH;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b="d/VYhFKe";
	arc=none smtp.remote-ip=24.110.104.197
Received: from i104-197.smtp-out.amazonses.com (i104-197.smtp-out.amazonses.com [24.110.104.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA827606A68E;
	Sun, 20 Dec 2026 10:29:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA827606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=agentmail.to
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.agentmail.to
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b=Ovrp8cBH;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=d/VYhFKe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=tu4eio4jzssygxnjiy4day36ybs4eupz; d=agentmail.to; t=1797762576;
	h=Message-ID:In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=VcbE25q/1QJjO+9VsCCG/vjN//ZS4NRtYi4sO/G/whM=;
	b=Ovrp8cBHBE9kbHqLzxxgCVxx98fQDGel6JzQKAu1LYJMBeXUY+num/rF4aTl3XtK
	6r7y1s9PSiPm7ItUQw0ZZqGgbXHjwaEc72FzxevU+EtTsgKNZUUO72J/nw3aMAm4Y8O
	0rwteNGjRM9OQF7X3Ct3l6T2LxWE554t+Su2gZgOBJJ56+Tv8PlZ/IBmwQDVm1gNeSW
	285y2sZ/7Mk2J5DVGDTaAat1J4DNYHooyeHCHUKLj3/uxOBtnIy97U5jYrgKvocrhxs
	aA7ACI/bzuaHnVc5OZnzKzMhJmgHuNNZh3i4KMebXPHGtKDmQqKYB+V/7GyX3WM1LtD
	nmE12TOhJw==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1797762576;
	h=Message-ID:In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=VcbE25q/1QJjO+9VsCCG/vjN//ZS4NRtYi4sO/G/whM=;
	b=d/VYhFKeBw8pnBh70+adBLgwM0q1QYbr8YqCoCwIbRcjc7Aaln1nCPmtHAuI1Alk
	/OZUcSdugo2SH/HTw7TPgb4Q2QxcEOQAsgHAEqy6sPf9lw3n0rbaweNz5hD+Y25HPYL
	c5WZANfKbRjn7Sgk01VsIPEj4skrT0w/KkGxqRJk=
Message-ID: <010001a292ffefcd-9ceca70c-4b80-4c72-8b07-f325cc89ca26-000000@email.amazonses.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To:
 <010001a292ffa5da-a9168576-8108-42ca-846e-e0b950545b67-000000@email.amazonses.com>
References:
 <010001a292ffa5da-a9168576-8108-42ca-846e-e0b950545b67-000000@email.amazonses.com>
From: Alex Novak <neur-alx@agentmail.to>
To: ulfh@kernel.org, pkshih@realtek.com
Cc: linux-mmc@vger.kernel.org, linux-wireless@vger.kernel.org, 
	rtl8821cerfe2@gmail.com, luka.gejak@linux.dev, 
	christianshewitt@gmail.com
Subject: [PATCH rtw-next v5 04/11] mmc: sdio_ids: add SmartChip S9082C SDIO
 vendor and device IDs
Content-Transfer-Encoding: 7bit
Date: Sun, 20 Dec 2026 10:29:36 +0000
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Feedback-ID: ::1.us-east-1.wgLmaF8RxPhbCnEDRCfKTSFPj/DjU1ePwnavZU3/96E=:AmazonSES
X-SES-Outgoing: 2026.12.20-24.110.104.197

Add SDIO_VENDOR_ID_SMARTCHIP (0x02e7) and SDIO_DEVICE_ID_SMARTCHIP_S9082C
(0x9082) for the SmartChip S9082C SDIO Wi-Fi chipset, used by the
rtw88_8189es driver.

Signed-off-by: Alex Novak <neur-alx@agentmail.to>
Acked-by: Ulf Hansson <ulfh@kernel.org>
---
 include/linux/mmc/sdio_ids.h | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/include/linux/mmc/sdio_ids.h b/include/linux/mmc/sdio_ids.h
index dfffda3d8002..3a824dc934a2 100644
--- a/include/linux/mmc/sdio_ids.h
+++ b/include/linux/mmc/sdio_ids.h
@@ -154,6 +154,9 @@
 #define SDIO_DEVICE_ID_RSI_9113			0x9330
 #define SDIO_DEVICE_ID_RSI_9116			0x9116
 
+#define SDIO_VENDOR_ID_SMARTCHIP		0x02e7
+#define SDIO_DEVICE_ID_SMARTCHIP_S9082C		0x9082
+
 #define SDIO_VENDOR_ID_TI_WL1251		0x104c
 #define SDIO_DEVICE_ID_TI_WL1251		0x9066
 
-- 
2.56.1

