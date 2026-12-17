Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797492584;
	b=gSZ8vWlS+ydajoNxJ1XGkVfQnWKEA+cdpdCSGUGLuULl+lr3UWPuCRDlrCJEEtDt3spC
	 rDvYUQYeo1KyJQYAISgf4vVAfXl8F1c4ncIShRWCDMbEY0haZhIqWXzr+eug8TpHK3357
	 2iqgKLEg1VZ2FA0whM4oVWHS43Nm7B7QW4i6wMXpz1MZuvJ+GPN+PHUtzBGipgq9sAk9S
	 c+/r0M5nMABQ+QCcQIqeRobp0SvbSEVEYg20NXFDY2dZhKPj436qnw9Bq5u/RkbIJTOhC
	 tlLfkEvGnF8/Z8lgaS7meLsmL09pmO07dae6RkM9lAX1NTQ3EhLEFKiZCHXJX9WtmFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797492584;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Yu8QY/HS2nOiryKwr6UEwrZMau7SxE+ZqiNqxyHPYDA=;
	b=4eDfJ8rQpCV7BLmg71AeAyuBIg0XFSB6usVCIDqDQsC9m9sHPZRrNJr1WYYs+XiCId11
	 gjAYBp0k1hZnTw2CBHaqJXwLeEV6sRLCmH3hPooht7Lv/jDduSEwMCNOpaPfSXbRj+EAS
	 1bftLeBTzo4Lelo6aOatLGWGgVfIjR+D/NncA6v/O2rmpannq5ZUg1Siqkn4yFDcg7lF1
	 JH19JiHzBts0AVn1cEkoCLCn2JvO+G1qQ3qOOrqExY8MY/bUZpgCnOo7QhQuCyMZJ8FMw
	 S+TCJLnTvl5jG5svbSrIzim2yHumGJzdDQQDj08FNzhz3YGQORVX2s0RWS1P8Z1J8Rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mk8OUoRL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C33A1606A31D;
	Thu, 17 Dec 2026 07:29:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mk8OUoRL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A910C1F01564;
	Thu, 17 Dec 2026 07:29:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797492584;
	bh=Yu8QY/HS2nOiryKwr6UEwrZMau7SxE+ZqiNqxyHPYDA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Mk8OUoRLwTIUySlJcoRqSCRrF7BLa5OM7ZV2Gn0GS0IhDPPV7Opt/0LhGK+Wayvg8
	 YdPSwb9w5LGqyCIjuyfCMVvkAHww9erWJK/93lxVadM3CFXPT0rlCTQLNKi3RFIz5J
	 g6zUM3+MuXa/zswZvpf+bM4xHb43vwYYNhiUr9OYaC8EinU6UseBLI0zNBUQXyGY4+
	 QHxDDwwmyC1V7cLsanLZxPPnMF9BcpFu9L/U00S1PtbAQGpTj9bEYxFcdn01YhQYLu
	 z757H9FJK2N3rwXDsVeGNOZ9O5A7EQ4Nctay9wr1OQEaf8epGNguOtT9FaHSOyCOrN
	 ugVfYf1MmIeHA==
Date: Thu, 17 Dec 2026 08:29:41 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Roman Vivchar <rva333@protonmail.com>
Cc: Chaotian Jing <chaotian.jing@mediatek.com>, 
	Ulf Hansson <ulfh@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Wenbin Mei <wenbin.mei@mediatek.com>, linux-mmc@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org
Subject: Re: [PATCH] dt-bindings: mmc: mtk-sd: add mt6572
Message-ID: <20261217-cryptic-tangerine-taipan-0db664@quoll>
References: <20261215-6572-mmc-v1-1-70bebd084917@protonmail.com>
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261215-6572-mmc-v1-1-70bebd084917@protonmail.com>

On Tue, Dec 15, 2026 at 09:54:00PM +0200, Roman Vivchar wrote:
> Add compatible string for the mt6572 MMC that is compatible with the
> mt8135 IP, but doesn't have a source_cg clock input.
> 
> Signed-off-by: Roman Vivchar <rva333@protonmail.com>

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

