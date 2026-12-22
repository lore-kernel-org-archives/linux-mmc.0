Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797983252;
	b=IPLfSCnGVObbtfgTFokyMoLHVOKqXkTS78XYQ/S2lny7ZCkUaFvPkVqtFzYZj7KsWMdt
	 1WfeKiAeBR8NQlQGqLweNwImHKQemF3rJILVBxmwRVtj5hEPoFTsyKF3R++DfVlYBm4gA
	 epK4z6RsR+A9EGrB7AyQbNHpWp2yJjphHkgtSWDFmuQ+GaWuEZNoXuTAhxoiCoCHocq7a
	 5tTznFJIOqmFUl1DM5xQggjtdt2bgUdBlSqlprMJ7HrjFe6r+gW1iyvf2X49SUcfcY14m
	 d6dviB/G2JR/CnwoXki9Gold7ISxGivXfhXYLUuzLWZ/f+P65yaPQ4uV+GawxtWp/tA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797983252;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=h04dwl49W/raH+whBFjHNc5IZhu2Y56RcDelo++7lfI=;
	b=WLMI/nNpm1Hib7LZrlVf5JH8TzWW/qAvCYDAXy2+jQ6T7GdHaRBAstOxwIbApXcWERHV
	 5LyRWElgdBrWjHOpybq+uzXtixoX+wvbiIYgQ1CcSpiSwSRfE7AosKUO+iJphTNzk25R2
	 aEtfCOyRX3FquvMcreZKJBU13ny6G/4TKtPWOuBbp/Bm4GgJl9ecATRN6ahh5LvxVuvfo
	 4Z00ZKLvMEGiD8ezNWWsxanXcagTXP6belVr41lUsFy1YCtbWdvfN1nGSwiZeQaz5n7iO
	 NUCUpNl/0/NyCzyN8eBq+P2whRIFD/E+s0H6oH96q+2sdh9YpgeRfmKUGNI0UEutE+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZKl9Xu9i;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 113FE606A333
	for <linux-mmc@vger.kernel.org>; Tue, 22 Dec 2026 23:47:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 113FE606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZKl9Xu9i
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bdc2ff310eso1123585e9.3
        for <linux-mmc@vger.kernel.org>; Tue, 22 Dec 2026 15:47:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797983249; x=1798588049; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h04dwl49W/raH+whBFjHNc5IZhu2Y56RcDelo++7lfI=;
        b=ZKl9Xu9i0/HRCoAf3McJCowek0D7us4BYn0DI0kHUbEtnvur+RfdaClnA3KQX3FvsD
         8aCFUDnWEPntfV5M3le7zVbj/TgZb2QYIgbvBfb7uhbdk1Nvq48wdpuX3IXyJSihKUiS
         V5/SUj2o4SAN7iakH788575c1m1osIVq8wJ0MqHvkH9kVEgxyHurS/25nDJGpi3R/0j2
         r2Fdyke9033NfQeyuHEQTzYq/BloNtsFkQnoyiJSTAn9Wsj5oElpnl+0caWYhh5v2v/I
         bENRrdhzk1qlN6DPdXMWR8tjJOnb51y7W5oBIgb1SJFllgK5jeFoWOqlui4SwTGEuWAB
         jwFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797983249; x=1798588049;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h04dwl49W/raH+whBFjHNc5IZhu2Y56RcDelo++7lfI=;
        b=Bxjh0GagEND6UVaT8Dgynt6OAndStWJzAGiOW95CnaglHBIIVXkoVbEVKOfdpGi+N9
         aB0W5XT1zHu3vcwx6N6HSNir76VR/63ZqCBDTjCaNVG3sQErI4uHa0pshRZMBDKYjBQ7
         EpD1gcjDKbBGU6LLdV2cS3M+YgU6NUW4aTGssFK+I8keYwI52GzqXKl2ufkPiL+uS9eT
         jCP3xZ2weHidhagDfKSxMi7LcpDlNZMoukKPv70aGRmmK6YBaBFklcUOEIIJ/J+ii6v0
         T3YK5cY/nNgYW+16OtyE9/wp5njCotIINkqphgM+WhzS+Y1ZP5dJBBUMsvzA12JxSZLz
         KbzQ==
X-Forwarded-Encrypted: i=1; AL+hErHYghCJZKLJhjiPsCD5AM8fy3+1ylFLl5iZdKxSdKi/ysTfA+5sy9ntQfuD27wzRpcIjEp9F01aohI=@vger.kernel.org
X-Gm-Message-State: AB4q+uH0PNZNHFjui5zwNJNix6O1iuU2eIvbOT4gVOMnEb1rLTTHuBAg
	QjGMW7Gghv2RamVEhRb6e1zQ49cZgEvDB1BMxtGDiA7H5rzKU2tQUtiN
