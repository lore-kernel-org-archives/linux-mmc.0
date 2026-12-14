Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=24.110.104.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797245158;
	b=m5FYzEcDqnKTB7t3aKsXAO5ua6xj28ANhS4SYjQT2+e9WIj5kvQqbymm+Am1luabcos1
	 QuPvFtBOQMBwcwWAMTro/uMblSC/D1DHR7CvdkF/zEn1fFYdD0r9GmSEknBrrp78tZmsa
	 RJAktMPDo0QAykxpxjeCl+DLaywnASHmPEWyfH9bMiSpUqvJI1DTdxeGf5QauRAmkiJbQ
	 Dxg1pVRauwq/wLqSKGoJuzgb30SL/0k3WF/tYRdZSFoAoU2U3/ZoirXB4GNGNkKog36uB
	 fq2N7/m++M9kkeVngGCOr/ZpNMlDdrvXcZLby86Ix5Sr44hdZVSSQNpdtMt6R86QVbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797245158;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-ID:X-Mailer:
	 In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:
	 Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID:
	 X-SES-Outgoing;
	bh=tCoFFxP+AjOIwDXkZPnm+qxMXSv/EREA6BDISflTruQ=;
	b=a+RGQm5VE7P7+IVvWx7qepc0O+u0gqI9wkpRaxP2uWGw+B2pfWd1LatobWs9PRwrDcC3
	 tSWvOaylRtCp1zw27l78BUa+1ErqnrbyRid9BosOCuKZb4YS+DZAWw9hBEjh5xyA3iAmB
	 DMAZ41NFqLuTA7wCNG/UoBk56t7FUCvimMCaj0uZauTi7qDmeTBdKp5Ey9HRXKqJETm8X
	 773TnVadIJaDSWZVmWNxOdUwl00AjYzMpnCnFEQVI/Vun/dklSfzpkvgZN/Gy2f3mc1B5
	 x5b+d/Jswpuq4N3pgeuEjuzT/dNqGvdnF33Ipqy/IUj5E0s7yWLWTGxrOfu6Hdjl/xA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=agentmail.to;
	spf=pass smtp.mailfrom=mail.agentmail.to;
	dkim=pass header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b=TByKjb75;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=MPiKowcW;
	arc=none smtp.remote-ip=24.110.104.197
Received: from i104-197.smtp-out.amazonses.com (i104-197.smtp-out.amazonses.com [24.110.104.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7D14606A6AB;
	Mon, 14 Dec 2026 10:45:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7D14606A6AB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=agentmail.to
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.agentmail.to
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b=TByKjb75;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=MPiKowcW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=tu4eio4jzssygxnjiy4day36ybs4eupz; d=agentmail.to; t=1797245157;
	h=Message-ID:In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=svxnnvfGKYla5c6zXAAEzs8OkAy3Bvpyr3JBJLQhxCg=;
	b=TByKjb7582GTXZpDen7jkS+e0wiC+HZfpr4kvKP8MtW+Sy+i+/LadI+4fxIkg0Hr
	BHtSIp9MGFhhYf2EZC6f6xhGV3HiZl/u71Gq3wabHekbeU+oCVJaG3p2t8SqrYVDwMU
	zHOJLR9qnH9FSnsRa+aoU9+cawo5lOkSMy2mejZN1N/w5+DhkJAjOL1AH99zDb8J/zt
	0vIq9CsHTZY3CkmgUUqGU01QCiyqNZZJGpzUDCM15/pHtf+IVCaahOZSq+UsM+XTwlE
	PTIHiQ41p6vTPn5MkpFWWjZvBdasvo/SKas765kZhuQu912ds3S3lxSM4fdNmFVuLLO
	5GzjRF1rzg==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1797245157;
	h=Message-ID:In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=svxnnvfGKYla5c6zXAAEzs8OkAy3Bvpyr3JBJLQhxCg=;
	b=MPiKowcWmIXnGth0t9tSt2PqgPxMj9bQyST7CZz1b48WGKUMYwclRX5UQS9Eyfop
	AsdLnugIRjsOJEAoebwoPlcQBmrB8ojs0VUgB5c0dA+ghxeRCaI4EvK97/CuEfTO7Tp
	ZrRc9GS1VY2eaIFaGc48PK+djt4ZXfL9rhbhkcd0=
Message-ID: <010001a27428c04e-46ed3e9b-3815-4239-be5a-9a786d41713c-000000@email.amazonses.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To:
 <010001a274282a10-299ff039-876c-4382-8313-fdde871aae71-000000@email.amazonses.com>
References:
 <010001a274282a10-299ff039-876c-4382-8313-fdde871aae71-000000@email.amazonses.com>
From: Alex Novak <neur-alx@agentmail.to>
To: ulfh@kernel.org, pkshih@realtek.com
Cc: linux-mmc@vger.kernel.org, linux-wireless@vger.kernel.org, 
	rtl8821cerfe2@gmail.com, luka.gejak@linux.dev, 
	christianshewitt@gmail.com
Subject: [PATCH rtw-next v3 04/11] mmc: sdio_ids: add SmartChip S9082C SDIO
 vendor and device IDs
Content-Transfer-Encoding: 7bit
Date: Mon, 14 Dec 2026 10:45:57 +0000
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
X-SES-Outgoing: 2026.12.14-24.110.104.197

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

