Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=24.110.104.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797860152;
	b=II/OkGDCsr0mEoOGQaCujlqX0kcNXMl8lGS85LQcwmHgDhVpzreGu8TiAAA2TsTIORRa
	 cADUhUpYSqxF9TvAuIzD++K7AA97m8z3nHQSndS5IQ/Z7Qnk5vnrmTT4k1oCyxGtA7ifm
	 y/5NFX5Q//00ehFKEkJ7JahEcDo8U+q1hSJGuX5Lo90wrDvYZyouYh8WV04XD/qUPWFd6
	 sJ7stuqQC+cIvw1najnYjy+LozJVzqDaa6cDLBI06AlqTXNegreGaj3+2u5Re0vPONIKl
	 cIIXXKYd/izkj/hTgiUtdiNOWWZ5DkWiEfUWuL+x4MnVbhRBkRsSiwb8RcxpEE6Yi/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797860152;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-ID:X-Mailer:
	 In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:
	 Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID:
	 X-SES-Outgoing;
	bh=QzIQpCRslh810JeKDU1SF9jvysiqqhcWxq9vFN/DnHE=;
	b=tLOghtYTaph+WjR12L0OzfyCwek/HuJigwLJ6Af3CZmiAdiZ1axuLj/WceaPbPt2+rRj
	 aYVMm4OVwfoMcuxVNcpRbfp3DOqnyoSTKzD4i5HDr4+3XFa2iTPtYLI3mdVU9R9HnIVdr
	 ircddW24b9Sj+gep3OJWSU8H8wa0HuSeL5jLwNjqmu1T0iKvShsQlCOZ671yP6Oo+OgOg
	 Ox0C5L7+FIxcw1FgpCtJuGGJfCcexmjwPr5+2ETG3YxWH12sgFL/qxMov+ye9usV41xOK
	 YqMPdlYkHNZbuipEgqOXSKs49h1bkcerGtdOwrN8icUG9Jf/ihH/d94m7Xn0A6kAiEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=agentmail.to;
	spf=pass smtp.mailfrom=mail.agentmail.to;
	dkim=pass header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b=bQo1FyJx;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=P7XUeHxq;
	arc=none smtp.remote-ip=24.110.104.197
Received: from i104-197.smtp-out.amazonses.com (i104-197.smtp-out.amazonses.com [24.110.104.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C44A606A31A;
	Mon, 21 Dec 2026 13:35:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C44A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=agentmail.to
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.agentmail.to
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b=bQo1FyJx;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=P7XUeHxq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=tu4eio4jzssygxnjiy4day36ybs4eupz; d=agentmail.to; t=1797860151;
	h=Message-ID:In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=VcbE25q/1QJjO+9VsCCG/vjN//ZS4NRtYi4sO/G/whM=;
	b=bQo1FyJxcgVBZgxAOhkm2bkMdSbz/WxTvNkpmT9Vo4EtajivdPdK5rJxC8zwg8/y
	NLf5mBWTncSTV1oDzs352y/hsTuaLhjk+LqTe1uM9HPTVxksC+JSUgo2tN1q8Mfm4kX
	kshNdoL2HHA0QCXluT+ZAP1HgpxLReSqc5JEOAy8ZLI7P7p0EpdIHKo8+k4tyzsFxa8
	1YkckjtlCdpwmex84tcNtxkLsWDsIt1xhi8JkdDfXaGCJmmzyHxURPoZcN+hX6D/2jI
	Zd12xk4GutXf7pNKi/nypltSddRxfZqVn50r4QO0KLj4hKVT9pOKKZhCa7cQ3kdlfEl
	zrBbWTlLUA==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1797860151;
	h=Message-ID:In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=VcbE25q/1QJjO+9VsCCG/vjN//ZS4NRtYi4sO/G/whM=;
	b=P7XUeHxqqmfGRPOajfOnWEItS+WGcmRzmNhZ75qYG+m6p0ejWSfQf8UrwOwY8FHk
	j1PdIOAHgaYQRd7ELeqGujJDVf6Fk1oVZlqUFfgrERti1tz4LhR6+71eHr7mKiaik7w
	zAvbQd55qs6sYWlG6C2RGhXdMwJou/y8HngyKJNM=
Message-ID: <010001a298d0d050-65288201-0e1d-45e0-856a-c5c9f5ea96a6-000000@email.amazonses.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To:
 <010001a298d089f8-1043d9fb-cc0c-4ec7-9d27-aee0cc8631cb-000000@email.amazonses.com>
References:
 <010001a298d089f8-1043d9fb-cc0c-4ec7-9d27-aee0cc8631cb-000000@email.amazonses.com>
From: Alex Novak <neur-alx@agentmail.to>
To: ulfh@kernel.org, pkshih@realtek.com
Cc: linux-mmc@vger.kernel.org, linux-wireless@vger.kernel.org, 
	rtl8821cerfe2@gmail.com, luka.gejak@linux.dev, 
	christianshewitt@gmail.com
Subject: [PATCH rtw-next v6 04/13] mmc: sdio_ids: add SmartChip S9082C SDIO
 vendor and device IDs
Content-Transfer-Encoding: 7bit
Date: Mon, 21 Dec 2026 13:35:51 +0000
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
X-SES-Outgoing: 2026.12.21-24.110.104.197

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

