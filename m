Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796207680;
	b=CZApiZLa50xf9pNIIXRIWuRDN5tGdqe31OqlOuRo+w06/mLSMX0ytTVQSwebfKtzSyNH
	 P2BjV6M0BCSCkegYMVh/RlrDzanp5Esq2Ghr//rE6zGsCo1tZCqopLOiRUdafyMU/8RGk
	 N6b1cfZrhdUX5LX86Sgg3OHiuBVK8U6lRjPH86/OwDmLO7yPnI4OUsFgELYe1QgqiH2Ze
	 aP/YPRpHBr3p6e5ciqZhDqh7IdifMGrSsNuV1AWYQrsS2FmaPQtwuZHYByRS2zG3TSdFI
	 MmnOJSO4yRWeCNKvcW0MEBSs7Rpt7QmwLtXtCh4yShZV+KnFtxUhVuYgbS9sqVvgYag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796207680;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GUPvyDmBkwqmMNmDGIqrl9JRzLug58d1ciU0NoNK0LY=;
	b=KSJvl19CnS0jaDvJgzltB8TQR1WVeOixKiQKv6AZN3QFnsxzIf/vLOtL2RFHzJFA59d1
	 E5LxyhlP2xwTyEtv6m8LBVPrSpMkPC5C0swtOcXDEkeZmtyea+CPfycUh79yybJ1o/qyi
	 8fO9ztub4aa6qpna1J6i2iHhuVwb8eNgGS5kLqaud9KY4qLFK+teW7K8ILSlV3bfZGPSj
	 CEQJcLraBqP2Udk121a+vyIKl8JLO67uYrJrG8g/dl6db452mVcnPqEFShdVTUztascW1
	 5FggKLrVeSLpE76XBLT2AqpujUlvH2qTa1XDlKicWz7/X68X+asRdlw0tW24sPgf//w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aheymans.xyz;
	spf=pass smtp.mailfrom=aheymans.xyz;
	dkim=pass header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=pfuep8F9;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97C0D60A382B
	for <linux-mmc@vger.kernel.org>; Wed,  2 Dec 2026 10:34:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97C0D60A382B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=pfuep8F9
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-490c3ae81d3so8198149f8f.2
        for <linux-mmc@vger.kernel.org>; Wed, 02 Dec 2026 02:34:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=aheymans-xyz.20260707.gappssmtp.com; s=20260707; t=1796207679; x=1796812479; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GUPvyDmBkwqmMNmDGIqrl9JRzLug58d1ciU0NoNK0LY=;
        b=pfuep8F96WAlvCZTt1Mkn3GqD1nkFpS7Ia4bY9f0pr+WdiSWolJKQcAXR+c1z7CnEE
         ToWtse+RZBoKIfqN2qV9Al1dMMzJWJ9w/bfunB4CPmr6Go3vZCytXeWIg3RxEhhr1ZKz
         j0Hh0V9F8CCgkcUNTDEWvV07dwYqxMDDjwjbFpuRHOnmF9cCxer2VQGyemiq0Wvam52d
         WZOHcCPFx3Y5RZB95ActQfxyDqE4MFJc4Liom3giYNEBYcbQKoLo/M0I2xHd3GovqOBL
         YNUBueWzoL9slDQ8drQw28Pv0+58mdWZga3+EY2yWI8zJLL9njObhcv3L5sSBv7V/XfK
         cpwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796207679; x=1796812479;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GUPvyDmBkwqmMNmDGIqrl9JRzLug58d1ciU0NoNK0LY=;
        b=Az3npPQTSW7BZG/jXx2byCnCzrutiNcsxq43033TPEyiE9QpWnf+nbGwji8a5m+xDk
         2IsourRg1cHobBypMs6S/GdT/31GMJ7gGQzvfQwcISkwoRSlEjnv42tQ5RJrDp+PQwhX
         wjU82BJne+xE3hES6RzQEWTEIcU2Pp9q78rIVh7PoJC2eNP+bSuJ92Adutn8P4FNy1DV
         5mBCaMkF2k318e8iXi7fVQvcSUAWu8OuRaY8XgutYVfxlFwIK/2QRDZP3NCGclyxo7+X
         YS+HOJ0t8f5BIzy37H2wXjQ+YIh+t0l8dNnsn4LIFngGoEUH+s7XMo9H7C+tLcwXlgQA
         gURw==
