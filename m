Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798739177;
	b=cn/D6v2p7R+lMkyLQbaSnjXp6ni/kCYB297zW0QfOSiT/8e6evcowwOuTMdesumThRxP
	 uXGAx4CJwKmDP4F18xgp8J75cZVLciQ//QD2pNWDNw9DICfoMqQfr0+Xy+Ay45if97t/v
	 FlkNqsWYGM/uRh+peSCtYcvZGNIESSglbN4+gMd/tmt8Wy824ZNy2WMO9kCfLVbJMOOph
	 I5mTcpQEJMIIqd5ruuap930Jg67fGZq+0igOQrplp2BG2/33lKQDbhSdzLlPWm5T4OSbU
	 YsHqI0SVjU9w/XY7UVPT88KembQZA6cgzplSoKfNxBoIncCoNi4vb7CYYHToNu9k2ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798739177;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1J+aEh3wjskMgsnxLGJziBa1+fTB7knva1ol1Y/pknE=;
	b=G3K7D0EAWRVXtoNQLTVCFPeDXEDFYEha25jkd5Mp49RO28EDY27oZjIQ5PIPGwgge02f
	 MoLqyMt+UAIZGqshqROndxSmAXZ9c3XBm5X1OBm1AHo5njDJIP6QWkZu7WOcHXRA1gVXW
	 0JRLcn83mezr6rLYmqHOyeBLqIlZJXoTfFni3JRabw5TFpyeKNXxG2baLHbcSf5z8vSy4
	 eKJLqT+rBgFf5gd13ZsiJr5nDwjVnuBsR6zw3ZRuMyyTbNcaNI+6n+t87nBtM9BJ9KMHa
	 1s3oy4rzAhtUUdvZf0HZrnYCWKQEV0HrOwKrPO5mJMMuoAZh2t+UcjDWn1rLeJTlfXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sartura.hr;
	spf=pass smtp.mailfrom=sartura.hr;
	dkim=pass header.d=sartura.hr header.i=@sartura.hr header.a=rsa-sha256 header.s=sartura header.b=sw19mJow;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08273606A685
	for <linux-mmc@vger.kernel.org>; Thu, 31 Dec 2026 17:46:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08273606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=sartura.hr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sartura.hr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sartura.hr header.i=@sartura.hr header.a=rsa-sha256 header.s=sartura header.b=sw19mJow
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bdd1aca7c7so51505495e9.2
        for <linux-mmc@vger.kernel.org>; Thu, 31 Dec 2026 09:46:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sartura.hr; s=sartura; t=1798739174; x=1799343974; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1J+aEh3wjskMgsnxLGJziBa1+fTB7knva1ol1Y/pknE=;
        b=sw19mJowzyCMnJE6SV6Kuannw7cd0pTjK62C6M/DupVZWpv7hkCGfsGbFoq2V7xFDP
         7Vxq5682tap/w6IzXo5IRiWz9Tk5z2KweyMBZM6R20MaGp/BbKKUsHpKbJvm+ajoNwIq
         sgKF4hOEUrZP7RJ0BJ3lqiyzMUPCRfTx4sYU3P8eK8gtQn4kx4Hsn74QaVLUe6dMUGvw
         yZm2GiYmbBbOmC1zrZgw2k3ZpTfBMGsmhLvYAH3z4pAKu+TNLmMrMGPQBLopPp4JIi8A
         jYmfvnRqVNBItNyGus16OZpzmJmYjH07sAb4YW4jfuHjwn/lkqctlfhNN/uxsuYzGgI6
         iOug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798739174; x=1799343974;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1J+aEh3wjskMgsnxLGJziBa1+fTB7knva1ol1Y/pknE=;
        b=hA26x1ZrNT0fkdsKv/MIZTWS8K0a9ogyrbIwBtwEarOhIH2b2gbvX2qba0nU2O/wrL
         kwlSTRxfaFfPjNwrC6X6vWSkkI0CRWpvhXEJsIG4CY1lrDV5YAXElg09J9kRuVAn8Av+
         n64Y78feVvOzorTq5lNKVT0MS7YX5O3V9RI4Xll/LmAD4mwmhNLP0YijAveNw6lF2K9v
         p9C/I24YHq3C5+TggWkRFkRDwqI9wuOUbbFoJF8E0+PYyHAPSgTFtehnOpBmrZWYZJJE
         k6AtvLoAP7zB7N7bYbOzsYPkwKayoxwSQwvLeL8M/u8ZQQsfL8hc+X2yU1DwLwF7FOwT
         qHLw==
X-Forwarded-Encrypted: i=1; AL+hErHwkK3feKRIKgMtekg3U/VzttMkpBG7o0F0aeta8w23s4tQgjdM+0AQF01kREhn+r62wzQWTxBy5pE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFOtIuKOe42UwDiudy0nL7Gm69VF65IUbo+Zcq8PVPYFNFf7xs6
	7NwwBqxbC3Wbyo2r+sBaveymu1mwGsSuXsGgjEEw+60ZKkeXwroHtL2KQ3zMH/ZxfMw=
