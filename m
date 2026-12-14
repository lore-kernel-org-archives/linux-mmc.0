Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272472;
	b=p/f5ivtd96TSu/BgUq9AbTm/OYQCkok6SlJgsebpe45L7slbHSBx35T3oJBtDajXMrAw
	 0dVftA0itkpxRfgUHX1MtAeJ2aZqf0ovLdgLp7UMe+CY/yx51+0W4HxD3CeKWkC5T0fwN
	 UM5fAxty4uHnpOTdNCU4D8qrTlKXxFaIFsqhpXMuGTULK4iLXTlsrA7rHPxihqYgjqhza
	 3oqachqAmITUjjaoG7QAk7qNTz9KWb2xqJ+Q00ulk/hNua9pyxKanot+7ksAPdIXzD3NT
	 k0c7ww5edAWVfawJlXwNxx4JHv6YQBEIw6n6tbeFrGazumEuDx3kA1bOP4bDzAHYFDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272472;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Vn5e3muT75le5KEaceukJvAEO/r3PtIV01i3X5dUQ+U=;
	b=y+cfER5Efe+LLUbnQj3Tf1unF/16tRzqp67G3PfRO9f2tye0jpcD5NZBV5et/M7RVz3L
	 wY3sK8tvJx/RqCYYQU3cXB1vEqur0eY8HugBIBWXCVIzT4SEBfGhjIwEF8DyDEbq1p5vR
	 njAjRMHS3QRDgNW662VqM7512IPw4tcA1LK7JIdf1nlZRO8KzzzhUVDuBB2OurfvF14fq
	 soCBK+ZTK9ajB+gCbAnWTEtyvIGmMY077SyZDTb1WOhYUmvCWQ4vWoD76zStGVwSt+FPN
	 exXa+IW7T8iBxqaIrCPdyqUteTxLEQ4pLQyeLrkFzMJjst9ZEnLFiRYoZE/Qxpnb4dQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TVMSDj03;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FCB2606A31D
	for <linux-mmc@vger.kernel.org>; Mon, 14 Dec 2026 18:21:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FCB2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TVMSDj03
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bcb9d0f8c0so3057195e9.0
        for <linux-mmc@vger.kernel.org>; Mon, 14 Dec 2026 10:21:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797272470; x=1797877270; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Vn5e3muT75le5KEaceukJvAEO/r3PtIV01i3X5dUQ+U=;
        b=TVMSDj03bMzYlDpu6fReZldcXrM+VTdbAwrZaCmwRJzPEB2b4DPrq5+S3mk/B87n+R
         qoqH9FIdGgnWmbBeYvqGRd130oZy9oKStUIHjWMBU9WFBaL3Y8qHV7gEq5PPfUvu3Eh6
         zphiI9mmqFc7Np8T/rnyff+tl65aiw0EIzJveNCm3DhyTdlizQ/JFUJR+mZ16+dj7e+T
         uTaLgGkscEGBq7oCEpfaF1WCjs2KRn7RTtvlYSJD/rBUJDWxLrIiex1OGpxoiUO58Qgg
         uM7u09bGM2ldfptwg6bVIzbHV5kei1s0WXE0KkPr+gnurtLEq7/5Kh2WpOMb8Fgn0ebz
         lRDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272470; x=1797877270;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Vn5e3muT75le5KEaceukJvAEO/r3PtIV01i3X5dUQ+U=;
        b=WDdPML2fwixrvcVWkAoUY8VvkvmGZi9E6g2RsDzBYDwLvAcjgqhNu+CWrNMh1Qgl1Q
         vx8ywfTpW/DPAfcdHBV1tpSMGA7+tuZOEZDAv3CddUt1slsxzty3p+sThDZX5cFlUJVQ
         FQ96o0QezrHtuLBQGI+yuMGhm9JRpQEZqlwy3mev4cRc9WcKpuRm62V7X8SfLqt6vqtt
         YmeBYnTOH07HGOLc7KhVKOixC5uqleL7qcrFkIcyamDRogNOViKnqLtuTOK7NELTRirP
         4TbDwDxjuDYhH1IHDsK71WjOsej9T0h6qjo+Rg3Q4/eGWRUlD/vfN/DUAjcX14SY5Rns
         oWmQ==
