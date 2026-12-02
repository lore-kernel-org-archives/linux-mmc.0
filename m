Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796207683;
	b=TuhPd3hToqERls/cnuf3E4nJ1BPW/238CiNmkYsIPTrLyfar4b9upScZyoQQ8pk+7IA9
	 gQT9CR5kJQ4eeRWA/xgjnb2OtfkcQ6YHuTg1rO6fXb1jpBgP8gKswDb8q9kOLR2gogm+4
	 D6OaCc81RiB1q/c7Ij//S4cmN0KGtfb9p/gzXRve61s9U7twdQbyD/Z0D4SIXPLkR58Uq
	 waFPHMIB+VaXXwUCibfqM4OkfGHncgwJ4eZNDsPj8vesdoEGyNrPxB2K55dhWbb4K2uNZ
	 UbKLyoKgFqk7tEF1oaFg9F5pvxmb2eWkPHVNImizyBIGNqDjJZ2EHfR413mCTBjJbwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796207683;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mbURze32XbvHz6UmsEQnBURhgBJzNW7JBFXuBcQARQs=;
	b=2k5JVSxuG6Xw/j6jqtRq7hGPq9cjvP9zyhCXg6MrpuhUxr8EOksLkutve9wUez5rz3lE
	 Sx0b7xqp4ICJIe63JUEsuDS2JQOaH6bhh5AcWxOfBUqOnSMu4JpX50LobLj5xmmrYa1Q+
	 HWKjKEPQAKYuqR5mvPql3GQQGh6Azz+/+oYFFItkBMoDaN9IrwnizU2370StVYu9s78PU
	 FVzXnn0Uajlu+JWzEeRHifcUi4pVA/MRP47wCumlJTk7IXF24+LtZ9roJggemLNaZEg6W
	 wRR6ILlTBk/zHiVrcwK/9PqUcZPVdrAuNzsZ00umxRAjYI8ftvlFpLoAlVIKBKih0pQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aheymans.xyz;
	spf=pass smtp.mailfrom=aheymans.xyz;
	dkim=pass header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=XRmXTyuD;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B54A760A5BE9
	for <linux-mmc@vger.kernel.org>; Wed,  2 Dec 2026 10:34:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B54A760A5BE9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=XRmXTyuD
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4a68190a2a7so10715708f8f.1
        for <linux-mmc@vger.kernel.org>; Wed, 02 Dec 2026 02:34:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=aheymans-xyz.20260707.gappssmtp.com; s=20260707; t=1796207681; x=1796812481; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mbURze32XbvHz6UmsEQnBURhgBJzNW7JBFXuBcQARQs=;
        b=XRmXTyuDpoDK86V6QeKNjFcBdcWEU+/+Ve3LKNgjrtLSQWOqhhrkwYrFZSnv6vHZEJ
         ql66r65jDreNKIjyNrAxAUUfMF5grLtO2q1VRhAMkPfPjbzlNYdzkZVdUZEaxjCmZzTw
         T35nld5ywxJZDr5sVVfGfKXCc2Gzu2ZJQ0dVBIswvgyqXQAPA1DaOCDaND0ShfQyY9mz
         AP+cqJAh33Lw8hQRFqM4LCEVr9rVvx0y4VQNS6somiku92Cr9v+dU3yKNwi3+7R4EnHp
         iZaHXMYcDJsIk1reGuX5MHqgvxRXpdWPtH3NHLVbkW0pc7gjFBfl7KSAlldiOQqk6Uv7
         /5pA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796207681; x=1796812481;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mbURze32XbvHz6UmsEQnBURhgBJzNW7JBFXuBcQARQs=;
        b=JUeMO8FPFNIIVL3J2Rqp1Sa+4yCq1v+n84BNZsJo4ymtcuSONpEgnyTUjW8Jf5YK5U
         VTsnwS4WVO+YXLT7dVUu3ltdH8BWIZx1DbNOwqsGdyfrvTxZ3yWwg4Igbgsz7kdPuiof
         mKurLl6F2ah9Va0zc4R/24sBNvBPlMvxYeD8kI2NX3kLBkzXXX+pdphR4T0jtA3WQj30
         qK+ivGpeNh4+pme+IBGqjogDCCVxFjl3KOjv8GEHcFyJwuQHvCgv+izoJTh6gkm8BYCY
         Sn6Wi8bhfwtImn0zOusiafaJv/MtFX0OKNGjx8ROQ2ZnlBo2PLRlo6kctcv/+Qpxt4oP
         BsqQ==
