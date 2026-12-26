Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798321562;
	b=AlWQZldLN8GqeR6efb20SPL5R7IPX6ARsDLr0C+71+A7uJn3FAbG4t3mt48re1KLHu7Q
	 t4Q0po9AmCTAJtA4PTfevLwIgnJxYXzJjRL71bVfEwmdTUFOEY2sO/NH7TLbn7A3uG4yf
	 1EU527+b+4C8TTbMQgVE3yG5cnAO0SyfODN5fbuCycFgXlVjwv4HRqOlL8HSJwDQP1TLw
	 PXUR+4m4jRcIvyniOslNpW5r5i4BMg0/zcQIuOMyFnhajBTwzPqZDzn3Gu0vdaLzKYHUD
	 wW2nqlW7WRZ5f5ICK+S0Jm4oZZMTQtrLiEV3qOGVCNWUaBEfg+mR/zWRFtZ21m4CZyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798321562;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=EZyHz1L2FFGfsjJs5Jn96WvoGgvZFEct6l6YmzMMSe8=;
	b=1GOyd5OYFyHUWHbVcF/OAi7OR5e/2MeJA2F+MNFRfl4jznPSJnOONSx7jjp4yy3cMjew
	 rBEwbRyldUTva3JY4FdEdNJ9a6xID1b4MGu29uPFXb6OWSGe1khUvUo0FB0w7m2SzEL+U
	 GX13rBG+HDNs7Jve7HY3Yvf1wtF99xljcTTb3XJhTzliXsrmzmOJOUSe1xxRL34ZgxJFI
	 UX6L70Vk6kNjan+Q9sdkF2uLodIlwXVcjGbQp7X+Cz3pmiR368Bi38+1d6ovzZXB6vYE7
	 CJcNhp030Ys74nFj9in8pux6ckxSVkqWGPQoMsHHtpT0aujz1/wIlAAyvKbYnDk9uEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vkSLKyiY;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1726606A31A
	for <linux-mmc@vger.kernel.org>; Sat, 26 Dec 2026 21:46:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1726606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vkSLKyiY
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c598e30a5a8so599321066b.2
        for <linux-mmc@vger.kernel.org>; Sat, 26 Dec 2026 13:46:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798321560; x=1798926360; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EZyHz1L2FFGfsjJs5Jn96WvoGgvZFEct6l6YmzMMSe8=;
        b=vkSLKyiYTv65abvo4McMICbr7a7yXmsfe4wqX+kz2Eww+SzpAJHrSYgSQnVtYs9zVX
         uoIAdZYmLeU8eBHV4H/HlAjs+Oy4i9vDmeiEf9Eb82TPfQYEJze4IAC020DQb9132rGu
         x6TpDOPPI/iqH09QpNyQHMO5vGtNXDNhNiZ2+K5MH1gqj8i+XqPSrzjlSLYSr1FAXXtD
         LEkF94Irm6otHkFT3wlBgzNh1GvO+tFk2/qfcqrviP+xBmnurlGnzHFGnhhULI/UzPBy
         Qbp1Tsmxjl6is4bvAdx+jGc++Eg1kqGi9A1FTm2FLKnpxJbbTGbWvDw/CQzGGXADRuf9
         hayA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798321560; x=1798926360;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EZyHz1L2FFGfsjJs5Jn96WvoGgvZFEct6l6YmzMMSe8=;
        b=zGnALYKHCLOEZfTJTy87L/HxvF0WkMAmEW4Ud/DR/ROSHczKE9NkEQH60PH+mF+Bhe
         tNM7+c8ZRO9XqK83Uf50wpc2oegW7WINMRdt2C4GB7FSMDrWwsTG5M3gHQXA3n59++Pv
         lxshF9WpVGROl2TUmPaABX2IwKq4c5bGyDv7cR3xxN1rlCftY/I8H54dFctmfeK/qsFf
         rBv/v3e7Y3alt2H5dpgZOiBy+fGPtTa3ZxbnwQuSknK7qVh2TlSj1SDwfvNF3hjhRyPX
         qmFKZ2bL2NeEnguhQh6SRB163i69/61Ni6uo25Z66h5jASEiZC8Or7pzG3kVX5yhWGQQ
         iGSg==
