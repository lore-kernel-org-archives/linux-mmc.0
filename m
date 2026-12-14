Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797265316;
	b=nyrohRTDbMF/ElgUkPXPNsxDBU5nQmIFf8jVDtBRgCRpmqfEke0Hw+nbbJ72XS/3rbOK
	 9/NJZYTm5BSZCDs5YgUbJU7xom/fk69smWEAvdWvu2QqV9ACh29h9H/ILC5j2a7Ckl79l
	 oae200vuov9HxJyRENNzGEHbfH3VFPmhblyNCrihHeuoTkaWj2gKlpEchK2FCV3Cn13re
	 beUtW2IFl0z8h7ZAHFkNXhwVtQv+0Clb5GKsQrIpPVTMtIMsuitsAOOEPKbCCeAKaC3FW
	 F1nbj1GJ2pz2+4ZhxEDcYAYknWXZEkIueYnyTx6uTqf0GrfC2YgusaH/TFph3pbqpqA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797265316;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=4W4d4LWW2kbvb9spcjobn+eC8H95jxdUo1yw4pX03LU=;
	b=nOMkxMaSdfkmSr26jXn9IZ/6k/vhB30XRXlQaSQS5xtlHDEJafcqtFvsW1wcQT4GzZ1v
	 HS+BttnJ2WY7hodco69jyoVoT9wc2GCZPknKiix8CyVLq0cVYSdvHQVEbbDhWycHvTeZp
	 tpBnlYr+dJLpvacLgmxiVGqt/fR5Fy5iMSXUH39/e5+PVtvKxa0WuWDeJbQJpJ9snEz4q
	 mp66QasFhbeYyk8KyDPfQIU4H4VBEmg1Srmcy24TI9Y3PwJE3MroKbQQnEgZVIZPeB2TB
	 kF/gBFox4VIPFLlKGMfnoMskXKBhefs6BxkvFDX00/lRIORZ0n9G5AkYQyJFl26pLGA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gRCWaEyR;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DvIrXsyF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20008606A329
	for <linux-mmc@vger.kernel.org>; Mon, 14 Dec 2026 16:21:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20008606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gRCWaEyR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DvIrXsyF
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEGBI8K4010170
	for <linux-mmc@vger.kernel.org>; Mon, 14 Dec 2026 16:21:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	4W4d4LWW2kbvb9spcjobn+eC8H95jxdUo1yw4pX03LU=; b=gRCWaEyRB25tVbs0
	UFvVRQ0o4CbOVl92Oh15iBg3TIXPnenPBTHzPn3AndVfGjLPZ9WQt9Ad+pv4jhg3
	/8oS6Nuf6tGko02NCpDhkjjxLkGr53HauhIbbr5OTjFGquTWox2KmJrnT6ey0yNs
	3Ig5Z3RbdMyo7s8uTqREDv+ykgaiKZMhaO/fy5h+FgEHzLF/sMkrL/uYCRuUpAUA
	RQXZ8+JgfR6XJAWgu/HWDCxmtwAKGrmNS88Ifyeikp9YCE+eLzGbQpUTiD1BPo/v
	ezoTlNd0HM2GOyw+U+cCwy5kiHNFEtGu54N9lYWNs/0T6CTgoocHncPJM+JmHXew
	xcFsSg==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf1ksad4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mmc@vger.kernel.org>; Mon, 14 Dec 2026 16:21:54 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8ea828e2415so713747b3a.1
        for <linux-mmc@vger.kernel.org>; Mon, 14 Dec 2026 08:21:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797265314; cv=none;
        d=google.com; s=arc-20260327;
        b=n/m+fmlK6+H7nqhXdy3Jh2y9zo//XeQQQDnJh4hLaiC8+dH7mtZwNewsXpTXEeSm2P
         XiiOqxO3obEuKC6mj2GBs/YAUPbVsZZBknrmk5Y+lB+9DjORnCImMO+WFHPKmxr85/0H
         6NKp33UPM6WsCQyS1D1tEM1GaGw1wcQoU/vnh9DH8dYoNjTDA+taEnu/UdFsQGyd4z1Y
         EhBgjCCqZdUna0UI6GACTpY83lSFy8A6YFbtcOLZKy2h6lBcBfQLfnU5Xvca4lq86iNd
         ioxhruEQw2ep+Xm4D6cEPjXs6YMYbpH4jiMwO7Saf5GxRsaylYhaVqvNHI53kV6u0Dw2
         6m4Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=4W4d4LWW2kbvb9spcjobn+eC8H95jxdUo1yw4pX03LU=;
        fh=ri/S4HPosfp+kZNgAQzuy/rgCUFbbyBHvI08q2IMmR0=;
        b=KiJp5P9M9UTWGlMMuSAHOap73Oj82SACk7gGmk9A3Ws7mvAtoOOKbH5Wg5Y7HNjxdX
         TRzD1Sno74tgsb2LuweBKRSbD0g1et8Foks4EM0oXUc23edchqDS6vCpl1A+zE4pJC9f
         iruMcGVtcbIYmfLpl1m3vHTrf3A1LLDcVnzA03jWLYQgVLxA/aZtHxdXtN07rJnCL9y5
         VOWDp/fD89WHes2qqEVlHAhJ47Ah302+mrRi1tEHUKLOKO73DvYjAVbvBnH5oGP/WgLC
         kDSup1Y7laP9rJx+lgJG38myZ3SURWlv8rlrP48PIK1UdraP7h6S4mWPHLmYL5yZw/Mx
         p4gQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797265314; x=1797870114; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4W4d4LWW2kbvb9spcjobn+eC8H95jxdUo1yw4pX03LU=;
        b=DvIrXsyF9z7/qf0OwTX920YrTJMYc4T1woZqH0UCJzYN/N2LsGERAiicm0AgkKese8
         witxMpH2YGBB2YV7nEicdjHY9I+aRXlwHJ8V472prfVhImdoQsnxHXzcCe5tbEb4Ngd/
         FT1+qjGEcZ35toy1x46t66Lydq4pIKSUyiU4ZiyGEfjQw8yioIhDu94/5dcLSwnELyfW
         whxAO1o4rBvqIOis3lTHPW+sIEjM1a/1eIYNdXrk6sqUIa9NBkmVj80orgrQtvr3zzZa
         fC13N/+jjXVlCh17bIj6AsNmxmjCSLPmmBGagjdwj83prjmjBjkHszJZWu7I8kBdXXS8
         1vXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797265314; x=1797870114;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4W4d4LWW2kbvb9spcjobn+eC8H95jxdUo1yw4pX03LU=;
        b=ic9zLlNPavwpraunaQGEdCsN+rF212w9K2SeAE41HWzs+QWPPVnsPwcpYivdkN+aou
         ceNU6vcbXVWmN/S0wzCxNHNF1lwBDUzUy4/M+1WWzvK8MEhMcqxdwmX8o7qHLW10ziMr
         2rRmOhvSkILDB2TbEMRsHb+nEcig3T0HHMBQH8ZOIQkwqFQKVf4lpRW5jtQuzv8fj687
         bIKkvGJYTjsnij0m72AHAxKpyR+T327ar5kEdqfuIjhb7Kmmwn8Y57mqYhfK+5fdIHgb
         jfGZAkFucAc2r50UABBrV67woar0n7BXrmm5eJskyBF4NoJLD3l4Fqwsoja/xAmPVESI
         HmoQ==
