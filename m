Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797836347;
	b=ULqBEyumburZR9XPk8OurstBwSUswZYzUrlqWXLjR7rL3m6NLy0vl4sa/1Zz8A0YoJgh
	 2ySv5G9E0o/UH7ZL/WRfrVxQom2G6V/Hjj7MdkDzZJOk/Z+NY1oNVXkML4nnr7lIOtZJV
	 tPdb13uw3eCDREvV330lTRSfiwfLG2ndrUs1WZOFs2g20Lk87MRSRNpSlH36jbZJwEAVv
	 JfmfsH5wzfaSy3kBHh9OyJTzj49SsPXSLL/nCnq5+l9NpvZZitYcqsUCuYQlas/aRQp3g
	 c/pIveRl488vkaoIy8l1NbKDz5lqqiY6K8NzpGP14r9/2ay24ZJ5Tdzngm68lMd2PUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797836347;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=pchnqvey3Icf485eDIkveWfQKljqC8+Q/FAjYVEB/Ng=;
	b=mn5an6G1Dd3ixz3ZPnJnVLDEeKto2w38pfHZOhKh2YtpBGnwYrOHGg+F+OqDX3HIHcPs
	 LaKejRzTCLhVZop5Wm3UV0XhJD2+vJtxTYH8lMAPr8qfPFVGCxjcfHwRyOQgRypL+mE2b
	 ylTzs6u4QJTcOS4rD0VDdWxk99kI7Zc68sHj9BPs4w+dxPhc7eFN6tSg4/M7HjLZ6iSeI
	 G628oB7IJ7/jbAm7miF/pLIjz5m2m4gaFXL4CMImYGT32sLAmQHO9f6uJ15q19rQrMH9L
	 bay8XZe5eYz/X+/sfO1s5p6FN5LffGenoGdDosMBm5vGqb75HBWC3FXIyvNRz3rzH8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EqfHvda+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VXzyiBHn;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68F05606A334
	for <linux-mmc@vger.kernel.org>; Mon, 21 Dec 2026 06:59:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68F05606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EqfHvda+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VXzyiBHn
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL4ahgW951561
	for <linux-mmc@vger.kernel.org>; Mon, 21 Dec 2026 06:59:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	pchnqvey3Icf485eDIkveWfQKljqC8+Q/FAjYVEB/Ng=; b=EqfHvda+QPuPWc6V
	ntVwJCxdsyouY2nnXjLol1y7A+SDOhEEKAlTMrZmTal2uhoimwvJya/5IWXTNtRk
	5yfq0ABq3ew8AkUJTJzFlrK60hu7oNTAaRE43dCgE2jhhp19Q+VTrEL9sXImxUj/
	Bx8j2yTiCa7UvI6+TEfbHaMX6eD8A/td3Dlha6aPDea8WlrYcMHsSVEVtKSlenUr
	9Uybe+QpauT/Frm59dbGlTQvhCOyRuj/EWr0W3pe+tkPXqm0l/4s/lBXKrDQz/gA
	AIywRMEd1xeoF31EQu6Bt54aS0nJh9OGjke+1/IDZRvTaLGfwjPRmfPNqXiR4nOX
	GdzkIQ==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnja8mx6r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mmc@vger.kernel.org>; Mon, 21 Dec 2026 06:59:06 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b4ca90ed93so3468838a91.3
        for <linux-mmc@vger.kernel.org>; Sun, 20 Dec 2026 22:59:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797836345; x=1798441145; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pchnqvey3Icf485eDIkveWfQKljqC8+Q/FAjYVEB/Ng=;
        b=VXzyiBHnmbwp3PjaEh52q2wd6TRi7b3oHeCAYKqjUhJFkUX2m/XH9DZuCUYj/9VFz0
         9Ccumx2ixp4AH42kN+ZU4QGvxpPAFpueNMQ8TTqFuayV1l7PoFENtkL7dyxaoz9UlPKs
         7lG08wnChRRcdBD50095kQiKlQX5YmpMG6yZLU37FhUpgkS3ukQaBsdvCZMs/4yxp7Np
         k2Clc3pFqgGfyuhZdAPF8mC+svbQtrf1gpkxBXHZ4sb5lBqEbFwwl2jGrPu4lM5duPuv
         tFJE839i4N6G/ltS4dyKNJLYjM7azwdQWIm+8dTVcJc4PPK1bKdHNS3TtZOLy/cV1Otd
         D37A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797836345; x=1798441145;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pchnqvey3Icf485eDIkveWfQKljqC8+Q/FAjYVEB/Ng=;
        b=x6dnXkKolK9lVWiWbOj9S/2DA7CVZzvdR50myh24Lft9Ml8L4yyiNO9oGIaBEGnQ25
         QL9seV3kp+hRjunw7VdJinuf808hO4AD0/A/ts97MPY/B3Izi4gegigIwN+G7xS7xIo7
         g/l/kWAv7XAnmQhkD9FowhFWUlaJyrLKfdDMASagtetXop5nF6mY2rEhmFnnJ39QCtIi
         EsfcTOJrR3EDBfdIWUaIHqlfQZKb1ZQt5Arv+vDNmtscIzJtnCHM6RMSuxcfskSOKuxk
         RtuI5DtgM/Io2yFM+Fc4NxzEpCNCnlIQ2sgWRdYJOp7paAXzLc5o8WQ69vNR+FFHUeqC
         UHAg==
