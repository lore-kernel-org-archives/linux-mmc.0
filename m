Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796238806;
	b=t0FdaYBVn8vjrm2JO4hWnwZZIrnqiGKw/MIkOW85mnQnLs5sILZHQS+i+Y8wLAmOoM3+
	 9+qzbuBNgvcxFMemVumW7hTRIjou/DvrxE4pyevln9522YJ0bPojF8K/fLrNgzMZKYITd
	 04f+e2vJfzmU+FQlw7H9DdTnilCZef7rdPqosD/3cxbaRFEl8OqtRC6ZQxAh6JBYxpVj0
	 twV6veHGv3M5h4uyiOcxWa10qOsiZL490tf+MnIFRONxelJqiG1nvq5g8/BJ2vMDgTvCx
	 Wgg0Ux1c0gCydcjXg0B99+h/v/e2+q9p6mkw5JoolXGY3mGAj/ocYdPYJh+z16d3iPQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796238806;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=PZVDitPLXVvep7oAn3KFpIx/th8KivwJRX2Qm8juT7g=;
	b=nMJX2r8FneCyWi5zqxi+uEhaERmTbdxb7dhYKaX3ejdGAPqKdrr4/413f9fXZVwOI6sq
	 DhgvsAyB1KnL5mYDaPRW7Og3IMcwPpAJ0A1zovzZHSgPkwNq0CLV9nfCx/SjqvC0CfSsS
	 MmmtW8XKjmJP24Ycn9sy7gdXUUZevr6dFogIN14f3M9doFz/2xGx3D/ZRbkPOr2QHfgRT
	 rjpnVXnvk1wM+GgjCuVVmiomJ5W5BeXx+e/wsyhYv7q8SqrjGZ7nG/YYe4g57l6yLX38i
	 tLGrP+UOR7qXYPj2t1XGPjSq16Sp5pSqX+peneU/tZrlkb65WOAYwdWF/O70U323LBw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cw8Mxxjf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C1DF606A322;
	Wed,  2 Dec 2026 19:13:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cw8Mxxjf
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796238805;
	b=cesNVZ05fFZ8P8GCJimSP3JgAZstAPoD26AymsKh2wmTyuacaOMGgBz6yrHlTaT2aQgr
	 O/218O7P5h92KaxcXymuHnb9UJo0VO8Uh3NxCKKb+1lCs8n/4hGQAaiK34GgC3jwC7lz6
	 FOq34ej8BoymdTGpXySOClEEDMzyuTqCRepMMjRgtujREFAoSkJmtpqoUQ+lnsJQjBqgO
	 NFJvVeJw2HUtOepSwqjGoJIaqvbaQOzACpFblGU9HwCBKGuDmwIFfFjk6+D7GTzQFKtAV
	 PAAwIWF3kwHm67A/bJ83MQA7VLW+LOapxUDrVEojPbtzFeyDWhcz+d/kumtg12xW+SQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796238805;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=PZVDitPLXVvep7oAn3KFpIx/th8KivwJRX2Qm8juT7g=;
	b=whZGVAzrFAzh2AZ3LZeWoxRE7X8nuuTA9tjRzJqqUvTzI9z3rmQsPda0LhoT3hnIuU4V
	 Itnh6n2VxxfHt25gIolAo973cB5DT/RhjRodfyz86OcUxmpZYnNf6HEOlQsciKwBg5SDZ
	 /AMtDLgVoUkoRMW3tYVSeI3BzZIhdDckm4OoCFHWinm4PR5An5mz8XbMuciGBh9OfRCpR
	 2orIRYVqhsn46lx86Th69olDiDqmeHI+aAUeHZcYrDHriYXQPuBK//LTC31EvhoEd/Jqv
	 STE1R09INFXal7uScBcLMVcfG2H8A1XY/cJswXiOMBSI58MkNpKjYc9YatvaoXKoDXg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 391EC1F00896;
	Wed,  2 Dec 2026 19:13:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796238805;
	bh=PZVDitPLXVvep7oAn3KFpIx/th8KivwJRX2Qm8juT7g=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=cw8MxxjfomJgyQJqrYA49gSoaQzNdhvuJakLl/JOLYDw0WR3A6JQRlSq9KeapC4v7
	 qFNqWmTAffUc7SN/KyAvUhyeWZHUkZfDKrWxMStVzOMsrhVy02vv0g8umUCYWX6goi
	 4en3nGQfX0Csnct2JB9rvLlUvPZWKajSgyblp0deQqcFMMeJgH+69EC/A/sgqVfmj6
	 OOeyWHfAm/ZnaDyydBdFn+7CfJXwJ8Qck5qHzJYuqU2gJr1yxco4/Q3n1dDJd6ZG9Q
	 H8zSzwnQJp2KPO7E3ApE9rkvsvlVCAcQg9ipp38AbH7AnIc8mN7VAkzx08XPHqq85t
	 cq9l1LSfDOfLQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 86C934F5FC;
	Wed,  2 Dec 2026 19:13:21 +0000 (UTC)
