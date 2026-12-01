Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796114463;
	b=kVPVKIzdTzA3uVHlYJmceF5MPJiu26KpWXyVUuGQwND45Pg564XdG5hvDTVP+e5CfUP/
	 omr7jhTHBvxEQz5x6MeBBrOaEd53y57Ub4NYx1kWvpbELY0Z2g+2wdpDGtQ4Xjw4v83av
	 u4QlB328WxjV8orYjt4mLyasRmaYlfVyRNfwntlOEhJUNHBkquUToJ8Uv78DFGQJsF5yJ
	 E8EDH8ep09HXr8vOMpa/2fIkZrxPyZakdGMzERyl5U/XPT+2F+fbOREsCokkvwLepxJlO
	 YT9X2QIjUdxUn/GFIpHSr+V88Fb6jaCiXiFGmkkkuLxQF1nI+MZMaQSXm0Mn8TJd9pw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796114463;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=VqZ6Eo6nkmEWd0JGw6z9+IbsxqruTDkvf8emT9cKaFE=;
	b=igd513/s8PMpycwtWdLJ0mc1+w3Lqf/QKZR0Bb78fzLlUi8W3Lw72xNSnH4vmqZoA9qp
	 PFqCi8vIIQkRPdTbTFZLOS6ANjg+QOV6K39AILw9fER1U8c+GLBknnU0U89Zaz0OEpHEB
	 0gKrNC/joYI8maWW8ZVbUIiHJtZumvxHvopriZ9s7wWq9vMFTJFbznOLD+FsdJxF1d3YT
	 iTm8nmPpzjyh9YiJEBG6O9PcEZNDlS/LoNd8ztjPRDCTkcz2FzAwGaNKtbv+0ZwH8aCEz
	 3xpIjLXy8L0ESqpc/DQZIkkMkl7TFuOe1aLJr2jyu47egqcaXEQrWOK6w+bHacXtNBw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LjqLrcxZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QlYTI8Sz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0208606A31A
	for <linux-mmc@vger.kernel.org>; Tue,  1 Dec 2026 08:41:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0208606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LjqLrcxZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QlYTI8Sz
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B14u5fs742680
	for <linux-mmc@vger.kernel.org>; Tue, 1 Dec 2026 08:41:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	VqZ6Eo6nkmEWd0JGw6z9+IbsxqruTDkvf8emT9cKaFE=; b=LjqLrcxZHmkMYu2B
	89C2ASTYwhO3QYxbVXz5YT7cFHa3VuPXeo3aoEYCkZ/dIu0ffX03RpwFuOPpuTKG
	NfoVoCzVznWspYPp1ysI3H9nvYtAMuoXEYNmoDtzemTDiuHRR+ijtJXaJ6OzpEF2
	i/ZwO8SPrKZkymtK8wzT4Rx0ogDIMbWQnk+rxXb9rX9kmH90EHCClQb5BHLrqEsx
	1vOldwDjRrZmi6LH8EkDZzfazPU69jkGHTq3JglKWPdT0wLoV7m/7UBaO1gGKSob
	4H8kuPwT6VdMgtRMLy6eCXDJeQ35VGtH7caqY2CD2+XXomEaVeaLxtRO2bAd+6K6
	Sn8ynw==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9qn4ruw0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mmc@vger.kernel.org>; Tue, 01 Dec 2026 08:41:01 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b4b76a2b95so10104017a91.1
        for <linux-mmc@vger.kernel.org>; Tue, 01 Dec 2026 00:41:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796114461; cv=none;
        d=google.com; s=arc-20260327;
        b=VzC0iScvnjA2MNo6Lct+R/xVKjNn+1SZGxh0EJWvQxy8+p/PZn6H6llrc/3HzkAkdy
         EHCASlXnRgwhvHDbNKdQeYcXN97ufqrEaU5+fInTbinkFYgGl505UF72dXUz6z1+tLgd
         6H4slsUXTeZ924KXGW+8dcPNY7rgqwpCJoGPkes9jliamaTbliQ6j13MS4c/jKXNTm4U
         ynpvIicPA2FPYHInXGqHyNlwmzuGSidWeH/GVyp+LvCAkG1ETTOB01MF8aftO1ByY8SE
         t9ss5thdWuJS8LAsZMxkh/+Ed5PErI0LKcAEDFDey0OEvZfzHxQpnpYx1Jj73u9VXISw
         5+9w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=VqZ6Eo6nkmEWd0JGw6z9+IbsxqruTDkvf8emT9cKaFE=;
        fh=6mHKjNz5wP/m90ru/td8qP3w7lmXS0h1TVbVsnyUM/o=;
        b=Au/TDul1q4BVV9Nox3eArykEeF1MLDMXMNOFbbVfhSPaBF0RGPDZgWfQqahFQvjcah
         8+uOmN3KPJTOaHykuH/ukocMvBn6T6onya4dqMd+j6S0fEbMsRV/ueqtMisoi/pVv0GO
         L4MAxCNRvSET2DushU1riSavfPxvwAK0wTG3+6gyry+orbIKTfoCbz4U1XpltI3HF4pH
         QSh3hEUq0MAet+/amXLmgtW5sWJwiTX7xgpXQ66pJ2nQo1Jboef2176ADguDqSdIS3fm
         kngweNd89yHKRrmvAfpcykoZeM1PGurJatZvg4IQnfx9YZaZRJ+z5iVfD1saQ5pZvVLc
         w6qA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796114461; x=1796719261; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VqZ6Eo6nkmEWd0JGw6z9+IbsxqruTDkvf8emT9cKaFE=;
        b=QlYTI8SzEwlbpccL8I2JyGyfL+Qjbe1wmkHQbmi6UyiJOfSLAJb8n/O3u9q9CQeyOC
         zGGU9aYUJDzu6HHxbBpfOXN0impFBrYj79fgSNHtTLMfjFZro5OyK9E+0bkpgLuRtqLS
         DBwz4GVGfApPZyRuPHZ5F5umkwcwmwQpqiOuy5fXmoWoz0tqMBWY7+5j4cM1aS5+yCgz
         +ZFOZylwE43Sk+klxvE0Y+I6TCinbMyCetvFo45qZAw1YlzReetMel3OiwNsMARiKRa6
         gF7H059ptioZoLFWBMAVV07MOUya3gVPbmU1DoC4u7eVJN6upkh/vQCs1Bs/XDx5g2vX
         zCTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796114461; x=1796719261;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VqZ6Eo6nkmEWd0JGw6z9+IbsxqruTDkvf8emT9cKaFE=;
        b=TKZM+CB1U8ONfHwMCvCV+P75g84AfWBXUdHar7mcJHY9Q5xfqAGrf03KPKCZ8kobV5
         caR630OtB2VAtbbriEdSdWV9msceiTuvJFOmp9X/gE02FTA6NqTYPpIoEjYoF7jFDB2u
         hbgu0OpJtOZHGOQfkNhtPcqcccThIpQEA/qeehiS59vLxpOI+0F9Ih2bsfWE7ZzVy8Jz
         aOD3X0x1OrA4IZJPQirw7FO2b7OhS6JJ3B+PQI+rYgK51pGwTuJ07e6lxRYVtSQsto7h
         s5Eq1qCL5oJBTexi7MzA2LU0UIEgYyJ2InhnKS7LgmaR/FUCc2rdCPpResSKAqMxfZL8
         4X4A==
