Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=24.110.104.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796820547;
	b=NbmI2OnG6hw8ocvQPsU+jTFwiQQDwiB3l0ufOBDhSua/6jspYc02Sn+KhRBo2qKeGyEr
	 ChOSyvYGPLvFdRcGFP/IKWvr2cT390EsFFCNRSB8Ntpweh8aMT+obtjZepk5FainaG2t4
	 mFB5JEy6FYIta27rg/eplDRDoy6dF5THcLTeGppoB93LXCH56cXAWUtZ0v2TwltaOMjqd
	 ilTyBC6BG0EyUldcCHK1yZXb3uc3A8OGC7KHglET0hOQ9zyj6HSRkqFOm+NQkhITPT2YV
	 A4sM1MOB30in9EqG/VHTzvFbKVcK7gkhwLkSv1THMemHsiLYsMHm1N3o2yUKJ8MjDVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796820547;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-ID:X-Mailer:
	 In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:
	 Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID:
	 X-SES-Outgoing;
	bh=tCoFFxP+AjOIwDXkZPnm+qxMXSv/EREA6BDISflTruQ=;
	b=Pf9ZMBoQeiIFoCGtO7PQbcBZmKJxGhZdeVA6WHI3XaKXcn4lYPT90lW6TjjMRJuHWHtR
	 FHYeltf6ac1VjarDgc3P5+rmo8sd+CDGNJ0HUXVZOsEuYqjYyh6gAM3ZNDpzMN0BCiHaq
	 Dds0hjuqRjo0bsiDpMJhK3jsCb6oh8Oo9EGsptYi8qr8ZlR1nerCEo5U7EfdCNqGx3xXo
	 1IM4YCo7cpXRsU3Yeby86eACNtlZZDMBiKLLWvs4FOPKKFwMNZiuVwP7Q9cDot8pgbJ6p
	 /LUYkqoGJPfXz/uGPcstIl2GVdjqMkusqD3r2NEO5CZlSQa94HvXZBL/7y4z25eqDbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=agentmail.to;
	spf=pass smtp.mailfrom=mail.agentmail.to;
	dkim=pass header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b=YfFQ2c6D;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=hZnA67xZ;
	arc=none smtp.remote-ip=24.110.104.197
Received: from i104-197.smtp-out.amazonses.com (i104-197.smtp-out.amazonses.com [24.110.104.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E4B2606A6AD;
	Wed,  9 Dec 2026 12:49:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E4B2606A6AD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=agentmail.to
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.agentmail.to
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b=YfFQ2c6D;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=hZnA67xZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=tu4eio4jzssygxnjiy4day36ybs4eupz; d=agentmail.to; t=1796820543;
	h=Message-ID:In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=svxnnvfGKYla5c6zXAAEzs8OkAy3Bvpyr3JBJLQhxCg=;
	b=YfFQ2c6D5dFPalk03+DGEb/zW+u/EmMizksG/tSWmYx1htzM5WW5Y3jFwQEradwS
	jAfpS6tlXkN4I358rkq70TJStvEQ/IGY22XIY5BUi1CI2UN4AjU+lMZpCK4KQXqnLgI
	nEMl2pLSALJtK4lf+7pLNy/v1a6kDEAtAi2sMUIr5X+wODH17ISKkigy/awnTLlxN6+
	uI03favYhPqPCgFtB8/mZoOyKgnRD1/IdSUOF5N5nB/+aBBDI7q0WHFT2NbPF2q7C7F
	xgwpICmjzybOEaME8cBJ6u1+ndNQ84qBejp8DIzBCPiWXHVKSk2zYHbzfWRb2yTjHJM
	QM5pJO90bw==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1796820543;
	h=Message-ID:In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=svxnnvfGKYla5c6zXAAEzs8OkAy3Bvpyr3JBJLQhxCg=;
	b=hZnA67xZtECtyZc/6kp83MDfi/YGVIVfls+EQNEA66rDKYRP15of41ZQK6xJnDaB
	Q7LN9+2AcwumLGyGIPC74f3V2/K54TiNG2yilawOeFsvQg4jqM1B79Qgog8yZh3DUjx
	8yk6Orm4wujStbJNx5Ka9ndy1EJ3J8363u04cEPo=
Message-ID: <010001a25ad9a664-fd03a553-955e-463b-9c32-c1aef612d44a-000000@email.amazonses.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To:
 <010001a25ad812a1-5ca8e341-a2cb-41c4-8dda-db5365a5f081-000000@email.amazonses.com>
References:
 <010001a25ad812a1-5ca8e341-a2cb-41c4-8dda-db5365a5f081-000000@email.amazonses.com>
From: Alex Novak <neur-alx@agentmail.to>
To: ulfh@kernel.org, pkshih@realtek.com
Cc: linux-mmc@vger.kernel.org, linux-wireless@vger.kernel.org, 
	rtl8821cerfe2@gmail.com, luka.gejak@linux.dev, 
	christianshewitt@gmail.com
Subject: [PATCH rtw-next v2 04/10] mmc: sdio_ids: add SmartChip S9082C SDIO
 vendor and device IDs
Content-Transfer-Encoding: 7bit
Date: Wed, 9 Dec 2026 12:49:03 +0000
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
X-SES-Outgoing: 2026.12.09-24.110.104.197

Add SDIO_VENDOR_ID_SMARTCHIP (0x02e7) and SDIO_DEVICE_ID_SMARTCHIP_S9082C
(0x9082) for the SmartChip S9082C SDIO Wi-Fi chipset, used by the
rtw88_8189es driver.

Signed-off-by: Alex Novak <neur-alx@agentmail.to>
---
 include/linux/mmc/sdio_ids.h | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/include/linux/mmc/sdio_ids.h b/include/linux/mmc/sdio_ids.h
index dfffda3d..3a824dc9 100644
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

