Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798750336;
	b=ycUsVzIEMHATy0t49MRJHipI4WOrol2iRD1zz0V8+Tt3aOfc8pLBcYVV6BgD5+KnIGc4
	 kIJo/l6uOZvWFaA+zQIC3fL/VkT2VID1p7+q9wbebc/eZoZBISWGwNrsCfyTKYuVwbw4k
	 uHdC6JuLAoUBDfO4opR9QwpwwWB3KkH97Ao1U5/AyEeTPI86ocURzDWOMR6aJH4RuwtEl
	 OXx9ojq12iTXNiJr9OMI27k4OkTveVLEbQKJASMC9xyZHR679saP2lYLNvNOiZDvJZE0U
	 ljewWocEoJXK7hucMIg0KpoGHTxsBMN34+nwG6scLnqhDbrnsM2xVdXXfQOTKgYXE8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798750336;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=rDhLsopcCL0JKmxnI6derGGf+za7DtDJQVc0ZY/lagA=;
	b=SpZEXI186YDfXGUxYqKbZ/dkfkq2JHntD1OgLzpWNxKMD4h+PBWoGJ2v6pZrrEB9kH1U
	 gYQIvJZF0ddPuuDG68y2zFp5/GiSjrsh7OGvN9gMrYk3OU3HCWIDMTY1uApcxQj1eGMna
	 oztChgRVe2maIW0xw1TBPdh9q7auVIEndHkb6db68lIvOJUYpiCFJMr1IsEB84HwyKJfA
	 vdSUrAa7D5J7PCqTUCDRrZ1gFZhQKCA0J2Kwh17GIvbkMKHtWUWhwEg5S9Y5oJXB9Z9Gx
	 P1q1NAId1YEHGtJUMx0FMivm9ASM33Au5fFXFT8gTiyHuyOQNcmMp4VNvFdhDJy8RrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sartura.hr;
	spf=pass smtp.mailfrom=sartura.hr;
	dkim=pass header.d=sartura.hr header.i=@sartura.hr header.a=rsa-sha256 header.s=sartura header.b=LdnI0ccq;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22F6A606A685
	for <linux-mmc@vger.kernel.org>; Thu, 31 Dec 2026 20:52:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22F6A606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=sartura.hr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sartura.hr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sartura.hr header.i=@sartura.hr header.a=rsa-sha256 header.s=sartura header.b=LdnI0ccq
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4efce145bdbso4960013f8f.0
        for <linux-mmc@vger.kernel.org>; Thu, 31 Dec 2026 12:52:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sartura.hr; s=sartura; t=1798750334; x=1799355134; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rDhLsopcCL0JKmxnI6derGGf+za7DtDJQVc0ZY/lagA=;
        b=LdnI0ccqPiu34AY5feJjYd8F2piW+vQWQFBYFFAfkS5F1m+F7WHbemTuSiKOCp26qp
         iYelK03EaXIDBPEWLlV0K3ME0doGtxeYiSbB4ZOO70iQd6NzT11HVB1VwJaSpuEtfWvP
         l5i7/65NGM835ku5dALzjaRs6XD7QLf9E9Vge5LOlkpInmM3CMgOisjxoN6G2INxDqZj
         supFSID+DaCiE+h64SC4mqz7ty+pAc9K6eibLF0YXSOONVecz4zCtoijAl/2nyJ6PQ70
         GcJOSfbelkLF5dC8LbnC29MoBQvu6mbYLBsOYqntonwEc5KTva3BZOVkPaadSSeLcVGR
         1uhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798750334; x=1799355134;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rDhLsopcCL0JKmxnI6derGGf+za7DtDJQVc0ZY/lagA=;
        b=Y5HuXXaonHtMqUEfLjRc1Ap52jNVy8gKIP5kTogld831hV9TUUc4ktgD3PWz7s/H2X
         UpaHBvkHwu0a7yhivXVuZuYONSYGxyAxHmbnf47LhJkEhS1zE8uj4F3VZ/hKgbPrdBvR
         FN1UF5ghi+Zd1XLYtsz/QE6jCSuGQn8ooWnpFM1Bf5ifpQgw8llqsFFYZBD2A7hFhv1v
         IMj0cVAH15yObYV9ydiFxttZ14J2EDmEi/g8avk9pUkKDGA/QJLc2knOTogbmnAoVXKx
         EE0rAI3UIFjU8D7Ck8nIoSOgsi/AFK5LkewV/GAJyKF9FJBaJuzzE5FB5l3LNZ6H/bIL
         Zp6Q==
X-Forwarded-Encrypted: i=1; AL+hErFSt3umEktD1z0a6KEUoyltVqGIXyCVDfFFge7pPhBSC4RoAhbrlp/3H0uGzlkbUHk1I2VS0DHNmlY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFvcd/wKoPqmz0nyh2H2gkPsYAUGZCPFEblfC2IsFuEAjtLhVqT
	V6P5yDW6VFZctN3pes6XFkEME+hACw+aLoFB6CWjGmUoB51jTgcR5k4TugYk6PVXLsU=
