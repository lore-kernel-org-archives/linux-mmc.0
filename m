Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374440;
	b=jQXq+x4GwOfJVrS9tjEXh4JGAe7/+NZ8BoWFYbtF7mZN0FttcVLtsV+SnUJxNKgADqOq
	 BNfE5/4hy+g3d1VtaCro+pbLKH5Nqd8i1ypu/AbGvb3GHvbV6t7+iyJ0YNuYUep+mn7gn
	 cLwOi+QJVch6ws2jfn6nYpSpmehHfxtoo/BHtvwMDuG/q8jxxmeGPbr8FiNgJOziuPyQL
	 DexvQAkVlqDsstC+PqmHNvz2mlGrB18wz9TbqDE1bqccv38vPI6IYWRW2CcgXuvqJ4S/S
	 SnsCZHmpAyeCKsSeRQWXrb/rgtJRaVEd1xR9GbCMMZ1IF6vzopX2eQhoa3dnyZhepTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374440;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=bs1sKRmGXCYOA7HB0WwRAtKaVs91swjtXEuRZGjJem0=;
	b=f4S00Q6DbBVzc18VfYX8p8ujLfNUxoyoEJAZKyMP+DgoJTSNd8LbcrNzrguLVdh64UHP
	 gPJjCK/3jiQVYbRD/OzSasKQ3qBl7uTQaIYc2n+5F4yvYLHs0sGefoHrMxb/tXJue3qrJ
	 AwU97mcirB7cE7I49SJWeKufubM12fp6wa8UANMyFiRIAjCyW9Ck7t8Y0CBEVXrcaCgiP
	 pQNqn5CV/7By/heYpbGmyzp8YQJ4ofXcvGW9OdUfY8qfWOi6oOnKIuHw+obql+e3mAG9R
	 OXEWj2jV2Vd5oRM6Sgypf39fSyxUHbLPT7hZ/J7VBAI+++duTQ9EV0hucPhSn5orGWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DC13606A331
	for <linux-mmc@vger.kernel.org>; Tue, 15 Dec 2026 22:40:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DC13606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4c84abcb549so1049006f8f.1
        for <linux-mmc@vger.kernel.org>; Tue, 15 Dec 2026 14:40:40 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374437; x=1797979237;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bs1sKRmGXCYOA7HB0WwRAtKaVs91swjtXEuRZGjJem0=;
        b=Xg4nlvHFnzt3QeWiIWP/WMqB/zVAxEbB+IPQTX59ixEaxlNl3yB4To6tDRU+hMWoGK
         9/cEy/ys+PPANC8P1UHYcDb3/2NsqQ9smbRXQlL7AVLcULbFHolJ7v7GTePuCkFabkfZ
         WX03YuB7H4GDOFILAk5xFarHkQ7LZ1jIOLz9ZKKMrd/lC+kLqXzb+ExxDHg9f48pd4ZK
         RjF6BnI1dbZDt+fI990mJuEmX6JDveFauZNypumaYruffmNThYnUNZpBzq3eiG2/jAjR
         /nkSlV9dpbCHHNTKWCZ1bXmy7706kMUyy3HPOZm01rP6qCiRHe7f3drCDXlHmWZ5fvYQ
         todQ==
X-Forwarded-Encrypted: i=1; AL+hErHumOGW0rUz0bQPlKRF5zHadsotfptKR9cz+52GAo/YYRS37IZt3nW3CrMp6ouaSMIlhBgYa1U7+hQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEOGGckgnWnw9KIrG4+v+bdMoYr6b9HcFM5zH5WX6PPhb/BJe5Q
	1xrHYp+Yi+4Wd1JJNB1a9e/8/rokOvXZHHGZffkwMV7bb19tNVBhGF5d
