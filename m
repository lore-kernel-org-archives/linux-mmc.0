Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796114401;
	b=CMSobHBZmsu4A2zH2NljcW8uCuidNJmItyDIiTkfbkQKhIYuVFfD7BFuhypCDLk6TTd+
	 hbrnpz44THFkULxV6JZmLM3xUU79g1+sGpPNicAdFHkmqw0yGOMtEStTskEJE3Ejj47pq
	 Moi5pBq4lK1DCBso4idO36zjMhcpraTbGjP0AU3lLERMVLPEvDRJQFzj58BvLqJekvicl
	 h7u6GIzMC5l4CD6jyK3+m64gfiamPhoxgQLM/fbm4XiiJFC/+KcyAqO1UvgAuSlChLPKT
	 kI/bpxuxQMU2sl+MAp3vaFc76NUc/NUAvrWcqRVOYVqTLh2evYbhvy+5bN6dnAeAC8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796114401;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=q7g0KHNL5drVX1lZb8pGjmAF0NrBsrB1gG2lDqfKoWg=;
	b=sqq0ykgM5udMukphEMHcto0oZcsVw1Fq9C/KjhW5yw8H1SqHARezE2UaIPNEbwgbKooi
	 epLHo03imlgb2FZsNy5H7OiV9ayo9iuPvTsb5OleudzP8mJBEm/z7oyqlFIcSMhFkJyxf
	 Lyg0kAWzsJxlv0XLMROcGH3uuHiJpPs2NDBrYX+o5ymYOYvL7y5Le6/ceaKO41a0QcqZ6
	 8XezjSrVJu1Hn/xsD6rU4qNvMq33PIhAovTczkdRPXXBsSKyvTarT6O+p7xBeTcdLDlGt
	 E6HgfdhsxliTC3CyCQoHjKvHOSxhUqsVFsUfUJ/vai150EkyPCnwvXPf+MEOOmcHMAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aheymans.xyz;
	spf=pass smtp.mailfrom=aheymans.xyz;
	dkim=pass header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ByWLIj7Y;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3512460A6F59
	for <linux-mmc@vger.kernel.org>; Tue,  1 Dec 2026 08:40:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3512460A6F59
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ByWLIj7Y
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4a2d6d01ecbso60548475e9.0
        for <linux-mmc@vger.kernel.org>; Tue, 01 Dec 2026 00:40:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=aheymans-xyz.20260707.gappssmtp.com; s=20260707; t=1796114400; x=1796719200; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q7g0KHNL5drVX1lZb8pGjmAF0NrBsrB1gG2lDqfKoWg=;
        b=ByWLIj7Y8pMlvGX05cIqbtdnzT5l+Y1qNB378ioSm9Md06nj9qjdyVNCHd0OKtjcpl
         uV7lrvHA3MovYkN3cs6/FBEXX32PZLv4qLT0H9KzTaSrLtMykNKHCnlh8f7Ugd0mvX3m
         9Odc62v0lDXdorq97hLKVPAd/JYqbfXcqJY/JbvjXMh5k0rwcFO+OGRQ+j+lIJQ7Bilz
         z1j+U9dwwKTsqjl9zafUis/HkpEL4YPAZvkBKuU8U6gIUKWpRiQvV1seVs9ZaVDzP0XJ
         wn9kxN91/9iku40FF5sEn+m98h6B8b/Owyr7HSPAVAhXmLnMPOXaCJ4TBIga8bHm+gUC
         bzQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796114400; x=1796719200;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=q7g0KHNL5drVX1lZb8pGjmAF0NrBsrB1gG2lDqfKoWg=;
        b=rGv1jyJPVrCFHNhKuWfnp4VGB+9OtgvPVxHX/jgRpCgAcq1k9pkPxl5OT6QSiakyDZ
         PW1T8V5ACHVXc9rZY4OBT5UAC9DVtvQPgly9JwV6YnGgYVzOMMAGrsn+6AVZhV/rlBbR
         BTJaTDVk3gp618reKUvEu2dwpu124LwS7zzHAoQpM//0msv91t/HTbgX2ltioKw0bQ7/
         5btz4qmL77iSGfVbj2jN+fRXU6rTcoWmEyPWaR7cgwlEmfcTKomtQwKZWsswL7KBXtQk
         4JhQU9RDCRRs4bgrY2377k4dNfu310xlPHzdas5lo7NFUHhVa+hhDWN6i2R6S8WEMxtH
         KyQw==
