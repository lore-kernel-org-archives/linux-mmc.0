Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796107846;
	b=vHTj96UgWYsY9Gazdj19xPcQ9JNbsxo8PZ/jRSSha7hiTjCz2u7ozBDGTGkGMQnDRVsI
	 WtZezH7t1fv/v5ybQRAjt1nndHcN+7Ze9Rp9v+M6WR8hsQCFU1ZG7Alrvf5cOt3uArA+z
	 YQQrpYaQS1Jdt+tthrZviSR7dDoBcPr3ViO+9N0Tm67lpElyNRp4Yxy6T4sr82BT6QcJW
	 9baZIhbI37ebSD2yFdKIy3H/CtRiPKNFsd881ucdjNCSRwxNfLlLnCjVd9SX1ux556Vy0
	 ft9fgO7oWdbeF61p5dsuXTG7uUSYDGQYFgG22fXwiJsH7eXNfx6EuhffpdDxIDNxQgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796107846;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=3ndW1Maouzs4xkMEiQhTGQMQJxUjJWrOvxBonugdIxU=;
	b=kNOYtIccjZEenmKyOLzmY6ah783JPVdKjJDbBbjYxjI8mSC/ZtxHxY5mVHi4kBxKUQ81
	 3iI124Hmf49D8daE04p5pcmGFCt45SCB4uqWooJKiJQ6pvzZVRSOLJA3MDtjNySQJ3Vje
	 yJPDjXcVnbAw+d0CQnGMV7JOxj6NQ7jD11wN9gwyT61kSF9acKwbDYGFN5b8xb2NgBrnM
	 ApN5bYAluUmlbXrpvYORJq3g/WR6KSRJG7KqGfZ1gVxm/ldF5RvDSxmAeyNHUL4tFye/6
	 7ORK7sqSK1jxQmTKZFe+rLTxNgVJ888nuH949fyescBoxE+gcAIZ+y9mY2mkEpScLvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dYyWi3OL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DPwWf2tS;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67726606A692
	for <linux-mmc@vger.kernel.org>; Tue,  1 Dec 2026 06:50:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67726606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dYyWi3OL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DPwWf2tS
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B16nTqu1232504
	for <linux-mmc@vger.kernel.org>; Tue, 1 Dec 2026 06:50:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	3ndW1Maouzs4xkMEiQhTGQMQJxUjJWrOvxBonugdIxU=; b=dYyWi3OLaIiQLSnG
	see8JdFHM4SxgJM583FwVwUYeNUizTLc0iy1YSI5pEzv3cs+23o5Hq/4NuoFfe0v
	Axk4Kt3RRF+9I7aXyphlGZtJjY0guaOHwTjn9PGeEVcBPOLe0rz83O4Ua1592/ud
	TZtcmP+pKImfSplls03CtUSMnJXFAz3qYodIj2XkGBbqL5oUk/go5Lx6HhTJwx/5
	SI6fDjAY0jNHWuGngX7r0fmLJXdQi1pNzzb0z9EUM/ckzoMcuZctZYZ+XVFMvrvU
	u7/4BDoRSvDBzvxaIJ13F9HKpWVf75aCuxS+Kx2KMXN1x5dwCVXChGWQsfua3U9D
	g1VMkw==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9sadg06r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mmc@vger.kernel.org>; Tue, 01 Dec 2026 06:50:45 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b44bcdb096so8719182a91.2
        for <linux-mmc@vger.kernel.org>; Mon, 30 Nov 2026 22:50:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796107845; x=1796712645; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3ndW1Maouzs4xkMEiQhTGQMQJxUjJWrOvxBonugdIxU=;
        b=DPwWf2tSRfTFDw5ZUEPNsq3OI5sId4wWO643L0aRN/VdZ1+idHw/nqpFybTGAX61ns
         cbG5nrgJ1TkUuCs2rYKD6MLSRzcWCTdUQ8O1g2xWba2UTKahZ41uA6lmjYkots+t9BXQ
         u6RcZzT4rvqbw4Tz9PSXhBddPPJWQyQ95Nw81Nnh3cXIxE6eo88yVj7W6QgVG4rT51j+
         ZFkauyTs5lKrrWLCoXQAnNYXjQyN0cg+STdYesIm6qLlXtXt1hQXpXP8HkiJh1YP3Gxx
         O/qpOqvPoow4DnJtOdnYry0ymdUMG1fJX3CfpojF/rBESNTJ1xerNKWPjCzf1Fkdw824
         L+gA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796107845; x=1796712645;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3ndW1Maouzs4xkMEiQhTGQMQJxUjJWrOvxBonugdIxU=;
        b=zQmShbaoNN6HMBqV/WOKcsTVfy3EKCBBehU1SHD9DrZBfFQUiEJxmHMOCNek30lEw0
         uhqLGqBoaqw/gy5J1wfWZ0LCacd3ynaWKAXb6zWTObspp036y4s0C0Y1+9yn6PyNrlgP
         vto7CgnZYW5TfOa2DjgO2IWs1/lqNaAHeZ+O2CpnUhxeQv1fyYC7gcd18rqX+XedrJUp
         S69/EpOFFMqhVNvjna7wUpQB5akq4dMk4GznPxkiU1zLpbh1Qyoeb8XfQhF4C6e2wWka
         l4064vAJl3iz7fvQkeY9tVxxsM3O7QQKvl7AljF2k74Zb2uPI3ceMJSI3imRSAX9XkNW
         +dhg==