From: Ben Grisdale via B4 Relay <devnull+bengris32.protonmail.ch@kernel.org>
Subject: [PATCH 0/2] mmc: mtk-sd: Add support for MSDC on MT6797 SoC
Date: Wed, 02 Dec 2026 19:13:06 +0000
Message-Id: <20261202-mt6797-msdc-support-v1-0-1e78263a95c2@protonmail.ch>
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
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqDMBCF4avIrB0wQTT2KsVFk4w6ghoysQji3
 Rvr5sG3eP8JQpFJ4FWcEOnLwtuaocoC3PRZR0L22aAr3ag8uKSm7VpcxDuUPYQtJqyMsZ2tnTJ
 eQ36GSAMf/+q7fyy7ncmlOwXX9QO2DkeldwAAAA==
X-Change-ID: 20261202-mt6797-msdc-support-088b9b4c18d2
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796238801; l=882;
 i=bengris32@protonmail.ch; s=20261018; h=from:subject:message-id;
 bh=uwprcOfqX+oCHQmHQPXP0cZtAicrFIXg5MXFQ4dOSGE=;
 b=quqY1H2lqpIh/Mkp9TGtYvck/zvGMHeYLPDCUA998GNjYijq8Lr2DuwgAcWosGxJEuh4kmTUt
 X2yZ/KnNwH1DMEi7r66zlTbMckBDNiE26o3X+iXXqs8ruO3Cm9im4E3
X-Developer-Key: i=bengris32@protonmail.ch; a=ed25519;
 pk=4ewFRC2yNph/tXokHVzIDlgOA9Hxecf1AlBuD4eOnaU=
X-Endpoint-Received: by B4 Relay for bengris32@protonmail.ch/20261018 with
 auth_id=1233
X-Original-From: Ben Grisdale <bengris32@protonmail.ch>
Reply-To: bengris32@protonmail.ch

This patch series introduces required device tree compatible string
and platform data to support MSDC on the MT6797 SoC.

The associated device tree updates (adding MSDC nodes) will be submitted
in a later series that includes many fixups for the existing MT6797 device
tree.

This series has been tested on a 96boards Helio X20 development board.

Signed-off-by: Ben Grisdale <bengris32@protonmail.ch>
---
Ben Grisdale (2):
      dt-bindings: mmc: mtk-sd: Add MT6797 compatible
      mmc: mtk-sd: Add support for MT6797

 Documentation/devicetree/bindings/mmc/mtk-sd.yaml |  2 ++
 drivers/mmc/host/mtk-sd.c                         | 14 ++++++++++++++
 2 files changed, 16 insertions(+)
---
base-commit: d138596e9f822033490b2e577ec2ea64f2aa246c
change-id: 20261202-mt6797-msdc-support-088b9b4c18d2

Best regards,
--  
Ben Grisdale <bengris32@protonmail.ch>