X-Gm-Gg: AZFdTZf+we9OFlkO+GQHs0UCwfab9zVnPpL/HapLVm8gUWAeS6QVxI6uVHR/M+RO82K
	oXTEoIIca7xkEfB4m6y7C4yy0kNYExA/i+3Qx7hU7EvPd4GQT1zAcYRVdYArq62Pp/OI8qBhciF
	U+LWshLzfWR+zw7ZRYmDLBfZApbBtIq+ieXwRXdgSDTFWrjHfG5zc6JwBEYpG6bqHvBZmOA0i3U
	BMElUlweLbBZN4EZjCx9hS+77d3QMqFShh8t80UoF0Jq2bf85L8ADQLJ5Ns9pgPnn2NI2AbnULD
	ilxV14ZAA/sKLeyuNxymGjozEjAaH9Hv7ecWORyE8EULHmsC3ukLu85PYZDPyQnQe8aJOyLdzxw
	pWQ+qSQ4Ls1UUxjdbBkuBL6NA5/1qfT2pWCGCUSwHsaO9j4C1hwSD2t9S4+x4D6WiLHORvVxDkn
	gu7GmZbB1h8YgsXDGD4sSZuqA4aoshfB4ZL5cgVTykupHodnuF6DPV7N0VV5oPq+KkjSfLWQpSH
	Zm23g/oV44WHDN0d732rRYx+U6RFeGBHmLnSI5DXLNUGfcc99CRAuBSrvSYTVQZGTrBrg0S7tXQ
	pf+SdlI9KvyF9+UZaUzOzrheYbJmXoArM5VXXkFMMvoVw4H8VLt0kJUADkOfjdrsMiWbxLkOctH
	Q8hUdCyu6kEO1LEupkE3ihNRwRoBtEiqfReSSzxj3HfceUTgcZPyBG//d5tgvareq1svXSlvj0q
	JVP+H/Qd/zlcsAfeljczH4tI905IaaYR6cLg1N8bo=
X-Received: by 2002:a05:6000:2dc2:b0:4f1:5e0a:7c6a with SMTP id ffacd0b85a97d-4f15e0a7f40mr32187426f8f.54.1798750334671;
        Thu, 31 Dec 2026 12:52:14 -0800 (PST)
Received: from threadripper-fedora-workstation (d-zg2-125.globalnet.hr. [213.149.37.125])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm70883289f8f.6.2026.12.31.12.52.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 12:52:14 -0800 (PST)
From: Robert Marko <robert.marko@sartura.hr>
X-Google-Original-From: Robert Marko <robimarko@gmail.com>
To: ulfh@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	nicolas.ferre@microchip.com,
	alexandre.belloni@bootlin.com,
	claudiu.beznea@tuxon.dev,
	adrian.hunter@intel.com,
	aubin.constans@microchip.com,
	ehristev@kernel.org,
	linux-mmc@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Cc: luka.perkov@sartura.hr,
	Robert Marko <robert.marko@sartura.hr>
Subject: [PATCH v4 1/4] dt-bindings: mmc: atmel,sama5d2-sdhci: add LAN969x compatible
Date: Thu, 31 Dec 2026 21:51:15 +0100
Message-ID: <20261231205203.1472700-2-robimarko@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231205203.1472700-1-robimarko@gmail.com>
References: <20261231205203.1472700-1-robimarko@gmail.com>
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

From: Robert Marko <robert.marko@sartura.hr>

Document the SDMMC controller found on Microchip LAN969x SoCs.

Despite sharing the register layout with SAM9X60, LAN969x requires a
controller reset before stopping the generated clock, making a SAM9X60
fallback unsuitable.

Signed-off-by: Robert Marko <robert.marko@sartura.hr>
---
Changes in v4:
* Clarify why gating GCLK without a reset rules out a SAM9X60 fallback.

Changes in v3:
* Drop the SAM9X60 fallback to avoid unsafe clock gating on older kernels.
* Drop Conor Dooley's Acked-by as the compatible list has changed.

Changes in v2:
* Clarify the relationship between the LAN969x and SAM9X60 controllers.
* Add Conor Dooley's Acked-by.

 Documentation/devicetree/bindings/mmc/atmel,sama5d2-sdhci.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/mmc/atmel,sama5d2-sdhci.yaml b/Documentation/devicetree/bindings/mmc/atmel,sama5d2-sdhci.yaml
index ba75623b7778b..107ac6aed627c 100644
--- a/Documentation/devicetree/bindings/mmc/atmel,sama5d2-sdhci.yaml
+++ b/Documentation/devicetree/bindings/mmc/atmel,sama5d2-sdhci.yaml
@@ -18,6 +18,7 @@ properties:
     oneOf:
       - enum:
           - atmel,sama5d2-sdhci
+          - microchip,lan9691-sdhci
           - microchip,sam9x60-sdhci
       - items:
           - enum:
-- 
2.98.0

