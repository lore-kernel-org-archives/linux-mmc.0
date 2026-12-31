Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798739173;
	b=5jmjyNkf2Q2POpz58xvUigsM6VF52XJAzvPfvsMsvwRcbClenv0BNa1oVQAoPYZgk2Kk
	 t1LVH6lapeu68BEtbbMsbu6GdKRRFYKiZt7BKpgzJar9thl9OPrwtioVn9ag2bGCkSZq7
	 M5qwSgUUmno6YztfP6KaLE4dNAwlG0GeeF0DH7mdyaMzSz8AFOfYiI3XzsIFawVyas7s1
	 sCihGYJXQmQ2BkWR/zwHkHFH/xuP7HbHrlRedgPKu6tNQ5+bcKAaCvlpXLdr5Wk3QkPZL
	 VdVxTAelfJZyvwQG1iMB1K+tQe8Q2EpwujMHfCFDbO2eBHE9SOJ4SBVVEBWoHjZ5Ctg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798739173;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xTIf+X2QZ/qlby+VyqOoE45pYXA1ojdYiTJjMrw0gyY=;
	b=C6ByyNXcuEMz65l6CkSS76KT3bt0th6U3Y5/gz9lQ8DV5gOFX8KUTC/nFqv6eQptnU0F
	 Xz6QUJGFIg7mwZ/s29N70/sbV16mC6QjVQh5LgUi2KzLoC8YyEqt2CO4DxZf1aLLTJLE5
	 O9SqK7i5s4pRLDZOTVN0FfjpG8Zcuu2Ey1T8YfgVjomdwjA4/YUCg0OWjCNaX/BcNChD2
	 H4EkkYYlEdhKwoEV8t72fxI3N9XOiklxIKGl7soaIwX4pX/tnTTZLG0tPfvR96TGbreFO
	 INip+nRXzdyGIbWcy80Jr9Y3LDCVOFpRkk558k1enl4KgDiACoGFNMvGAMF+UPPN/kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sartura.hr;
	spf=pass smtp.mailfrom=sartura.hr;
	dkim=pass header.d=sartura.hr header.i=@sartura.hr header.a=rsa-sha256 header.s=sartura header.b=wTxlZYPA;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D69D6606A68C
	for <linux-mmc@vger.kernel.org>; Thu, 31 Dec 2026 17:46:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D69D6606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=sartura.hr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sartura.hr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sartura.hr header.i=@sartura.hr header.a=rsa-sha256 header.s=sartura header.b=wTxlZYPA
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bd85564de9so56144185e9.2
        for <linux-mmc@vger.kernel.org>; Thu, 31 Dec 2026 09:46:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sartura.hr; s=sartura; t=1798739171; x=1799343971; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xTIf+X2QZ/qlby+VyqOoE45pYXA1ojdYiTJjMrw0gyY=;
        b=wTxlZYPA5AGwTqiTlVFuIGmEqqbIl2r0wu8LRqV/OT07jv610WSAyx7gj4AtCn7/pY
         AsJX4y0j6OLB7RX8S5pqIVXfQi4Ygc6vCGn1eqHPlRB00l/YhLC+g4yPDUv0bbZjP0Tr
         7z51YUPnHDcH0NT1hSIjWB3g8sc5WdQt93ZxHu7zBvEBsHL8fqFMIQg+dEiXO/FZIfwB
         RYR/0H+oCzUWqniqQcPBMi9frzzdmV4vSLruq4xk7qo5W1R6wT+bd9zIAExZuFCPvI+T
         iCpP6mLeTgDLryBm3+4E4yNDC6WMSvOxHoES/xwxxDZ953wQ14Hu/Qx6uwEwkuBBiFxt
         r9Jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798739171; x=1799343971;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xTIf+X2QZ/qlby+VyqOoE45pYXA1ojdYiTJjMrw0gyY=;
        b=laSPCZi2LJB76TousMVMMI60RhcbMTK85+wlOLZCv+olrTXz/Sy57TcqXfFoL9lygw
         HVP3xykhR27O5mPpxF7FXsKSUksvPNLz5XMinhMF6WOUVQKZg6MlEQXQNeTy1esgjVoR
         kv5iPDRD8KLWBrzCAdHmlZFvBiloTgv2srszPmP3uD5GkvrsEAIAycTk9zAx0s7P7phu
         s8wZFPb+eEnf9d6TixY4j7TH50YmnIH+Yxtb3Sd7srK1Tnbz8HgO2hVZZW6xPcbH+eI8
         f/G1nqW+DohDfYrkbNoHDUwGBFQNFBHKlaqzOV39ZZtqtUNu30O+MVtLXPmffJYl1O2X
         No7Q==
