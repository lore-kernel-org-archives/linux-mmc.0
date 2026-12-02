Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796207675;
	b=2PiqJG1zxa++GWiZOB/GVXj7fxJeKwYvKwp6eGegVRva2GcTdIRXZP9J2udJShS4nD9j
	 K+h6vhgOPk3Cdat5ztVVgR9snJOI6iEPnwMcd0OmuqIb4qeyCK+g5QIQyXi5BDa2v6HNw
	 B0jJWo43sicUE+k/ntpWFOqIgCW+jeOyt3Mck46+wuMGH7+4xHAcgqB+ocj9tdk3hIlpx
	 +g+QxnUFwYzBoEamC0FGRbcZ47Fz85teVB6DHFpKGVO3O6+D8p6Vxys7l6whp8mw9f0TF
	 2M0lum1D8Z1RahBQW0L31QQhFO4oZKkwKCFp4vBQyj6BndypswAVfDjeTOn3DGvs13g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796207675;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pvPKZpmr6FiYfCSmRPHGBufOCxyy4Z5hlRt1H2tz5b4=;
	b=yway/X3NFZ1HHoX2UC3JMlMGQqvhclgiGh/AbDh29zb8YArDYcg0SmLE3Ie6BC3TXvTX
	 7FQxHrEbMnw82y/aRC8KdjWaYXo2AJEWtmDePjMPqCRvmO99IxZU6/z6AbRQzsc4kavHv
	 Iq+XkBpq2J5Nzn+lD4diG3+gUVgsW7qeHpPbzGkZAcRJ5D7eyf3tM2RV0B8Ri89LF7mne
	 ki2s+Uu6/MHbpHZK52UB3SMDKghPgRu6xlSaIIlj1yUDnBj9JYQsKN7eF4jNg6YHLmH/i
	 q06Y+gEIIqBKdmsGy8nySt7l4yL4h6+7R5Ibb3e+lkWkTbo4+Ije7xzQoF5labn0FOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aheymans.xyz;
	spf=pass smtp.mailfrom=aheymans.xyz;
	dkim=pass header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=frQ6rybJ;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E988606A323
	for <linux-mmc@vger.kernel.org>; Wed,  2 Dec 2026 10:34:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E988606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=frQ6rybJ
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bb70074ab2so134596995e9.0
        for <linux-mmc@vger.kernel.org>; Wed, 02 Dec 2026 02:34:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=aheymans-xyz.20260707.gappssmtp.com; s=20260707; t=1796207674; x=1796812474; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pvPKZpmr6FiYfCSmRPHGBufOCxyy4Z5hlRt1H2tz5b4=;
        b=frQ6rybJMPHDoaay0CTL3Fcysi7l9J/chTddTAWpwHG6my/uc1p6Q0YVsyafGKMJl7
         mfVa6IJiH81bnD6f/06UmtatIBx+WhgK0BOR7rNk6L9XJFW8/AUlVRMc6WKj8PuhGXxF
         dtL0po+mWHj6m+XxNYK1x6zbN7iZJxm6+/9z0FzHzjzx+glHHorNQfed0sHDVoHBGb9n
         X/GHNW8LPqjEmFn+DvgJzS+BlDdmrasWVlmES+l2T94Dalsdcp4w54ZHtgCbb16wIJwt
         9MHRH3fJgkt75rHejWZ70NNlOdarTGDbOSdHPHvx4LdMj/a36zocZQWlcNqZxCftO5SN
         XLww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796207674; x=1796812474;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pvPKZpmr6FiYfCSmRPHGBufOCxyy4Z5hlRt1H2tz5b4=;
        b=dALmZ+CSM4ic92BH7n2bFNYQQIhPxAERDzqyLsvfneqnXlrIUOO2m5qkxF6pTMsduS
         9BcUYVaiSesq1vbAACoRGUz3Svh8y/KKCtYM4xuZVPxe3TjUopMfCKeOipP82cARoDWs
         5tpOuAcHjScxAqMkN81gCd7gQFbiWXqKTZvItvXCopa0y0p0C0IRJ66QtH59R3O6/EYA
         4vVy/D7ydiYMyrg/TeXArfY00FNfSvjx1itKS0itpJBFDE2aGfUg51sMtknEmH4kwtEj
         uPJXOBgKgUBSHgNDOAotQkJNdsNml+2wL8zUrQ51pU+DJUfykZma8s3g2D08sFNYw1V9
         0ZrQ==
X-Forwarded-Encrypted: i=1; AL+hErGnBTAVUh/zJup7WYqXW6hHv1cAOEgoiE3RFdEWj05SBXNyQpyz5Q3FtRKgz5zCq1ZJw7desq8lmN4=@vger.kernel.org
X-Gm-Message-State: APuU4Z962V3VkW2hvw0/At7WU9z2ZTswfghDz23sbCxCg9mbt2aokLI+
	L4FET3hRstEWqMaubBre+9D+ZARGnUDBeJlDBGatrfiNcm4DBQ9pv7jZt1MoxFcULjs=
