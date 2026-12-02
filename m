Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796238808;
	b=NsccpafxlYyU/RmK6g5A0rwqMgoPEQwYvmLKAu9pi6R3iFmhl7jgI+r9xYV9XVxNQ+h8
	 Psgx9uTPRYYQnfb1v5bd3Tj/fLPzRXO0i+IFB/9yutbTDSpb9Ex11q6jNlzjsJ+V7zuOn
	 62bSQ5vBXO958OUjnSpASEEthzW5eF1aqcbMVtMvf1GFosEdvCLSUqcSb2EvmL8cjpTLE
	 e7L/vBZal0QU9Z5LuCRF58FlIlVxGyzRL1m+iUqs9/cpb2IlnV1fv4eH//hbZCvqCGib+
	 fN2j1k8eMQ980sxLO5TBXyhozuBb+OiGfAk2/LLEbyfziL2dKILG6+fTrTt1Zi92ALQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796238808;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=FaqpwcrzHXivTyKqI6sJkdr6nNZgVGkKT1vqdw5fSRg=;
	b=101+YOeNH84XLlcOmTtZKz+eWoN8as4gyBb4Dwg1SDdGWKEh2+EqYqkTXHRgCKhkFmG4
	 KX/IUI2mg45z/czUrrqdukfI+nF5Y2Udar3Xt4yQjYjq2yZh+BycLlJGjd7azUjRreoxs
	 pvk3idsLfT/x01/mN5mnMbVmgjj0BShTHfBknNuD8K6pRFx/KDYhPfuZK2kKjK511yRpa
	 NqwJWihrcjWFsuNK9MrjWJiWyJURaaVPx6ySFKXAVXQdliaSIWNi5sOnEGHhXPnKpO2tB
	 u8929EZ5Gp/VdVA/LUhZk3PerLUfYf3OLSqZN/EYDH5ancZPGVWiNUIO0Pu2vKpNsJg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wkc6c7OB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21624606A32D;
	Wed,  2 Dec 2026 19:13:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wkc6c7OB
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796238807;
	b=Bt2Arl7/ugxX5D9sqZ3RGJZCNY+Q1jPp9XvsxLKqH7cwhH6rYYiegoTpWSZi8QFdf6w6
	 ip/zHNgOSrt4VTo7wB1x/LxrwWOHwdkCVsZMirvxIjv3IYVeHL8AwOvrE7Zvn+xpdMTlN
	 EW0J4D9bWbgffecTurwsEdV+Q3HISYPVMISBH8KSTnoUuph7Qs5UV5ecp7c9QWLLJAvEw
	 pJzxf699TY+7rHrlqit+mf7dRUIVaCwvvzyQtUtaAWEOOdtrYfSezY5JFQSOqAW2TbKRV
	 bMrjJVUXyfwupQJ3g3s0geJkJmMWwp3aGULp4tr2UW6Dbj4JsEec6Ld0SdCXnHa3/qA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796238807;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=FaqpwcrzHXivTyKqI6sJkdr6nNZgVGkKT1vqdw5fSRg=;
	b=yOaBwl1Pb6h576ziLBDwGaUK7MlGhiyPu3NhHKwLocp5ulmukje1Qst5CEb0bpkwGLS9
	 uG6mC4a0R+myQvH4wZalFGH5crQiWs9EH+63G75a9KTM+TdZoPRW1txGl/W3IBVsXCO9H
	 /n5Wj+WhIEV7apF/ybBaI3evAgA2aDsdEuiJDYq0cCEj7bhGEZyUagFWCZTIueuOe/BMr
	 Ow0Sf5XorBC95QjvoSIpPum5rEQnIZpd7+mfXRyxYDHeoqklDMQKQQatSCsMxDqrVZNJk
	 mtzHT/Mvo0M6hkO3iMepGdl8wAwXSDcUVZxtHw+/QM9VXBr9WuTuq3ZPlFCLjdSPTYA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 390041F000C1;
	Wed,  2 Dec 2026 19:13:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796238807;
	bh=FaqpwcrzHXivTyKqI6sJkdr6nNZgVGkKT1vqdw5fSRg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Wkc6c7OBFpTT97PhqZp4PvTi7TkFirurW9LUh4UHzDq7rq8MxOtx4ES4yZEc6FAkt
	 9qoXIaSMa5glxj8mkPBUT/792cL1wcDPm9hniT4SbMcUsjzMqBC8uYmCPXhbj6Xa0c
	 ugLHW/rZk78uDuB9BUn1qsDxBZVYmVMrARoZqpH74WDI/XqCkZhnD/W9LoiLWWK4Jc
	 rQRe/1HcSt3ODkzHCL7MqwJfI+jlyBOSAVt2EHPjIdDA2DuUIXY5IiHN+3vzOYHfod
	 oVOdfisJxrF/TuYv3ixw9I2AmimRB3DLGq3MHbWI+vLC6pvQFNF4PAuxqid3aQJt3l
	 tJvXLLUk1JkCg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B5A654F5F6;
	Wed,  2 Dec 2026 19:13:21 +0000 (UTC)