X-Gm-Message-State: APuU4Z/iMt1CjIU4TwUCXjWyul4uqoMbtfl/GlZ9Ajt7M5JyKf9JwwO2
	RjlK1J0ovPrdVi9NUHzZGzCKbSKNxX4XS1/pLWcJ5BiTrme6kJbtIpOR
X-Gm-Gg: AZFdTZe9akm6JWtA409h6sCIieMoFhYesRsLOOYqQd2AM5HBQbXQ1NqL2GzC3k/+YEU
	9TwgOQvPKbI4WVuYNeDCFPKH6TrLpozQ4BnEvmBEenPOM96JW9ZVEVGFSS/om2dDzj6lJ4+eB+j
	de6wfCbujmUPeOV9b2xv/SSjBkCYAjXBY/IPqHfOszbd25AO9zbZWPW0f0bwsYCihQpwl4lSZG+
	Umsx2gK7BfAZayM3WxOfgEZl+HqJswysGvAEoGE3B0PQJcildyTN9RYnr3Jpqtp3FXgzoan2YPS
	EFa2Q8BeD6CmarkANy5+UY+VzqNAv2GsmEeU2K0BCv0uttVA26+cdKPsdGmfzYRgx3TvtLGRIa7
	50R2vkeF52ww2O/982JGwkVrYQ1ifsnnGerjygAnQqq9/P7T/4dL4+rRU8eIlWyotXmfT0Vzfx5
	3fHcsYxgd24oKKgN+12fo8Y0V3Pt2mSHSgxcKD5xQxqPdRTzjtsEB8pba3ISixWcd3TJUID6atB
	6s+CSZ3qFtwOBz5eDIFoBrPqTZQcwJbAYv8FOz4NKPL0I8TZJVeP2z2U7Ux9hhytWwoxMJ0d/EU
	hzt2cSuT6gW3i4BXlRWQ1cZ4ktY0YYqApGAx/ftnI5FvK1Gh8IFhCCHOAGjLEc0fMw==
X-Received: by 2002:a05:600c:4703:b0:4bd:7fd6:e23d with SMTP id 5b1f17b1804b1-4bd89623362mr19250725e9.4.1797272469631;
        Mon, 14 Dec 2026 10:21:09 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:ee9e:26e7:a321:f165])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27beed39sm334614085e9.1.2026.12.14.10.21.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 10:21:09 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Subject: [PATCH v6 0/3] Add RZ/G3L HS400 support
Date: Mon, 14 Dec 2026 18:21:07 +0000
Message-Id: <20261214-sdhi_hs400-v6-0-03c8ec67199b@bp.renesas.com>
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAJMzIGsC/3XNy2rDMBCF4VcJWldBM7pY7qrvUUrRZVRrUTtIx
 SQEv3vlQKlN3eUZ+P65s0olU2XPpzsrNOeap7EN83RiYXDjB/Ec22Yo0ACA5DUO+X2oSgiuk7C
 kUXbYA2vgUijl6yP2+tb2kOvXVG6P9gzr9SdjtpkZuOBBe4pRAiphX/zlXGik6uo5TJ9sbc34v
 8fmIylIneuSlOLQy63vdl4275XRPdg+etMferXxqHZerf+T0hhC7H1wh17/egTYeb16a7WLoHx
 M5o9fluUbVZWkU6kBAAA=
To: Wolfram Sang <wsa+renesas@sang-engineering.com>, 
 Ulf Hansson <ulfh@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-mmc@vger.kernel.org, linux-renesas-soc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Biju Das <biju.das.jz@bp.renesas.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797272469; l=3617;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=l+kc7Cb5J34Lt/X7CI9+xH1hVsDOPV0pBYv5KF55dyg=;
 b=8AiubOSOss8Qsa3gSGQWwMkOgbG+Jvwm936JtQvdM/hzTL6QCIIPMY2RnQfxcrmOLDx8hCc41
 UZFPUlAZ2qmB/MmzOGowuXkdLBRMhVauJj937T19/L4PqVbzF9ipJ+d
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=wpRHOgCByxZTTs+qorVps0x0LsJ7aUCGsJMLE38BkeA=

