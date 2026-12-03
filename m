Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316332;
	b=HgatPDVetGZzXqTdt3kv8aDv8L+w5b345nEm/od32Q6po8WUeUgImVXh5CrtSPVfZ/iE
	 nZztAK8IjoS30VoB1aD7M/VP1bOwxedzokXSd+O3nx2QI6L5Bl1Ho9LtwOAqDXociEVyu
	 uSwuWfYGkkREIxfpHio/HA+7QhgDjCNV/GdU7rUbDo+sOwOZE74YBQAcLellCJBhsuFHG
	 CUkAdBCKuhp9eDN5DA5jWh4/SyxL+qrVenUpiVpiw3cp+3HJ7NFeJLTA3EI5197L2g242
	 xBJnD8Reho9D6YYhItIpOnZeaHRfIunstM5Z8y2qZDHM8p9oxfED2n0z7d1C0wYxC8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316332;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tWWCfx3xKV9Pay0pNre6oTEvZl9I54kCBCsTPSebdqE=;
	b=NHqOXgrtwcUt7sCsB3mQP14tTmrzl9qetk7fr8W/x3QHxbAA1Fl09gsOpPgpwy5D4DLe
	 UNcegQBdRPrDLXc2TLUw+QEi5pMEB3/ZvY1Z+R7hHEWA71fvQNPK21DREsUQxr/sQezbo
	 BF/4WXZr0PiVwQlYULzjGCUVmfhVFlTU2YEnSFH9h71VZGD5Zk2tvtT+YDX0imQ+0kr64
	 Uniq2/hKjt88Jiedy4Bj0NH2aVflEfr6daHEBhpho7dorM73HrtRz1D285Q6jixWRPiEO
	 sn/oRSXM84jN0+eO3jdc2LbjuWO+HNlxfa9rWZzYzoUlZWPqSQMbVKv0Tb7NXRISt7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uV2+cdLz;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8A98606A338
	for <linux-mmc@vger.kernel.org>; Thu,  3 Dec 2026 16:45:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8A98606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uV2+cdLz
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-385d8a00598so25063837eec.1
        for <linux-mmc@vger.kernel.org>; Thu, 03 Dec 2026 08:45:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796316331; x=1796921131; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tWWCfx3xKV9Pay0pNre6oTEvZl9I54kCBCsTPSebdqE=;
        b=uV2+cdLzeooxOk3i/1AdakW1tV/sIk1G65ZU7u9DJXgbTFIjNy0lZhZH68uKLdLHb1
         SmZuhzzRDQzqPKCev8k2r3G6DbXRK5rP4XjM+01fRMBvej5HkDxZOhjRb3A3OoveNmPm
         wMGXtGJ84AHh3ZGYsinVZ6vQTBtKkZWyzmHljT7TNjQyPiT02+xcEAXvCupQbf6x/MQ/
         +9LLreg/2Kayw7BFqggdG6azDZ9vXq6X+isDfRu52wcmQ8ylx8TzrlyJYB/79Qodksyf
         Y72pGI+vjchxEA9ZD66rflcLrgeveXzjQDFxCENfKinojh/vt6lPpKwBMcdYRccfoh+f
         myUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796316331; x=1796921131;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tWWCfx3xKV9Pay0pNre6oTEvZl9I54kCBCsTPSebdqE=;
        b=xmzUtGlEmPFnnHujyx9/nemVG/xvaNOmm7Cv4gj25+A3R6w2Cgil+m3IQeuaNgWqla
         EmX3KcBbdHwivnvpaLBlg2LRaQ8W1l8AseutpvqPmcfljjR9jjPfKKQEehQwPfdpQ5xZ
         FtCzBlMMzz7XoXmrfpUvCIYDZh27iHzjCpNHUr+XWyCXPP0lzZ0FSXScqJSxe/djWGWW
         yl9JEIMZjc3ivhF2r3q6ZrxUnneG1Ts+nsReGwgHRSHkSxvRAnz80JoNc3z0yDCsVOEk
         Y9yQLfRZqnGD6vp2CP5qxLedZTgX/OQy8ps77e2Xkss/Y8XU9xhMZlxBftW42XbO/X3K
         LE7g==
