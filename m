Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316294;
	b=MaR+olwJaW9n3CD53mHBnVOg98IoHd+t/hqc3js4XrCeFlHj/NLGRNVum0zixk50GjTk
	 o1PhGvJcHILyIDgiPSoSJ46ZjqgFIdT/gRySajBTTTMjoh0rT65wfobT1C6Nqx3WH4+Gk
	 Sd//9z7LMM/wTlqqUWBKiDYyOLbx81flU+4tO+uz7rHfiWIqjV9Jr2ZC3UwlM/orm10ux
	 ZkfPCbggBqrO72aPaEorZ/yVHDoXZbKfnE8U59Pmfg0yWD02P3bpM6YSWvikO35io7yFL
	 ebyfwY1qPmy8JFzrXK72lCHO2uq5L/5TDPPRMZyBcA7RXTLpWbzIAxS5vkasE1eePqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316294;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=EfBK/lurHfzENxk+wUSuTyLmcY5yEb8e+i7j5JKC56k=;
	b=l6f6fqwqz5r0iacqpwwIPi56wOovSN8rMlGCunRx2w2qZCVU+fmAWi7b7HdWsZbJV0T5
	 9Pu6/YuAdUXgjY5RLVCeO8Zub25+ggGTQZbO8dnEOtgRsCKwJEtBZmOROc+jSurOy3/0U
	 eu7FF22zvjd5niqlgYfiAkQ2rjeIwUhi2TPCC1AKX9UtJciHveIswEToLjnArGB/RglDh
	 B8LL0mPxWrI7I/MsYeTaWE1tO3pjoOy2Er6ALUGwZZbjnyeORJjoIrYsR9r8aD6zZXjog
	 Fd8OtuDJFbdrKt5UxRgdiV+eo7O3BDm4G49OBt82WWvO3olGYH9w7+0XZvrv2bZLVUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d7XVK9e0;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18445606A339
	for <linux-mmc@vger.kernel.org>; Thu,  3 Dec 2026 16:44:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18445606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d7XVK9e0
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-386ab9ab619so22066233eec.1
        for <linux-mmc@vger.kernel.org>; Thu, 03 Dec 2026 08:44:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796316293; x=1796921093; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=EfBK/lurHfzENxk+wUSuTyLmcY5yEb8e+i7j5JKC56k=;
        b=d7XVK9e0N5pZOnxmPs4xmhWtM5oGP3Cr7gOy1R2NABPu6L81/zs0l+OWZvvZmvfOsh
         6aPf1glcnE87jp44MMcsWNxmWZwJuHd8nbFHnBZ/q08UeG2bAPq+ltjc/qdrO4crWtxR
         Adil/mdRGHcXYuOGvjY8k26H4Ai/tNmQqtqESstD2KKj3SETwi6PL2RHL7jklP3hXKgZ
         dNFdEXVAMSE+KXAbd2Lkc5VaJ/TPCfMeSJ2LZKMg2oCbrkfLneO3FimPp2PeYjG8uaEk
         3VZeIZFVF7MBWKkRnE3Mqw9QoIw8u3m64P+BYL9YKtuIziiZ2WH3vY4dkGxdAQ7n+xm2
         tqUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796316293; x=1796921093;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EfBK/lurHfzENxk+wUSuTyLmcY5yEb8e+i7j5JKC56k=;
        b=NPdamp/aalnLlDUmjJfaHBqgFMh0pvcPrWE/gj6V0u0XJk2yrllWHhQwoEcGXy/KoM
         TP0xdzK6oyaDySouGJJvA9ChrwAuPE160Iv1s4FwvlFbKAxz3sLbuowymsDm5VQr6/D5
         zQ7ixqBGpx0ATjfAjz+Vnmfh6q7DLyPx2KqEkAdZtS4/HuUf0RlKbtky/y9cLvwseDFg
         cGq9h/pTTRUXM41BMwEj2Isym5/NVrRvo9uJ2rjyLAL6o5v59JnRlD1EKrfb8OhA/8H+
         mHEuyPBGoW9VRtO/sfne6mVsxp9ZqsIFIafiJ+QzAT1aSCMSBTdJkWmiCSqHll2P+7Vq
         PqzQ==
