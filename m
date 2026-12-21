Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797826990;
	b=r/r+Z51ModQjGAGhjLog1eO4eChhhurNdcn8yD/m7HKjV6nnaJMbuUIiubfFcPvrpzjj
	 qFL4gq3w+GoyzBcgBfycOuMJOPzTLwdcnn2DYPqkOe+nv1BfpZaec7TZar5k+Slbe306B
	 68xdHy/RwjrjRBim9g16aT9GfaWS5lPjOtA9/qTT3gK4jyGisuiyeLUiqM/ZIFnVEVpuP
	 DaTL9/Y4ZkT7PvpHF2B/7avEk2yTqmS3zJDubW/oMJ5LaPYfe0ZRGnSzfqUwHiYGMXvdZ
	 cxokFQmIgzMXGZ03XuzeZGL1b6h/zXM0olPxglsAYmfp6WW/OWHBdoKSoscaDmhUE/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797826990;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=CSLeNnms0uu9ydH/UX9FiGjVsYqJVSPct28k1AjSnho=;
	b=zXa9wo2BO4TABpmU5v8AkGbA44ubWHQaMkinyfeCmn3aVid/RRgP6gx8FD4EVBBYTaV1
	 lAug3GUHe+3qI4AKujwmlz+pFIBwUNxUwBfnuWZ+FoOqm+E2uDmA6MhVSPtuU5in44UBJ
	 JBLzc/dYSyRcEe3VMwwRSXrZn2jkFdRfEHEwb5VvmTZ23/Qxl1NUc4Kz8XucgpiINoNBS
	 nhi7zzpqXxx2SUVOBhobGpPO9P5u9Am8O3mJuix/OhSb8+B2tJl141oVg6HYbOX21YcML
	 a4K25rrAcq/YjciBFV29GG9SUD65teZybZWbhLmVmJAqYJQmvEIcGZryD2fqcGE8egA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="swQE/qrw";
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAFA5606A338
	for <linux-mmc@vger.kernel.org>; Mon, 21 Dec 2026 04:23:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAFA5606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=swQE/qrw
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-3282db206d3so9763572eec.0
        for <linux-mmc@vger.kernel.org>; Sun, 20 Dec 2026 20:23:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797826989; x=1798431789; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CSLeNnms0uu9ydH/UX9FiGjVsYqJVSPct28k1AjSnho=;
        b=swQE/qrw0EOXUStq30ePXzwrGVl+ylcF6qkUXXuMtEZUf69mjGlxpE5/DwGyAcTFMG
         qrXu1HjOtrmuSOSwoSQvPnDU34RjcD3jq8HBunJ2lG3+nlPiEteRfCeeQUj8nrynsWqv
         4eOwyHDK3+2KgKtlWcStwb8JfWFudym41obuaW9lEBV0FilmoNxoVz3UG3c/KRGG6et+
         pxhu1HHuJFnLW5t6eTo+q/CWZxurAM1oJ62lohmH6ajniC2cnq8/narFNnW3VRwhKIhm
         CNjcxp+xZIn4Y/O3C2nZNK991NaPIA4q/wnm2ixkbcae6THZWkXkRUO3fR7uW+4wkATA
         eTuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797826989; x=1798431789;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CSLeNnms0uu9ydH/UX9FiGjVsYqJVSPct28k1AjSnho=;
        b=awiE2yBmllrDjkkx5/AjsOkA4qLOgW0P8vpA105NUSJghxQcC1rWtoJOUQ8vQS1ENZ
         uz6sCzT0KPelmlhV0/qANEV7D+ndCCFOx/rYqkAlSWBkhLf3oi43h26LRzDArsxnt96c
         GuzVteOALACP1YHH5CzwRQvY66fqag9WtWqebPiPnOPi/S8YQb5aYYIg/3pBwTg0MpHV
         yD4pxXZZVxsY5ad9GkFOmi9I6UE648woW1o2RpyZKYwYLC1Pwc0NRHgUpEW9l7Dv3LIk
         +s/PatTZeTdVoyWercZQgbKu5Ki50/C4wBumkOma9wmUeWISvSxf0HC6en57wrQocwgC
         CyaA==
