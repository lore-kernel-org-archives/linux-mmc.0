Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797002599;
	b=KXGhHeiqzgce5gqZPejp2+obgbqepD9VGqoEkMqsOCBgtRncR1Cqousw4GNYNFw7c6tE
	 wlU2t4S1Sthlqp4Q6y7GEkAhDAZ/4FtDyxRmPkO4W5PExpyI9YuwERH7CUlEkxT3bvWDv
	 LV/7tTLDrp+yRIm6n/ibAjadpU+ubWtIxZIiwQSD/L+tWCvKfnMv3A5n9zKsYXJU7wGTn
	 l6zUtegrlLGWafvpxAWWVCAdepXUVhOHxrfiTqaIeeWqbP9qaiS6F1P+PVEr1mtTwT3TR
	 DU9rsorZ6gBIc8js5tnhze9IEyEmsBampFcCBtkSOVH1vOA/SDm4ZTeFaF5QDMd3csA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797002599;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Jjy2WYdc/82gOntlRhFgWTqzRI1kyXgrFy0cNgLljIE=;
	b=MD32KuoyeKa8SgKfSCUkXyHiBj9peui7CVCUboRPDf3goo+VhsYy3xyKWw/CM1T/Nffu
	 FXwTeghs895AdbfV4FJVet0UnFRG2w61acvKNhA3pafjviefqw99//afrMHSPEtfcIjYT
	 C2+FBxVt8SqX9mXASPirP0rUyAhhgrV0fTMqjry1zj2s0pmxVUgp4pW4rAsUFZmU54/AJ
	 gi4p/mt4W62cTVKS8f+xEyoLihj3zLzNHB4HVoBMcAs7IaHwKvCXPQQsKLtgbF273nV+p
	 InYa2xSrQh6AbAEV4M7drsX97SBYWRKcjWp2kUXSRnCd4SVW4MPP+CZAZlfwMbu85IQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AIaR1Y1x;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3ECD606A32F
	for <linux-mmc@vger.kernel.org>; Fri, 11 Dec 2026 15:23:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3ECD606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AIaR1Y1x
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bc29f6040eso6055905e9.0
        for <linux-mmc@vger.kernel.org>; Fri, 11 Dec 2026 07:23:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797002597; x=1797607397; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Jjy2WYdc/82gOntlRhFgWTqzRI1kyXgrFy0cNgLljIE=;
        b=AIaR1Y1xwmEJESsYvsPpMSOLM7rnkaufrekJvHMpuf6UoVwGCsAK89WUNxpTauW0A8
         FMOH/hpUYuPP45Att6ry0uaKi8GH2YJCFFSD4TXQ+qmO/5zQskQfkNHWIH03aqxYgk+9
         DkbND/az8tfl/ZFOpQnpMW9yLe6JUc5gkveGgZiJIxuWB5MLsaWSYTiKBt2bAp4giN73
         tO5fyToNKzsM34bpY3GPT/lB2KnhbiXPdqq9fMA2tYTndXT2nm3MBuznF3B9GFZWdlUk
         du0KPGVOD9mAI7W+DwiSpwCCnE1obiafQXbNCUHDbGlK+dDY2UCBPBmZYri/Ov29x9W1
         ifvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797002597; x=1797607397;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Jjy2WYdc/82gOntlRhFgWTqzRI1kyXgrFy0cNgLljIE=;
        b=OOwcT5ma0k6I0rB05TmR2MHTElTQVfK+o1zZXkf1YRO0xdXEjBVt9B8gUEGd2PqbK7
         t/BuCW3IGI1ZH3xFId2Ee4lAPNJFHytwOIhxu9vqNHAO18x9G2AcT75dx0rIEn/db9cv
         XIRCj49mJe2KubNPpr3oHsktfERmilZwmFu1tU6sG6GAJgx4vwTw274HCRorQluAgCtN
         hnYE5zwJDgDGRDvyMdTZUuz0Ck2pod/XmRr5phH9z34JPtkF6hYXFrwL3nFcch8Y/Irm
         eeAO3JjseatcqsCU267KTSFVg9e4AcfLSPPh5DQagK2B9Fy7nWOaFldsy8vZfaHEcHzk
         qu2w==
X-Gm-Message-State: APuU4Z/82UWgLdDsBIh9oEVUy+TEdwoDG1P3QZAfJ4r6artfD9QCLmev
	Jw2BI6f45Ldc/CVjUJ8kJwCU1mYXmalA10yoKsjMrDPPv9kbwHQQT/h7ZA2flg==
