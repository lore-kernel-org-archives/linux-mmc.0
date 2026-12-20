Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797782762;
	b=tf42Ol0e49w2Hdc5GaFp/2l+pCnM47UAVqkRhoGW4kxfwXxdvKPr74t06ojR7n7xDJ/Z
	 Xb4mZUUnu8Hq+EbWUaKXYUCnlh9RMab+HDqdSQtRppIqD0uwHb5XuB9F0YiG6WgWSGN2K
	 Aq3N0KvjUDb+2zFjXO04fgXuxhUOGhM8ooKUt6jbTxBjE+33xyUvIY6WPO4NS25osWMDd
	 i+ei+/W/upua7lllICJzulYCVIGDLLvNEvaAGKhoNdeDS4TxzPAHzmCBx0fpN71VNqV5u
	 6UzhkLq9N8eR5383aqphfO3qhLp/SlapI/s4AqLYiSxjOclI5ydUoyrckoziQvWxO2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797782762;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=9AMNTkYYsoq6QxRlHgPy2e295xrxAOc1jPnSZ7dxB2g=;
	b=a49JIFW28Y57P6C8tkMxE/4wKBJSxSju+ecVSg9uXCmjYSN52n/FQdxT7BndDzGMJM0L
	 le6QQwfqL6sWf6w95/23knMuOH3Ktmm1DGzBv+uWAWe+djQEoAMH5eMb4gvO/DBl7dZl9
	 FMe5T/IHEISSJl+1R5jXpkX/H7bNQE+J/7qhsPKDud6U5lBBt42nNcS/6TI/IIquuT17H
	 bPCmB6h1l0aEOdEYRTJ5UNIxHgFKwiHLjNY13nb6Bi7IN5vkH43/AUe7w92EVvsnbBz0n
	 jYrsLINlF6yMm8Sfjt2te9ssEAjO6b3EPcupp+biRP/VdUNuH+8D69hsJoO0pi3b70w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="phP3/4iC";
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AFEC606A332
	for <linux-mmc@vger.kernel.org>; Sun, 20 Dec 2026 16:06:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5AFEC606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=phP3/4iC
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bd8323bf3fso3311495e9.2
        for <linux-mmc@vger.kernel.org>; Sun, 20 Dec 2026 08:06:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797782761; x=1798387561; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9AMNTkYYsoq6QxRlHgPy2e295xrxAOc1jPnSZ7dxB2g=;
        b=phP3/4iC9UYsbUMdCN62c88ZeeqG2303fFsU3HcIbwFxFFlgmRN4tfyR55cgWGzE+w
         EUmYEhXQTaNmP4UhOMZtn3BRZwXCPw2qwkveVMIq0goaPYMDAg1By9bTvha4EtPhUTaw
         Pm4n3GJdt7qTBsCijKSDwpKKjvuvzYTAEcwa/N+D+reWUUeim3AS0ioJpTw0+krGmwJJ
         24spHgSidh1g0fYn0F9FQhzG8qiTPyoeHalW0LGZFle3YFPyVGB5RYeFnLX63yn9AOAg
         KLharW0WSthbrnYB9YDcO1UH/jP3WfMaUbZ0vzJGu8TLsz/7NPdU+/cAVuM5tnIfypsP
         xsuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797782761; x=1798387561;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9AMNTkYYsoq6QxRlHgPy2e295xrxAOc1jPnSZ7dxB2g=;
        b=tMaxAm0gMdb6YixWNl2MquAXz/WUGAHgXa5AjOxq/VoetNxly28eEvbTZaaWQe+iEE
         0u25SPp873aKyLf70YHwdM94ntD6ytLnaAoUKTNH7R/SH7bAK0zZMqPBdRJzDp0dhxYM
         x2u6TpiAv3DxyOOz3y5PyJ7AqOB7esMGV0lXOxVNdWtWiBFrsC+9GJOc5OO/TUnsQp63
         SoO1IU6yuPWC3O7cOq8RmI9hrro7OjSEBM2e1jJTp4wpmwK+irygIWuQGKc0+ejKx13L
         +9s3O7KDwZssEIHstfy+gRJLPF5RT6OmlZrD1Mo2MpRxrDLA2nxx2dSwn9dvgHhngjBU
         9Ntw==
X-Forwarded-Encrypted: i=1; AL+hErErQrB1NGgtLh5SIdj7QUKMi/zdnXGj4UAloovAo66TD/5wRcQ9BB1t4tM2KkN3uAAGTC2ssd9JGrQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEEmOEjhxbKbYoyumML2LB6Flq55bUUQaU97USTuoL+fHiy1WRl
	1CNqjDWWDEJ07TTVhsohxtbJjZMsR/wqkbEOTaDdp6nBCxeiXX7IvQkI
