Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=78.46.175.68
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798249601;
	b=FLNBfsou6NjWQo6+1TivU2akQs9OK9nXOhQ25+H7Ao0b4EFGJ9n9AwMvCPqVYm+sNbCB
	 eZAwfhLaj6Zptiqvcr3yMQ4jYYWldGgjBLVrD2gVf5SQ29fgKv05VbCRmxPIPZThq+iTx
	 iufSiPI+TItcMLUaPyjsyFNTXdaOMQZkPNYeTk6GqtzVpOxkONYzM6X40wvqwrb4MFuRt
	 1oUlnSdsHFkgrjNpD939+0bgQkq4ltIGN6GZ28lNv5/bEOUPYPtX1qNBnN4JG/SJUd9PN
	 ftl1/ntjMPXeCCHzdHqK7z1yivy1NAoKSskZjNX9Hc5dKQmjGoVVk0/3xd6rNY2+0gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798249601;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=g8BPfkUiIeH+jmvlf0hidpTEBqZymXC9mN4es0hNMgQ=;
	b=Bkx9DU5e8qPeWe0xc6snApmwQnPRhUJH5386Yhp8EhrSD4D8LK6yj3QJWGmKFupt68hh
	 2TaG/3ZucSGvBjuQg691oluNW7oMuLiQk7xBTttt4rZp38AfGgpaK7KCOqlUiZAzz9g/Y
	 /qY3NltXjyDiiSLIoOVlVbTrt66GR8K6BcGqfsK23jj9KFpvibEANrbZqRtP2yrkZwNFi
	 SNaEZax2ehl0WEltJ4k7YmzUZwMbxc+KSH9wT1P0bxQrzHCUcoeQ5cLlzAS7VLAfGoOrw
	 tKhEed6wXDi6sQEuGWzxl9UltACs8Oqbh0C0dcjFqwZ+FHUKHAFb/00MD/QJ1P7a9Pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lucidmail.xyz;
	spf=pass smtp.mailfrom=lucidmail.xyz;
	dkim=pass header.d=lucidmail.xyz header.i=@lucidmail.xyz header.a=rsa-sha256 header.s=dkim header.b=bcpwO6Yh;
	arc=none smtp.remote-ip=78.46.175.68
Received: from mail.lucidmail.xyz (mail.lucidmail.xyz [78.46.175.68])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2CE7606A31A;
	Sat, 26 Dec 2026 01:46:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2CE7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=lucidmail.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lucidmail.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lucidmail.xyz header.i=@lucidmail.xyz header.a=rsa-sha256 header.s=dkim header.b=bcpwO6Yh
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 2489317806D;
	Sat, 26 Dec 2026 02:46:32 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lucidmail.xyz;
	s=dkim; t=1798249592; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding; bh=g8BPfkUiIeH+jmvlf0hidpTEBqZymXC9mN4es0hNMgQ=;
	b=bcpwO6Yh0SoLvxJ296cQ/0LzwYi8Vq+3knOiCw49At5i8jBc7yA2tf4Vq+XAyda+JyGrLT
	F2lYhXfD+brE+Hr4HP0W4mSPs5QDyKn6v2drGp1d9OFFmpJIvVVkXR93SZS+E/xxM2WrV7
	fPo/gkAy2wbNLGIFO+Udg1KEkax8UDl4uzoESVXYTejdrZIvulfSXmLlRcYAGr7k9QY9ES
	uhSALlRn3MO5Fu2ecukBuv79eoDzXk+0AabzWmLM9Emct2hWHJrAgQlEVhM+oGcXgYMxqU
	mLnFM5YxU8/ipfKmLnOJEed1/YEmm/k+a4qij9mpu0haPWdh4EWVK0XS9CH92A==
From: Leonard Widler <leow149@lucidmail.xyz>
To: Ulf Hansson <ulfh@kernel.org>
Cc: linux-mmc@vger.kernel.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Marc Taylor <marctaylor700@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] mmc: pwrseq_simple: Fall back to GPIOs when no reset controller can be made
Date: Sat, 26 Dec 2026 02:46:29 +0100
Message-ID: <20261226014629.440806-1-leow149@lucidmail.xyz>
X-Mailer: git-send-email 2.98.0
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
X-Last-TLS-Session-Version: TLSv1.3

Since pwrseq_simple asks the reset core for a reset control when there is
a single reset GPIO, the probe fails on boards whose GPIO controller does
not use two-cell specifiers: the reset-gpio helper only handles
two-cell GPIO specifiers and returns -ENOENT for anything else. All
Allwinner pin controllers use three cells, and arm64 defconfig has
CONFIG_RESET_GPIO=m, so an mmc-pwrseq-simple with one reset GPIO, the
usual SDIO Wi-Fi setup, no longer probes on them.

Treat -ENOENT as "no reset controller" and drive the GPIO directly, as the
driver does without CONFIG_RESET_GPIO. With a single reset GPIO and
CONFIG_RESET_GPIO enabled, -ENOENT only comes from
__reset_add_reset_gpio_device() refusing a specifier that is not two
cells; a missing property or CONFIG_RESET_GPIO=n already give NULL.

The same failure was reported on the Anbernic RG35XX Plus (H700) [1], in a
thread about teaching the reset core three-cell specifiers. That is the
larger change; this one restores the previous behaviour and is small enough
for the stable kernels.

[1] https://lore.kernel.org/r/CAKNLDZPXzah6h_rj3YmZtf+WvAbFRNVxr2XGnRnuUpfMH-PB0A@mail.gmail.com

The code and this description were written with Claude Opus 5.5, an AI
coding assistant.

Fixes: 73bf4b7381f7 ("mmc: pwrseq_simple: add support for one reset control")
Cc: stable@vger.kernel.org
Signed-off-by: Leonard Widler <leow149@lucidmail.xyz>
---
 drivers/mmc/core/pwrseq_simple.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/mmc/core/pwrseq_simple.c b/drivers/mmc/core/pwrseq_simple.c
index c95cf1662..acc49906c 100644
--- a/drivers/mmc/core/pwrseq_simple.c
+++ b/drivers/mmc/core/pwrseq_simple.c
@@ -137,7 +137,13 @@ static int mmc_pwrseq_simple_probe(struct platform_device *pdev)
 	ngpio = of_count_phandle_with_args(dev->of_node, "reset-gpios", "#gpio-cells");
 	if (ngpio == 1) {
 		pwrseq->reset_ctrl = devm_reset_control_get_optional_shared(dev, NULL);
-		if (IS_ERR(pwrseq->reset_ctrl))
+		/*
+		 * -ENOENT: the GPIO cannot be wrapped as a reset controller
+		 * (e.g. #gpio-cells = <3>), drive it directly below.
+		 */
+		if (PTR_ERR(pwrseq->reset_ctrl) == -ENOENT)
+			pwrseq->reset_ctrl = NULL;
+		else if (IS_ERR(pwrseq->reset_ctrl))
 			return dev_err_probe(dev, PTR_ERR(pwrseq->reset_ctrl),
 					     "reset control not ready\n");
 	}

base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
-- 
2.98.0