X-Forwarded-Encrypted: i=1; AL+hErEWDZRlwpZY81dYavamJHtEhC3EGVyQtGCppvlC8YcN2lhWULhODzrClTyOAoMI6AK2lc8Sdr1l4Qs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGqQoY/7KBotpAbJxkfffHJ9E0VxYoDYXKwmmj/LREowfVDUYiH
	WWidHK+jbINiUDSU51qhp8Gi4mlpcbOEP2U8cSjW9DDzdMGUlWPlzMA2+Z5ia+ztxvo=
X-Gm-Gg: AZFdTZea6cmKXJnVcxU878zBFCUBFHQTPu6p1JOAnscIccOUjiXNuQIyN+SJIcqzxrd
	qIV3I+CmAyyTaS1rXhxXojvh0Et38HUW+Ki7T6ikobYcqQv7uMwaG6Tryc/MaOL1rze+joRStpR
	MJI0mGwGyXQ5wtlmu4tFZBMoTR7+TYIJyl1v5WDsBjCI+fakETHnOoI08SHT7uxsUooRVy8d63L
	VqLduNpFD1DTzHi4t+SxfsfZaOa/1nBjHb6ygm65NVzSnGvbbGC4zb/uvaWg9rkDY5AI4YX5IyY
	KSFaSy/3aEurpzSmDs0R/cmNznXUKjrM5JOFWqnhoXxvz5J681QHvJpadYZDj5eEpa9ULq1RLCZ
	u1EHHLm8Dz5Fm3N6iYbonWnbiTh2FHPX/t6Lrf00WQoRgss0hmypFSOmVzgK2cha6Zxh0qaxi1y
	PTg87fRhqeNFccmbmK3OIbnk0SouBI0HomR7vsNtRoHmvW6k4AiIVhJ0gfpWNj661G9L2RbbNeX
	4MnIuPw2veFhr5gLlBIUYOYhv6h7naroJ0GLXzPtn1WLfb8APARv5K+RGYQM2f9sWkSqxevVfLD
	ZNSzOPm3S8irZDDPA1gP5FR6tLBraGQAwOOAFu5CwD6t4z0dw4hy0qqsP/XHQbPk4WM7r7bjQTU
	XvNK+LbllyBncJYFY+JsNBVrKGOfTD8/Y7biUzcZfFV0d80NOUMCXqNQ9MHwye9I/QMF3w68S55
	PrC48+/gOBcYEIqY/0yOCLNp5tU1L5XsSXg2vODPwRxwAG
X-Received: by 2002:a05:600c:1d02:b0:4bd:d20f:7991 with SMTP id 5b1f17b1804b1-4bdd20f7c8dmr444814355e9.2.1798739171185;
        Thu, 31 Dec 2026 09:46:11 -0800 (PST)
Received: from threadripper-fedora-workstation (d-zg2-125.globalnet.hr. [213.149.37.125])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb101d0a1sm954853875e9.5.2026.12.31.09.46.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 09:46:10 -0800 (PST)
From: Robert Marko <robert.marko@sartura.hr>
To: ulfh@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	nicolas.ferre@microchip.com,
	alexandre.belloni@bootlin.com,
	claudiu.beznea@tuxon.dev,
	aubin.constans@microchip.com,
	ehristev@kernel.org,
	adrian.hunter@intel.com,
	linux-mmc@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Cc: luka.perkov@sartura.hr,
	Robert Marko <robert.marko@sartura.hr>
Subject: [PATCH v3 2/5] dt-bindings: mmc: atmel,sama5d2-sdhci: add LAN969x compatible
Date: Thu, 31 Dec 2026 18:45:07 +0100
Message-ID: <20261231174601.1011498-3-robert.marko@sartura.hr>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231174601.1011498-1-robert.marko@sartura.hr>
References: <20261231174601.1011498-1-robert.marko@sartura.hr>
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

The LAN969x SDHCI controller shares the SAM9X60 register layout but can
stop responding if its clocks are gated during runtime suspend.

Add microchip,lan9691-sdhci without a SAM9X60 fallback so that older
kernels cannot bind the controller and gate its clocks.

Signed-off-by: Robert Marko <robert.marko@sartura.hr>
---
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