X-Gm-Gg: AZFdTZcHn1aw62J9+zzqV/jklBHKN2fA/r9PT2fghdYABUtG3a4qPsl3bNk8JajjcN0
	Slvqtd8pvZywjJNhG+xOnYOsGxT5rFUcFY68NxPk7kV2XttvPBvl+zej/7uZYc91YBeltMxZLhF
	7nnzzz9iosxdrpA/rJgpwSHyGFFsNpDzOYiELpG/dRs3MiIUvljElGksqI7H5sro22pFQwn+O+S
	zHQHwgcwHgqUCPdH4Eq0Bfcnm1GpWkhK9LtQGC4Ge9EoZKZ2JutJsokstiDKq1a3N+msHDGvdty
	pqf9cJ77ee6xuDDm7/zbx1CWfG8yn8hLhB5Z5zI5WH35Weik/T8/HWxw1LY+iXjn84cJup2cFwu
	yJbRYZfSHjA3QvrLQ0yRP3ELCQ3QoPehERH7JZL8PhSiLzChQF4Q41IVDzl04Q4x4ZXTwfpz2dQ
	Yt6GeSzQo2FVbryxw88j0DEjNxrvg+O1V2bkvqsLliOACeTXL4146URv+AJCubZDWvGDfMiUdqK
	Q+lqOHNP9EZlOHvpsAKip+ZOH7r/uL9jTcVUQmASMB179o1Va8vc5TD54zaKe8cx2Mqfc0C/q12
	6W8FP5WbNzipCsltxrR5Usdvtek/WYsjgk6aB2OBAZwkHF/+P/XXO4j/oq1+1clgmqRJ82OsPx+
	uI3Wwf8CvOQUD39duahoJ1XBIyg==
X-Received: by 2002:a05:6000:18a5:b0:4c3:5e14:c4 with SMTP id ffacd0b85a97d-4ea5bc73449mr1426975f8f.11.1797374437139;
        Tue, 15 Dec 2026 14:40:37 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5848aaf3sm1397219f8f.2.2026.12.15.14.40.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:40:36 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Ulf Hansson <ulfh@kernel.org>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-mmc@vger.kernel.org
Subject: [PATCH 0/5] mmc: meson-gx: HS400 on the T7
Date: Tue, 15 Dec 2026 22:40:26 +0000
Message-ID: <20261215224031.292008-1-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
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

The meson-gx driver turns HS400 off on every Amlogic SoC, so eMMC
cards stay at HS200. This series enables HS400 on the T7, following
the T7 vendor driver, and enables it on the Khadas VIM4, whose eMMC
(Samsung, eMMC 5.1) has its data strobe wired to the SoC.

 - Patch 1 describes the eMMC reset line of the VIM4. It does not
   depend on the rest.
 - Patch 2 sets up the data strobe and tunes the strobe shift after
   the switch to HS400: it reads EXT_CSD at each of the 64 shifts and
   takes the middle of the longest working range, as mtk-sd does.
   The good range depends on the board.
 - Patch 3 tunes the CMD input delay, which a 200 MHz bus needs.
 - Patch 4 runs the first clock input at 800 MHz in HS400 only, so
   the bus reaches 200 MHz instead of 166 MHz. Other modes keep the
   crystal, as their tuning needs a divider above one.
 - Patch 5 enables HS400 on the VIM4. Without patch 2 the driver
   still clears the HS400 capability, so this patch is safe to apply
   on its own.

Enhanced strobe is not used; the vendor driver does not use it either.

Tested on the Khadas VIM4: sequential reads go from 146 MB/s (HS200)
to 172 MB/s (HS400 at 166 MHz) and 184 MB/s (HS400 at 200 MHz), with
no I/O errors, also after warm reboots. Only this board was tested;
tests on other T7 boards are welcome.

linux-next does not boot on the T7 as is: since 5b07c36129e7
("firmware: arm: scmi: Add centralized detection of truncated
replies") every SCMI clock fails, and the SD and eMMC hosts then fail
to probe. The tests above ran with that check reduced to a warning.
This is unrelated to the series; reported here:
https://lore.kernel.org/arm-scmi/CAJX_Q+21a1UVE1CCXEGQc4-pdgu_fu32ohxspg5h=Sw7zPdKdQ@mail.gmail.com/

Patches 2, 3 and 4 are for the mmc tree, 1 and 5 for the Amlogic tree.

Lucas Tanure (5):
  arm64: dts: amlogic: t7: khadas-vim4: describe the eMMC reset line
  mmc: meson-gx: support HS400 on the T7
  mmc: meson-gx: tune the CMD delay for HS400 on the T7
  mmc: meson-gx: run HS400 at 200 MHz on the T7
  arm64: dts: amlogic: t7: khadas-vim4: enable HS400 on the eMMC

 .../amlogic/amlogic-t7-a311d2-khadas-vim4.dts |   7 +
 drivers/mmc/host/meson-gx-mmc.c               | 173 +++++++++++++++++-
 2 files changed, 174 insertions(+), 6 deletions(-)


base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
-- 
2.56.1