X-Gm-Message-State: AB4q+uHfwxkfhY1bNBVq+31STjhXdvH+aI9JckMLh37SJhTekiZTwEC8
	A8HiXfCcEZ3s8nVy48WThX7bnesp8dNZot7YibPg1dzUd07edmC8fX7j
X-Gm-Gg: AZFdTZe549NL3LG7aKVE77rAe4prDotNH95CCgG1cnOwYLHSmLMDYBTDU65ekqM/DiF
	7voKG9uWN1NsVhSqf97Y9VKSU72ZfkeJjSDk7Gfan9h1pNBO0Hq1GtZ4dZGbvC1R5K8YoR3OBUu
	9w+hJtFaZ3T07wqIr3NcXQiNKE3RIshOewFb+JnJLtBcLaTDTBD9EZmHcx6srbQXOhzwSCvK63l
	FiP59Jce7HIk27PVE1O1fhUjsW9NJzqbX9+KWDFL4vtu4FiY+WSCp4GNzTzlnKMlwkUvbY3/7R6
	rEjlvQOPSmM8XfL8qDBm6KNVkQDzkjrLPH0zxor5VmpeQVsRHBEomlz7usYnmC2xtsYjENKCNAD
	TDlUtfRdWqB5AtsyUY/S+9+ZSzl3ygMNcmgfaon85wYcOcumRxLHRoxB+UuCTRtIOr0etDvKltp
	ukWGDOJx0DHnACgZpO6OIw8Ggv/MC2c8LcQVxoyFX5IhDq+Z+R8AH0ck8D34fXRR1mbPMxQqOxZ
	njjyMzKY97SEmLJK3Z7DqfAv5tPeX5dhInrq7kCHGKYLAv6NSS58FmLABDZbdyWQ6aJsjydRE2M
	bUw1MDCBYShldjHEmGPXwJjglY/YjLhAv6/pnwcnfg2Wtj0gilFUEQbgB5oHldhLYyHPQrMNZPQ
	Rnug8NLNW5R2i1Xhh16bmDjNdNno=
X-Received: by 2002:a17:907:d402:b0:c58:f229:450e with SMTP id a640c23a62f3a-c59ea957352mr925791066b.46.1798321560089;
        Sat, 26 Dec 2026 13:46:00 -0800 (PST)
Received: from [127.0.1.1] (p200300c8273c0500cf4bd438186579b1.dip0.t-ipconnect.de. [2003:c8:273c:500:cf4b:d438:1865:79b1])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f3168sm630898066b.35.2026.12.26.13.45.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 13:45:58 -0800 (PST)
From: Alex Novak <alx.linux.dev@gmail.com>
To: ulfh@kernel.org,
	pkshih@realtek.com
Cc: linux-mmc@vger.kernel.org,
	linux-wireless@vger.kernel.org,
	rtl8821cerfe2@gmail.com,
	luka.gejak@linux.dev,
	christianshewitt@gmail.com
Subject: [PATCH rtw-next v7 04/13] mmc: sdio_ids: add SmartChip S9082C SDIO vendor and device IDs
Date: Sat, 26 Dec 2026 22:45:57 +0100
Message-ID: <20261226214557.244672-1-alx.linux.dev@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261226214549.244656-1-alx.linux.dev@gmail.com>
References: <20261226214549.244656-1-alx.linux.dev@gmail.com>
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Add SDIO_VENDOR_ID_SMARTCHIP (0x02e7) and SDIO_DEVICE_ID_SMARTCHIP_S9082C
(0x9082) for the SmartChip S9082C SDIO Wi-Fi chipset, used by the
rtw88_8189es driver.

Signed-off-by: Alex Novak <alx.linux.dev@gmail.com>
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