X-Forwarded-Encrypted: i=1; AL+hErEHlAWDyX4a6Ipl60pdlU+uF60kWOEYQapONMm8MfCa2qB5FmlymActO/w95BJemzF5HlFSNHDHwyw=@vger.kernel.org
X-Gm-Message-State: AB4q+uE+aZY+LrvpwXMU5b3sgqvtj/oWXs5sAXYC9Xq/05h7lo8OmynE
	ntIHUzhvdd1PIFZDf4SDh2F2+rWEBzyE6qUsc2P9GL2YUJkqO1CZM+EebkVhc1pXYd2kjE52vvD
	aW5HA+knix9eKkgUWZXoCujdNXyKO5Pk5hK4xOlOrp/oSJlm7/CwJMzkAZ7LPhsIXDskSVNeGXS
	RM1qXnh6NZ4WQrA9Yhc0g9KrAJ8DNIPV9WJs0WKQ==
X-Gm-Gg: AZFdTZeBqoXLgIst4oxBTaEAien3QOzGd6gsfRlSBjjQqSv6eWKFIz5DxryHrOkHnta
	syLMnqm70VTH3ouuNHpitKjFb4pVivhGiHwUznu63I/BaP9I7BbSyaHFyL2rSvMNzws/tsx4Rte
	GtHGA51+gKxWtdZY+JAkR4TgaycDbtB6W6QIASAuZcU08y3h6DmVVDagCXeKQrlLOomLef
X-Received: by 2002:a17:90b:5348:b0:3ab:36c4:b4ff with SMTP id 98e67ed59e1d1-3b8ea0242f3mr5461965a91.24.1797265313923;
        Mon, 14 Dec 2026 08:21:53 -0800 (PST)
X-Received: by 2002:a17:90b:5348:b0:3ab:36c4:b4ff with SMTP id
 98e67ed59e1d1-3b8ea0242f3mr5461939a91.24.1797265313344; Mon, 14 Dec 2026
 08:21:53 -0800 (PST)
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127163447.238-1-shyckless@gmail.com> <CAPx+jO8DLDVBFiCJLWauiekioMYYOdaAtpvUbfrQ1wgR+0jZ=A@mail.gmail.com>
 <95c1b75d-cc0a-4c2a-8ebf-f22cfbd0b858@oss.qualcomm.com>
