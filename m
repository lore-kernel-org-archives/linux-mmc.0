Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796114393;
	b=PqflUm/w6qmOkOpjefrgbCqxiSCxXw6NmH+LliPS+dl8xwrkhDvlrKHLe1B75YTgq3cC
	 HJx0G8FH3eJQ3hLHmhHe2IAC+GBPvumjX3Zw1P1sobUPW9B6XaUi2PHUSJU50hAlukuRh
	 iRecNh2wHIDwf7sSmvJlazMuOOYqOovtk1XSD/LzpZ/tx6hEcnu+ey1zRbdtxqYfI1eb1
	 hl7fRLTeNlTp9A7wSQScpLHjY2+1yb8gngRmi7psd+v95peCdkvhIQz02PVHsrKXmoNqU
	 Ko6gZRt3kdIpEOJCZlxCxUjjfCinH3o4tk5R6tspXMJqEGOSUY+HUfEtiB/E4gI/ewA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796114393;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SAiOeEVLDNcNs/51cj3GKrZ95hp5P01A9nBgcHAPcaI=;
	b=kxxWbeokRaRLwL+aiMYxI2atDaCVS5Tg94GTbrS61Q4QIbZiP2ZN6hx5OYD5nNxUU4/F
	 Ls6XtOyiOsXRtpjzwUCS/G28wJGJ4ZjL87SvgQpCxt49TI+eKZkSLaqHpAYG4KioE1q8y
	 XjMkukV8yLePzEaHLqFfpY6dWcuFBdpMhZo/1SDrBwIovzrnVH/tqSrb2LSg1uUn/LvK9
	 NuTyhYVMXiOT5UvPXkrRb6fttowrV+mfEGYKOELyGhL0D+pm3PmzkLpW3j2VIWKzzfi5a
	 ZjlmWNdVHYGULUrDBdLcAA3TbUvUGs2tkzFbPes10wHhFsoe/QQA7s4ibIYQqQIx7hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aheymans.xyz;
	spf=pass smtp.mailfrom=aheymans.xyz;
	dkim=pass header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=SW5g2YcZ;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8EAA606A32E
	for <linux-mmc@vger.kernel.org>; Tue,  1 Dec 2026 08:39:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8EAA606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=SW5g2YcZ
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so93089135e9.3
        for <linux-mmc@vger.kernel.org>; Tue, 01 Dec 2026 00:39:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=aheymans-xyz.20260707.gappssmtp.com; s=20260707; t=1796114391; x=1796719191; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SAiOeEVLDNcNs/51cj3GKrZ95hp5P01A9nBgcHAPcaI=;
        b=SW5g2YcZ1c+s8MG5Sb2qVgXC/iPTUprN99J7ylfY2Pfsky6enkXr95emOBJ5KzVPMh
         q860WyS7mWDyxZ2UkecQ48IvgIqXSUYN3yqAKHvJYMYRP1RGJ6W43RytLWl3J9pJEyqz
         +REZTjq/3XsVPTXM0A8wJE6tgNWKFugjEaHBAvZeV9WOzoB9liBcM24pPUerxf8tEmpP
         1etmL/ZnRD9so4YRo+dBqGaLSfPBo3blzTxHFbC9KVeLDbf8pw/BAZ3kQcM3tJzau279
         yLkIBkl7YsmYHb887mO5WmJvcXBJLNBO0w/mLlqba8etFnNUSPoQ8IoB5dl3u2aOECkW
         jSIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796114391; x=1796719191;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SAiOeEVLDNcNs/51cj3GKrZ95hp5P01A9nBgcHAPcaI=;
        b=yxWzjQyw0DDbE36EjwXwH9fU6CzUvWeD9+lM/GVS50wU7kHnR3JV9/caAxJTkH58Yf
         JxBEEDT988jYG5GhyEKQP6cz8WNaVFM+7ukYF2qdpMr5QtsHQf+4x5uiTdJpsRXJg8yp
         /aTsptXnKmGBLgRzxkiya2TOa3ARt534bEVkegHL7XFyVPHFCLTtGN+mLZcdXAhB1NJK
         7SHKvD3smPYKhLa5eDqlOnlPMBRE4Zz74OFyt3CodWjEzMZxHCMFF7sYuFjzWj5ouRb1
         cczi9ACqON6eSnhkZ03d5ZQMRsPvJOHbEdwTE8y2W0S5biLCeI9Ue4AEywpITxEDMBy/
         zt4g==
