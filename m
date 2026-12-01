Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796114398;
	b=D12Yas0bD14NuETFnli3jZToKX+Z1SE6kLPXqY7SDa/QRBMg0pY4o/zRE0RYz4+jUFhW
	 SP1n7IIns/eACCBJWKCpjY1pedIEGVZpoYdZxLHmELrdIoGcbaK1qoS4L7ZXDiByx1ocz
	 B8Uf9RKYmVMWsIlt4w4awJKDb0WDZk5lsqfrJ+tSwdgTtQ3BEbzHdOym1vd+4X9b6QVzm
	 a6unSu09v+D1UMSWJn7YfuO0jXphCaQIXM3ed+9ocAPzZFGOvTMWHM5tM7C38Byw9LMC6
	 nbsekFkjXg/YzAb+UUfzx9dt5W4k+GS5wWN+P6uym0+M7rFkHkKSxb3XxKhjjByqp0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796114398;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bo47jb/XoENKcIsK2ZJKvgpH6zLndnsQtaSB+3qD99A=;
	b=g4Qg9vJ5ycECUeD1rQ8wEi0W8JODWehKKVrJhJ7QTtdO8udQznpufIzTOwaIpuDihSW/
	 f4fPexmUIh8pA9rtyqJgQcJX4/hpzXuk4H1JnicI4c0zUJ8kA9DUhOVZ5BJzuwrrkfaBq
	 dvAqn/nhqNmK3IYhmv4CWOV8Zg5zkOEZOq1JZmpSYFO7Tw2JrZNGRI708oYHFyMigjX4L
	 NmYeDTgcNjmTDjlzDac+qKcM54L0MfyXxLwYQj0lsQafs9YxPZyu6ObrIP4PLNeTax7hk
	 dzOC9h6PXDiqhQ1wwglL3v8A9uRXHFAT/7hIacjMH4c3YGECT8z3wuy+cWbFc4byvcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aheymans.xyz;
	spf=pass smtp.mailfrom=aheymans.xyz;
	dkim=pass header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="G1t/NHtP";
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C40C60A3824
	for <linux-mmc@vger.kernel.org>; Tue,  1 Dec 2026 08:39:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C40C60A3824
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=G1t/NHtP
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4b467581b98so106500445e9.0
        for <linux-mmc@vger.kernel.org>; Tue, 01 Dec 2026 00:39:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=aheymans-xyz.20260707.gappssmtp.com; s=20260707; t=1796114397; x=1796719197; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bo47jb/XoENKcIsK2ZJKvgpH6zLndnsQtaSB+3qD99A=;
        b=G1t/NHtPmisOFJG8FMWcsLdc76By/pqEO5N5bZ/oYkzC630WOC9jurFnNNZxdVrbuG
         Ok9PmlOzX+mtoUqKvXgoy1jY72Z566hiAH96gP0MyoYPfJAi/ehr8xnRrwrdVCYELrE4
         CGjf/4+keTg/iOlh74FUBN2IQWqIQDNO6zUg6Ps6T1BAKGMmef3Y1uVjZ204FzXredO1
         gYmcYWyE6OqjUl2xkEQ9i5rxw7lXHHGdHSWQLVtiU5B4+cNNC2GAwoGXdb69IKtdIom6
         lG1xq8arrtZEgsypXCt4Gj45u+1Y8MA6xOFuogUikMzidnT08mIZU1fMHnr+6GTXIYGF
         C/oA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796114397; x=1796719197;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bo47jb/XoENKcIsK2ZJKvgpH6zLndnsQtaSB+3qD99A=;
        b=SOge9nLTleEkGrY6gq1AmfA+VL96bTX5cqNrP+/vMAfqRDIShxzscVpPhsyInQ21K+
         NGBGhqMfBM4S6kC2qKDQBW1QpTlc7eTIJi7Q6ZVttSvPeco4pCyKFT+YA/79FsUYGLq3
         19xc2VKWH37PAPE6867tHgvqXMYCXwVK8OXenk8zLMESPfaat0HzjGe0VuGDJXnUhs3Q
         8MdFQe/cu8vVKN21BYaFY0e6VcFCH6QIIMkGItvbQe0GEJUya5t8paVf5qUSLwCKaDSd
         2oQ1wGaEbWKu/CR3BfeCt3iRDcZ41WW5iAUU49k5pv/e7GfEY5hUrIQuS7uNzGTtjVPh
         Bsmg==
X-Forwarded-Encrypted: i=1; AL+hErE63v6i/43+99N/f6SLudsHLSUs8eHCh/P5+KJ7PIiuYq2PJV+inClgD9tzk8c4MGSgL/98PnG6Vd0=@vger.kernel.org
X-Gm-Message-State: APuU4Z+go+UgMb1IfuCW3ixd/R5Z6Zep+WqcPKnGJOpZMMRhzzN71pvf
	1W0g6H54lrCPX3dof9tEhdUrNUxeTqe43NLlpKEffskfAG5twhh90tVWyLCnYNVxUBU=