From: Ben Grisdale via B4 Relay <devnull+bengris32.protonmail.ch@kernel.org>
Date: Wed, 02 Dec 2026 19:13:07 +0000
Subject: [PATCH 1/2] dt-bindings: mmc: mtk-sd: Add MT6797 compatible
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
Message-Id: <20261202-mt6797-msdc-support-v1-1-1e78263a95c2@protonmail.ch>
References: <20261202-mt6797-msdc-support-v1-0-1e78263a95c2@protonmail.ch>
In-Reply-To: <20261202-mt6797-msdc-support-v1-0-1e78263a95c2@protonmail.ch>
To: Chaotian Jing <chaotian.jing@mediatek.com>, 
 Ulf Hansson <ulfh@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Wenbin Mei <wenbin.mei@mediatek.com>
Cc: linux-mmc@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, Ben Grisdale <bengris32@protonmail.ch>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796238801; l=1049;
 i=bengris32@protonmail.ch; s=20261018; h=from:subject:message-id;
 bh=osRt5MXHfbxeioozgNqs3o9Ne4QtnVw9+wtYB5bzJgo=;
 b=zbt9eHQaL9VEYtXM/YCMHbZWEdWWFW14/TB5sXs1+VyDP8f42eCyQvVikizKodKlINu24utb7
 2fQYkM0DDAIASruKdk/TWt/uPzaJO74Zpl9/GlPr6ZG+7HVmBOyOi0H
X-Developer-Key: i=bengris32@protonmail.ch; a=ed25519;
 pk=4ewFRC2yNph/tXokHVzIDlgOA9Hxecf1AlBuD4eOnaU=
X-Endpoint-Received: by B4 Relay for bengris32@protonmail.ch/20261018 with
 auth_id=1233
X-Original-From: Ben Grisdale <bengris32@protonmail.ch>
Reply-To: bengris32@protonmail.ch
Content-Transfer-Encoding: 7bit

From: Ben Grisdale <bengris32@protonmail.ch>

Add a new compatible string for MSDC on the MT6797 SoC.

Signed-off-by: Ben Grisdale <bengris32@protonmail.ch>
---
 Documentation/devicetree/bindings/mmc/mtk-sd.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/mmc/mtk-sd.yaml b/Documentation/devicetree/bindings/mmc/mtk-sd.yaml
index 704d59360bcb..f2687a1f4812 100644
--- a/Documentation/devicetree/bindings/mmc/mtk-sd.yaml
+++ b/Documentation/devicetree/bindings/mmc/mtk-sd.yaml
@@ -19,6 +19,7 @@ properties:
           - mediatek,mt2712-mmc
           - mediatek,mt6779-mmc
           - mediatek,mt6795-mmc
+          - mediatek,mt6797-mmc
           - mediatek,mt7620-mmc
           - mediatek,mt7622-mmc
           - mediatek,mt7986-mmc
@@ -187,6 +188,7 @@ allOf:
             - mediatek,mt2701-mmc
             - mediatek,mt6779-mmc
             - mediatek,mt6795-mmc
+            - mediatek,mt6797-mmc
             - mediatek,mt7620-mmc
             - mediatek,mt7622-mmc
             - mediatek,mt7623-mmc

-- 
2.56.0


