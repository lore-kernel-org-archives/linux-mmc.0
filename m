Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796270151;
	b=AOdogowVnOZpY8+iy1vye7HNP2y+FsEORWBr07X3FMjC1CN3QZbvyBndTF6noTcx5I+U
	 3YVlef5pbguEE2dbT1jdhCdZKzReXIQkAtBhYOdxS2vl0K7g4iDHiS/WTsh0QjwF5F7ok
	 F9thOne6q9v3u3mYPpy6PiKZES7BVIY/bfd3qt05P8JE6c2w0ZhNbTPQ2shvPyc4O1RqG
	 jUHUNv92qGYCd0kQLhBFQcqHrycQoBVo8Bxuk1H6xdWavds7HHZ0lCxsmm9bYP86Hjnlu
	 QrBPc7B12mdX+LP6fh2KQ0+6jjwJe3ztEmLRpKpURjVW6h3Foj+MMQOSynv4PgOF8GQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796270151;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=O9ATpPrFobm3fyLixNLHXv2n7cgyWuerGxAi2CIhu14=;
	b=LJhgFVvR7/0iL3vgEV6/lkOJb+moxPmXyZM16viQ5PfRcGpgFD0b4f8ZHlOCiv0qxVKO
	 WKXJU5kIrD+mrqCvBQVQRMl0fyq4zQSWqP8oaYvHkk+SePlV7Uz2X9ZQK3Wk9lmZYy4qD
	 EYUXIqcayeD/qKRgzTG4n8ctr1VQy2uKKlbsMpqBntc2aMvbhJokpKQCm2hjpb6UPIfrS
	 gCtf+Mg/k8l5XMVMmRgFddLwjvLGnX1rlRbllhQ2CTHfnObX5quqNs6mPm7i6aLvkSP4T
	 ojUvqIlvSu/hFs5MLMobAoVlwcP8K1TDRs3ak6IVO3hKz1KLrpUp/SeNpTGyEYCgVUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iscas.ac.cn;
	spf=pass smtp.mailfrom=iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.81
Received: from cstnet.cn (smtp81.cstnet.cn [159.226.251.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8E0F606A322;
	Thu,  3 Dec 2026 03:55:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8E0F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iscas.ac.cn
Received: from localhost.localdomain (unknown [111.196.243.141])
	by APP-03 (Coremail) with SMTP id rQCowAB3hJU76BBr_tpFAg--.18614S2;
	Thu, 03 Dec 2026 11:55:40 +0800 (CST)
From: Pengpeng Hou <pengpeng@iscas.ac.cn>
To: Adrian Hunter <adrian.hunter@intel.com>
Cc: Pengpeng Hou <pengpeng@iscas.ac.cn>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ulf Hansson <ulfh@kernel.org>,
	Joel Stanley <joel@jms.id.au>,
	linux-mmc@vger.kernel.org,
	linux-aspeed@lists.ozlabs.org,
	openbmc@lists.ozlabs.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Ryan Chen <ryan_chen@aspeedtech.com>
Subject: Re: [PATCH] mmc: sdhci-of-aspeed: depopulate slots before disabling clock
Date: Thu,  3 Dec 2026 11:55:38 +0800
Message-ID: <20261203035538.67990-1-pengpeng@iscas.ac.cn>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <076d773e-85fd-44ab-9665-2598b770b2a7@intel.com>
References: <20260616004953.3469-1-pengpeng@iscas.ac.cn> <076d773e-85fd-44ab-9665-2598b770b2a7@intel.com>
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
X-CM-TRANSID:rQCowAB3hJU76BBr_tpFAg--.18614S2
X-Coremail-Antispam: 1UD129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UjIYCTnIWjp_UUUYH7AC8VAFwI0_Gr0_Xr1l1xkIjI8I6I8E
	6xAIw20EY4v20xvaj40_Wr0E3s1l1IIY67AEw4v_Jr0_Jr4l8cAvFVAK0II2c7xJM28Cjx
	kF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW8JVW5JwA2z4x0Y4vE2Ix0cI8I
	cVCY1x0267AKxVWxJVW8Jr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwVC2z2
	80aVCY1x0267AKxVW0oVCq3wAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40EFcxC0VAK
	zVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUtVWrXwAv7VC2z280aVAFwI0_Gr0_Cr1lOx
	8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7VAKI48JM4x0x7Aq67IIx4CEVc8vx2IErcIF
	xwACI402YVCY1x02628vn2kIc2xKxwCF04k20xvY0x0EwIxGrwCF54CYxVCY1x0262kKe7
	AKxVWUtVW8ZwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E14v26r1j6r18MI8I
	3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_Jw0_GFylIxkGc2Ij64vIr41lIx
	AIcVC0I7IYx2IY67AKxVWUCVW8JwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Cr0_Gr1UMIIF
	0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVW8JVWxJwCI42IY6I8E87
	Iv6xkF7I0E14v26r4UJVWxJrUvcSsGvfC2KfnxnUUI43ZEXa7VUbjQ6JUUUUU==
X-CM-SenderInfo: pshqw1xhqjqxpvfd2hldfou0/

Hi Adrian,

I checked the create and remove paths. The controller registers each
slot with of_platform_device_create(), while of_platform_depopulate()
checks OF_POPULATED_BUS on the parent before walking its children.
The slot creation loop doesn't set that flag. So the ordering I
proposed would not actually unregister those slots before clock-off.

Please drop this version. The placement of the platform PM callbacks
is a separate question; moving them wouldn't fix that mismatch.

Thanks,
Pengpeng