X-Gm-Gg: AZFdTZch3UnqbUKodSVQ2gFEV6VJNQYTvoykQ4HNv7uR7+Ei/aYrlZUx5rkdJbUq7/J
	ZgIA0QivB33ATXHKybZhpLNsAYoGwSyGh9WlyH8+PfWuVC2VCXvpB8RK0H/mYhggGfnVinsh9l+
	oxcO4R5+uw7p0hTYjgWNjMuZEP8BbAR9TkbKjDGV9ZkCWN3wm+dl5pJXFcc094E2Dm7LEEbYFRQ
	ZonYlkp1wLsEVIhvZM9IpajdRCdDFbUG86Pj0+4fWhWranvHIyzYx48mFvBzsT8AZPNzq37puAH
	OKUdpHcKTPSp2SfmzeYjFXTmDZztpSD/FCxprrclnKB/kLCXHUSRLGlVfErBbO60SnxkenRGWwA
	fbMfZm37REQSH75Rnc0zXIPuz5vMLrhVWV4khh01ui1IcfnSxv2kbSlxjJhKzaJg3np+1r7U9Az
	coSy5UCHOBDYwpwjyKcA7xzAy8Naz60DBBIgyofjKiu1SInoSc0vMrXwyF36pjhuivSkrSbMLCn
	lXy5XAvQevKaCoxnh77nby8R0O3dTcAmJEtsVAYo6usAnFUXhraYXZCP/JD+e9NPPlnjwjiF/vw
	XxHLlZGbVkCNWz7nKLqFI6bs6CRLsdmIoHibpAUEPyEdjai4Wszs5S2K1GS/Rygj+Z9J07/EzYa
	4QHU7gFa7jq2ucp+9BCAfvTKijVwLtgTsQ0Q2iF0mXfT3HMfZGnjtusJ5fix2Sa8AOZOuDXWzf7
	ElKxxg2cHVDsrfysvAEbPkTs2wrn4Q1OAxjOc/ZVJTfmh2I2EiyM7dQTcrYOvCur4dqOE=
X-Received: by 2002:a05:600d:82e4:b0:4bb:6847:7927 with SMTP id 5b1f17b1804b1-4bb8882677cmr751763395e9.7.1796114396945;
        Tue, 01 Dec 2026 00:39:56 -0800 (PST)
Received: from localhost (2a02-1810-b422-d400-ad38-4172-429b-dcc3.ip6.access.telenet.be. [2a02:1810:b422:d400:ad38:4172:429b:dcc3])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884b8429sm1569431875e9.14.2026.12.01.00.39.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 00:39:56 -0800 (PST)
From: Arthur Heymans <arthur@aheymans.xyz>
To: linux-wireless@vger.kernel.org,
	Johannes Berg <johannes@sipsolutions.net>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org,
	Ulf Hansson <ulfh@kernel.org>,
	linux-mmc@vger.kernel.org,
	Solomon Peachy <pizza@shaftnet.org>,
	linux-kernel@vger.kernel.org,
	Arthur Heymans <arthur@aheymans.xyz>
Subject: [PATCH wireless-next v2 09/12] wifi: cw1200: copy platform data into per-device storage
Date: Tue,  1 Dec 2026 09:39:45 +0100
Message-ID: <20261201083948.2283803-10-arthur@aheymans.xyz>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261201083948.2283803-1-arthur@aheymans.xyz>
References: <20261201083948.2283803-1-arthur@aheymans.xyz>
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

Instead of pointing self->pdata directly at global_plat_data, copy it
into per-device storage in struct hwbus_priv so probe can override
device-specific parameters without mutating global state.

Signed-off-by: Arthur Heymans <arthur@aheymans.xyz>
---
 drivers/net/wireless/st/cw1200/cw1200_sdio.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/st/cw1200/cw1200_sdio.c b/drivers/net/wireless/st/cw1200/cw1200_sdio.c
index 4f4bd668ebd2..2f25cf0028eb 100644
--- a/drivers/net/wireless/st/cw1200/cw1200_sdio.c
+++ b/drivers/net/wireless/st/cw1200/cw1200_sdio.c
@@ -50,6 +50,7 @@ struct hwbus_priv {
 	struct sdio_func	*func;
 	struct cw1200_common	*core;
 	const struct cw1200_platform_data_sdio *pdata;
+	struct cw1200_platform_data_sdio pdata_storage;
 };
 
 static const struct sdio_device_id cw1200_sdio_ids[] = {
@@ -324,7 +325,8 @@ static int cw1200_sdio_probe(struct sdio_func *func,
 
 	func->card->quirks |= MMC_QUIRK_LENIENT_FN0;
 
-	self->pdata = global_plat_data; /* FIXME */
+	self->pdata_storage = *global_plat_data;
+	self->pdata = &self->pdata_storage;
 	self->func = func;
 	sdio_set_drvdata(func, self);
 	sdio_claim_host(func);
-- 
2.56.0

