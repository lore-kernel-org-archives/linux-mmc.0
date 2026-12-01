Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796114397;
	b=tzIVzehWYXR4qa0xsD67f+9mRFmWdA33/SEqFVOfJOuMtxjE/38vG8thg7Cu7zzjJu0x
	 xeNksMgMIsnZO8M3IaZPYaCFjOuoMF60yWe6O6udEyjqbAMxjO3uKjTLcyy1UyUwJR3rm
	 ywY5IOJuMm2vqCFnCrlVheS3gKTFlQ12fPWijAgTaxe7QCNQHEuQaQozACoWQsicQv1Oe
	 bjjfhSXBG7Ub6JJBsgHsATyvqUIHP+Gpgnz/5LYQaHcSwT2B+W+aZxPf6YA5U0t8cLE1J
	 kImiu/jmztBafszSBgQeZbzfhdSOTGfb8A4EROlj+2FdGEWkyVmFdAYhwB9e99RfCBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796114397;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pMgi277uk8dVtxGg4nAp43fVi0aLAxgVmn/U26QXK5I=;
	b=wL4efqzkEuEI4+sferpmkCf5nxN5pgbhNf9qbYMsqL8l81Kf/lqxs7u28YZ0FACHzyc3
	 caPIRgOnuSoyino1/zCpFTrOjbcGL9gdtTldDQUySxmHwVZ07yWBFw9kV8nxHA5ZAVzon
	 FQjjs0tekHKyKz2eJtaCDO2m5pR4CSr9w26OjJCBYz8Oo+hTaXdjC83J8ztP4F0HIl3sq
	 scq5Mw3OGX1kbw1ELoZqLeMRznJkiWKzHhPddF/UcFgOjO0JHz1Qhh+AqEy7NjmZzh8E1
	 Tddn4dANDW+eIXbbHF2mgjgi12jpTwUCS/F1OMBNNXABj7MBvCb3suOu2VrL7w0Gkgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aheymans.xyz;
	spf=pass smtp.mailfrom=aheymans.xyz;
	dkim=pass header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ch+bEt9O;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0203260A2625
	for <linux-mmc@vger.kernel.org>; Tue,  1 Dec 2026 08:39:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0203260A2625
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ch+bEt9O
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso5072358f8f.2
        for <linux-mmc@vger.kernel.org>; Tue, 01 Dec 2026 00:39:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=aheymans-xyz.20260707.gappssmtp.com; s=20260707; t=1796114394; x=1796719194; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pMgi277uk8dVtxGg4nAp43fVi0aLAxgVmn/U26QXK5I=;
        b=ch+bEt9OJyZpAJfnVlDPV4l1KR9hOIekVOfPZXxNnUzLfZFxONzMVI3I7qCaXBy/6I
         qSyeLG5OHsgLHR/gp8da8YqaCyVqBSOz2cOD1pHUg6BcuuRbQXpGG4/i/jmuhBZb+8wO
         wWM23kVhPIq6kPDZzn/uapQ4YhpmHZFQ+vO7vO0QuKljQYF3b04PQOAsZuU/2BSyKU1I
         Tz9QdVHSjF2tnqr1YIns+tFbRCtJgLkWGKiRElShyLhFG4JSaxj89lIh8Wct5jXseBDK
         PjStZER2dwNnqwvT2NrgJxBRnudaiJl8PBo7dPCrnorqlRjihT+sHmrUkG0QbRPCWvTy
         CiUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796114394; x=1796719194;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pMgi277uk8dVtxGg4nAp43fVi0aLAxgVmn/U26QXK5I=;
        b=zdlpd6S17eNXXAM4iQSHP+u3u6XDRziTz9DQWGSfka1JoTXo3tf11vRNqIT+dmoXnx
         N3fuBtivtdpLxCXRTT3dkqsB3VROisZJK+oN2Yb1+rp5QEuxP+DJyhe3/N8tpie5y49n
         PZPTJXb8zCnU5673FdgakMl5YH/2vgcSjm1XPk4oAQXt18QK35DpKBPfeoY/zTm6aXRR
         qgT0948gXBDOcNJbmCv64L4jhr04nFioF4266tCD5YBFRvIXZo5oEQN7GDu5ofcHwHGT
         7JQ6nnFQncxi7Jkdy8vXrbW88k4HWXcNEQ+Bc1qBfpWOOs+XhtYOwzspNYQXKn6jvWUq
         Swxw==
