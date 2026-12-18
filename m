Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797597643;
	b=1c1zNGad1G4F4Cfwz5k2lb1NuF4i4JvRcdW/OjAQsc8CjK9Jh4bCL5W10X6K/PisM3be
	 b+Oge5bELUETdqpjH8AdrBd6sS+vV51dcxi0SdQfCEYGBbkwUVFaUXhdqhLCnDdQvfdeO
	 nSoMGa5nvbxL5uBSb6X/QO4gGgGGxDhJTBsbfhlPJtpKNnL192fGEVM+ocN5lr4zYe+5p
	 Jgs3JkkwHCW0MhCV48Nxs02bDsK03OzZG2awAzRKJVMygHTNXzz9Xb0dMcRdTCeWAeUX/
	 kUTzAVXZGXnNzuqYtolZpXq5pJYFpoO8hoRtKQKj4Jdg4WrAoMv93egfOaxDg7KYNZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797597643;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=P9WOJYTQU5aslpLmAlgEufItfhniSIFis38rW3DHju0=;
	b=xGu+B/yOThRQgZsNS5bSGnKGNcGfC1f+ySSSD/H2OqVnNIddtNGEzDYF/NWmTMHIgFLl
	 TRevoGJemqv1QQyigyQk6tacKqPpCHH01++9i3wsNjzSp8QxYgqOl83NUpr3YlkwbTPNC
	 aIvHqdiR+xALGj+dw1K46of2hIt4VwFrH/lcH0CNFVwdTbCxBagiLE0WyKas0htyFXU3S
	 8aogVQSs1r2FusMT3LxRNFiGm91eOv+ymkXdXRXhELCY7M95TT85N+96B2925HoOVTx2F
	 3NywRCL3EoMXFuxEpz6ITWbigf1cK7MPKG8ynhiqiNMIavVGerRtubwOl5wB9QPx0ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=P0seG2WG;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jo36h6+7;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53A05606A6A8
	for <linux-mmc@vger.kernel.org>; Fri, 18 Dec 2026 12:40:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53A05606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=P0seG2WG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jo36h6+7
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BICbFGw303304
	for <linux-mmc@vger.kernel.org>; Fri, 18 Dec 2026 12:40:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	P9WOJYTQU5aslpLmAlgEufItfhniSIFis38rW3DHju0=; b=P0seG2WGcCicZHU3
	vmDly1H+f5cOPGfO2UYiRGhSiLtcTS3CqprywxBeEmhje2iuOKF/ZCbQeXbBn2nP
	bkG4oYyDu44aJJwl0mtZvflWVTU4ZUReGecY53sgPNJdJbFRJO+mjPU1Kvprqs6x
	Vc/6jg5+Lvs97+pON5Sm5rPqkB2V8TvPjDip9C/8Ek47Ih8SiwExqrHRbp04Wrko
	qqg7Mvl3aZR+noxNdSH0zI2U3KSYgj3BAaq6BwanMzde+CvbcYQKh8jUe1Aw1L7q
	ncVeMlAabsGdeko0DTnKY+z+EYfnkDJYxy0chg7X5l4btdO3+/IOJv7joC2DMheU
	EV1Qag==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn50e00em-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mmc@vger.kernel.org>; Fri, 18 Dec 2026 12:40:41 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f1f1f2ecfso54216785a.3
        for <linux-mmc@vger.kernel.org>; Fri, 18 Dec 2026 04:40:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797597640; x=1798202440; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=P9WOJYTQU5aslpLmAlgEufItfhniSIFis38rW3DHju0=;
        b=jo36h6+7/KmAnCsy26Aj8whJ718osQXV2F+Tirzd1TzHYkbIkcWP6HLs9bLtFQZp6J
         /XvLMjHhuQHsAaoyzbQhmggX7NH6lnvvByizN020LQd4k87jR0RrH0BC5cTzeEZzmoQG
         TANACSV37u80NAILMINa5sHvmLH4HM6YkM4E+yFoswX+O+vefspdE9ePUzAdt/+se1nP
         10hQz3xFfbLcVwu/Ttgb8nP/G0euZEOVqG0ICtQZoDnaHjxihZJn20FPNL5X8/06yCRw
         1f2g8EOJqie+/nVbC2SAkyXL0iAW+UH2vcA0otqYh4W83FA9sj4xozorj9vMMoeS6on8
         aB5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797597640; x=1798202440;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=P9WOJYTQU5aslpLmAlgEufItfhniSIFis38rW3DHju0=;
        b=xC556TdNKi2D9RbxLy76uI6ai6a/k5/hV+nAQ4ssBO10AfkjhN1UAjUQdtWFtziJ0x
         kc5nFi+WcVd52ZysZ4I0oMzkjZk+By521VLEqWXk19VF6ok7g/ntN2aD4Vl14nPlEPxJ
         85h02N4ecqd+tZjTUpjpin/r/HQiRc1avYi58jKObOaYjZXNyi9LE6t1GummlAxiuvQM
         QTJF7enhYs3s2z+FqZEKwUkCVkvmg7+QactTe12/Mwvpofz4b2NvU71T3DdybXg7jkpP
         waLei+m+IOchtqZQHPxqpMdnktSsS1P4mLalVi4YcNYQJMY9PBymTjDX7PqMegElDuWG
         FtJg==
X-Gm-Message-State: AB4q+uGt1PtYrGLJz8khkF+Uuu+kz5+zgC7Co5jCFCI0iyzh1u7tf33b
	HO9SW69CQ14ND8FXSuFUszbH3+lO0xI1wsXnW3hkVC95IRgL5Bk8e9MLQuGOZNFnJS0VKliGwe/
	28JVrsfuShtGHMfjBPBbezmCO1+LqHe6OSPW3YeRb2Z2cUvTVZ11jbXRx/eNRF8t7BveHddA=
