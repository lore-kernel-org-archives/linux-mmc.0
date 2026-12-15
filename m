Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=24.110.104.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797368029;
	b=JaHV5XVtJDZszsKf5EDb009354Ev4fZ5Czx2QktuJqlmKEvRLozKzx9mLUk23fZ/3NQI
	 SZ1GqhPu7OTsm+nT1Emx0g+NFjOj6c/krxZs9UFrQJJsPbt9JOiwV58eQDeLIGZX4QhkO
	 09e1DiMTdzBN7zzLXG6ZYQHiKwabB984NVXwE/Iby7MXIFLNB9N8H1Igsqin9tfvi48ki
	 nK/pPYrEW08x876defP4bOV41CvGcb1NsoFgwUpKOcXRXNIVyDfTo9kCyRospyMpn7HfJ
	 IFgYGqeEm6fU6i8HnjPq8Z9Jyy1EsnJ5Kurh5jOhDVcO19nToZpaXHAA8Hfx5yDaa5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797368029;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-ID:X-Mailer:
	 In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:
	 Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID:
	 X-SES-Outgoing;
	bh=L+ajZrAkmH/1rmhzaSJOETI24lQykp7KshJaHdQWGao=;
	b=NkH8LTH9zw3puIMVbTMIxiU3NR6S9g2E6SAUbPy6vokFQh6Lb5xsIQeWNl87gtp6fjRJ
	 VmHmlcmepdhb0OOQEVGUFkSDOUHCHyEK0mRbKmMgDcX/h/47sES3Dw/qJlJiP5URqRRet
	 wYLEfC/Q9qXVibuZ3/Mc5aiZ/NEvhqxBn65ptgRxySomBUNrxO8GkGbh+yDv2J9L6b8Tw
	 FsDBomy3jLa8UvKYynWhdTgSAA3klSOMllpyGMcXy9c/kcya0tz7sFogStOUGpJZVXB1m
	 cIq0qth+EPRkZ4+AIdbfgSMjBqm0kYvV/QRjjXQMuX+7qErNA2QCFTFjGA/L3s9w0pA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=agentmail.to;
	spf=pass smtp.mailfrom=mail.agentmail.to;
	dkim=pass header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b=tDu5c4ox;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=S1xaZ3FT;
	arc=none smtp.remote-ip=24.110.104.197
Received: from i104-197.smtp-out.amazonses.com (i104-197.smtp-out.amazonses.com [24.110.104.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4223E60A2615;
	Tue, 15 Dec 2026 20:53:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4223E60A2615
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=agentmail.to
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.agentmail.to
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b=tDu5c4ox;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=S1xaZ3FT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=tu4eio4jzssygxnjiy4day36ybs4eupz; d=agentmail.to; t=1797368029;
	h=Message-ID:In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=TgHUIME5BTwnmThNyI19o6u4PhYXpGhcg4ZiDUOiA7I=;
	b=tDu5c4oxKmoCdDIbfgWdpCz5fLwAV0dXXEZ8kC91VWZ4gnmiDrlQpAsVaqK2CyCp
	zvE+t2lDHu6YBtbgS9Hs6eRrvDwRT5HWK0xmebotrdQ4CLSiyefZ6dgtyWSbnRcjM7X
	LxKxg7Lt4BtovXQ8z6LWxwLe+OXgpvSmRCsKj35JP/Y0xVEQbELHgUAWL8dDuWkMuSi
	pdsnvqP1SToDmUnl/mIup6+4b1jQ3V8EgnW9U9U9NCvNR+nprZhu6dgfsnNsT2on0mN
	f7LUtXOjpSzE8mpAUAUhmB4UHH71cYlFe8J6xR8JCBoRNrotp8NZ62Os4Ez0uX79pjz
	vtOz7/9cWw==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1797368029;
	h=Message-ID:In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=TgHUIME5BTwnmThNyI19o6u4PhYXpGhcg4ZiDUOiA7I=;
	b=S1xaZ3FTm70pTA8Ev8w0ehP9v6ZWIl7k6ReQ9TlKsZXRSNvVwzY5gvXL+BanX9LH
	8C4dEi3Cgxl9cXykEjtwKsuckwWNjH7guz3Ii4rL52BVfA8MHGLeJBvMF4bs6uegNAg
	OxaXcG72eFe0YwRFmxoSm+ra2YXb2UxJco2CWrBQ=
Message-ID: <010001a27b7b9e84-57b2465e-6356-435e-8075-c5ce65944fb7-000000@email.amazonses.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To:
 <010001a27b7b3efd-ec8d8a59-2e97-421f-818d-91cb225ccf26-000000@email.amazonses.com>
References:
 <010001a27b7b3efd-ec8d8a59-2e97-421f-818d-91cb225ccf26-000000@email.amazonses.com>
From: Alex Novak <neur-alx@agentmail.to>
To: ulfh@kernel.org, pkshih@realtek.com
Cc: linux-mmc@vger.kernel.org, linux-wireless@vger.kernel.org, 
	rtl8821cerfe2@gmail.com, luka.gejak@linux.dev, 
	christianshewitt@gmail.com
Subject: [PATCH rtw-next v4 04/11] mmc: sdio_ids: add SmartChip S9082C SDIO
 vendor and device IDs
Content-Transfer-Encoding: 7bit
Date: Tue, 15 Dec 2026 20:53:48 +0000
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
X-SES-Outgoing: 2026.12.15-24.110.104.197

Add SDIO_VENDOR_ID_SMARTCHIP (0x02e7) and SDIO_DEVICE_ID_SMARTCHIP_S9082C
(0x9082) for the SmartChip S9082C SDIO Wi-Fi chipset, used by the
rtw88_8189es driver.

Signed-off-by: Alex Novak <neur-alx@agentmail.to>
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