X-Gm-Gg: AZFdTZeSSUY385nQr+hR+wyNG1lqGlzB18wHVwMdySXJhGh1SHb4n5MjHu5A4AuJfnb
	wYd3m4DUVlUrLm8MJ0P6M6vPzHmPgY6dgfrY3oK8lIz+hITr1DwsvnssNSdT16OEo8GgDPuUiuI
	bK5C3ESDKFZWdLVZz+7XAPbeW0zs21fL+iG+vdYe7GjqnTT6ffjSnlNaKH903WDDUgk2o/tsJeN
	zq2VoKvUMgTu64h+d5SoB4hhU/Dqr9ipxGhhIgYoLI+iBgUHZ3lIubdIg2lM5+wazkoqJdKjtVK
	9WnOE/Uvi8MPT7pI+FDu+oiRXCRela9pgsffcaBQdbXjeRmMyVlxxnULiVJuBQ1UApNm6TGm4Cm
	hceCD0wwv8EXlzqAaNAFG87nERRNWjQDm5Svgvud4sFrHwYYR9A+L5hyNOIBjkhsaRZfQ/SqKGz
	Y24BheVvQ/FEOMMUAWxHc4KDjIJ01mTjWEqw3/pt8jssTKl90WJW9gzevn/gRXZIfDwSqAI5qlz
	aAtEuRCyTJXWnoNBRB+QHlSbSWrboXcILRBX/wIaN1walaveZJSydh2D7oAf+o3u3RpD9okwabr
	aOi4xgWo/P1aN7Apk/FSurfx3hDfatUlVMg88izXDVWxFrtGB8xLHz5yarrKVhgXRpR8VGI2Kkz
	ckFIfUJrsoNsKSP4rfVckvnHBUObaF5GwSPPzoWk5ZoknV54kiqKcezQXvhBQTF54+vI0EQ4TZD
	M7gpSqfFCpfJL9Su4P2ZzdS/w52bbWXiXAxT45q3oOtOZWrNO/jDjAGseIQ5ZtDvIasQ==
X-Received: by 2002:a05:600c:6290:b0:4a3:59c9:a743 with SMTP id 5b1f17b1804b1-4bb8882a21amr738466395e9.27.1796207673688;
        Wed, 02 Dec 2026 02:34:33 -0800 (PST)
Received: from localhost (2a02-1810-b422-d400-cd2f-cdf9-6b2a-3429.ip6.access.telenet.be. [2a02:1810:b422:d400:cd2f:cdf9:6b2a:3429])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6c4353d6sm73265733f8f.56.2026.12.02.02.34.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:34:33 -0800 (PST)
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
Subject: [PATCH wireless-next v3 02/12] wifi: cw1200: check SDD element lengths before reading them
Date: Wed,  2 Dec 2026 11:34:21 +0100
Message-ID: <20261202103431.3727508-3-arthur@aheymans.xyz>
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

SDD elements have byte alignment. Read the PTA and reference clock
fields with get_unaligned_le16() and reject short elements instead of
using incomplete board configuration data.

Fixes: a910e4a94f69 ("cw1200: add driver for the ST-E CW1100 & CW1200 WLAN chipsets")
Signed-off-by: Arthur Heymans <arthur@aheymans.xyz>
---
 drivers/net/wireless/st/cw1200/sta.c | 26 +++++++++++++++++++-------
 1 file changed, 19 insertions(+), 7 deletions(-)

diff --git a/drivers/net/wireless/st/cw1200/sta.c b/drivers/net/wireless/st/cw1200/sta.c
index 5d8eaa700779..db9f0c4a07aa 100644
--- a/drivers/net/wireless/st/cw1200/sta.c
+++ b/drivers/net/wireless/st/cw1200/sta.c
@@ -11,6 +11,7 @@
 #include <linux/firmware.h>
 #include <linux/module.h>
 #include <linux/etherdevice.h>
+#include <linux/unaligned.h>
 
 #include "cw1200.h"
 #include "sta.h"
@@ -1072,28 +1073,34 @@ static int cw1200_parse_sdd_file(struct cw1200_common *priv)
 	while (p + 2 <= priv->sdd->data + priv->sdd->size) {
 		if (p + p[1] + 2 > priv->sdd->data + priv->sdd->size) {
 			pr_warn("Malformed sdd structure\n");
-			return -1;
+			return -EINVAL;
 		}
 		switch (p[0]) {
 		case SDD_PTA_CFG_ELT_ID: {
 			u16 v;
+
 			if (p[1] < 4) {
 				pr_warn("SDD_PTA_CFG_ELT_ID malformed\n");
-				ret = -1;
-				break;
+				return -EINVAL;
 			}
-			v = le16_to_cpu(*((__le16 *)(p + 2)));
+			v = get_unaligned_le16(p + 2);
 			if (!v)  /* non-zero means this is enabled */
 				break;
 
-			v = le16_to_cpu(*((__le16 *)(p + 4)));
+			v = get_unaligned_le16(p + 4);
 			priv->conf_listen_interval = (v >> 7) & 0x1F;
 			pr_debug("PTA found; Listen Interval %d\n",
 				 priv->conf_listen_interval);
 			break;
 		}
 		case SDD_REFERENCE_FREQUENCY_ELT_ID: {
-			u16 clk = le16_to_cpu(*((__le16 *)(p + 2)));
+			u16 clk;
+
+			if (p[1] < sizeof(clk)) {
+				pr_warn("SDD reference frequency malformed\n");
+				return -EINVAL;
+			}
+			clk = get_unaligned_le16(p + 2);
 			if (clk != priv->hw_refclk)
 				pr_warn("SDD file doesn't match configured refclk (%d vs %d)\n",
 					clk, priv->hw_refclk);
@@ -1147,7 +1154,12 @@ int cw1200_setup_mac(struct cw1200_common *priv)
 			pr_err("Can't load sdd file %s.\n", priv->sdd_path);
 			return ret;
 		}
-		cw1200_parse_sdd_file(priv);
+		ret = cw1200_parse_sdd_file(priv);
+		if (ret) {
+			release_firmware(priv->sdd);
+			priv->sdd = NULL;
+			return ret;
+		}
 	}
 
 	cfg.dpdData = priv->sdd->data;
-- 
2.56.1

