Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798547387;
	b=Cz3FSqNx3BH5P6TAPkE9XZOcgI+DLWfZtmUf8BOodztznWkwHbO8lsOg9ZCC9LDJmyyf
	 4vTs1JRwNvcpFoRlFPg+qaE312Be/KqKgaKfkhRW6QjU8CbSJB1JuFiDwlvYlIGKOcjGL
	 SfME3T/VRDAIOhJzWDgsJYk3iF20cG3Nx1zNOSG1QnEPG9S/Fb9P5YbU5dlT3mRsEkzub
	 dc/cJlMwwHRvA1Al/p7RT/GZYTuXjf11bkvVQNzIF8wvRgcB0l62RyT+1weScpaYSZHTc
	 Wl6BN55DHWJRNBbo7JPQ49E9Xg7ZvRoDr8iTUI3bXio4snASsBz1bl3EHkELj9wcyow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798547387;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=GEd33hIvbelymSnE6s3ELv8xLBNwBfcAPkn1NM5eMrA=;
	b=uuU5mlUGXHEU2RSwM6DEexOhvQ4xzRLnjiNT2J5UiLw5ixJUuh0y3UjMU4ITkKTA8tw+
	 DfksRJ1XaP4udSpRCIUUTdToeCM3NzGDEpwJR3+ksuC+feoF1Bck6mCIFMBV92vcSOspn
	 ijliHxj0JRAC7/jqPD42NmsXy2lB/xkRn1ZOX+f31WRnAqTeiY8h50Du4YyaU0jSHx64B
	 cEEYogzXHeJq2ogE89jV6twv5nmBIc65uDTgaI1zOrZd+RsYysOiLSIiGzIcRzify23vz
	 MryioO+VMIYWBAE4Sc6nfaeP+k8S9P7Rn6TEOZ0YHDQ5DQyEGvoBVka6t3WkLxxEzlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GKO7buiI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SxB8mEGk;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E714606A330
	for <linux-mmc@vger.kernel.org>; Tue, 29 Dec 2026 12:29:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E714606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GKO7buiI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SxB8mEGk
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTBkbIE1549998
	for <linux-mmc@vger.kernel.org>; Tue, 29 Dec 2026 12:29:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	GEd33hIvbelymSnE6s3ELv8xLBNwBfcAPkn1NM5eMrA=; b=GKO7buiIdYGjzFzz
	NfA31D/SvHvj/udL6GeUfc9Se+XNwCZP7XoCYNNnlcHD0vYvlT7K8UnzYDWzHYl5
	R72FxrNWqS74MnHWXlvskM4QH1wTIfT/sqzHRZTuT+JbZW3wYgmcLukZc1wLahM9
	QsBNJFdFmHTng4vjsBOWfGeMm33UFnsd+azD6qtbEcMrdl/pjfq8fhhu+JsYv2+E
	GUbFzjFxBMbQz2LfcJe7wszft91Qze0pAiTsktT77bAQ17FmQ09YCBE2v4TPeSee
	7GAKO/CcY82hfLtNFxxQrixrhBUcBuGTyg3rS0GpA4OR9RgrEb8hqtde9IypgNnW
	miX68w==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juwsttj7p-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mmc@vger.kernel.org>; Tue, 29 Dec 2026 12:29:46 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f76b869f9aso83912805ad.1
        for <linux-mmc@vger.kernel.org>; Tue, 29 Dec 2026 04:29:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798547385; x=1799152185; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GEd33hIvbelymSnE6s3ELv8xLBNwBfcAPkn1NM5eMrA=;
        b=SxB8mEGkJ6q9sgQMix3OloVgZ9Tiz34QNHs8UnD+mXB7BK1rgdMKplu1iYgEU4eaEI
         0JZmalMYVuBwRxdOP3eEbnZnS0A2Z2Xt/eCTGNuK8MxYNzvuTrwXxBuNs8Dgv2hl4FCC
         Hl0qAnQ6z7mIwNBKP35yR3WFOx19s4Ymjsu26e/Z6dK5h9FnLbWr96SKCBx2z5etsaH0
         ZvSp3vXSgDM1uregDaxoKRyxXTmr1cPRTXBC01Zp5h245DyLM33f9h9+Ga2R0c97qKb/
         t1mtX6+266or2CXe4sHYjRZWaegFSmPyOYhfs6KOq7pAx/p4xqnT3m/FOoG2nrUC+987
         uoaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798547385; x=1799152185;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GEd33hIvbelymSnE6s3ELv8xLBNwBfcAPkn1NM5eMrA=;
        b=z4GNjqdWJVul1tVob1Jx48FvNrIKdbPAv/y/np1Jq+UK6t5z+MdoeNAXjoGMXhf9hc
         e2GpvlZ+wp2V6aFAneyJkGX12k16u8CgokHLuTJUxOKsqSufcLRluqSr2PlRAs9r4YPq
         tFpI/idFED7jVZaZyNbn15PJPZLvFvIDgee9pb/w48k7OLHjYzN0MhuTRm1RXctosnlN
         qGsiA0Z+TjT4KNNTwZdTcY5lpabF9EBscrWVqYgUQ1MHv3uymb4Es24z5LH8hkVi5Sre
         WtL+X2fMSqLplleF+AV4VDzZmIq1TndKL07P386Vu9WKrvsHscrwOISy3RLtNf9G3EXy
         I5Gw==