X-Forwarded-Encrypted: i=1; AL+hErELQkeGUea83xBXw5u0C3/14iAEbbui3b6TsUhXhpQW0KI79/TcsyUovbmV+4RkHDqngDWMCesKRPA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/9+qA2zCoudBXh6pebGHWS6tY3jMbD95dWOUBo0cK5hYANtes1
	DtohiK1DLxMa20xPmvAJkbRh6LO3s/7V6b8Sb3bDpo3yBkvzvGCodA3TBpCNf+7bQPwTsXIn3LE
	fTJd4Km/+2pOF/9wBOUhe5gRwxa2qpZhKQYt4EMi2AOWGzzvcLcrBKI34e8R00IM=
X-Gm-Gg: AZFdTZfW1shJCOPmMFfTMC0lPl8qfnAt60gUgPFeccsFO8tmjAB6Iaaet6FPW24Oh5v
	hESg3O2W/qtDnHw5XO4mLnOLJHJ1jjxu4d5sgSZG1yOWXuDzNnfDoUVNPNvIPpoRmf9guXFjNJe
	mD33YdMNlfGImNsyr6VKuNT8hXTJ8maqRbjdEvJTjR4Wx/0WVpmOrP/w1dW0Vi5RrfxAJfSGZil
	b+Gnzl6qG+t3q0vg839O1Qfce7CbG65rYQTNswVwiDHtvxf12iQzfWze4jAsajzIy2XgoQ98gmA
	4d10sLZvqPpc7uWNH0EQLElReoUnAXm90b/ikKBcpGNYLx52nB1gThflKiPAiVeLbYajI8lQl8i
	3x0yc5uLoZVM5b+UzxkdSHc6gmh+I58ztAinIH1vuKFpiZ62epdY9hTpEm79YXg9PbbP/1Kotl/
	a1feM=
X-Received: by 2002:a17:90b:5745:b0:3b5:35eb:5e89 with SMTP id 98e67ed59e1d1-3b535eb5fc5mr15021685a91.37.1796107844737;
        Mon, 30 Nov 2026 22:50:44 -0800 (PST)
X-Received: by 2002:a17:90b:5745:b0:3b5:35eb:5e89 with SMTP id 98e67ed59e1d1-3b535eb5fc5mr15021652a91.37.1796107844239;
        Mon, 30 Nov 2026 22:50:44 -0800 (PST)
Received: from [10.92.180.119] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b50234fb25sm13700920a91.2.2026.11.30.22.50.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 22:50:43 -0800 (PST)
Message-ID: <51a4304d-2280-4fa3-a811-91ec46001148@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 12:20:35 +0530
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
Subject: Re: [PATCH v13 0/6] Enable ICE clock scaling
To: Ulf Hansson <ulf.hansson@oss.qualcomm.com>,
        Abhinaba Rakshit <abhinaba.rakshit@oss.qualcomm.com>
Cc: Abel Vesa <abelvesa@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        "James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>,
        "Martin K. Petersen" <mkp@kernel.org>,
        Adrian Hunter <adrian.hunter@intel.com>, Ulf Hansson <ulfh@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Neeraj Soni <neeraj.soni@oss.qualcomm.com>,
        Harshal Dev <harshal.dev@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-crypto@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-scsi@vger.kernel.org,
        linux-mmc@vger.kernel.org, devicetree@vger.kernel.org,
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
References: <20261113-enable-ice-clock-scaling-v13-0-258dc817bd63@oss.qualcomm.com>
 <CAPx+jO9JyL1cgy3Qr8svAq2BzqaSH_k4VCB8QZxEyObGiFW9Vg@mail.gmail.com>
