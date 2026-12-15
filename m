Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797364442;
	b=JLdB0W4xvx3EiRsUVCRtzcs7NU6gySJaigCECuzXDuTcCJsk0NluXhasoq1+tzSpjeK3
	 asiKmphlBve/PEyMJsQhd+LRzePsNutX8Q2Api7rFSa58evQU26RRX+DcHKiEOqTLrcDB
	 xPbP+n8P8ZwBqHLIc1upI2Xrfntcbxld9DezR3b+9nEEd/6eMdKP8cLWOFOtDP56/lCjq
	 iKeHuaNdFPNQBrGqbskgjUxtF9FaqZIExlnWl/2WEEbSTJ5e66F+zCTgbIlNlKsElr3iy
	 /78E9DHkaUwUWsVoYFIBtLURAG8boEOXFssw7qBYg5BbfpGYz8vH891dw161a/RjP4A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797364442;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=GMBHfQVtj9vDmC+B4xGXT7D01tAjvdOeHq5F4TmbE3U=;
	b=l5tS5vi4FosvYkFHRJtoBfb7y2GINOW/1vZu5FFsJSs24wnXxGEbZq5CiQxtea4ULkJj
	 LqgJT+Ma1fqAboGwaVwLtkP8BAlVb82Y1K5oSfFXNi0Far9Y1O0GhqRN7+00ht2Ey3WEp
	 /QsiKYxCtGUSUIhCqjKM8fL7K8UH65xsqjDm2qmrLE7AGpDYLh8npRRDczwajOGy3VSic
	 mAth5inQnVAMaePN5Je2TWWx3N8Xp8Gr2aprZl7yW09lCG8ENeCPoRLGhEw52L9BKASzx
	 Mb0ikKDZygF49uRSiSgJiijokcDMMrnEzw7mJdJFIFbOQATWEbqUMH1G81Je5FjGHZQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oVDhJtaQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBE35606A332;
	Tue, 15 Dec 2026 19:54:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oVDhJtaQ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797364442;
	b=LvQXM3pHUqiJJJV0F7qeT9+Zo4/V+u+GQgujguLP1GdtE8nd/zcKHr0qdnVslYGHhLXh
	 d/+pqXEHFjl5Ba57q8ZkKMU9L778mjxAs1pmCYnJ7YHkY7gohTgl4lCypbvIKSaT5k15I
	 XGomtICpShENvWbKLehuJsDMOVecZRl8dFBTocmcl0QkgvyQnPZerPbGDuHO8O0QiKs75
	 iVf8uJ70d8WD3d7NqJPwo6UJj89HvTVURNyPISvSUel9M7DnNDxiWykc8AZox86QLmE9r
	 pCJeBEuFWaEN9xZeoVvHIoQC/4ipUflJcdm/cX3iryic4D+qzLhJjiN5hQnNzkqs/nw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797364442;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=GMBHfQVtj9vDmC+B4xGXT7D01tAjvdOeHq5F4TmbE3U=;
	b=etjwVjvY41rB0MmUFAeuABKJNLX1ndjias2ucB8yPOB8IsFGae5+IJ///nj4kWVeiutR
	 qol9VzGvKJ7iU6GnOL2pVhqcj0uB5wO6qZLLAYI6XHFIaYTdvszh9CV2ArLxTPw/1jyL1
	 5zwOrLUBKLVvbQhFFQJS6jPWAWG89mamb1oKCLQlXuUPtInWXWILgrcrsMGIYrouINV3A
	 DBLfQOSUZPe4fOg/c1/eBYqJhl2xAUGhSg4m5lBZ2dBYpo2UyxUv44e9yT1adgw7VqsV5
	 vrZisSEIpe5HavddEDMFTX6IN7BrzwEhCLh8nT+MDTIyUBp/V2fxYPZjClPdVG+ArEA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 04DD01F01565;
	Tue, 15 Dec 2026 19:54:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797364442;
	bh=GMBHfQVtj9vDmC+B4xGXT7D01tAjvdOeHq5F4TmbE3U=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=oVDhJtaQRug9LVbKFnuhKXX9J9q7VRabDBWEPhuqmUvwWr0YRY+j9uvYraY5o6Fj9
	 QIBIiidvLMOWwbZt/BifX7eOAiqnzuq4LtfSP+9hona1rqeDtP4RFGc6YoTmboRAtq
	 GwrEkvlyW+Nk1m3ipSgp/wG3I6uV2mL2CJ8aqkc1kF6NEpKDdxOzDbZ+6m/iImmGWa
	 X76GEWrJSn4UodCFOiEeG5BA7zCTa6Leya5oXHYzxW2UJg70phRz1hPVob9BltciUZ
	 vZFBtigihja+dSLzNtXFzyysV5FoEuMeAZHido8j+LIJ6ftqN0yUpxaJk7WXrWvFOI
	 MihXbQccgS6TA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 862E75430E;
	Tue, 15 Dec 2026 19:54:01 +0000 (UTC)