X-Gm-Gg: AZFdTZd/SQlxXQQWBie7JPuaro3iCYevpZWIl/b7NMo+Q68qqXrT/6rvdu3WlAwya4B
	o4nSdmyKYTBOpe2a8IbnNf9E8Ve5ixsiqRcDU83wZwHAr4MzJg0P0l6t7GOTjgSLlIB3m9w8mqQ
	o1cJQ23d1dIae/3ollnl6QDjoiZye6yzSPOo1S+1Mk4fRksmH1rmTDNLTyGXlJAlGQpQ2D/3+5V
	KBXxtoZKsGuNL5IOZpDhrOQMFBAZhmkDEL3mW8RN8AeYbuKoN8HKbL49H+y2D1u3A8HP+l+puEg
	0QPncKbPo6hk46VzGtPihAboQLg3R+I+w0XpO7v23rkxrr3N6YbWiOvsMoYFNOlzU2KNEk7YPpr
	Q6EM0t4icA9Z8hu6KSBmr3Lni5K7qlygjmaPKz9wr0H2uSCtK4nj9CQ5gUi4v56serY6jMZIrS7
	Q+j5HufZDbbf+04GFsjzApf6UaHvOT5/xYkg++KFyMRUtYxoJ9N9Ad9i/TXBOrECQULQhoy0E8A
	6qqGvTmsmv5Bgf2YPiGhXk4mJS+KUk+RTUShMc1DYOClRDKO+bCqOCQ6xLRUPkj+Fbc9GXE7KMD
	5Lk9VvRj9IK1wDovJvHAV6hHluGum/oH4Zy3zdIqMqv3Nrcdojcr+ojXyWKqL4v8r/ZG7DLDGdL
	j6L6LqUwI5Fd/hEYzKG85xRUhqfDP87CP6Eef/jrcVkkriSEw7DMnSb9DUoTUDQLGXdD7K2qhiN
	hj9tGRauhBpdcrjpe+1GolCdMvpE9/CdbAyvvUCUJHSAxm
X-Received: by 2002:a05:600c:1d22:b0:4bd:ccd3:7281 with SMTP id 5b1f17b1804b1-4bdcf8d9ddfmr481525995e9.28.1798739174521;
        Thu, 31 Dec 2026 09:46:14 -0800 (PST)
Received: from threadripper-fedora-workstation (d-zg2-125.globalnet.hr. [213.149.37.125])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb101d0a1sm954853875e9.5.2026.12.31.09.46.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 09:46:14 -0800 (PST)
From: Robert Marko <robert.marko@sartura.hr>
To: ulfh@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	nicolas.ferre@microchip.com,
	alexandre.belloni@bootlin.com,
	claudiu.beznea@tuxon.dev,
	aubin.constans@microchip.com,
	ehristev@kernel.org,
	adrian.hunter@intel.com,
	linux-mmc@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Cc: luka.perkov@sartura.hr,
	Robert Marko <robert.marko@sartura.hr>
Subject: [PATCH v3 5/5] arm64: dts: microchip: ev23x71a: enable eMMC
Date: Thu, 31 Dec 2026 18:45:10 +0100
Message-ID: <20261231174601.1011498-6-robert.marko@sartura.hr>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231174601.1011498-1-robert.marko@sartura.hr>
References: <20261231174601.1011498-1-robert.marko@sartura.hr>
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

Enable the non-removable eMMC connected to SDMMC0.

Signed-off-by: Robert Marko <robert.marko@sartura.hr>
Reviewed-by: Aubin Constans <aubin.constans@microchip.com>
Reviewed-by: Claudiu Beznea <claudiu.beznea@tuxon.dev>
---
Changes in v3:
* Add no-sd and no-sdio to skip SD and SDIO probing on the eMMC bus.
* Add Reviewed-by tags from Aubin Constans and Claudiu Beznea.

Changes in v2:
* Remove the unnecessary maximum-frequency property.
* Expand the commit description.

 arch/arm64/boot/dts/microchip/lan9696-ev23x71a.dts | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/arch/arm64/boot/dts/microchip/lan9696-ev23x71a.dts b/arch/arm64/boot/dts/microchip/lan9696-ev23x71a.dts
index c0ed3013e877b..134770a49eec3 100644
--- a/arch/arm64/boot/dts/microchip/lan9696-ev23x71a.dts
+++ b/arch/arm64/boot/dts/microchip/lan9696-ev23x71a.dts
@@ -476,6 +476,18 @@ flash@0 {
 	};
 };
 
+&sdmmc0 {
+	pinctrl-0 = <&emmc_sd_pins>;
+	pinctrl-names = "default";
+	bus-width = <8>;
+	mmc-ddr-1_8v;
+	non-removable;
+	no-sd;
+	no-sdio;
+	disable-wp;
+	status = "okay";
+};
+
 &serdes {
 	status = "okay";
 };
-- 
2.98.0

