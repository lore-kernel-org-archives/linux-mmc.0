Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797829086;
	b=hDlo77Z+zQtTcQZKmcNWcIk2blZnjjFLYKT5apSKesND/8z982/3A7klvSqFLkVz7LEX
	 8k+4ZsOcQsnWJrRp1GCjqAgTMMJUW5Rq5sulM+eniviP28wbSO7rJjBbi365oz4A7vKUh
	 w77AG6vw7jTbHCxskHJRX+7Zq1p8ohozjgJabLycM5xv+aDiXKaT0uSX1CgnamRk1zCFU
	 0Q2PxEk1OQ0m1CTC4Zz6rMFjYBaZmwfcJbSKQrGAfjYnGg9E1inclqT6EF6tmDFochewe
	 guxIlUmUi/FKvFwD9WuEmf48E55PNETZZdL5kRbMMCS7jtM4QA1ClQi0CpVN7qY4vzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797829086;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=HjYb+UqLrSH4oqkeJd26JIgw+luzvhgoQlnp2FYSVQQ=;
	b=Wc5UvpyzMW2Bqny5PoZsRq911MVyeqSyyJW8DOhZVfxcvyNErES0fdR+WBIUtFTNG5ro
	 pnyOVn+Jyu6Wx/xBclGjGUUOa/RzEZG4aR6viWigEnZxsv2nbcxov1pfWsRDBTBut/fk3
	 Tq7iKxNxsroewVeyPJvoQsEDGbzG9STtY8Wg9AdSWXfkCeOfkos1OvDC36sGqLGSoajyU
	 5QpVFDaA3+M1mWn5ivpkDDqfV62nBscKrOr3Rr2nGJQeZ51ldFDf2J/Gt+OquV4dLuLoJ
	 hiYHVosLAiUDo2c01hDYso+zOsd/wM1Vhz22GDhVplVIV0hbzWKG3Nwugl5B4MPmc2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=R3cYDJg9;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95E70606A332
	for <linux-mmc@vger.kernel.org>; Mon, 21 Dec 2026 04:58:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95E70606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=R3cYDJg9
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38aa42d64daso2286195eec.0
        for <linux-mmc@vger.kernel.org>; Sun, 20 Dec 2026 20:58:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797829085; x=1798433885; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HjYb+UqLrSH4oqkeJd26JIgw+luzvhgoQlnp2FYSVQQ=;
        b=R3cYDJg9knYkwhEqTlJbeLvn7f9XtaJAT06ww7iWyT09AV45/6/QSWo8jkmOo+Cw57
         NVQROwWLxwGjXgj6o9pXTxpQ+sK7rQKSpKJyaiTHvRY57xYN4AfJYiUgGfc6v1E+0aje
         +zIyXBxkS2EW22gsTTrxcJ9BHeIjHJafQL4ONaF9YHHH4xpo7XSjkpqZCHr1tzmtMfg1
         VXOG0hDe5VqQy6YDL4AYAAO3q1o12jlsORUhlKcPIqUtoG9EaHw/u0hU4M5609CvXURc
         dCbzPycRsGo1OdNYZ5PjwIZbmLVHVaNbH3YyNXRBpg8deEqzpd0B+qXtlMPN+jMvt7og
         HghA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797829085; x=1798433885;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HjYb+UqLrSH4oqkeJd26JIgw+luzvhgoQlnp2FYSVQQ=;
        b=zjR+1YX7FKQRe+VDHxgEOI5Vt66Tgsmc2qeAv15tgmeH7Rzsc7CtuxNHpje7wZiChU
         KhgbzcjxIuHDBGhAUDWFMQ2VRZjDf9YwLRlNOKRruMIXIeFrvY1Ku9cgXL1TocyxH7rm
         BAX9hHoEFfh3leXPja63XcFagc+Mymlvp4sZOzmcrDi3zpQfk3BoHVOjHUhF3RMn/unM
         fuN3uXlsv0FjL6S1kH4A+a/Ax1Ns7QFOwm/RyI8C8JjuRQV0zWwO/QPUA7GF/hMTE+DJ
         6W+lOL7AGizspC7XFMqvxpbASUfT5PIIbD2hILa6z7qX4WHoE6r3PMLbt519pt06nV45
         yBCA==