X-Forwarded-Encrypted: i=1; AL+hErGBA2e03NXFurkBJnJI1V/TMAdABdmpiAkJ7Yfcz1uvY+sLjfPixe1LO5jfLzeusWNnM5XUvoARBsE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/hshCvR9Img7ZZdWAUJTDN++aeC73vPfJ2ajxqc7wj5SeEc5wi
	5xXnOlnCBPCc/6Y+HC6GPn9dz+IvTOZSi8ChPmEQEp0WfntaQCiklmbp
X-Gm-Gg: AZFdTZcnSCLOTScX55fVmQUovDmKcjLJ249HCrCP1ywmxZO2ODRYKWz7Evpg9dQY5Dm
	y985OPP5xtlC1fqsc29GY3otlzFewEfCuu5dZ/6C8Kdm2JLS/csCW9DXYHXz46RPpFaXanyCKmx
	ucXoJ/e603nDnt0yerUlIvPwVOhIEO42EtnxS1QUCjS4ViwxgUTaORo/gf1BoahtNYOsOigRG4O
	DrzILiN7hL/25wuBfNWcC1v343PLYEFb3PsbA1CtjoHMRAKDbjZCo9IQyW8EpdeVVrQdW18qZOv
	7d1ImLPEWDEQtnH3WakQVRWEp55MLp0TP+3jkc1ROJLuh3U7l2lm/KtbstEYNhCkQA4ycfVyW8K
	YQvMJGvg60GAccwVWUys+A9wuPqaHUfTcW+fZtNJgrxPcrTZR5OvOxPBDYr3VWOwMUOqVQd6imR
	u2C9zZMYBBQsxRZVa5MR919StmTvHg+08NE05fi6AEW+G0ymWSg0PClAZkBfYID/vR0cv0jGpRs
	lwH9hmDiWRhH0JXy05p+aj6gYPx2ECfWuSFSNZhsxrSbQ1YQGB8QS5GNNKSnvUeQRKH1mlazVMK
	6OUUA4t2dlUi6EhhvheK9bjwbjPZ+ueDGaCKC8feFic376GrPAnWIET4KbV5FSB63yimaN9/Xu/
	7VY2GISssDMzT2pnKioVgwrEEwahL+nJYR1IkMEY=
X-Received: by 2002:a05:693c:42c3:b0:387:492c:9c69 with SMTP id 5a478bee46e88-387492c9f99mr1065166eec.36.1796316330807;
        Thu, 03 Dec 2026 08:45:30 -0800 (PST)
Received: from 0.0.4.7.1.0.4.2.ip6.arpa ([2401:7400:c804:b668:b272:9904:c32b:2ee5])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38567cafec4sm143482891eec.26.2026.12.03.08.45.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 08:45:30 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: Ulf Hansson <ulfh@kernel.org>
Cc: Maxim Levitsky <maximlevitsky@gmail.com>,
	Alex Dubov <oakad@yahoo.com>,
	linux-mmc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ho Jie Feng <hjf3108@gmail.com>,
	stable@vger.kernel.org,
	Hemanth Selam <hemanth.selam@gmail.com>,
	Thomas Fourier <fourier.thomas@gmail.com>,
	Guangshuo Li <liguangshuo@mail.sdu.edu.cn>,
	Andrew Morton <akpm@linux-foundation.org>
Subject: [PATCH v2 2/2] memstick: ms_block: add the missing newline to the parallel switch error
Date: Fri,  4 Dec 2026 00:42:28 +0800
Message-ID: <20261203164240.31581-3-hjf3108@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261203164240.31581-1-hjf3108@gmail.com>
References: <20261203164240.31581-1-hjf3108@gmail.com>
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

Allow printk to finalize the record immediately instead of waiting
for the next message with a newline.

Fixes: 0ab30494bc4f ("memstick: add support for legacy memorysticks")
Cc: stable@vger.kernel.org
Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
 drivers/memstick/core/ms_block.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/memstick/core/ms_block.c b/drivers/memstick/core/ms_block.c
index d3cae3a40dca2..1ef0811de0d9d 100644
--- a/drivers/memstick/core/ms_block.c
+++ b/drivers/memstick/core/ms_block.c
@@ -778,7 +778,7 @@ static int msb_switch_to_parallel(struct msb_data *msb)
 
 	error = msb_run_state_machine(msb, h_msb_parallel_switch);
 	if (error) {
-		pr_err("Switch to parallel failed");
+		pr_err("Switch to parallel failed\n");
 		msb->regs.param.system &= ~MEMSTICK_SYS_PAM;
 		msb_reset(msb, true);
 		return -EFAULT;
-- 
2.56.1