X-Forwarded-Encrypted: i=1; AL+hErHJa48tFvrJJXy4DyYTnRFZrZG/1/sGp08ZlfxOLmZlf+C7N3AxRcSxiztereYCcpy2dUQLOyWTSkM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFv+/PP0UYrT0zlYUz/XvFC4yQQob6uYnojqyV7BuTC331Q4Nmv
	OtFp8fSMGf/IkKeUnsB7zp9opdhXWeir1/ArzFo38KpyzFP4It0AzXT+AE6nTHp6I/u02UVrM4k
	AD/gFjH8zJ3QAC4JSuY+ZMnDvqmPrRmeoOMCzIZ3qc7LeOlFbBcG4YHhaYHMt9s4=
X-Gm-Gg: AZFdTZdpK+cvyrkDWb8JWtMUXC9SgNO0HTIq5UgIK5l4KQ/Lt5z/rW+nCcpxjC/0h07
	41R8X8PiKTfQ9/CM+tyauPBO2cq+5RbjkoCegXSGOHgdxDsAu7TxNk77po5D95lsxO14aWm7Y2n
	/KKrmcjsD6C0H8yWity0co9qnwF95+IAHp1cC+MnrBmazoctiZsP0iU8q897fJWJhOa2W7nYLan
	RmjRlnVX5NJ5zVGAyAtzK940U6ntkh5PkVwdMKNold1fiVQYD0AsqBZ23mk7fpOnn8pZIGQw3tX
	xs/T2QXI4f0Ln01+lqINFlrU1TNRZA1IaMRO5h2qoIug3rZgmge2UejjYFkT3FGYetd/fDmRTgH
	HvtTgMKlLAGmBrKcxApl4F5wz0Gg4eRMYtdQVNbw79XvXGDUWmvLMp1Cb2RRWG2SIrZMM7c8bCa
	orqu0AdiXCkkuZ4S44
X-Received: by 2002:a17:903:234e:b0:2f7:41d6:7982 with SMTP id d9443c01a7336-2f772348dd8mr198407045ad.31.1798547385143;
        Tue, 29 Dec 2026 04:29:45 -0800 (PST)
X-Received: by 2002:a17:903:234e:b0:2f7:41d6:7982 with SMTP id d9443c01a7336-2f772348dd8mr198406755ad.31.1798547384583;
        Tue, 29 Dec 2026 04:29:44 -0800 (PST)
Received: from [10.218.25.112] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7c58b880fsm88277805ad.15.2026.12.29.04.29.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 04:29:44 -0800 (PST)
Message-ID: <01d39246-56de-422f-ada0-feb07d7713d1@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 17:59:38 +0530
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
Subject: Re: [PATCH v7 5/5] arm64: dts: qcom: qdu1000: Add sdhc dll-presets
To: Ulf Hansson <ulfh@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Adrian Hunter <adrian.hunter@intel.com>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-mmc@vger.kernel.org,
        devicetree@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Ram Prakash Gupta <quic_rampraka@quicinc.com>
