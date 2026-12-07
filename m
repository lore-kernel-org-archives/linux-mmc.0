Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796645946;
	b=ZCMDLyq+y4uk/IgcVkgv//p3lTK1gxfvIJRQkgQRVj5gXH500CvDGoO3/TuczXNgA9p5
	 +7Xr4p1X3MqtNZHpKgpZruJUhwlVYkLI3RAt8MkzpFaDqlm7/Y5+UXNmdXvk0d07Xv3iU
	 GHUj9FqABbdclTCr8qroGodMwsU7s6I0V1DSTCjfbubyIAe5JFVP6VODPRznWpoEBPF9m
	 6tN4Ty48ZSVd2dJaZVyEfGe39zfPNRHFwbBNWw75gu+aUAmHirzLGbORxNFaHPdqDIyv+
	 6JWYzHajv8BvX2MSlPya7RjcQcFHbtxevJDQEkgvZPwwmuMjG+oO4Iyv00xWPmdQziA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796645946;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=T5Ve54bLjrU0rlSkb0UDP2xj6A5jQ2DYr8XDsEdM6Mo=;
	b=GYP3/dwtW9zMXqyDuKHAcbMAXwQE/IpgynWDaxLcsk9SnBQyJ0yIixJM7bZ4OCzHJR6x
	 X53q2bG3QTBT6WUUWpajts64fgmLCE3Ro/EM77qX3ndC+eshJ+BD9I0wDnCYS0bpoXCxP
	 ghXcmrkTqUHHWt3t4A0616n2aUqHOS93qAQW1jm7/AleOeDKxfcycND3coO5RX417/+Jy
	 0HK6QqIu6Zl5bFJdCDi7Z91VDi3B5zwfUwjkYKCgAxtPEkzeBCEH+UfvDMVRNWs2VMsfl
	 ofVWFUNMrMy72q3QBnNaYIzhxiESf1fBB7wi1UqF6+/KK1jTfrKC/xg0oee3CBoJo/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=laAb72v1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Cjt00RGN;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E2EC606A322
	for <linux-mmc@vger.kernel.org>; Mon,  7 Dec 2026 12:19:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E2EC606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=laAb72v1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Cjt00RGN
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AR7Ws840467
	for <linux-mmc@vger.kernel.org>; Mon, 7 Dec 2026 12:19:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	T5Ve54bLjrU0rlSkb0UDP2xj6A5jQ2DYr8XDsEdM6Mo=; b=laAb72v1B1xOvhpr
	MUzs5b4WVjyNaLRLWtlXNE+G2ZPFgLL8G18mijDIF0Aus4mZRdMh6OL4Uw2NAI4y
	r5qtLdwX4FOnk+eBakRNC9JgEb0yJk4sD3F6qIWzpbuKde2aqzhDDcm2UlsvUoOE
	wZubjJnlm/2A3hA5XEOZqKX9Wx4cwBM3kMKaAd/DLyyP56rxDBcDlnzFkk+wBtJl
	b/0GrpvKFAW9K/Zr+LQ45mN9K0LrBsy2hwcA8yIjwZJlgRcVpEPZ89y10Zy/KzhR
	c/Ubn/XGcFdP3f/QKrlqPT21Ndqi5seSdrqV1feHT59ACXFdffSLRmdoke5pRxnB
	GFq+IA==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdqt9hehf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mmc@vger.kernel.org>; Mon, 07 Dec 2026 12:19:04 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55b9c41fc3cso6322011cf.0
        for <linux-mmc@vger.kernel.org>; Mon, 07 Dec 2026 04:19:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796645944; x=1797250744; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T5Ve54bLjrU0rlSkb0UDP2xj6A5jQ2DYr8XDsEdM6Mo=;
        b=Cjt00RGNqnpb1o+gv+hzy17e6jA2O8PxB70DRDWTUaRtJSUpLWqAX5yAquP8TOwNrx
         vvCvp0ZGgBGLViIwGR4Mh1HFV9tvzcjqfaK/LRcSpdWzj/60fzNTuvJmKEIiARXME3U4
         DKBvrbdMI/1hOGMfGZqjmBdQZ9QEfoacynhAceoCXzYdhfk/6hNvfnvfU5GC49K02wjG
         lhpwZnbRDmnjTsh0g/dLuTy5M0rt3nZSgaVwMt7Nu4+F2G4mQ3Sw/SZISMB1smfV2eSL
         dE0hjzYcqrY+zp7bSbMCrvFFDAQ6hRVVZy5IPHppkrH20feUfDcDoNsbsp2bhb4K36zG
         pzlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796645944; x=1797250744;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T5Ve54bLjrU0rlSkb0UDP2xj6A5jQ2DYr8XDsEdM6Mo=;
        b=tqEk3OolWH9MKwgFMmgTeWRhPdcpZsco+b1lIlrllJHTiC6qfDGF5Hr4wA9ZEvHm+A
         MVzFEkFtFN6l0OpRg0BWDRCsjhxqkCGeQuXRBXEWmZP2sB2+sGItW7y8ZPiX5bAomo7C
         16ZTS3NENvPlldDlmFwPzn3MuZxrqhx7mZMeZ09A6H9zHgaaCVVI+xVbFZeTl/HJ4jDG
         8QXFomPeJMsI/Lc3OiuaTTfesnxW9VsIRuZDfIbjiIjGn2Cb2dv1RQqJItRAnoG250pE
         RT6tAuxau4qj8D0q8jeZG4qoI2zCbm/31mfrcv94+Y7C3A1rUC9AAoiwNu1tVRVbvSD9
         LjAA==