X-Forwarded-Encrypted: i=1; AL+hErHUOinun3m7VWM4w9gfZs4gm6xBwk8eVnf4/kJGOMATy8inRhgOuYkP9dtKZwxA5v6Hjdr8X8sxQj0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGPAN7h2DIjKSVhymiT8651kOpKnpqOQWTFI4hswGQ+jZEAEN6L
	13uQa95IXV2dAzKTG2SAwR4Vr+McV5C0s3pmUifBl6LlokHfeKQv7e9PMEKcOHkNZQg=
X-Gm-Gg: AZFdTZdnX8loUhjuqc61ZwIlg2O9M4h9Q9Um7TP5Jw0iFrFlDBh3P7Xs/5JWTAT2dSu
	0Klxbgyxutr0SbHZFtmXXmXAEUXVNJIwKbLIDaMJ033PoeZcjlRzB27oGFGTT52ZuBhmFYnRUdj
	qyd8EEj99faFA22k2aexA1dhdKW8zvancVajjTh1+qmNOT0cPSAStYEDczfQs2B3cYV8+0JCEpr
	sPX2ffWhT+YZn/srP5nPHZMjogcpQqxrXkrm+ZADb2SxokEHifNA/qG4Ae7zbmWS3IpEJgS6JXI
	XH/wQaw9pa4d055nObrU4ewnpWULNQmm+v3sGzAGQdlO/TJ9EfJJCsSIUL+E0pBV7Ogvai7rx/l
	P2LrSAHGEb0sJYlBmDMPqbVOuiJyfozRU8ObZLVXxViLBoQFQxPkdTZvvmlRYZU39NGh4LAAXDH
	HHumNYPPO7pUbUhO7zKt2gQG31n17v+BA1ouy6hK2MUjlgzzWhosxCMBu6yaHFz9yxD82qCa/yH
	L4YcDdAYhBRpfEbWoZlSO2ZuLFGiVAOHK43LiTcJ9KBcbryRZWCEg1faW5xfen7PzmCJKrJrV8w
	Vbmu+qtkI2dqumncsS8NwUMp0vwwhRFeyNxYwoSZUOvImgZpM2s=
X-Received: by 2002:a05:7300:6da6:b0:38a:b193:6151 with SMTP id 5a478bee46e88-38ab1936342mr5068018eec.9.1797826988431;
        Sun, 20 Dec 2026 20:23:08 -0800 (PST)
Received: from localhost ([122.172.87.76])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a363e7csm20587670eec.17.2026.12.20.20.23.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 20:23:07 -0800 (PST)
Date: Mon, 21 Dec 2026 09:53:05 +0530
From: Viresh Kumar <viresh.kumar@linaro.org>
To: Aditya Choudhury <mail@inferno0230.in>
Cc: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>, Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>,
	Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
	"Joerg Roedel (AMD)" <joro@8bytes.org>,
	Jassi Brar <jassisinghbrar@gmail.com>,
	Srinivas Kandagatla <srini@kernel.org>,
	Amit Kucheria <amitk@kernel.org>,
	Thara Gopinath <thara.gopinath@gmail.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Robert Marko <robimarko@gmail.com>,
	Guru Das Srinagesh <linux@gurudas.dev>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Wesley Cheng <quic_wcheng@quicinc.com>,
	Frank Li <Frank.Li@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Georgi Djakov <djakov@kernel.org>, Ulf Hansson <ulfh@kernel.org>,
	linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
	linux-pm@vger.kernel.org, linux-crypto@vger.kernel.org,
	linux-usb@vger.kernel.org, dmaengine@vger.kernel.org,
	linux-mmc@vger.kernel.org,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: [PATCH v3 14/23] dt-bindings: cpufreq: qcom-hw: document Camano
 CPUFREQ Hardware
Message-ID: <ayipqeqQNUI4ANQJ@vireshk-B250M-D3H>
References: <20261218-sm7550-soc-id-v1-v3-0-33971f121835@inferno0230.in>
 <20261218-sm7550-soc-id-v1-v3-14-33971f121835@inferno0230.in>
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
In-Reply-To: <20261218-sm7550-soc-id-v1-v3-14-33971f121835@inferno0230.in>

On 18-12-26, 12:25, Aditya Choudhury wrote:
> Document the CPUFREQ Hardware on the Camano SoC.
> 
> Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
> ---
>  Documentation/devicetree/bindings/cpufreq/cpufreq-qcom-hw.yaml | 2 ++
>  1 file changed, 2 insertions(+)

Acked-by: Viresh Kumar <viresh.kumar@linaro.org>

-- 
viresh