Content-Language: en-US
From: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
In-Reply-To: <CAPx+jO9JyL1cgy3Qr8svAq2BzqaSH_k4VCB8QZxEyObGiFW9Vg@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: o2lTF4DuuqRLlz_2WLGa3Fjr5Ql4vhul
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAyNiBTYWx0ZWRfX3wjYk+msjDKy
 MuPqCXL+52y1lvbhcR/x/QebBwItK5Yq1mQi43Q4gMcNKm3D7uIBrdfzX1uzRMEUTTfqMYeFX1S
 YEuG1xk142dIpKMu1lZCr3ouq41Ko2ayfv4K2QN+tWAMn0Bj5qT8hc/t0pyUQz6lC+a2uMTvyis
 ATxWLMDDeplHm/a61VScYQ8AuHfY6RotZoniH4TYnC69Vbh1mzETnP3AmV1/r8GXXYw5vzN7kvF
 zM9g2NwwIPuq+dlyj+vimRnj4dPp+1kaJZPxC+UBXLiaPj5eqfLSliD8/niGCMO+S8JDBkQH3Qg
 Vf3p6FbMXb3Eidkvw96Cu/blTTyQE3Cx2IZLG3LiPKmrMo7TlXV6rDub4I4MiliO8lRhgG9b3wI
 6w2I5WP99JSJ3MyPzS5AE4hY1pMN23Tm6i0dHLOttyk9SmFJmvw9SNbtnXg70g5n3LHDfP+A8m2
 Z4pntiuNc7YXs6MIeDw==
X-Proofpoint-ORIG-GUID: o2lTF4DuuqRLlz_2WLGa3Fjr5Ql4vhul
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAyNiBTYWx0ZWRfX8/2oYUlsiCif
 JWbItyJLKyEI7z6+g7xrXgYMRxg/Cewq+IJhXBO3jeYkhr6uhRKRc6zA4Nyfefku5KtyNFji+JV
 w8OKpUrId6yNHVbh+9qlRgygHCvQD6w=
X-Authority-Analysis: v=2.4 cv=SpUFe/O0 c=1 sm=1 tr=0 ts=6b0e6e45 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=Q2NR5oYpVGZ9Ku3_tyoA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 adultscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010026

On 30-11-2026 18:57, Ulf Hansson wrote:
> On Thu, Nov 12, 2026 at 11:39 PM Abhinaba Rakshit
> <abhinaba.rakshit@oss.qualcomm.com> wrote:
>>
>> Introduce support for dynamic clock scaling of the ICE (Inline Crypto Engine)
>> using the OPP framework. During ICE device probe, the driver now attempts to
>> parse an optional OPP table from the ICE-specific device tree node for
>> DVFS-aware operations. API qcom_ice_scale_clk is exposed by ICE driver
>> and is invoked by UFS host controller driver in response to clock scaling
>> requests, ensuring coordination between ICE and host controller.
> 
> Okay, so I had a closer look at this and I think a better way forward
> is to start by adding support for runtime PM for ICE. Then we can add
> OPP support for ICE on top.
> 
> To implement runtime PM support for ICE, I suggest during the probe of
> the sdhci-msm driver when it calls devm_of_qcom_ice_get() we should
> hook up a device link from the consumer (sdhci-msm) to the supplier
> (ice). In this way, there is no need for the explicit calls to
> qcom_ice_suspend|resume() from the sdhci-msm driver, but instead that
> will be handled through the runtime PM core.

I am working on enabling runtime PM in ice[1] and we can review/discuss
the implementation there. Btw, without opp table too the ice clocks are
left default on after ice probe.

I think adding link should avoid making explicit qcom_ice_resume/suspend
calls from sdhci-msm/ufs-qcom driver which seems valuable suggestion but
there's an issue identified where program_key calls arrive before
qcom_ice_enable happens in ufs-qcom/sdhci-msm. Let me check if using
devlink help in fixing that too. I am going to post v3 for storage
drivers fixes and will incorporate this suggestion too.

[1]
https://lore.kernel.org/all/20261022-qcom_ice_pm_enable-v1-3-f7a84086c651@oss.qualcomm.com/

-- 
Regards
Kuldeep