X-Forwarded-Encrypted: i=1; AL+hErEWfssDxwhhRFqjPtk7qKuIDx7/6DOQ1Ep8A8DfAly4cwWaRL9QkH08sKjiTMLbYEFaisPMoPsqrbI=@vger.kernel.org
X-Gm-Message-State: APuU4Z9SWQwdVzFI35vpp/3ZWHxN6JxTnGxbuDjodNEtGEEf5R3tgcSP
	OhdIdo5Yw/Z7gZtx4+5y5icHTb8xEYAbXyTvdhDAZ4KnK3zqevGQf+zzwGtvM7y7ihRvkdgZLCT
	kMpieHbiJ4MlUr6BisZqgqrAuTV+ack48zj//HQGtSsv8p79WG8yYO2sxa7D3sKCynkvnrUlfYO
	N+PjjneTZ4NKpp9Ib5uWxYns7JNTNbpxJTa2blPQ==
X-Gm-Gg: AZFdTZc2oe1vOE2zG7w2QcvRlfS1it8yuX7w7SAd2MNLPCelpRXmPNK78wnKaqH0J9J
	r6TWsgUQleBgZQKi2QzgN4lq1pJujjqLNeRb2E8C4zoUXWqHkHfusES5yhfTfNbgvYrYJHQypN8
	Cw1T+ftM02wKssusuXKlmfnEOP4htsryl0xwlkHUECffsZSPH3Sn0h7Wf+AA==
X-Received: by 2002:a17:90b:3891:b0:3b4:127a:2bc2 with SMTP id 98e67ed59e1d1-3b41c8d9bfamr36103787a91.14.1796114460436;
        Tue, 01 Dec 2026 00:41:00 -0800 (PST)
X-Received: by 2002:a17:90b:3891:b0:3b4:127a:2bc2 with SMTP id
 98e67ed59e1d1-3b41c8d9bfamr36103757a91.14.1796114459876; Tue, 01 Dec 2026
 00:40:59 -0800 (PST)
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <1789975099-157594-1-git-send-email-shawn.lin@rock-chips.com>
 <CAPx+jO8UC-6be9-24eXgWdrFnm047niARcNR2CaOjm0jP_CEHQ@mail.gmail.com> <dcbf502a-6e2d-4ce3-83b2-67bc87e9a65f@linux.dev>