References: <20261227-sdhci_dll_presets-v7-0-d1dce62f3ddd@oss.qualcomm.com>
 <20261227-sdhci_dll_presets-v7-5-d1dce62f3ddd@oss.qualcomm.com>
Content-Language: en-US
From: Monish Chunara <monish.chunara@oss.qualcomm.com>
In-Reply-To: <20261227-sdhci_dll_presets-v7-5-d1dce62f3ddd@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA0OSBTYWx0ZWRfXwF9wyZh1+Hrk
 NPHMdyNXg381lpxVaWtTGdAgRZUHChPXGf+9MXy7XaKeU0jPCE4jUS2b1ZPjZ8BKgqSHJn699Jp
 WYvM82/k9CgrgE7lSsyK2sseC34PzrU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA0OSBTYWx0ZWRfX8nrCUQaq4gUz
 l6wlpRA3NXwwG3h+ZOgJ/dE9aDVem7LqyCc57H4U7H17FgsaTKM45LD0npz1MJXh0LH21Qbm+MT
 woOl0uMfHdhrAphB4Yu758phHeqEtS9j7jOoJuyZKnHVb3DgFY2Ixxz4Xz4XHqOtBLVqFJ9WBKc
 LUnG9colWQH5xQRNn5w+2uapD+AjIFcan0mlg4bx5Pw0/s0ekasqCFN5KYyb82t/cmiJA/giZ+b
 HV748GrVOyrKJcdOsIdYU8UaHUx2lSewG/5APbZJwdiPAU7azi+USDPLyFbqpVFQsZFZA3CcgU4
 AbiwT7ekG2z2C4O4IpIIwS+IVHsEGiMZWo/QKdFipfH6LS7zzqEKdLnw8EkbLSOxWilnJ2ulC7y
 YrP63EwmaCkmJWYh5AYMC7sLgqP+cEF8pYeDqGZqq5A/l6e3W0fYK3cUy/11JEFrYERgfcPGO7F
 68swtKVd0QE+uhRYGwg==
X-Proofpoint-ORIG-GUID: pu8xcv49V1z69SRghhjM2SFvfOY36ZkA
X-Proofpoint-GUID: pu8xcv49V1z69SRghhjM2SFvfOY36ZkA
X-Authority-Analysis: v=2.4 cv=P9yvFSAu c=1 sm=1 tr=0 ts=6b33a7ba cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=COk6AnOGAAAA:8 a=EUspDBNiAAAA:8 a=e88PcRk9QC2XD5FQAZsA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 spamscore=0 lowpriorityscore=0 clxscore=1015
 bulkscore=0 malwarescore=0 phishscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290049



On 27-12-2026 01:08, Monish Chunara wrote:
> From: Ram Prakash Gupta <quic_rampraka@quicinc.com>
> 
> Add sdhc dll-presets for qdu1000 target.
> 
> Signed-off-by: Ram Prakash Gupta <quic_rampraka@quicinc.com>
> Co-developed-by: Monish Chunara <monish.chunara@oss.qualcomm.com>
> Signed-off-by: Monish Chunara <monish.chunara@oss.qualcomm.com>
> ---
>  arch/arm64/boot/dts/qcom/qdu1000.dtsi | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/arch/arm64/boot/dts/qcom/qdu1000.dtsi b/arch/arm64/boot/dts/qcom/qdu1000.dtsi
> index 30a18360ef2a..38c557bd2754 100644
> --- a/arch/arm64/boot/dts/qcom/qdu1000.dtsi
> +++ b/arch/arm64/boot/dts/qcom/qdu1000.dtsi
> @@ -913,8 +913,8 @@ sdhc: mmc@8804000 {
>  
>  			bus-width = <8>;
>  
> -			qcom,dll-config = <0x0007642c>;
> -			qcom,ddr-config = <0x80040868>;
> +			qcom,dll-presets = <0x000f64ec 0x0 0x01 0x2c010800 0x80040868>,
> +					   <0x0007642c 0x0 0x10 0x2c010800 0x80040868>;
>  
>  			status = "disabled";
>  
> 
Hi Krzysztof,

As discussed before, this DT change was added for reference purpose. 
It would be sent separately after the current driver change is merged.

This one can be NACked or would be dropped from our end in the next version.

Thanks,
Monish
