Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797599824;
	b=aURvivSUoMGcaIaUcvQEBFUAdPEOVQLlFM17e8gm+9sk53SGEvCN67GFKK8+AX6FW8ZG
	 jhxpxVyNu1MB4es3NbzVuqLHtunKUhbajEwCFkNF/Pbjvz8b4NuPK8wrSJ+vTmkKQTtoH
	 U/B7LPJE0Ym3MMSHcV8D4+I4m5yze2RNy3gkk21grObLOwqWUH4KNqxbd6AKjTfCkmOY1
	 rLuYkz+bKwA5T23BpOxZ5aNJAXpnbHLVJziuXy6qzVxAk8588E2PEOYHYSi9pQLnoVR+d
	 Sucn3tT9WCC4wumSVCvZpbEwjhvedm1Q+jOWYP2FVzYBKRHK/EO6bmAsjnI76KI/VXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797599824;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=bycG7Tj7suBvZp1gso/Ccxx6IK7jH7vZHuOhkIyxQqk=;
	b=MaRWZYoOdDWsRF0YFKo5CoaisYmUJbnbh0CBto7pehU5pe7Evy88alI/d6YTFOIT8piS
	 vGhIcFENt1HIJa7zX0WtbxEo4wJwBOl2dbs4hy32bu3YepBhU53MC0GP8Gu1nOUB5jYc8
	 WNruBf5m2jNkvy3D4zlMc6ATLMnQ3Lgy1xdNfe+TDt4lWdxq9TDUcDqHaEm46bAPVh+zq
	 wPcNcuRFgLj35Nw3luIBgmLUazgQ+gOMVYSuDOxWkniFJ/1w0QKVVhaCJDesovEpIGI9D
	 It7q/AZOR3nb/cXF9dXdfhDfA5A3Q4XDNA/+4SH52pRGb/cwUSVkM3oqXRmaBIOf/kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DW2E7Ufj;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ds1PeqzX;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAFFE606A32D
	for <linux-mmc@vger.kernel.org>; Fri, 18 Dec 2026 13:17:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAFFE606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DW2E7Ufj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ds1PeqzX
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfqb92454433
	for <linux-mmc@vger.kernel.org>; Fri, 18 Dec 2026 13:17:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	bycG7Tj7suBvZp1gso/Ccxx6IK7jH7vZHuOhkIyxQqk=; b=DW2E7UfjW5Las4I/
	HTCUkvFr576TXAXD1cQ1bpwwg6uC4inM3wkrScM3fhofJscM9DU1wFFn2rwuv11h
	rs1v04pQBstgDAzHXU9mEvx6VFGO6sw8zc8FcAdIjnqjkW6/kEnpr84HTnLLTpL6
	7+V049q8DafDCvXkD4vOLFDMTQNKXGkNjcTPBeDwKPNmhmR6V3FqxihgxjS4bNMo
	KMWwsTCQkuzDG7R/zwJtJYvVCWW/8qviKUBuSoCKlPWmCykPPBpDoIf1EJZxgCuz
	ds2KpYAWa2lj5z3DzqP1TWiOBucgKn9glavMDAbBkiLWigU/f3/Dg2D3L3p7jq7v
	uOqV8Q==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com [209.85.221.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfp1p41-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mmc@vger.kernel.org>; Fri, 18 Dec 2026 13:17:02 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5f1c686e60dso84946e0c.1
        for <linux-mmc@vger.kernel.org>; Fri, 18 Dec 2026 05:17:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797599822; x=1798204622; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bycG7Tj7suBvZp1gso/Ccxx6IK7jH7vZHuOhkIyxQqk=;
        b=ds1PeqzXNzoc7B7K99T3+wSE4W7OoIIebUjLh49kKUAcH5BX/DiVHXhAu3nPkV/MIA
         l/nj9wDr5FzkFRNxVibL3FP0Yr4JlViNCMKDZPwsV2Me2IsDFslcsQMeYVxLkOxEtTCM
         VLwflfs+0V1+qblxHEeBlM83lMxKc1+t+rZ/YbXaUYh4oBFljIsI48y3PEExVEIGX+1Q
         NY/bF2BPC7xVjakfGSa71gb5wnKDAaGIeWPQWnc9BHusHjyjl2Z82bfoQ9ET0sRrNtpW
         OWbtkOWBecgznMkSZXd7jq3Y9Funxq5Yowd4TE7kQqmN1LqhBDsPyeTxiuS/NccJDiPk
         boUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797599822; x=1798204622;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bycG7Tj7suBvZp1gso/Ccxx6IK7jH7vZHuOhkIyxQqk=;
        b=PUpQcOGRTwGienrrdCR+F9pFdjq+RULFNAc962iwDdFhkslHJOvpeU/0T8Rs3XVQXg
         POxTYCvCtBEQ6pVWiMjS54WMoJy/+qQNIk81oYoBqAOwSfZe5lGIDxi5quUf8Nhkv2HE
         4Mndks+CTwSlGK56wnj/NA9ngv+q8oHib3uvvSvtebyz8IdbpR2l59d1V9OVIayD3UCz
         qgx6kPdT6P73SKvcXOHlT1WKTTa10LFJZJC5nF0HV6a+7NOnnFli0SGp1W6HdHNag+Nx
         5t9C+GnWr0NHu7D5GdoaS5xJTRoiPiztwfrAuqceJ+vplwQ5YaMmJByT0gvVq6leVNVG
         HSVw==
X-Forwarded-Encrypted: i=1; AL+hErHiosRGEjdY3sRQDrzGICh7bslqXaig8GjQEqpPWIsLdV4V+YBiCAIhxcdTecP/fl4RQAIb4TdiqJg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEJpk9ibTgPR5hyQZd2FJYRkfWeLbnePcGoRQ6hA9bk/8f8b8O/
	nVzmnS9Xn3Xg3liHubPyoM6eofx6YOtii6OTJk9IfizIm0pWvNBmq7/hAXxWdJxdzadqofyhDTE
	HQflpZYLAXu+JeggwqAYUUE4UU/8X8tN9Aur5njB9liLq/rhvmsuHJnnqH6D48WQ=
X-Gm-Gg: AZFdTZeL8VHlIQ+Ay1DDsN3D7To1gEmyEoKMqbYXH/tw7jVd5V1MaB2LABZPtHx/1ho
	/S6IIz2fHLPOxwyCeb2P9+oVBx1FmX6YCqB0xp2dtzBFjSxkyKrp4l0e2Y0IdS76aIVj0599Z5z
	e3XydUPnAbvgK30+AsSNoaNhsHswajN3RZWdwPApGB+zi1tMrRqjJR5xAUJfoxZIBFEYpD/hzPW
	IRwss2m41mfZgf0lpY9B3D9JYdsQ4iIvOBVg2ddS8qT7icnF/lBrABay1rS1WHhzHlvjSCn7sYz
	lH33ZzAz+my3hrRlLpXRmGpE3Bu3HfHoPoMVX3LCQaRQZAhiTsLpQFtdXMEj46o6TdB0MKAaJ04
	Qq3A8ZvO8BytVH4FUrHF6QHpTpSQ31Xtme+7ArMc5pXdMLv04tm6y1pgmONMnepzGQ7n0DSJZ9S
	toH/NEVw==
X-Received: by 2002:a05:6122:e01a:20b0:5f1:cb96:9a1c with SMTP id 71dfb90a1353d-5f1cb969cd2mr633008e0c.2.1797599822077;
        Fri, 18 Dec 2026 05:17:02 -0800 (PST)
X-Received: by 2002:a05:6122:e01a:20b0:5f1:cb96:9a1c with SMTP id 71dfb90a1353d-5f1cb969cd2mr632942e0c.2.1797599821507;
        Fri, 18 Dec 2026 05:17:01 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ecefe1sm262393666b.54.2026.12.18.05.16.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 05:17:00 -0800 (PST)
Message-ID: <abb0f816-c827-4734-92d6-40fe7b28558b@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 14:16:56 +0100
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
Subject: Re: [PATCH v3 22/23] arm64: dts: qcom: Add initial Camano dtsi
To: Aditya Choudhury <mail@inferno0230.in>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>,
        Radu Rendec <radu@rendec.net>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Jassi Brar <jassisinghbrar@gmail.com>,
        Srinivas Kandagatla
 <srini@kernel.org>,
        Amit Kucheria <amitk@kernel.org>,
        Thara Gopinath <thara.gopinath@gmail.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Herbert Xu <herbert@gondor.apana.org.au>,
        "David S. Miller" <davem@davemloft.net>,
        Robert Marko <robimarko@gmail.com>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Viresh Kumar <viresh.kumar@linaro.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Wesley Cheng <quic_wcheng@quicinc.com>, Frank Li <Frank.Li@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Krzysztof Kozlowski
 <krzk@kernel.org>,
        Georgi Djakov <djakov@kernel.org>, Ulf Hansson <ulfh@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
        linux-pm@vger.kernel.org, linux-crypto@vger.kernel.org,
        linux-usb@vger.kernel.org, dmaengine@vger.kernel.org,
        linux-mmc@vger.kernel.org
References: <20261218-sm7550-soc-id-v1-v3-0-33971f121835@inferno0230.in>
 <20261218-sm7550-soc-id-v1-v3-22-33971f121835@inferno0230.in>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261218-sm7550-soc-id-v1-v3-22-33971f121835@inferno0230.in>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 6LGKqcBdeFqFu76_vffbDECJ3UIUZGK5
X-Proofpoint-ORIG-GUID: 6LGKqcBdeFqFu76_vffbDECJ3UIUZGK5
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1MiBTYWx0ZWRfX2uvVupQFeP1O
 USGyzPBXGqzYxkENqiu3T6dmHM50tT4zUS3H7Tzzh3vQwwhBN5R8owqscK2RptBlGIoU8OMZAuY
 sUt6ghg8v36be7BbjB+LbolQfTTidLo4SYrngGpejK1Q41S54QUgU01Sp1sQPoPC/6CYNx9GHm2
 Kq1W17QPYIIJp8zRsL4mzKIdeyUws0sr2zMXe89onpiV6bD5iE41pabvMruJfvWlZwIMnRmu42y
 cJ32RjwJtM1zWgqta3eMRUYZU/Pl4vnWaFWelT99z/EeMYcaMmcHYOoIj+gGvGSd8f9A3HxMLn/
 ux5IXYev+bgr8fUPqk/9JiSFPPKkNeiJIA93OLRkp+6oVXfDTXbavSe10zY5q7jqctcKOUHWycl
 WD0Je95h3qIqh5HSrjrQiuoE/GcEFWm/t4sML1+oA/tyIOku3yo9kWVLnfCq8bCm18OoV9ZBgIN
 a3iCqagbcyG+Hfw0ujg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1MiBTYWx0ZWRfX6UrOW8FE2hyN
 qyFjC5/hu6cDx2IfiVRF5FIB1Zt9384RMUMqXpEDVCobrsdmhKizxCKaIhAfjIIhKvqdViSJ60X
 7s6C8DHozDFDVujY31oid4SOjjYnGnM=
X-Authority-Analysis: v=2.4 cv=U60Hnuru c=1 sm=1 tr=0 ts=6b25324e cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=qMWoSTNsDcoQiBdHuD8A:9 a=QEXdDO2ut3YA:10
 a=vmgOmaN-Xu0dpDh8OwbV:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 priorityscore=1501 spamscore=0
 impostorscore=0 suspectscore=0 bulkscore=0 adultscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180052

On 12/18/26 1:25 PM, Aditya Choudhury wrote:
> Add a devicetree description for the Camano SoC.
> 
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
> ---

[...]

> +		tsens0: thermal-sensor@c271000 {
> +			compatible = "qcom,camano-tsens", "qcom,tsens-v2";
> +			reg = <0 0x0c271000 0 0x1000>,
> +			      <0 0x0c222000 0 0x1000>;
> +			interrupts = <GIC_SPI 506 IRQ_TYPE_LEVEL_HIGH 0>,
> +				     <GIC_SPI 640 IRQ_TYPE_LEVEL_HIGH 0>;

Sashiko suggests we should wire these up to the wakeup-capable
PDC interrupts: 26 for tsens0 uplow and 27 for tsens1 uplow

> +			interrupt-names = "uplow", "critical";
> +			#thermal-sensor-cells = <1>;
> +			#qcom,sensors = <16>;
> +		};
> +
> +		tsens1: thermal-sensor@c272000 {
> +			compatible = "qcom,camano-tsens", "qcom,tsens-v2";
> +			reg = <0 0x0c272000 0 0x1000>,
> +			      <0 0x0c223000 0 0x1000>;

Please use '0x0' instead of '0' for reg

With that:

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