X-Gm-Gg: AZFdTZfso6Ge5e5ccboZQdJxIO3kMhz6Psx3ccjdozFvcuKHfK0ebCi2G/2aBpoGyeA
	K/LoHuig/62m5ecgFj1Mr1y8t32SPMWq5+oRPB/X/NCT/LZ0kefeOvJWbOU7owO+POnBUbIQCZL
	LTb5TC4vnqbNOlMYASPu9ufqEqznnWFWg6pSMaHYvL30AaCcaxzydB62tU283EkJtXA+M/I9mNY
	02H7UscKwbEYZllpyOPJVczyWnyAj4IlYCf3MQgji5ZBvhsKQaEwGiBuP16tjC1NKoYLm5v8VeQ
	EaAuzmlHiMvW/2U8Q6fpuzVqygBLNamNqdRXP2un0DH/llhdUngAPbifXbX3GDy6J1PlOJ69pbM
	iFGvLHwYGPf8u4jZ53Q8kIrj+LBSu0aUSuzkoF3FB3/kyDSPUbNUhc6YFt9L3m4wZiumn43kuw5
	Z59IhLDp2L978233lyaw7qTjUeq/yGohREfplMIMG/rpTomGwqVDfcxDFmlPREa8HubVipQwbrG
	pIo5Fz4SDtwjtv/kUlciAUHFAPq74SN6mqKiTR5L+HsNsCS7FkllLtlXOJGB93UBy4dNMj/8uvh
	X6rSpiVpONNQX2lVruzneT6wvNUBqn9ADJIeBJLA5pmT58yxJCN60SwrEoUmv8rCqsN+IIcQu31
	kJ5wRlPjBUwk97fq7rmzN//Kb+biUCevn5DA=
X-Received: by 2002:adf:e007:0:20b0:4ef:88e1:cea2 with SMTP id ffacd0b85a97d-4ef88e1cf96mr3491307f8f.2.1797782760441;
        Sun, 20 Dec 2026 08:06:00 -0800 (PST)
Received: from ?IPV6:2a02:2f04:a001:5e00:f306:cb5a:d9d2:5de3? ([2a02:2f04:a001:5e00:f306:cb5a:d9d2:5de3])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1cd03dasm10251208f8f.55.2026.12.20.08.05.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 08:05:59 -0800 (PST)
Message-ID: <82057631-d47a-4d65-bcc3-08049c8b1d3a@gmail.com>
Date: Sun, 20 Dec 2026 18:05:56 +0200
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
Subject: Re: [PATCH v3 00/23] arm64: dts: qcom: Add initial support for Camano
 and the OnePlus Nord CE 4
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
 linux-mmc@vger.kernel.org,
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
 Abel Vesa <abel.vesa@oss.qualcomm.com>,
 Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
References: <20261218-sm7550-soc-id-v1-v3-0-33971f121835@inferno0230.in>
Content-Language: en-US
From: Andrei-Lucian Bogza <andreilucianbogza@gmail.com>
In-Reply-To: <20261218-sm7550-soc-id-v1-v3-0-33971f121835@inferno0230.in>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Aditya,

I tested v3 on a second SM7550 phone, the Motorola Edge 50 Pro, with a
board file on top of camano.dtsi (not posted yet) and your clk v2,
pinctrl v4, rpmhpd, interconnect v2, remoteproc v2 and UFS binding v3
series, on next-20261210.

It boots to a full userspace from UFS. GCC, RPMh clocks, TCSR, TLMM, PDC,
SMMU, IPCC, AOSS, SPMI, SCM, GPI DMA, both BWMONs, cpufreq-hw and both
TSENS blocks probe, all eight CPUs come up, USB 2.0 works in peripheral
mode, the four remoteprocs boot, and suspend to RAM with an RTC wake-up
after 30 s resumes cleanly. I did not test perf, QCE or ICE.

Tested-by: Andrei-Lucian Bogza <andreilucianbogza@gmail.com> # Motorola Edge 50 Pro

Two things I ran into on this phone. Neither is a bug on the OnePlus:

1. Node labels. The Motorola bootloader applies a Gunyah device tree
   overlay at boot that targets the labels "firmware" and "arch_timer",
   and it refuses to start the kernel if they are missing. camano.dtsi
   has both nodes without a label. Could you add them?

	firmware: firmware {
	arch_timer: timer {

   The overlay also expects the SCM node to be named "qcom_scm"; I keep
   that part in my board file.

2. Reserved memory. The stock Motorola memory map differs from
   camano.dtsi in three places:
     - ADSP: 0x2400000 in size on Motorola, 0x2900000 in camano.dtsi
     - camera: at 0x9e600000 on Motorola, 0xa1b00000 in camano.dtsi
     - rmtfs: allocated dynamically on Motorola, fixed at 0xd4a80000 in
       camano.dtsi
   I override adsp_mem from the board file and that works, so nothing
   needs to change for me. I mention it because these three look like
   vendor choices rather than SoC properties.

The test setup and this report were prepared with the help of an AI
coding assistant (Claude); the results are from the device.