X-Forwarded-Encrypted: i=1; AL+hErH0dp8hf5jabKMlPpUvsgJH1myr2r6afVfJQeXQwFDyzUVMn2jJ2Nl9Xo6eFCt49wJ7/PN4elFqsv0=@vger.kernel.org
X-Gm-Message-State: APuU4Z82nE0Fpqp02gngumWerBhd+pn/sr0cnkA2lQkWTfouse/vIjdn
	u8ZhNvwnuEmTlcGcNNhIXZ9e7dIWfB99j5jJdDGzmKDH8+TT2JJW/BbW8rFOtBO4l+Y=
X-Gm-Gg: AZFdTZdR2HiuDy7ILw4VtyMZ7s+/WSJK6OCOvBrvcXgvrBOIRpFCJnaBXGZ4vlqCqif
	nsiOBg/5xy6SWBV8UM7n1i9Hu8UQRd26T9o9syJboYqdroZ71SQjzolcznt7MRO/3JlB5YzoEuF
	6QQT4LYD0epIGOJPyvhWuDFwJ4Tte99F+28jHB/UtEecxP01jIF/0uJU/rBErBA4YuEzDPbEXKh
	Mli547W3B1hK0SlTumUMcablbjMiXP+C9ed43896q7byxrtJY9JtQR8HgqLka94Gw5TEbeUxstH
	iwJI8BuOJFs+JVUfuFrdDlK+OZ4F3JTLCsK59Nb1e8v+OqrB+BVB8kbChUfT7Y6xI48WNHwyVck
	N3HmCK+tIJ6JRg4P7110mugoYPcuPB5x0Kw7pMgC6fZzPxRCy7nwZsuV3txx/exEUiXZ7Uv9joN
	yGwh6PIJuv6+WfDcxLHqQ2fM6VRREzDj+3lhxUbtu7iGMnn+6pofS33wUmuRk0aC2QmDNwpWH3s
	+31Ppr4nCffsPnw6IoXW2yfVwLOoT4pFjjVioqutRUN03Mt0HCkgCVrBOYyQHjKGKyhdVaVaLBz
	kJvQ0y/rz5BGyQUXdOVZsRor6eK/qTq6p1BcnbnGSIHHg5/Ha6U6KuN8zacibq284KmQTsMu8kW
	e7La9EynUDtUpMkFYN8ED9thOKxlo9EIlnnqLNwdGut5MjLdbyy8PKcA08NP8CgFFD5D+fHg0Xc
	mmSDN6A9fSjMdmeGhwfCBKkia/v14San2fCB5CcbKX2gDrVQAGySOewmrtDej6r6cqAA==
X-Received: by 2002:a05:600c:1389:b0:4bb:7347:d5c0 with SMTP id 5b1f17b1804b1-4bb88826937mr671370855e9.9.1796114390898;
        Tue, 01 Dec 2026 00:39:50 -0800 (PST)
Received: from localhost (2a02-1810-b422-d400-ad38-4172-429b-dcc3.ip6.access.telenet.be. [2a02:1810:b422:d400:ad38:4172:429b:dcc3])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88442693sm914260125e9.1.2026.12.01.00.39.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 00:39:50 -0800 (PST)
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
Subject: [PATCH wireless-next v2 02/12] wifi: cw1200: check SDD element lengths before reading them
Date: Tue,  1 Dec 2026 09:39:38 +0100
Message-ID: <20261201083948.2283803-3-arthur@aheymans.xyz>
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
2.56.0