In-Reply-To: <dcbf502a-6e2d-4ce3-83b2-67bc87e9a65f@linux.dev>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 09:40:48 +0100
X-Gm-Features: Aa3M54pYmZ6Jt1P_UyqG1MwKNL18aqc4gd7FeuyMdzXLZ6a5c1qluxTscyIP5wA
Message-ID: <CAPx+jO_Q_T2pZfA71AySiNExvzi8XDvP+6ocioRA4=E7fdOx7w@mail.gmail.com>
Subject: Re: [PATCH v2 0/3] Add SDIO userspace passthrough support
To: Shawn Lin <shawn.lin@linux.dev>
Cc: Ulf Hansson <ulfh@kernel.org>, linux-mmc@vger.kernel.org,
        linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAzNCBTYWx0ZWRfX3J5Dyoq5fOlY
 6iScdXqbTKIinhPeA0hblwMntYRQ0SPs+CIVBhiMdF0hemVwIxbuNS7TniOK8bL0gXFlVsa/igL
 HcY2L+2hhx4hjosfZ3PjxfjVClkMKY6a2PuGeO9TfsZmpuz4welemdGdRHDDJv1ipI/9B5jHrb1
 cPvJroUYt/7MxrdNSYuMrRNZPV/IxFe+hD/mnlrqaC8LduNq3ST7NuFXyvm1v0avoYE27gvRmNq
 ihsGbs8YG8ud6EsvZGIRKUgF2U51uD9ZKzvvuSQua9SW4zxJ3Cq18WcBQdgotDZ6vjA8k2Pqn9h
 uouMHCLO/rGqbtzIULFaALIs9Puoqzi2Lwh8Y2sUDAM90qD1lVoYRbor5id0Z5mbZa0pWNEiPg5
 fVQ9rl/pwH+ZHZKJ/3QMIm4Qm/fD/I1Iuj1aU+X3k+Sdc030guWc9p8VgO0il+jjvjWOMGnz6WK
 lvpNQEPnDXW1wFVQ9CQ==
X-Authority-Analysis: v=2.4 cv=JoBkP84C c=1 sm=1 tr=0 ts=6b0e881d cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=gowsoOTTUOVcmtlkKump:22 a=s8YR1HE3AAAA:8 a=laXslqa8I_zIrI-jFoQA:9
 a=QEXdDO2ut3YA:10 a=rl5im9kqc5Lf4LNbBjHf:22 a=jGH_LyMDp9YhSvY-UuyI:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAzNCBTYWx0ZWRfX4buhmocTbYZq
 lbXQcY1P2+l2dI+Lm7gV6wB6ybA9Q33F3edCChSwgZIp92PJp8FzKZ3apTcSfUr9aKPe6ZbMemB
 Vi6cW8Rp2iN9qxFe3Xw9o0BlWc8xF4c=
X-Proofpoint-GUID: OHG5ZjFPHFuUgjE79d6rPqB-mNvb5fx4
X-Proofpoint-ORIG-GUID: OHG5ZjFPHFuUgjE79d6rPqB-mNvb5fx4
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 clxscore=1015
 phishscore=0 suspectscore=0 spamscore=0 bulkscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010034

On Tue, Dec 1, 2026 at 7:36=E2=80=AFAM Shawn Lin <shawn.lin@linux.dev> wrot=
e:
>
> =E5=9C=A8 2026/11/26 =E6=98=9F=E6=9C=9F=E5=9B=9B 23:50, Ulf Hansson =E5=
=86=99=E9=81=93:
> > On Mon, Sep 21, 2026 at 9:18=E2=80=AFAM Shawn Lin <shawn.lin@rock-chips=
.com> wrote:
> >>
> >>
> >> SDIO cards are normally driven by function drivers (brcmfmac,
> >> mwifiex, rtw88_8723bs, ...), but bring-up, debugging and factory
> >> test frequently need to poke the SDIO register space directly:
> >> CCCR/FBR in function 0, or vendor registers before any function
> >> driver is bound, and some deployments, notably lightweight IoT
> >> boards, want to handle the SDIO function entirely from userspace.
> >> Today the only way is to write a tiny kernel driver per device.
> >
> > My sincere apologies for the huge delay in reviewing this.
> >
> > I am simply not convinced that it's a good idea to allow SDIO function
> > drivers to be implemented in user space. My concern doesn't only cover
> > various new use cases this would introduce, but also about bringing
> > another ABI to the MMC/SD/SDIO subsystem. And to me, it looks like for
> > no good reason.
> >
> > However, in regards to debugging, bringup and similar, yes, we may
> > have some pieces missing. To address these problems, I would rather
> > suggest that we look for in-kernel solutions and if it turns out that
> > we need some new SDIO helpers, I am certainly open to discuss them.
> >
>
> No worries at all, and thanks for taking the time to look at this.
> I understand your concern, let me go through the series again and see if
> any of the debugging /bringup helpers can be extracted as small in-
> kernel improvements.

Sounds great, thanks!

>
> BTW, I'd also appreciate it if you could take a look at patch 3.
> I think it stands on its own and could be separated from the rest of
> the series. If you'd rather I resend it as a standalone patch, just
> let me know.

Please re-submit it separately, it will potentially allow more people
to join the discussion/review of it.

Kind regards
Uffe
