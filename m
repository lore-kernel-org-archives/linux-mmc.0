Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797398685;
	b=VSF5VRMgRFIN2pRI0PFNVRpTIr0uaqFeHZrzxr6SEV0VHBYjvg8CiVz2vH6yHy8HmcuS
	 DeNZa0930q7UM+vR3cI4kVaKqG7XRtbaKukyfRemgBfAzW80F2ERg3fai/6BjCWXAb0n0
	 XCdMyxXOQ5OhRhh3VV53aWr/ItKtnOf5pmZ7jHspxJD8Cf+wgXWI5HpmFSmzC/jaSGUJL
	 UbtiLKIQ2Q3c0nKPJUrdXCFMYT+QVf4AJSMvd3yZbBZR4Hrkuitrqc9OkKgEIV4DvDIES
	 63YtCd4icIqEJXEa3xEhNrTiXzFm7X2mNjcat1K2AIXsW2NntG7VOmFvBC82mrkemhA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797398685;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=eanwvxKstrEDgtvPOlU93z2iSGEc+9XPPAVjGQTpx5U=;
	b=mRMe0soBwgCykONxlAy8VLpUs09WwReDrgCEVSZEMAi0bercg9p+o4eT1sSMNjHgx1Uu
	 v1rqlWaBjYkAZLmv/x2X9EO+QzU0YDo93S0pBJC5hbpv6JCGjkK2BNoPJQzxbG2sXrf6q
	 MOkn0Ec8RRx2toJeHlHX6MEDgE9pYUXKoiA3tS/RMhoZAG2fpP5TT078OLY0ZqIzIyc6i
	 IUTclfrKKpOCmNmab5YH/ASs3wkD4tSKd3XlIjnXBKLgiTH7EYVWibmlekHTs3wcH6myL
	 OZcSriXXqxeQUC6Xd5oBq7YPCNRpFTP4VPSotEwfRrxYKS5gWui3m5+sTPzeo2qiE1w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QyKU4Be+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84BD3606A31D;
	Wed, 16 Dec 2026 05:24:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QyKU4Be+
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797398685;
	b=GJs4rLPWC7JAsycOdIc73jSAxQh52fSgeztjlPXcJkzEGlJ45Dq3OIHh49VJOZwDCVSl
	 HVUTGc77XMxDPgw91K7rhCKnHKOmDzShlRwWIyIwort4m6fn3N/BVSuqlNJdKyXIWmlHk
	 ueDuYCivC2EjYaKBwb8y/Wy/UO2/7JsC1R6Hati5QwniGRnOO7fycQIn9VHI9cGD8WkKo
	 sdpDDcZflMeJrhi4VlV5LKpd8PvGxlTgViWMgSvVbfWI3ad0zzJVapNpVZI5Nxc0rz5Ca
	 iA5hSMoEATqs4FG0Z7BuAl+7wX5Xm2fht2Sw5/ybXBgTvmzNUFUmlzc/MVmLApQQEvw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797398685;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=eanwvxKstrEDgtvPOlU93z2iSGEc+9XPPAVjGQTpx5U=;
	b=CIoli935siBvlEcNmdOY5ywjFjT0SBPGOlHuUgPqge6uNyC5a9HsnsXLupn8vANjDYDp
	 feRff37Uoa1dAVsd/Ma8vH0f6f6zhxFYAiPhMc20eFBQ4ds8jKFngXGqIpTJT6an6KBtP
	 TzOYnXjoklo7G5yz/egv6K9gn6Fb8GLXW1J/2eso8C/PbJycnKY/BnpuIYVgcXLk9yR/7
	 TIJTNjij6jOYO/1IQ+syKs3Hj5H7YfQtybu1SjgUXjcgtXPMxpuZ1D0IlNOJSQKvHPaXF
	 GjTcggWpRcc6AEgQtEht14hTbP8yOKxiAHXsPTjNarA4iloVe8N73XlhmSdjFG5opug==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E2F811F01562;
	Wed, 16 Dec 2026 05:24:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797398685;
	bh=eanwvxKstrEDgtvPOlU93z2iSGEc+9XPPAVjGQTpx5U=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=QyKU4Be+CUGBC18eW0fJBJ5pWB6qAdL2LbmODdFjk+r/ZUnTl89QI9dXAxdm9RgiI
	 pWzNbFeg3RA3cCZ/AZtrwr8hZhbWG4Cujmf0/TKJ/33GXtG06m9KEW+6wcl89+YeQa
	 gvKoMyFLQS0ZmwugMtslbr51b9P+de0DBvGhcMmWZsk4VK9TaBuyIyyrRIl+GLX6zl
	 q52WSUbPJ/Puzb1d6Rt1JXFX7DfAsP8ranGVcy/QpRRZseLYhU+PQFCnrBHqRqr4Bt
	 NVREMCAJxa1t/HG5Id7Z/UXmjRvOx0kyhaaxeDHZgY6Y0aKf7N4TSgLxQJeqrDMKCy
	 MGOsg+7TN+VAw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 73A04544F3;
	Wed, 16 Dec 2026 05:24:44 +0000 (UTC)