From: Roman Vivchar via B4 Relay <devnull+rva333.protonmail.com@kernel.org>
Date: Tue, 15 Dec 2026 21:54:00 +0200
Subject: [PATCH] dt-bindings: mmc: mtk-sd: add mt6572
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261215-6572-mmc-v1-1-70bebd084917@protonmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0NTXTNTcyPd3Nxk3UQLw0RjMyPLZEMTUyWg8oKi1LTMCrBR0bEQfnF
 pUlZqcglIv1JtLQC31Z6VbAAAAA==
X-Change-ID: 20261215-6572-mmc-a81a3629c145
To: Chaotian Jing <chaotian.jing@mediatek.com>, 
 Ulf Hansson <ulfh@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Wenbin Mei <wenbin.mei@mediatek.com>
Cc: linux-mmc@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, Roman Vivchar <rva333@protonmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797364440; l=1736;
 i=rva333@protonmail.com; s=20260510; h=from:subject:message-id;
 bh=+cmjTcDbGU2bKD29312zZqi20hNeMFNPfFpX6uSOwtQ=;
 b=S83mlRdbAVZkF2XqVeY+gCEUhsPieiz34THkcaQnhx9W3o6WHVGDEBKjFTC+yAArsRaxVucCj
 yguX05yJ8FJCu3cmj7RwFU0FKsRyAD9TsQPFAcYsu3GjEUy2fxmfCO7
X-Developer-Key: i=rva333@protonmail.com; a=ed25519;
 pk=zww/nWjBGoQ4POXCG0BV6fx2iuXK6jx77rsKPA5YK5Y=
X-Endpoint-Received: by B4 Relay for rva333@protonmail.com/20260510 with
 auth_id=777
X-Original-From: Roman Vivchar <rva333@protonmail.com>
Reply-To: rva333@protonmail.com
Content-Transfer-Encoding: 7bit

From: Roman Vivchar <rva333@protonmail.com>

Add compatible string for the mt6572 MMC that is compatible with the
mt8135 IP, but doesn't have a source_cg clock input.

Signed-off-by: Roman Vivchar <rva333@protonmail.com>
---
This change was tested on Lenovo A369i and a few other devices. eMMC
successfully reached HS200 mode, while microSD also correctly
initialized in SDR104.
---
 Documentation/devicetree/bindings/mmc/mtk-sd.yaml | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/Documentation/devicetree/bindings/mmc/mtk-sd.yaml b/Documentation/devicetree/bindings/mmc/mtk-sd.yaml
index f2687a1f4812..129a332c93b4 100644
--- a/Documentation/devicetree/bindings/mmc/mtk-sd.yaml
+++ b/Documentation/devicetree/bindings/mmc/mtk-sd.yaml
@@ -30,6 +30,9 @@ properties:
           - mediatek,mt8189-mmc
           - mediatek,mt8196-mmc
           - mediatek,mt8516-mmc
+      - items:
+          - const: mediatek,mt6572-mmc
+          - const: mediatek,mt8135-mmc
       - items:
           - const: mediatek,mt7623-mmc
           - const: mediatek,mt2701-mmc
@@ -257,6 +260,22 @@ allOf:
         reg:
           maxItems: 1
 
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: mediatek,mt6572-mmc
+    then:
+      properties:
+        clocks:
+          items:
+            - description: source clock
+            - description: HCLK which used for host
+        clock-names:
+          items:
+            - const: source
+            - const: hclk
+
   - if:
       properties:
         compatible:

---
base-commit: c688a972baa90e00b3a1d0a58433cda484c885a9
change-id: 20261215-6572-mmc-a81a3629c145

Best regards,
--  
Roman Vivchar <rva333@protonmail.com>