X-Forwarded-Encrypted: i=1; AL+hErEK8deMcoSBK/MiVzkwBJCAr7wV7+P+xtKl4L3z/nUWMyiqhivVjCkTucyZ7SBAqqa52X54Es9eN6E=@vger.kernel.org
X-Gm-Message-State: APuU4Z9VpnWZUOIdI+TO0+7RPwfslLIIFddUMG0teri6tQdhre/hzBmF
	as8tcOIoYoHEwgLrSVJBmB/+0WBd236TicH1KQkmB+UWIx2wDK+tX9DJ
X-Gm-Gg: AZFdTZeKMrxnLjDGbwOug4JgvhXyZN5eF5BK+ddhg7BSuRGIo5wvWch4gRhRi9ebuLL
	8zqJBUI4DI/tS/hCOYh4UDag3A0jymUivbavNmrG8lCMtynqml5bBnxA1AgXLxgBKVeb+nvu8OG
	7iYUKtvWYlJ2tiyInxYABiLNl4Z0iUxAY1vvdwlInklHhBdJ8c8tnEAawbBxSjc2WiNDz1P+m/X
	l3hHiFzLEI8I8z1EXKCUujrkYFNgf5GypVXYv7f9TJCPD9JDjRJnSowwutyy+pl+J5pUJXNOTsa
	xgZmk8PKIfZoUqgV03qu0EwRWz8gTD/KfVcI+NvAWMvC7swn5kA1b1NDA0rZZXg0DV4tNKgc//V
	GtdWb6B8ycgTWXUZgG1ADCnFDJro5VGiF+BKH4Xc93Ps69/ZC2A8GynPEgN3U7Q/3ziBhSje9YK
	YeWHvjCcmNq61+O2AcIxWD6f4nu7hlQvo2dgQLV06YSHByHa/vl36CffshDzSKKd0rDhn2o4/DT
	6DjxjTlI+9GyQYe7/qUA5ncRpIkE/p7YrT3hmtC0HCk31EpGFKyBvKckpKcV1bqsQIdZML4zmLf
	AEkP6a37i7lMV4UJdK5uZZFyWseCMbTxvO1X4PphoQ5HbZV1vh7ETMh8ZGyu6tE6K/svKLrJOgj
	kOpE6vuQVS9UEiNoJBh3nqlGkVNHb//yeJ1ZFYJo=
X-Received: by 2002:a05:693c:88d0:10b0:386:b894:f6dc with SMTP id 5a478bee46e88-386b894f8c8mr32554371eec.2.1796316293063;
        Thu, 03 Dec 2026 08:44:53 -0800 (PST)
Received: from 0.0.4.7.1.0.4.2.ip6.arpa ([2401:7400:c804:b668:b272:9904:c32b:2ee5])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38567cafec4sm143482891eec.26.2026.12.03.08.44.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 08:44:52 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: Ulf Hansson <ulfh@kernel.org>
Cc: Maxim Levitsky <maximlevitsky@gmail.com>,
	Alex Dubov <oakad@yahoo.com>,
	linux-mmc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ho Jie Feng <hjf3108@gmail.com>
Subject: [PATCH v2 0/2] memstick: fixes for mspro_block and ms_block
Date: Fri,  4 Dec 2026 00:42:26 +0800
Message-ID: <20261203164240.31581-1-hjf3108@gmail.com>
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

This series fixes bugs that I found in the memstick core while writing
the bcm577x5_ms host driver for the Broadcom BCM57765/57785 card reader.

Some of these bugs were really rare, so I used Claude to automatically
fuzz access patterns/events to reproduce some of these issues.

Changelog v2:
- Remove patches 1-3 since they are merged
- Add cc: stable
- Make the power off delay a #define and unify with mspro_block
Link to v1: https://lore.kernel.org/linux-mmc/20261109153510.7161-1-hjf3108@gmail.com/

Ho Jie Feng (2):
  memstick: ms_block: keep the power off during a full msb_reset()
  memstick: ms_block: add the missing newline to the parallel switch
    error

 drivers/memstick/core/ms_block.c    | 5 ++++-
 drivers/memstick/core/mspro_block.c | 2 +-
 include/linux/memstick.h            | 2 ++
 3 files changed, 7 insertions(+), 2 deletions(-)


base-commit: 428260df6b8740cfbcbd83c6279109c996366d08
-- 
2.56.1