X-Gm-Message-State: AB4q+uEv5/uAR/A1rhOBACb8mp+f7SkQ66vUBQ2GjicaNC1QPsxw65Gb
	UVJFDCQpuqLgfIdZIivvETi8qvD0JaWRNslKyxR4f6v2Kg6ozRXt/6wfQ2ZaRdslD131zBJgDmZ
	ixipXc4AGZ4hyGDdsenF/ib9eC3vVczo71sAciAiPRLDKtJXW6nNDxG8/Xlp03oo=
X-Gm-Gg: AZFdTZcE6jbZaC31dDshznCPsF+mjhgDzvSvKl0yOB6hRUcU0VOw58xgS/wnQ4GIrBV
	CqkTGYbMrHmomtU6y7pKVxOlGF5NAPDzjcOfTkXUG5EHdEpZHdMMykek0LplM9V5r/DfKx5WBcS
	I4RD/v9hbuKIRZBiKLNtsohxli1BSZx2gK6PlM9qIB2TXb03ZgpkJQDSMeMrqMT2uULcgdcOpFX
	0IXHkT4xl9JMLhxhES20JY+wQ2fSXKxSgSglnLZnMOqVfS9zUIT7iKNDYOS3C8Wtnz2XlKTea4G
	JipE0x2EMOycfdGoSTSMkH8V4tdnDSs68BBz3nw2Gva7PtWEEobXfV/q1/iZQgryG38ZoInfTIC
	5/Izec8O9G6HF+oDX3vmYIGv4rzLaVPQiXE4tOyHtu38WBktrPo9XeeKfjDPHj/uvnz1g2Wu06j
	M+j/WHW4Uqua2rzQ==
X-Received: by 2002:a17:90b:5288:b0:3bb:9176:cfbd with SMTP id 98e67ed59e1d1-3bb9176d1fcmr998136a91.30.1797836345268;
        Sun, 20 Dec 2026 22:59:05 -0800 (PST)
X-Received: by 2002:a17:90b:5288:b0:3bb:9176:cfbd with SMTP id 98e67ed59e1d1-3bb9176d1fcmr998113a91.30.1797836344826;
        Sun, 20 Dec 2026 22:59:04 -0800 (PST)