X-Forwarded-Encrypted: i=1; AL+hErHkSS/PlTZDgJJ6RHToDy2dpw2KZEd6KI2v2+ZRazkjkRrICBeSbVHvnZ0V3pyxp4PRR0jQuW50MWY=@vger.kernel.org
X-Gm-Message-State: APuU4Z8bfwIYpnhLljkgGMGLDz5KIv8fGzWC8A2l6/g9QoTLXrDILSK4
	1/8g4/ChuJ3GZZt7HYieS4VaKd5owacgUTU61q4UHNtZEDtS5+VISDxWRS/VjyjhPI8=
X-Gm-Gg: AZFdTZcFeouBfEg4GyAfaMwEz563nmMvGRUburLbZv3Yfv/p1MZET+AZp7Tno0RV6iN
	V+2eYprUouesfAHZS0pJJ498nFUPNPTmiuZj2g3kPN2KACjYe8OYzJTR02UgJ+OB90bzXJoi5Oy
	MDeoYGLdnJTF7UAbpuM1KRbd7ND1KpNFh/cl8JHoNMohjUnYy/aNzopS82f3uDorG17zbwnGHa2
	mawQnYXndKbrDwa7CMzHNAEYz+YIOq9zclIGJ6yXwCgBlRzXWFDa8JDUwSDAhJalpHyz/khqevl
	u1QYCFFGJ2zlpYxUAfx2xL3Tn23Ptd7xYQE7yCEp7lCKOeVCnwDRwbpaA0O6QEzLAhzWLEd437u
	uvyWTrwukobCwEg1VlfBNHfKHyO6xIKlQNEvrWKvSlEDBfdNFYL3B40uMk690R2Sdhsyqpd1LsH
	0yoAFCvi13SbpPbyXsJ+wPBGTvaThQn9jfh4fxI3AETvKchY7qrQrTFFfTQ4RCn1JZ+K55w+/mO
	m+RZQN9z0MRNjDrdgMYSu/ThtB4FTjqy2Next5FkDHpYJK/IhO1YA7r8inIfiO1n7m/8u1o0N2b
	b0JaNN5qzTmJkMtmF0/vqC1+BV1+7ZUajLwTjiXK+g7/oxd1VfLLr/mwnsZSHkUhJ7vA1ahEujP
	97ZiDydsX1AveH9PdhmFze9NoueCWYZNNoYJL76q1XywjLiRWz0zNkLpmDLZ4iXSTAAGnXFK62k
	tTjQYej/H8Q3YlqhyxT8lbbBG1sZvxb8fdSaXlGmZcmMYL41cEfn4XECT81I7foannHw==
X-Received: by 2002:a05:6000:2507:b0:4b7:66fb:b092 with SMTP id ffacd0b85a97d-4b766fbb479mr57631304f8f.48.1796207681042;
        Wed, 02 Dec 2026 02:34:41 -0800 (PST)
Received: from localhost (2a02-1810-b422-d400-cd2f-cdf9-6b2a-3429.ip6.access.telenet.be. [2a02:1810:b422:d400:cd2f:cdf9:6b2a:3429])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b34e9c3ffesm63682947f8f.19.2026.12.02.02.34.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:34:40 -0800 (PST)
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
Subject: [PATCH wireless-next v3 12/12] MAINTAINERS: add myself for the cw1200 driver
Date: Wed,  2 Dec 2026 11:34:31 +0100
Message-ID: <20261202103431.3727508-13-arthur@aheymans.xyz>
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

The driver has been orphaned. I am adding XR819 support to it and can
look after fixes, so take it over as Odd Fixes.

Signed-off-by: Arthur Heymans <arthur@aheymans.xyz>
---
 MAINTAINERS | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index 6e7b5f6beba4..3ee6e717bfc2 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -7209,8 +7209,9 @@ S:	Maintained
 F:	Documentation/process/cve.rst
 
 CW1200 WLAN driver
-S:	Orphan
+M:	Arthur Heymans <arthur@aheymans.xyz>
 L:	linux-wireless@vger.kernel.org
+S:	Odd Fixes
 F:	Documentation/devicetree/bindings/net/wireless/xradio,xr819.yaml
 F:	drivers/net/wireless/st/
 F:	include/linux/platform_data/net-cw1200.h
-- 
2.56.1