From: Cunhao Lu via B4 Relay <devnull+1579567540.qq.com@kernel.org>
Date: Wed, 16 Dec 2026 05:24:29 +0000
Subject: [PATCH v2] dt-bindings: mmc: rockchip: Add RK3572 controllers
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
Message-Id: <20261216-add-board-ok3572-c-mmc-v2-1-073d367b09f7@qq.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/22Nyw6CMBBFf4XM2jHtNKC48j8Mi9JOpRqotEg0h
 H+Xx9blSe49Z4LE0XOCSzZB5NEnH7oF6JCBaXR3Z/R2YSBBhSRZoLYW66CjxfBU+YnQYNsaLFW
 hpXOuVMLAcn5Fdv6ziW/VzuldP9gMq21dND4NIX638ijX3R4RRP8io0SBohbOnnOtJPO1748mt
 FDN8/wDp4/c+8cAAAA=
X-Change-ID: 20261216-add-board-ok3572-c-mmc-936a1fff930c
To: Ulf Hansson <ulfh@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>, 
 Jisheng Zhang <jszhang@kernel.org>
Cc: linux-mmc@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Cunhao Lu <1579567540@qq.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797398683; l=2001;
 i=1579567540@qq.com; s=20261015; h=from:subject:message-id;
 bh=iC8z2F9R8k7ZcdOqr49+ptJeqSv5NS/8zK6mZh8M7sU=;
 b=vCJRRpz+60mAT6AFVM4o2vs/Ru2xDgHGmES/5fr+o/41emirb4YET52jnGZqehdmIval2rLTj
 y3Sq//Vo9JUD7+/hMHirF7xtJpNI3ORBfVdhKk5RD8vlCRsCnVOGnfl
X-Developer-Key: i=1579567540@qq.com; a=ed25519;
 pk=sUTWrzlIwT4C7ctjNfVZAzzg0G7QUn2XxRGpYsw4RtM=
X-Endpoint-Received: by B4 Relay for 1579567540@qq.com/20261015 with
 auth_id=1177
X-Original-From: Cunhao Lu <1579567540@qq.com>
Reply-To: 1579567540@qq.com
Content-Transfer-Encoding: 7bit

From: Cunhao Lu <1579567540@qq.com>

Add the RK3572 SD and eMMC compatibles using the RK3576 fallbacks.

Signed-off-by: Cunhao Lu <1579567540@qq.com>
Acked-by: Rob Herring (Arm) <robh@kernel.org>
---
This is one of the subsystem submissions for RK3572 support.
---
Changes in v2:
- Split the original RK3572 support series by subsystem.
- Link to v1: https://patch.msgid.link/20261022-add-board-ok3572-c-v1-0-0b0fd85a31ee@qq.com
---
Raw dmesg: see the v1 cover letter.
---
 Documentation/devicetree/bindings/mmc/rockchip-dw-mshc.yaml   | 1 +
 Documentation/devicetree/bindings/mmc/snps,dwcmshc-sdhci.yaml | 3 +++
 2 files changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/mmc/rockchip-dw-mshc.yaml b/Documentation/devicetree/bindings/mmc/rockchip-dw-mshc.yaml
index 21ecfaa454f4..08db29af3e96 100644
--- a/Documentation/devicetree/bindings/mmc/rockchip-dw-mshc.yaml
+++ b/Documentation/devicetree/bindings/mmc/rockchip-dw-mshc.yaml
@@ -50,6 +50,7 @@ properties:
       # for Rockchip RK3576 with phase tuning inside the controller
       - items:
           - enum:
+              - rockchip,rk3572-dw-mshc
               - rockchip,rv1103b-dw-mshc
           - const: rockchip,rk3576-dw-mshc
       - const: rockchip,rk3576-dw-mshc
diff --git a/Documentation/devicetree/bindings/mmc/snps,dwcmshc-sdhci.yaml b/Documentation/devicetree/bindings/mmc/snps,dwcmshc-sdhci.yaml
index b5cdcc6e8f38..cd0a68d3c0f9 100644
--- a/Documentation/devicetree/bindings/mmc/snps,dwcmshc-sdhci.yaml
+++ b/Documentation/devicetree/bindings/mmc/snps,dwcmshc-sdhci.yaml
@@ -13,6 +13,9 @@ maintainers:
 properties:
   compatible:
     oneOf:
+      - items:
+          - const: rockchip,rk3572-dwcmshc
+          - const: rockchip,rk3576-dwcmshc
       - items:
           - enum:
               - rockchip,rk3528-dwcmshc

---
base-commit: c688a972baa90e00b3a1d0a58433cda484c885a9
change-id: 20261216-add-board-ok3572-c-mmc-936a1fff930c

Best regards,
--  
Cunhao Lu <1579567540@qq.com>