X-Gm-Gg: AZFdTZejc+OZVMFmT1HdpOz+gRgg+EkiqlBHM90DPxqI9i64Vba/kZj1lQVAlcaPit4
	2SdPRT12N4bxpOAMyk5eCbZCKxRrzhV4BhELHxyNJNcCd/lmLGnIS+xM5XEpw8YOkzBdtZ6uFJ9
	JzpNEqADkuZVe3bCh9fP5IrH9f8r/Ch6Em9M84RabPgfEjo6wTXdbzViz4Z8IdTj2sMMBVXUO1G
	rbKc+j56WgkNZdQn/pXCcq8sbjvyhiKrT+dksw4FHelJFAkjMNQjWwlra7ZPdXU8ekAaTUayCVq
	EWlGKrWn9VcdsM3/SAJvOszTzQp9zqgEwjC58+WhTOLnyBlBr2I9G4W8UsS8oTNNnGdiGfbKt+o
	JgeBQ9v1NGEQkxJLUXpb2QcEsz0UdCsNwt685xV0+lYFDIYUfadoLz75paed7YMKoLHwStDm2Vf
	EV+OgJiQ==
X-Received: by 2002:a05:620a:a705:b0:94a:fdd6:11c0 with SMTP id af79cd13be357-94f139420b8mr862400685a.6.1797597640618;
        Fri, 18 Dec 2026 04:40:40 -0800 (PST)
X-Received: by 2002:a05:620a:a705:b0:94a:fdd6:11c0 with SMTP id af79cd13be357-94f139420b8mr862396885a.6.1797597640210;
        Fri, 18 Dec 2026 04:40:40 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8064d8d15sm3944740a12.34.2026.12.18.04.40.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 04:40:38 -0800 (PST)
Message-ID: <6f4ca9a0-28d2-480d-bfd7-715db553496c@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 13:40:36 +0100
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
To: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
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
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261112-qcom_ice_pm_enable-v2-1-177e454d6f22@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=DbaCOftW c=1 sm=1 tr=0 ts=6b2529c9 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=1FDPRvMq4MgV5h9ZZ7oA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-GUID: 4ZJj2O_DpHUSS4VgK-95e2rnop71-FBw
X-Proofpoint-ORIG-GUID: 4ZJj2O_DpHUSS4VgK-95e2rnop71-FBw
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1MCBTYWx0ZWRfX1wKZVhrUOHwt
 qYDvErxt69aaY9h7RyK8i4jmC6MpX93KaXeqTHtIZDFJlJhz4785JXMbmU/83WAyv6vPs57qOPh
 k/fjp7BZ/4/hwGjqzSMZ84IrLp5quJ7IB4MkiQqfP+24h3cRViJyObXP/i8pv1l9n2XesTkCybZ
 JaRx3ResLelUB48AuGjbaZM0BYWRnBx2ApFLpVODa4Oe+qCYXqPuK1mb18JXHp+Blas+8esqp0h
 I34LFMAO+OaWGFD5GaS70qozCKkrdauwkvnKoWe5VOJYnWU7N+pSnc9BalNCyPOgeuP2t+54e9v
 ASjcOyw4n7UnlG/j6rBMETU/uKK7zI7b8WkPAGjNgr7RD6hadXmZzSMXGRrvzlMiBMVyGS+PeqA
 jzYfXLv3zVzxE6/ncxaeiVVoLxWpcChF40QcFlZzMT/jIeSQGdkUhMhUV6wu2wdK/NO9U+d5P/0
 WlZmMcfMsqMJ7i5Tofw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1MCBTYWx0ZWRfXyblhi9JO3yml
 eGlJvROeihQ5/wmRQ6SMJQF9CtFIk4D03kgtSlWBugbaHfseDyRyahC6BPcQYLCz/tFqRyOO4Af
 tVOnTD+CcMJdVhhOudSxDkysZ5LV9vY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 suspectscore=0 phishscore=0 bulkscore=0
 priorityscore=1501 impostorscore=0 spamscore=0 lowpriorityscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180050

On 11/12/26 2:18 PM, Kuldeep Singh wrote:
> sdhci-msm currently exposes MMC crypto profile and sets MMC_CAP2_CRYPTO
> before enabling ICE. This leaves a window where blk-crypto can issue
> keyslot programming calls before sdhci-msm has explicitly enabled ICE.
> 
> Enable ICE during the sdhci-msm crypto early init path which ensures ICE
> is ready before blk-crypto can issue key programming calls.
> 
> Remove ICE enable call from CQE path, since ICE is now enabled
> during SDHCI crypto initialization only.
> 
> Fixes: c7eed31e235c ("mmc: sdhci-msm: Switch to the new ICE API")
> Cc: stable@vger.kernel.org
> Signed-off-by: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
> ---

[...]




>  static void sdhci_msm_cqe_enable(struct mmc_host *mmc)
>  {
> -	struct sdhci_host *host = mmc_priv(mmc);
> -	struct sdhci_pltfm_host *pltfm_host = sdhci_priv(host);
> -	struct sdhci_msm_host *msm_host = sdhci_pltfm_priv(pltfm_host);
> -
>  	sdhci_cqe_enable(mmc);
> -	sdhci_msm_ice_enable(msm_host);
>  }

We can now just set .enable = sdhci_cqe_enable

Konrad