X-Forwarded-Encrypted: i=1; AL+hErFWiWau+V3fa+VQRfgu9AhtE8Mbr5nFC7zSVT4jpN9zqIc/p9Y688Oj1kOJfyv4MVsPvtajAPTp1II=@vger.kernel.org
X-Gm-Message-State: APuU4Z+IuCACS/jouA9KuqhEWGkF0DhMK6H7miDUu/AGbdAVi98R4x1H
	HSduzFsbWkSKxGqCDhju+ce9V8qIItoLfhDZ5Zz2xuqS8S8fBjfS9/RfboLz1kEoqic=
X-Gm-Gg: AZFdTZdScZ27cjy1rcy27uNXsjmAaxK9PpdqnzNli30pYqbLJiRVPycT/t/++WDgeNS
	bLVxQXmd1LwTHHQLnrh6D7uYIXJg9Zp4GFriI751lkIW9yq+E9TJknXtFGgzuFFcPeIefvin4Zx
	nxA+Z+G6ne1snzlrxNSayCCN4S/qOINvuQihbCLmI8cf78se8oHNh+mU6y0WGMywdVoKfYiiG8z
	l1UGQlxX+Mmh7Si/6EADQbNbUm1QEijjjt228bdhjjjTi4Drjj4beadxm44xq3hLYlbX11httJc
	1H5iUoZ56f/oiXr1bZfKMD00v9eO+xnxNlJBwXFfv5afoBGF5RgkG5bc514xjb7/YDQxG/x6DrW
	scFdlfziQNQND49SAFm5fZzNTXP+FV4SBxm5nFquJImAh43UDVHlWRmY3Fz1TWGqGAuWYmg0Jth
	reYqpYiPt3HniTnpv2dA14anBIPcXm1M+nXZ6jkzHGboJHMS1HMXUhCgFHoh4ogR9gn1dwUzmrO
	6hsEVi0oUkCGofmMgJKun0jAQsFQSW2Ho4aHnkxMf2KXElZ0e73nhx1mVXc5EeMxEK5yoVLMeD6
	1zuIXpo/AzVEugurWqIN8ncZ67M+g9oHNp7gut4WWghnthnWUJ5AFpmtU4uHJTfpmPttvn9tOTr
	3WvjCl0ji5Tkq/i1CIMdyog/4Dxj6tZDRGeaGSw2lSjpZJY7wAd+VLUdlKBs7kLKPakl8FYB0+q
	YXOX9pna2WGrnbTTM8te6Fiwjr9U0ax74kZcATIYXth/Yg7+xBiD/JjjlKmhweyfz8XQ==
X-Received: by 2002:a05:600c:3ba3:b0:4bb:7571:5743 with SMTP id 5b1f17b1804b1-4bb88813444mr829296685e9.27.1796114399433;
        Tue, 01 Dec 2026 00:39:59 -0800 (PST)
Received: from localhost (2a02-1810-b422-d400-ad38-4172-429b-dcc3.ip6.access.telenet.be. [2a02:1810:b422:d400:ad38:4172:429b:dcc3])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bba3d3679bsm236328035e9.2.2026.12.01.00.39.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 00:39:59 -0800 (PST)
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
Subject: [PATCH wireless-next v2 12/12] MAINTAINERS: add myself for the cw1200 driver
Date: Tue,  1 Dec 2026 09:39:48 +0100
Message-ID: <20261201083948.2283803-13-arthur@aheymans.xyz>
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
2.56.0