X-Forwarded-Encrypted: i=1; AL+hErHw1ik/3DS2OOaLCM+YO/G8EyZ0sViZ8HF3L+PZwIHO36qXmkXH6+XPh2ytH5CVNgrAtL7/w6mGSeQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z9/GHERMHoapgXHp2UlUfyU5/ODUon/1QK1zYWwqtdZDFtwAb/7
	PfkpflURpIcaK1giT/ReliYhgl6OohEBxUysakIxQRW6Ncz+Nn+ICYYZx5Vz5ti+yoxerA9VrWy
	CrLNRd1GC44BiqToyk46nKNqQeHwYWKNj+mVEywN72Z+tLwEtzECIjVglLVq1oIg=
X-Gm-Gg: AZFdTZdPfMJmXH1iBBfYFEzm6lJVmaVPYOBVQA+YCmyzhSNYvYfWZFaM+JsBxKHnm6n
	LEpe4/ZUqo4DujMnRiIMAUhttdTv6mW7MFSpS9Rhqva8INW+OXP0evQrlJfQQTOnbo7cjfXPChg
	Wln2tIrC1tcUv71WUnsOOu5yRjEUEfKliz3W2MwQAswsyuPlEPbCCCZQVdymX8DviirGx+BZZbb
	IQ/1gxEvar4P1E6O5tnz5vEX5XJq965hWiCFe4Q0ezY/tOodUZVBROLtiMEckIqXLexawx8ZVgl
	WQV0qzPxnIbi2SLEPOmXcWOOF52TIamp7vYjgxQ09IBMe4Y5uHPTNCVTVrM9M9S8cbE3Yrwum1g
	81aY7Xx97LXL7F3rJMTixdkuifKvrfOlpe9j7v1v8RQavQik89S1u0O9R4nS6wCu0xrmzGw==
X-Received: by 2002:ac8:6890:0:b0:538:40e2:ba55 with SMTP id d75a77b69052e-55e45ec0193mr122311401cf.0.1796645943819;
        Mon, 07 Dec 2026 04:19:03 -0800 (PST)