X-Forwarded-Encrypted: i=1; AL+hErHVkXvQzCOu+pb4O/hO/mnT2CEWUyDpfO6ouVS4czBDEs7KQlxE/U4SoH52nAtrgm/cVDG83sJm9m4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/6MsZl6YPeMxzyWR5W6ItHa909XmrBIDW4Pu2Eqt7XbDLV5l9N
	0Rh8PNmBdJhZip1YNrHBEOvdvXxmdkE4fm2/isI+YfkMKfEWnECTY5yPSelFsErzdDA=
X-Gm-Gg: AZFdTZeEo1NJ1aHlPN6uw1F0NoX3FPonQkjcUCJTG7cysjmw1vJ9844vnzUuGTDcjeZ
	Ppq0P163ULj9A4tWlJUwDoJFL2l4KcKZ70vj2O5ciVGjRJAYEVO+dubXCgYDA90IR1Cm25f3GCD
	JscxLcVIwMPmwFp+pM2N1lZJ+vhZCAGgbDElLK6FFxZpG/G+UrXirv3SW3o5j+MwgeCloD93SFi
	GFddDHzJvDo+Y4qjtiIyRBslSzwo/HZMnSN/iSueKwwvqZQyd6J3VFFuel7hAgt+6zyhY2RDxlR
	laqr1aMuKzDLHrBvrTMTSxJSuxlWLcoNlKCkF+Pq1/rQWBOKKbnXyKMdxi2wkl3cn1F35Kwik3a
	lVs7hkD5jiomiOO9dr0O8TEaBwKIaHA1Mj+FMsTeAYjBc1mVUk5KDzvBzVksdT5UFm89QA4ytXi
	kh0dTY9VAm9+SckUKw5nvEBtrvqpz/7Sx6vAWRjQzH8xZ/ZdiGsppQ+sGxEHLjsNvRlWtJ1+NaO
	gf67XnU4Qn0VcWDNALe7AxTqla12saipdH4L92gSMDFvJzH2mzja1UzVd7Ue0CXGiOlDXXeasGe
	ROckXCY3LjlrifagGdeoW7F/RM/ydxMMxkayl2ImVa3XitA/si6eBBbsFQbtI/R1gqawiMqpbIN
	24Ilv9kB3ZlkzJss2gdyOXDzMAkDbzbAz8X8kMPV5KZfej2AdGTY3gADd9fQAPDzh0HGYRY1twc
	46QBdeMtde+5SNfsmwr/4wflls5DtCzsd8BuI6HbDi8AWY5UHX1xdrK1KObWQue+TkKA==
X-Received: by 2002:a05:6000:4b1e:b0:48c:7143:610c with SMTP id ffacd0b85a97d-4abb2910b8fmr67380398f8f.36.1796114394359;
        Tue, 01 Dec 2026 00:39:54 -0800 (PST)
Received: from localhost (2a02-1810-b422-d400-ad38-4172-429b-dcc3.ip6.access.telenet.be. [2a02:1810:b422:d400:ad38:4172:429b:dcc3])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b34e9c3ffesm55756220f8f.19.2026.12.01.00.39.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 00:39:54 -0800 (PST)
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
Subject: [PATCH wireless-next v2 06/12] dt-bindings: vendor-prefixes: add XRadio
Date: Tue,  1 Dec 2026 09:39:42 +0100
Message-ID: <20261201083948.2283803-7-arthur@aheymans.xyz>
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

Add the vendor prefix for XRadio Wi-Fi chips.

Signed-off-by: Arthur Heymans <arthur@aheymans.xyz>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 5471a06f93f1..8311091bdfaa 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -1959,6 +1959,8 @@ patternProperties:
     description: Xilinx
   "^xnano,.*":
     description: Xnano
+  "^xradio,.*":
+    description: Guangzhou Xradio Technology Co., Ltd.
   "^xunlong,.*":
     description: Shenzhen Xunlong Software CO.,Limited
   "^xylon,.*":
-- 
2.56.0