X-Forwarded-Encrypted: i=1; AL+hErHfEaD8tYRLEg92inQskEpxoG5bdi5Dl9X3kj3CxnXaN2DDYDWC6oGnKFHMBBv7TM8Y/nouKhGA1fg=@vger.kernel.org
X-Gm-Message-State: APuU4Z86831DTNWjdGiIlsAwuqyf8Flk+aLuFNX/mGPIG7Gu5XGyrt9k
	felsbzlbviL5SAd5NYkCR/yXdlDD60La8Vko7d55UKCQ9zO4C6GZ/Rqs0/axzOYUDPk=
X-Gm-Gg: AZFdTZfMQ1BY7I3MQgWCT0+Z4SHa2sxtUL0Ft83lN/aRrvgCFujHEWOGfYtclV7IVgD
	NOvGbGNTF8LnmVJHYo41iSYbqlzAlLP3BmRoGn1slUvWbvEPzbsYDkO14iDvN2uWQdoB2tzLEuV
	iOMHm8n1ZrqFV+WHbdvW8WdtUQsYYB43HAhctbJ3jNlgcpNEU0J9XnqsFCzo6GMofXKoW0jHPCC
	3F5Otogg7U8l3vkxk8pd8O8Kk3ON+wmX1u95CXkk7o55svm84++AtOkMWHY2btVvH3jjdYP6b4y
	Dv8T6eKFL7VxEOgoaYHywDOSrqDxdXtaGQXwdHfhcNV1/DxLyo6bDQ1yFK9asb/illR7hDVTCNb
	LcsnXy3wcIDbhJxzng6N0TN72s4JLNz8O/4iVRslCV62my+Bz+MbaQ1m/BP17dYIvXcD/GuCsy+
	ZEXsrqNa/tPa9Iq/vYmn9eRIeLxijYdbYOnzgVK+3hv3hRUCfFLsHo2jdezbtyzlh2k8FwSRf3J
	lLC2lRsgA+MrGEiWfqSxuUO9MGOthTXtzNMEkWp/MVSlA0JWhhsIfm6APjxZ2McoFjKIdf6jYzx
	Z96Lm3UA16IA4GDi4k0Q6bImcyD7yPJmrUwTSkW9PQsJvz41149TI+YEa9a0IRV8RK/kTNWIHUN
	arBENM59xIFsV3o1tL2BIj1gZ1ZUK03Hoz5dg3EQtw0cZibmhtgCEr3/BxV2xNuswvoDurNGLty
	BziW/Y84z+bHP2iI0Xi1iCiOWJ6lW6+/fFmxeQ4xYhl7fGXH4BjnBq3ip0f9Lbki8JRQ==
X-Received: by 2002:a05:6000:4617:b0:4a9:760f:1824 with SMTP id ffacd0b85a97d-4abb19c153bmr75770395f8f.21.1796207678886;
        Wed, 02 Dec 2026 02:34:38 -0800 (PST)
Received: from localhost (2a02-1810-b422-d400-cd2f-cdf9-6b2a-3429.ip6.access.telenet.be. [2a02:1810:b422:d400:cd2f:cdf9:6b2a:3429])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ad6403fdbbsm64538348f8f.15.2026.12.02.02.34.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:34:38 -0800 (PST)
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
	Pablo Mazzini <pmazzini@gmail.com>,
	linux-kernel@vger.kernel.org,
	Arthur Heymans <arthur@aheymans.xyz>
Subject: [PATCH wireless-next v3 09/12] wifi: cw1200: copy platform data into per-device storage
Date: Wed,  2 Dec 2026 11:34:28 +0100
Message-ID: <20261202103431.3727508-10-arthur@aheymans.xyz>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202103431.3727508-1-arthur@aheymans.xyz>
References: <20261202103431.3727508-1-arthur@aheymans.xyz>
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

Reviewed-by: Ulf Hansson <ulfh@kernel.org>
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
2.56.1

