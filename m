Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796756892;
	b=MmISNI8ApZ+MauglVQv0YK55lpwfvRUQMgZXbrMPCLkYyp9yO4cv+ejx/67cuZAcmGHu
	 mtdJkcRDx7tmYg0As7lqlF+9l4q41lP3KwQ1sTharlgwT0MH2M2IoG24dSJlQeATBIL0k
	 7Bj1YPNpcA+YnXmNoVx4GPsiC5cHon+ZAE8EEN5QZ3VzPIZUhLbZaKrQfUJdBEU9Jv3yw
	 54Cqn7cGIC4lK6zv78v3yN1zQ5u2K59M6TM8GUQYFN0nwuglbYE3FG9LAOWK/NS9YvlyC
	 VAjuK7PHa+AfHz8u2Wa6tIoue7tbl1c9W38is8Kr4v/+hdQaY30H5N+ZBDp7EpQsn/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756892;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ZMI7E2/7sBcUZq1uvieG6PlpDS/vguh5nROZGepcGGA=;
	b=cUCZiiZ3rbQj5Z1ejPWbRJhKeYOfoodtUlaqiZpmUBdxJjTqPPRBmJFP8Mf+zlSyJbBj
	 /jVjjHVqsMbnLrLMdvARNNyp8ZY0/WeYV0rMna/QD61Cib+XzdgSwmTE3rKcbvBVvGatF
	 FHGaqlX6/MJLbxazS2CoH0Nd7TFGNgU+0CH6/3j5qnlZMdVppFBa6QwYLaeIKYoUh9xwt
	 k/XW2zZZ1sfCVjFJ9i4woFZdQDdOZXLmTZ4PC2aIaqkCMI3fVTMq4pX9/qrHJVgtlWJnb
	 r3J8sXkJGR8qA5QqF3TNuDzBGJ6O3AgO/Eh8CPqAc9Gmj2W3MYbDRkggSiDyENNyEMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YvioRo+8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AFA4606A31D;
	Tue,  8 Dec 2026 19:08:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YvioRo+8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 867121F0092B;
	Tue,  8 Dec 2026 19:08:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796756891;
	bh=ZMI7E2/7sBcUZq1uvieG6PlpDS/vguh5nROZGepcGGA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=YvioRo+89v+/w0SWskeR+ruag5K9SWwwv09vpStYwfJWTBK2LVh22afrp7AuaHo2c
	 4c1/8szPkeK4IytCCSU7sdFFexDId674Yg+QieBSHp4BUbkpZn84stpeeJ1n5t8/SS
	 n/tcjP0jNuFMSv7IZYbuUy+jXnaUdGi1+NKdPhsGATnLrgLz4LjDR/tF/g0mtZDemY
	 0oO/TCVO6/VFP3DWTuLHMGTJj6dVAhXYaiTszZwsc8D/4MgDS/PI0S06BdZv0YwxGo
	 SxvtPchvaTkhYlijBBMT9+ztmkJN0SqtYXyjTFcy8WwI4rfYVEVTUBc+34jW543ygX
	 n3EKToZB1Bgzg==
Date: Tue, 8 Dec 2026 13:08:09 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Ben Grisdale <bengris32@protonmail.ch>
Cc: Wenbin Mei <wenbin.mei@mediatek.com>,
	linux-mediatek@lists.infradead.org,
	Matthias Brugger <matthias.bgg@gmail.com>,
	linux-kernel@vger.kernel.org,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	Chaotian Jing <chaotian.jing@mediatek.com>,
	linux-mmc@vger.kernel.org, Ulf Hansson <ulfh@kernel.org>,
	devicetree@vger.kernel.org,
	Krzysztof Kozlowski <krzk+dt@kernel.org>
Subject: Re: [PATCH 1/2] dt-bindings: mmc: mtk-sd: Add MT6797 compatible
Message-ID: <179675688929.1898920.10229171705868219787.robh@kernel.org>
References: <20261202-mt6797-msdc-support-v1-0-1e78263a95c2@protonmail.ch>
 <20261202-mt6797-msdc-support-v1-1-1e78263a95c2@protonmail.ch>
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202-mt6797-msdc-support-v1-1-1e78263a95c2@protonmail.ch>


On Wed, 02 Dec 2026 19:13:07 +0000, Ben Grisdale wrote:
> Add a new compatible string for MSDC on the MT6797 SoC.
> 
> Signed-off-by: Ben Grisdale <bengris32@protonmail.ch>
> ---
>  Documentation/devicetree/bindings/mmc/mtk-sd.yaml | 2 ++
>  1 file changed, 2 insertions(+)
> 

Acked-by: Rob Herring (Arm) <robh@kernel.org>