X-Gm-Gg: AZFdTZdOAuSoyZasSGfxa42eEKq4m3ZPAGItCgzBbl7gR6dQ7I6DF+nfpXZZgTTbTZH
	RfdUgv3AA85hysB3ZidpWTn94k/VBHLS+Lvbe5beayKnJuxmgeb8emY2rpPJ09U8gr14BgcYTmU
	JEdoC4aNMvCsUuVO6L233SLEVxxL3tUFw3qB0MDdwWVVIyK/xsXwY0xvizG7OFxVBTYoF+e1BWa
	cNK8y3glPqoGNhisADut7jQGeZbsn6EwXfpHOGlGifQJJWZGXSRz6Yc+P/k+OvhStmwPI22NM1i
	eOFdKMslyrcJVjwQZkDCyMEdFMEMPkxyUFEVtTxGL5AmLRLWOEHh4qvyZ/SC8EtkzyYPb8zIfIz
	EuPgbwce+ZIkdpSCij1YZr8e1FGLtim1a1lNbxUWPIsJXjSxVj76upb86KssqU3NDIbccTuW7BQ
	3ellQ56knTSMa68aDqOEgiHqYb1RAmAwhmmH73sBBPbd0ofc16HYEKtKstKwkdKvs2NZH/75aBk
	98QB8cVP46Y+9Uvd9EmfrgNjniaKT9DlxcG2o61K308cgKlW/66KRRouWj292tjfAf3YlRWq8SS
	rl9IxpfgjVEtciEnLIdDH9UeJTdWP8z0PzfsHcom3Ox9otUREtrPpI56dVXtRm7wVoPFYQcacbR
	hP8dXuKqDQsguAzcihVcb1VCwp1+vgjtgelc=
X-Received: by 2002:a05:600c:215a:b0:4bc:a43:762 with SMTP id 5b1f17b1804b1-4bdcf8934bfmr45476535e9.1.1797983249311;
        Tue, 22 Dec 2026 15:47:29 -0800 (PST)
Received: from ?IPV6:2a02:2f04:a001:5e00:f306:cb5a:d9d2:5de3? ([2a02:2f04:a001:5e00:f306:cb5a:d9d2:5de3])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f8c51sm327424765e9.6.2026.12.22.15.47.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 15:47:28 -0800 (PST)
Message-ID: <ccbd5541-f262-4da5-8ff5-0907f39978f9@gmail.com>
Date: Wed, 23 Dec 2026 01:47:24 +0200
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 20/21] arm64: dts: qcom: Add initial Camano dtsi
To: Aditya Choudhury <mail@inferno0230.in>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>,
 Radu Rendec <radu@rendec.net>, Will Deacon <will@kernel.org>,
 Robin Murphy <robin.murphy@arm.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>,
 Jassi Brar <jassisinghbrar@gmail.com>, Srinivas Kandagatla
 <srini@kernel.org>, Amit Kucheria <amitk@kernel.org>,
 Thara Gopinath <thara.gopinath@gmail.com>,
 "Rafael J. Wysocki" <rafael@kernel.org>,
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>,
 Lukasz Luba <lukasz.luba@arm.com>, Herbert Xu <herbert@gondor.apana.org.au>,
 "David S. Miller" <davem@davemloft.net>, Robert Marko <robimarko@gmail.com>,
 Guru Das Srinagesh <linux@gurudas.dev>,
 Viresh Kumar <viresh.kumar@linaro.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Wesley Cheng <quic_wcheng@quicinc.com>, Frank Li <Frank.Li@kernel.org>,
 Bartosz Golaszewski <brgl@kernel.org>, Krzysztof Kozlowski
 <krzk@kernel.org>, Georgi Djakov <djakov@kernel.org>,
 Ulf Hansson <ulfh@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
 linux-pm@vger.kernel.org, linux-crypto@vger.kernel.org,
 linux-usb@vger.kernel.org, dmaengine@vger.kernel.org,
 linux-mmc@vger.kernel.org, Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
References: <20261222-sm7550-soc-id-v1-v4-0-69333fbc3230@inferno0230.in>
 <20261222-sm7550-soc-id-v1-v4-20-69333fbc3230@inferno0230.in>
Content-Language: en-US
From: Andrei-Lucian Bogza <andreilucianbogza@gmail.com>
In-Reply-To: <20261222-sm7550-soc-id-v1-v4-20-69333fbc3230@inferno0230.in>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Retested on a Motorola Edge 50 Pro (SM7550) with this series and the
clk v3 series on next-20261221, using a board file for this phone that
is not posted yet.

Boots to the root filesystem on UFS (HS gear 3, 2 lanes), USB2 gadget
at high speed, cpufreq, 28 thermal zones, ADSP and CDSP start at boot,
modem and WPSS start and stop, suspend to RAM with RTC wake. No
deferred probes. Not tested: display, GPU, audio, camera, Wi-Fi, modem
data, UFS inline crypto.

Tested-by: Andrei-Lucian Bogza <«redacted:secret-source»lucianbogza@gmail.com> # Motorola Edge 50 Pro

My earlier tag was meant for the dtsi and the driver patches. I did not
test the OnePlus Nord CE 4 board file (21/21)