Received: from [10.218.42.123] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb75416c47sm5346185a91.13.2026.12.20.22.59.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 22:59:04 -0800 (PST)
Message-ID: <e1ec4507-2520-4865-9d47-c018c3879b0b@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 12:28:58 +0530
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
Subject: Re: [PATCH v2 1/2] mmc: sdhci-msm: Enable ICE before enabling crypto
 support
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Adrian Hunter <adrian.hunter@intel.com>, Ulf Hansson <ulfh@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
        "Martin K. Petersen" <mkp@kernel.org>,
        Eric Biggers <ebiggers@google.com>
Cc: linux-mmc@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-scsi@vger.kernel.org,
        stable@vger.kernel.org
References: <20261112-qcom_ice_pm_enable-v2-0-177e454d6f22@oss.qualcomm.com>
 <20261112-qcom_ice_pm_enable-v2-1-177e454d6f22@oss.qualcomm.com>
 <6f4ca9a0-28d2-480d-bfd7-715db553496c@oss.qualcomm.com>
Content-Language: en-US
From: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
In-Reply-To: <6f4ca9a0-28d2-480d-bfd7-715db553496c@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: WzPqG-izyX7QWPjvOOlgF7hXNSQ017YA
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxOSBTYWx0ZWRfX9P+c5HN3/UOG
 eyxI88tp5DQK3wPzlLxGLcBYu/yOadV6ugKnfDZZ33XnoMACAuDCNfDGhNGGV3FuiRRiSWKPOhZ
 E6F2Rk1f/6ZvaP0K85MQdaTYIi1DXgo=
X-Authority-Analysis: v=2.4 cv=cu4OAF4i c=1 sm=1 tr=0 ts=6b28ce3a cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=c1d53tB02GU5F9NG7IIA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-GUID: WzPqG-izyX7QWPjvOOlgF7hXNSQ017YA
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxOSBTYWx0ZWRfX7rDerY8dNBoP
 9i+XScaUHOXs/vCqOm2GZlFuuSiAPjEsTiU84lVOGtSi3fBZ9/SXntiO9im7eNCZ9dt4D1yS1pU
 sXAOEoqZicKuPUphlDLlQAAiSVTmbUP0yKheUKCaeuv2cHt6Zh/jmFQDTwiaqJURQLJvV4Qe4SJ
 9XQ1nZCmzao0kk63SrHjM1P99ds4Sx2k8L0FgOmw+neptt5jCQiAYCTvteMTwQObqCTW7r/safY
 7y5YqLgRAnIAVJ8brAAC7Z2OwaM3FMXMrUdsKsCh4IIUzUwdKfV5ShMoSbG9gw+Z3CdLk8BclGs
 AWlb12R4yY13mzl/RTunXavdoASmqxYp+QyAVzK4LErsjpcOMcdCSFoWQ0/Z2eEOjkk4iS3cLTp
 Rgitro9s2noL/lVAjlh4YRY2fFt0DvAFZSznyj1IS0AvLSNaJHwxMdwSxgpSbmjYyir6u6M2YAr
 qPX1YFV1kf+yabwYONQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 adultscore=0 suspectscore=0 lowpriorityscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 impostorscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210019

>>  static void sdhci_msm_cqe_enable(struct mmc_host *mmc)
>>  {
>> -	struct sdhci_host *host = mmc_priv(mmc);
>> -	struct sdhci_pltfm_host *pltfm_host = sdhci_priv(host);
>> -	struct sdhci_msm_host *msm_host = sdhci_pltfm_priv(pltfm_host);
>> -
>>  	sdhci_cqe_enable(mmc);
>> -	sdhci_msm_ice_enable(msm_host);
>>  }
> 
> We can now just set .enable = sdhci_cqe_enable
There's v4 sent for this series[1].
Kindly ignore this one.

[1]
https://lore.kernel.org/all/20261216-qcom_ice_pm_enable-v4-0-2c5ffbbcb1a0@oss.qualcomm.com/

-- 
Regards
Kuldeep