X-Gm-Gg: AZFdTZfRG21fdt+jfMwWK+g6IegzcgIdCx/M4R9Ur3okemo22H0Pkje+IAnle4BM3SB
	H34VN56GqOYEadNMlivOXGOLMcJQFAqfO77I3/Zn0InhVRN3lOVI1qaoh0FG2gk20sxV+2E+WaN
	0AVxHLxNoNf04RXIk4YffSSPSajQnayJcaaDclyX1XrNCbwYYnZaP6DzhKYRU01qK+48q3YThtD
	vdHiuIu+Eqf+/W1HKi7J+/xgsw98d38KPtoqaSWz3CZFGp06iwgvIVZXKVrrgHzAH+Wm0S1yEmi
	AL4BTwdbAAxv70GvRicZ7IQqDcj04qItgly2VqjU9vqC82uk40Bd+eBy1FceCpU//F9pYkFkjCl
	mq/tRJRwSF2EhA5tpEoOx77DG2a5fSU3X+X2jTml6x3P+vEv65gplWQIbbNrCFd4uxcO980LQRu
	/vQwSV2qNvFHzrLBvO3RmUq+g+GPxfFsAJGaX/Uhflw/IShQe9NQoKB1HBMl/sOZdjtKjlt6BGZ
	jM9WIdoHUlwTe1PEAGxwn/QE/1ygrhKtF3cndfnd/ywAIo9jR1vCBnX51Vh6rZKz2tOX+ISxn/3
	ALdVsvolllbh5NT6RKEU4DgrKlu5fL16fbspod2y6YiIVkO0ufcOZDPaEXbq3yB2HA==
X-Received: by 2002:a05:600c:a20d:b0:4bb:781f:6067 with SMTP id 5b1f17b1804b1-4bc279a1c15mr39029935e9.1.1797002597007;
        Fri, 11 Dec 2026 07:23:17 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:6b2c:c0ec:6fdd:b788])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27bc1a66sm41615075e9.1.2026.12.11.07.23.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 07:23:16 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Subject: [PATCH v5 0/3] Add RZ/G3L HS400 support
Date: Fri, 11 Dec 2026 15:23:12 +0000
Message-Id: <20261211-sdhi_hs400-v5-0-d885ad14bdf6@bp.renesas.com>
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
X-B4-Tracking: v=1; b=H4sIAGAVHGsC/3XNQQrCMBCF4atI1kYyk6RtXHkPEWmSic3CVhIpi
 vTupoJQUZdv4PvnwTKlSJltVw+WaIw5Dn0Zer1irmv7E/Hoy2YosAIAybPv4rHLSgiug2hIo6z
 RACvgkijE2yu2P5TdxXwd0v3VHmG+vjPVMjMCF9xpS95LQCWanb1sEvWU27xxw5nNrRH/eyzek
 4JQt3WQUvz0cunrDy+Lt6rSBhrjbWV+erXwqD68mv8HpdE5b6xrv/w0TU8/pwJAaQEAAA==
To: Wolfram Sang <wsa+renesas@sang-engineering.com>, 
 Ulf Hansson <ulfh@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-mmc@vger.kernel.org, linux-renesas-soc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Biju Das <biju.das.jz@bp.renesas.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797002596; l=2978;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=FR0WlNB2mv5z9J9bI/2c+oAJA5J9vR8odSVWXCqYoTg=;
 b=EtFJmGWKpvOy+U4cWL+A+WiHo7iCUFF8Kpr5SO4YIuiteBanjxMlvWG+3dgoma3uEYOTry2YQ
 px0BEz63TFED0SCCYRgJzlpMB4xf3aax4nd9D8zDk4uTmAlTPwv8FAF
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=wpRHOgCByxZTTs+qorVps0x0LsJ7aUCGsJMLE38BkeA=

RZ/G3L SDHI IP support HS400 and HS400 ES mode. This patch
series aims to add support for HS400 mode. HS400 ES mode
support will be added later.

Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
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
      mmc: renesas_sdhi: Add macros for RZ/G3L TMPPORT2 TMPOUT values
      mmc: renesas_sdhi: Make tmpport2 register configurable per SoC
      mmc: renesas_sdhi: Add RZ/G3L HS400 support

 drivers/mmc/host/renesas_sdhi.h               |   5 ++
 drivers/mmc/host/renesas_sdhi_core.c          | 113 ++++++++++++++++++++++----
 drivers/mmc/host/renesas_sdhi_internal_dmac.c |   8 +-
 include/linux/platform_data/tmio.h            |   4 +
 4 files changed, 111 insertions(+), 19 deletions(-)
---
base-commit: 9210a89a36da80b86847e0bc55a094d05cf57a25
change-id: 20261113-sdhi_hs400-5f08e5237291

Best regards,
-- 
Biju Das <biju.das.jz@bp.renesas.com>