X-Received: by 2002:ac8:6890:0:b0:538:40e2:ba55 with SMTP id d75a77b69052e-55e45ec0193mr122310851cf.0.1796645943055;
        Mon, 07 Dec 2026 04:19:03 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c526bdb581dsm360976466b.79.2026.12.07.04.19.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 04:19:02 -0800 (PST)
Message-ID: <3b87f5dd-9b43-441e-bf64-b9bbfff58810@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 13:18:59 +0100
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
Subject: Re: [PATCH v3 1/6] soc: qcom: ice: Fix clock unwind behaviour
To: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        Abel Vesa <abelvesa@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Harshal Dev <harshal.dev@oss.qualcomm.com>,
        Eric Biggers <ebiggers@google.com>, Ulf Hansson <ulfh@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        "Martin K. Petersen"
 <mkp@kernel.org>,
        Gaurav Kashyap <quic_gaurkash@quicinc.com>,
        Adrian Hunter <adrian.hunter@intel.com>,
        "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>
Cc: linux-arm-msm@vger.kernel.org, linux-crypto@vger.kernel.org,
        linux-mmc@vger.kernel.org, linux-scsi@vger.kernel.org
References: <20261203-qcom_ice_pm_enable-v3-0-86f79ce468b5@oss.qualcomm.com>
 <20261203-qcom_ice_pm_enable-v3-1-86f79ce468b5@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261203-qcom_ice_pm_enable-v3-1-86f79ce468b5@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzOCBTYWx0ZWRfX8e43iPu+78B9
 JJmSn/RVR4dxYjTanRM4u4nFyZCJBk/80ZOWf64QFc2RhpXXnuvh3p7UNj7zsKQOv+dIYeNu5iM
 AN4vO+k0j2Qlr4OscEzn4Lbgf5C/YPjZjYwmvu//R3TGgyR1F3lmxc6GQG3BdDZpAWIZmu2WZNd
 BUblhkGRWintl7vEmClglCGOi9oAcm2z4QRXExInIDPJK51tEfXgHoem+dNYCtBuoAqqSws/u9m
 uf7WVmhmrzZMie58HumTq+Mwvh0+A6Qk/hSFU9Aqgj1Id2QHxW/laLQJs2A5z3BhWW8R19699Tz
 d0tnXD24BLED8CjzHRh32cZ6YXWqd9Coz9AeJo3O1xSjIP5uv/sWoNU347GDx//wRuoySCYzYtz
 EU4wk9sYqx8Gz1Dxl4Y3xLNhU96FFclZuNYF1z31FDvDJabBiMVDT4YVuzlDT/lfU+AEhvadB0f
 EY7ofQ93M5O715BPjDw==
X-Proofpoint-ORIG-GUID: EjQJi4QQzu5W7sVxgvbTzSxGyVHJBHR9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzOCBTYWx0ZWRfX0YcFlZTXCnjX
 DaM200vEgNHpsNoaeEzh3ga5DTGjnQNW13p+eR4il8DV2kZlYxbWpvJUNu+K8NR6tugkWy4fwGb
 VltTEV17yim2sTnaXnBLs3Uv88Mqx1E=
X-Authority-Analysis: v=2.4 cv=eoBKXYpX c=1 sm=1 tr=0 ts=6b16a438 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=E6zwWeCtYy7uWme69ysA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-GUID: EjQJi4QQzu5W7sVxgvbTzSxGyVHJBHR9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 phishscore=0 adultscore=0 bulkscore=0
 spamscore=0 impostorscore=0 malwarescore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070038

On 12/3/26 1:22 PM, Kuldeep Singh wrote:
> If enabling the optional "iface" clock fails after the "core" clock has
> already been enabled, the core clock is left prepared and enabled which
> is wrong.
> 
> Disable the core clock on the iface clock failure path to keep clock
> prepare/enable count in balance.
> 
> Fixes: 0d5dc5818191 ("soc: qcom: ice: Allow explicit votes on 'iface' clock for ICE")
> Signed-off-by: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