In-Reply-To: <95c1b75d-cc0a-4c2a-8ebf-f22cfbd0b858@oss.qualcomm.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 17:21:41 +0100
X-Gm-Features: Aa3M54qLK4I-H5YxHGSsKxlO_xwbuNv4_OjadZKIMZhBI4Cu1Ya5M8KfzIG987I
Message-ID: <CAPx+jO-VgPz8KsAVrpFmnFsRe-Q3uRUTwJsWiDhK1Acji+6PCg@mail.gmail.com>
Subject: Re: [PATCH v2] mmc: sdhci-msm: Disable clocks when runtime resume fails
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Suyuan Wang <shyckless@gmail.com>, ulfh@kernel.org,
        adrian.hunter@intel.com, linux-arm-msm@vger.kernel.org,
        linux-mmc@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2NSBTYWx0ZWRfX0tiVNVJpdnzV
 KCnx0B2ifGscw6AWENRiCBlHy5PEfpK7wMflvuvs5pq6xWlkHZArW1g2LW+ZSt49YTb8DSl2wYc
 LlPWc/y1oKwpEqjF4+gYJO4GqQ1PhcZZ8H/0IpioAFCdmyh+0/2v/qJ0A3N2GJVXjqNiUYYb2QZ
 KkeijSDyzHW3j0D3f6hu1QZ1jJ3lMH41Xy9DbHKHzmXo7kwZA4xEr8zgg75/SRRCCK57E7CfKvL
 lVse0nVD6Ns7uvFYGcI+COL1r8XKJonkYYnH0dnvAQrMn1bzGfH2IFndjcvV2guXKTpjhyaE4ZP
 TCvfEuzcNrb1l0ewa6I/nqCXvPoIaJpHde8MJhm5hqTs4oHpNwo1PLXmlfnji+QUhB0MI8KcVQm
 BrHw5gJpOJ41ObSYrhf3BSY2Wrg/gaLd1bOLI8x+fdXQpXNZZEie1CzBn7IVylMxmshisn/jvEd
 1O0mIIhfyvwij7r8TNA==
X-Authority-Analysis: v=2.4 cv=VpS2kO2n c=1 sm=1 tr=0 ts=6b2017a2 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8
 a=ODyHzLV1j5T7wX-j1DUA:9 a=QEXdDO2ut3YA:10 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-GUID: CCiBNY9v3XNj2OJX0uM1d6twp1kFs2D5
X-Proofpoint-ORIG-GUID: CCiBNY9v3XNj2OJX0uM1d6twp1kFs2D5
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2NSBTYWx0ZWRfX9BvWR7evVnuh
 ZZxBFOv5sybnrWr9XlMefeSg5Ifk4IlOeYi7U7c37bXpaqazRNGR9QzTTIcZA0j6nnzbUn74eZB
 VTpQ1wt/c7iSFUAJnRM/7Kvbggrocuk=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 impostorscore=0 malwarescore=0 bulkscore=0
 phishscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140065

On Mon, Dec 14, 2026 at 4:47=E2=80=AFPM Konrad Dybcio
<konrad.dybcio@oss.qualcomm.com> wrote:
>
> On 12/14/26 4:16 PM, Ulf Hansson wrote:
> > On Fri, Nov 27, 2026 at 5:35=E2=80=AFPM Suyuan Wang <shyckless@gmail.co=
m> wrote:
> >>
> >> From: Suyuan Wang <stevewong@hust.edu.cn>
> >>
> >> sdhci_msm_runtime_resume() enables the bulk clocks first. If restoring
> >> the SDR DLL config or resuming the ICE fails after the clocks have bee=
n
> >> enabled, the callback returns the error without undoing the clock
> >> enable. On the ICE error path the OPP performance vote also stays in
> >> place.
>
> [...]
>
>
> >> +err_disable_clks:
> >> +       clk_bulk_disable_unprepare(ARRAY_SIZE(msm_host->bulk_clks),
> >> +                                  msm_host->bulk_clks);
> >> +       /* Only drop the performance vote once the clocks are off. */
> >> +       dev_pm_opp_set_opp(dev, NULL);
> >
> > Please use dev_pm_opp_set_rate() to be consistent with
> > sdhci_msm_runtime_suspend().
>
> No, please don't, that API is horrible and should be avoided, as
> set_rate(dev, 0) drops the OPP vote, keeping the clock ticking
> unpowered. Here it wouldn't hurt per se, but I want to get rid
> of it some day..
>

I totally agree, but I favor consistency in these kinds of cases.

That said, I am perfectly fine if there is a preceding patch that
moves away from the set_rate() API.

Kind regards
Uffe