RZ/G3L SDHI IP support HS400 and HS400 ES mode. This patch
series aims to add support for HS400 mode. HS400 ES mode
support will be added later.

Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
Changes in v6:
- Patch 1: updated the commit header to mention SCC_HS400MODE1.
- Patch 2: moved the TMPPORT2 HS400EN/HS400OSEL macros to renesas_sdhi.h
  so the per-SoC of_data can use them.
- Patch 3: dropped the hs400_clk variable and use hs400_active only.
- Patch 3: leave HS400 in renesas_sdhi_set_clock() based on
  ios.timing != MMC_TIMING_MMC_HS400 instead of the clock rate.
- Patch 3: allow clock reselection in renesas_sdhi_clk_update() during
  hs400_complete() for RZ/G3L, even though the core is flagged as tuning.
- Link to v5: https://lore.kernel.org/r/20261211-sdhi_hs400-v5-0-d885ad14bdf6@bp.renesas.com

Changes in v5:
- Dropped the patch Save and restore IOVS across suspend/resume.
- Added new patch 1 to replace the TMPPORT2 magic values with
  RZG3L_SDHI_SCC_HS400MODE1_TMPOUT_{3_3V,1_8V} macros.
- Patch 2: made the TMPPORT2 HS400 bits configurable per SoC via
  of_data->tmpport2 instead of an OSEL-only flag; restored the OSEL
  macro with a comment.
- Patch 3: added renesas_sdhi_set_tmpport2() to preserve upper
  TMPPORT2 bits on RZ/G3L and set tmpport2 to HS400EN only.
- Link to v4: https://lore.kernel.org/r/20261124-sdhi_hs400-v4-0-df452ccd9bca@bp.renesas.com

Changes in v4:
- Fixed ios.timing check in renesas_sdhi_set_clock() halves clock.
- Fixed premature SCLKEN enable in renesas_sdhi_hs400_complete().
- Fixed overclock in renesas_sdhi_clk_update() for HS400MODE2.
- Link to v3: https://lore.kernel.org/r/20261117-sdhi_hs400-v3-0-b4659189db69@bp.renesas.com

Changes in v3:
- Clear hs400_active/hs400_clk in renesas_sdhi_reset() after a HW reset.
- Disable SCLKEN before leaving HS400 in renesas_sdhi_set_clock() to
  avoid transiently enabling the clock with stale divider settings.
- Drop the ios.timing check, which bypassed the divider before HS400
  was enabled in hardware and halved the clock; hs400_clk now follows
  hs400_active and the clock is reprogrammed in hs400_complete().
- Link to v2: https://lore.kernel.org/r/20261116-sdhi_hs400-v2-0-de41f7a7f330@bp.renesas.com

Changes in v2:
- Added fixes tag for patch 1
- Using ios.timing to decide whether the HS400 divider restriction applies
  is wrong: mmc_hs400_to_hs200() lowers the clock while ios.timing is still
  HS400 and then walks through DDR52/HS/HS200 before prepare_hs400_tuning()
  clears the HS400 bits, so the divider could stay at 200 MHz or prohibited
  non-zero dividers could be programmed while HS400 is still enabled. So
  tracking HS400 hardware state for RZ/G3L clock programming using 2
  variables hs400_active and hs400_clk in struct renesas_sdhi.
- Link to v1: https://lore.kernel.org/r/20261116-sdhi_hs400-v1-0-c5bedd312408@bp.renesas.com

---
Biju Das (3):
      mmc: renesas_sdhi: Add macros for RZ/G3L SCC_HS400MODE1 TMPOUT values
      mmc: renesas_sdhi: Make tmpport2 register configurable per SoC
      mmc: renesas_sdhi: Add RZ/G3L HS400 support

 drivers/mmc/host/renesas_sdhi.h               |   4 +
 drivers/mmc/host/renesas_sdhi_core.c          | 117 +++++++++++++++++++++-----
 drivers/mmc/host/renesas_sdhi_internal_dmac.c |   8 +-
 include/linux/platform_data/tmio.h            |   4 +
 4 files changed, 112 insertions(+), 21 deletions(-)
---
base-commit: 9210a89a36da80b86847e0bc55a094d05cf57a25
change-id: 20261113-sdhi_hs400-5f08e5237291

Best regards,
-- 
Biju Das <biju.das.jz@bp.renesas.com>

