Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798437928;
	b=TrOjlLv/VBnWs/GnCL2UQpFINDdUsRdPcrx6QObRN18qYEHeUgi8w+UFiYc+nhq/x9KD
	 pscrjp3mDbBTMOGAVhpmLRrVdRrKtoPzmx/7QDZBBNEE0Asphdq2D3ERA+VHKWnsQ8zeo
	 cSMoIKeFekw51I9Iotk2u0/tgkvafRH7HoB8wFHBLAr8TdV1wYk7+autqWAeo0KKNk1+3
	 jasyZz5NNdJrvJKEMUOjHwUD3NYu6BrtsC9jnL6TEAXb0q5qFqQwlldFUH2aTJuUBxxpI
	 h3XKIibg+UW6HVIwYi7au2ZcOZyM6Et4sLwUnRe1gejotGF+gvrvdUa67saPIaMVm0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798437928;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=cJdv4PePOk9yeyh9qismiQRQXUXshEWXoettZijNFE4=;
	b=b6s0YUUO4r7itUmlmzaNBwNTaIK4RNV5OmNMOXpCoheKwo+WL5k0jsqy4CNqmUnyg1Fk
	 4gJa9B/OBqbFr+N7UQlvu9yWQ8ObKb2KD6Ekr0PC5RMrd3x+ZEBcUMdZt144V13AXbxcT
	 NUnKIhbAHPlmKPgTlLqPQPw9sClUaGb9WY+P+1Iqt1M8oi2yIuaiM7NI9CZrxi1MumHUK
	 sOuQwUH3Y6XEXjA9awdN7/pQj2HDLXMJXGzukdULKg4ZF1c7aYVEYweFAseq6579KIslK
	 A/BhXxw3g3EqVASLnqoOXxAwpzSLNrSjxpJ8p8k22BJsDyl4VVm7ooyLI6ut0oAAFqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EUj9k7mA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6299606A31F;
	Mon, 28 Dec 2026 06:05:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EUj9k7mA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E6AEE1F000DA;
	Mon, 28 Dec 2026 06:05:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798437928;
	bh=cJdv4PePOk9yeyh9qismiQRQXUXshEWXoettZijNFE4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=EUj9k7mAsGHG48mTwAVUWAinq6DR0GkMqB2c8I/4tXAKj8gb0nk2RBcm6Y1kBShAV
	 uY8pRLpPQNFwnuGRVFZhgRhgxABdI1zA8WaSmWFTlFHpQ1+DgX3oJkjZ4Pal6FI/49
	 O4afjNO0leFB9X5Ch+uk9wY+elDVENOC24uQC/trHAG8DiCZoFTgOCVnuxs6s0z1Rp
	 uNABOwlFa+irrG2zSYs8AC3RCB78RDxCxW+3wQEVBiXaFpScT50k3pRTJxYiXONXoT
	 8y+wN1hFxoTwgqBv/Y9a9Zj/mLdbsQsNXHB+ecfeOiTk16DfQ4LekSLY7L784Q/zlW
	 Nj5YMdBXrq9JA==
Date: Mon, 28 Dec 2026 07:05:22 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Monish Chunara <monish.chunara@oss.qualcomm.com>
Cc: Ulf Hansson <ulfh@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, Abel Vesa <abelvesa@kernel.org>, linux-arm-msm@vger.kernel.org, 
	linux-mmc@vger.kernel.org, devicetree@vger.kernel.org, 
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, Sachin Gupta <quic_sachgupt@quicinc.com>, 
	Ram Prakash Gupta <quic_rampraka@quicinc.com>
Subject: Re: [PATCH v7 1/5] dt-bindings: mmc: Add dll-presets values for
 HS400 and HS200 modes
Message-ID: <20261228-resourceful-caracara-of-current-be0ca6@quoll>
References: <20261227-sdhci_dll_presets-v7-0-d1dce62f3ddd@oss.qualcomm.com>
 <20261227-sdhci_dll_presets-v7-1-d1dce62f3ddd@oss.qualcomm.com>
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
In-Reply-To: <20261227-sdhci_dll_presets-v7-1-d1dce62f3ddd@oss.qualcomm.com>

On Sun, Dec 27, 2026 at 01:08:49AM +0530, Monish Chunara wrote:
> Document the 'dll-presets' property for MMC device tree bindings.
> The 'dll-presets' property defines the DLL configurations for HS400
> and HS200 modes.
> 
> QC SoCs can have 0 to 4 SDHCI instances, and each one may need
> different tuning.
> 
> Co-developed-by: Sachin Gupta <quic_sachgupt@quicinc.com>
> Signed-off-by: Sachin Gupta <quic_sachgupt@quicinc.com>
> Co-developed-by: Ram Prakash Gupta <quic_rampraka@quicinc.com>
> Signed-off-by: Ram Prakash Gupta <quic_rampraka@quicinc.com>
> Signed-off-by: Monish Chunara <monish.chunara@oss.qualcomm.com>
> ---
>  .../devicetree/bindings/mmc/qcom,sdhci-msm.yaml    | 22 ++++++++++++++++++++++
>  1 file changed, 22 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/mmc/qcom,sdhci-msm.yaml b/Documentation/devicetree/bindings/mmc/qcom,sdhci-msm.yaml
> index cc43a3ea1d41..798c2ea4582c 100644
> --- a/Documentation/devicetree/bindings/mmc/qcom,sdhci-msm.yaml
> +++ b/Documentation/devicetree/bindings/mmc/qcom,sdhci-msm.yaml
> @@ -153,6 +153,28 @@ properties:
>      description:
>        phandle to the Inline Crypto Engine (ICE) hardware block for this controller.
>  
> +  qcom,dll-presets:

So after long waiting, I see you provided DTS and as I suspected, that
DTS confirms this is SoC specific, not board specific.

Best regards,
Krzysztof