X-Forwarded-Encrypted: i=1; AL+hErEDQdHj3udk/GVEa4lunDjwuWCELsAYMRFnsh0OhA7R8qSjUI4hvm4UQKM1dG4dk6iuLEuQN0UkAcA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHOz4cUDaTr49gQixRMIwlM+vdmGLdaTD1jFwtLF05b6J+YotiA
	3h4GWza2GPJN2tI92I/EavYxG797SCvMKdVxtkTHkEER++cvGV2c5+2bOj6Iklyzsz0=
X-Gm-Gg: AZFdTZezA3fkW+cDw6c8aMIfRDx5tl22UJ+CDn6rVqlUjoV4jKQ4M4fGwxyqYxTVXO2
	wVdl8NUrPkvlVpH/Za8BqCeIILlY00KdsNyxwEr8ubnp8z5pYCb7lJvWLI1EYeaxZbu860fsHPv
	UHwFtDUoG1lGG7JpTEuak0ECrdMHNCuL8Hn76O67UnHPj8HZBNQKOGPRR2zBGFifKPkMdPpgCtN
	Zo0TqzPJoUWP84Cge+SiQR7a660jPzoBpYg38YXvjSUXI32GTWyy6TFQSn3xurOqu1CyYOHMyMz
	qG9Dkm7BA8ZVd/x0BlUUOAgC4V+uvulEqWdCC/v+AuG7nZwH76pmiMSSAbvkh0NDNVAOn1PqjK/
	67WlF+rjOnw8d5mNgi4rUf4H3P1QszMxSxoJ4EXi9GZQJLAgk3RJDDw2lN6dUrDQhyscjTxKND0
	hoRK00Ej/apGJf8Z6xif7EVbw2XhL6LQTj6kCr9xqJwRsMthkSg2Zc5jeG3+bD84A/V9IMT46S9
	T9E2FgJwdNoGi7DzvzRha/gnmf22JChocq4OIu6k/MyHsBpyZX9B4p55FswS5XNj3aDfioit7Hr
	D6ggLkOkhMS7GiKp4KW470Mhd2f5McJQVqRWn4Y1fJkZsn6PLPOv
X-Received: by 2002:a05:7300:4354:b0:386:b0ea:327d with SMTP id 5a478bee46e88-38a9cfe6483mr8925559eec.5.1797829084620;
        Sun, 20 Dec 2026 20:58:04 -0800 (PST)
Received: from localhost ([122.172.87.76])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea2bcsm20812073eec.3.2026.12.20.20.58.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 20:58:03 -0800 (PST)
Date: Mon, 21 Dec 2026 10:28:01 +0530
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
Message-ID: <ayix2UJqNtlvZtYL@vireshk-B250M-D3H>
References: <20261218-sm7550-soc-id-v1-v3-0-33971f121835@inferno0230.in>
 <20261218-sm7550-soc-id-v1-v3-14-33971f121835@inferno0230.in>
 <ayipqeqQNUI4ANQJ@vireshk-B250M-D3H>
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
In-Reply-To: <ayipqeqQNUI4ANQJ@vireshk-B250M-D3H>

On 21-12-26, 09:53, Viresh Kumar wrote:
> On 18-12-26, 12:25, Aditya Choudhury wrote:
> > Document the CPUFREQ Hardware on the Camano SoC.
> > 
> > Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> > Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
> > ---
> >  Documentation/devicetree/bindings/cpufreq/cpufreq-qcom-hw.yaml | 2 ++
> >  1 file changed, 2 insertions(+)
> 
> Acked-by: Viresh Kumar <viresh.kumar@linaro.org>

Ignore that.. Applied now. Thanks.

-- 
viresh
