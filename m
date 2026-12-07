Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796617428;
	b=MObUHYnK+HwLAFBqO50EPBp2Q5/MMMgkFFS39d/FsW86Gm7TIByfewY0xurA0rJT0JMt
	 YiEtF9kF9+GunoS496Qrk3Jey72ZkCylShVZM9mMAGFtF963Y5kj46l6f1D2bofRskorj
	 U4t1nYGelbO3kzkA2syNNmLiCe1d+8R+0WtgVpMCz2QZXpDRjEE2NvnoCKokRl+QB5CSw
	 dBlehAB1GKEEhdTV4on1OforlT6GtU1Af87WfiW77VFMdS9tvCqHhfK2Fguz2u7tL5sGd
	 HlblB5Bc7ekG9yO5+yIoV1WmyIQK1oy0N7awVKiWTh1gf3FGTU5XYgVtKxSbY+Q+Suw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796617428;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=RqQR5tJcMHrWkToMIuzZWVbIFwH5wfIOtWZ5BrRhDlY=;
	b=1p7zOgWV/HLzBXtCuwY8SWYJVtAXz18qGDlJrDqVsx6EFLs8pRu6ndobzieERCE964bu
	 Nd7WFJvnzDGJrvLfaWCE6AG3+f1/TyVoaqMiHC34HO+xPqdZ4C/M6M83hItQDZDjdiPhV
	 aLisoING9AJPTPHXOT5y2ahlL71sUZxcAhnSPJNKTki1VKQBe1Tgm3fDW/ZGwVm6gnIZ8
	 tmzlKpc5aMS1/eayJfn+LUYWLN4Xb2Qil8I6py3tm30lI5hedR9eVxLcx0Qsqa/4/tJrE
	 ynlQYwMtZaQx6PETEkCDkz7Zchd5Gbcn6pUH+ihWsetsNd0ycACWLaLE4Lh2FE41j4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mRbFqayI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B1B9606A31F;
	Mon,  7 Dec 2026 04:23:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mRbFqayI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A4D41F00A10;
	Mon,  7 Dec 2026 04:23:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796617427;
	bh=RqQR5tJcMHrWkToMIuzZWVbIFwH5wfIOtWZ5BrRhDlY=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=mRbFqayIDXCa8PlACyyfmP+XxQem+uNxYsMwNIrUTw6HxsDJF7D7kbVULUF2lH3P7
	 rdGb9c0V83jxdEocoDYG8ze+Qs3lj+2E0rX3uty0CtcnFqE3766fj8IXUWsJhTqm2o
	 heW6wQ73O2PnQ7jlgfLwg0c3Kf65TKthtN3tKfEBezZR+ZidNPtcq7/f2Nh+/rtBmD
	 EG6ZKUHpgGDnAejlPLI4Wnw+Fcxr5bZPF2TdCCbL2dkRNTdrt3oBNZ+sY1c+1dFeGb
	 kKpy2MbWaxsZ/u/2i/vUoFbZ3lLLHt34cA+CL18AsYmfS3SneuL9tnhDAEdXupje7g
	 5JodjbZXXIF9w==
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
Subject: Re: [PATCH] dt-bindings: mmc: snps,dwcmshc-sdhci: add snps,no-phy
 property
From: Krzysztof Kozlowski <krzk@kernel.org>
To: "Richard Genoud (Synaptics)" <richard.genoud@bootlin.com>
Cc: Ulf Hansson <ulfh@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Jisheng Zhang <jszhang@kernel.org>, 
 Terry Zhou <terryzhou05@gmail.com>, 
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, linux-mmc@vger.kernel.org, 
 devicetree@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <20261204104245.1188981-1-richard.genoud@bootlin.com>
References: <20261204104245.1188981-1-richard.genoud@bootlin.com>
Date: Mon, 07 Dec 2026 05:23:44 +0100
Message-Id: <179661742416.531324.12085542099772852530.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-04 11:42 +0100, Richard Genoud (Synaptics) wrote:
> Some SoC integrations do not connect the Synopsys DesignWare PHY to the
> SDHCI controller. Document the snps,no-phy property to describe such
> configurations.
> 
> Signed-off-by: Richard Genoud (Synaptics) <richard.genoud@bootlin.com>
> ---
>  .../devicetree/bindings/mmc/snps,dwcmshc-sdhci.yaml         | 6 ++++++
>  1 file changed, 6 insertions(+)
> 

Ah, and one more thing: no user of this... what is the point of such
binding?

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>
