Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796055323;
	b=e80+SEeOT46j1U00HWY4akgdH7780zc8IEj+EmCI9rj+oyK8Kq0WGxnqCuFz28U8jBDO
	 8UYBYym38o6LKerjrzkfkutDLJ6hBx+j1jH/LY7kAiRs3c61lxRStpFENOUfW2s2SVBfD
	 ZwoamGhApLeDH57C46QoUotpkeUxO1DFUjL7k9o5U5BpCXWUBo1pZOtjaTWEMp3zhIOB8
	 g7k92aPe0hTuTxngMbLx6d7aT+kpBCfv5noxmjhA7rElqEghHCOwau7+Zt/jjQncySj0x
	 4/3AKSr89EyuDtHAO4sJuAbm3Uda2JESd5M9YuEzTJkit4r74YTskWs6kUPnRIllpnA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796055323;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=F3YI9k+WEb4iHyr+uDdx/Xe7sIwJx2m78dBtf+92Vjo=;
	b=JlJRGJUZg98NvXU+WivuXPcAJpk2Z+8YWhwfS4oBnOSMx4fVoeNn/QWdxHCUbm7ajKVX
	 g6KnQVdd5JHbz49cwebLMJbUveOy/5fl9KUFZjvjEt24It8FH4y3GkwBYRyVxvbz0G+0b
	 4N1c0dZlmSmk5HbzCGSfsfv479kW8xNNFFCabXrZC1qGK2VU32qXxYfrRcMLbMeajBNnI
	 TJWMcPcG4BTIIpkGiHCljNSpbjnKEDSGWBZ4HXI56gNAO9nUHKqp+JM+xR6eapXEUAp8C
	 MwKD/rPL0RKqKvMZkHCjfPG7vBmnNGUtFOjedlFhmmlOUr32BSIY89DGnsyz/usla9w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MVfA4iMG;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AgEWBpGf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9D2D606A327
	for <linux-mmc@vger.kernel.org>; Mon, 30 Nov 2026 16:15:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9D2D606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MVfA4iMG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AgEWBpGf
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUFk6w33208999
	for <linux-mmc@vger.kernel.org>; Mon, 30 Nov 2026 16:15:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	F3YI9k+WEb4iHyr+uDdx/Xe7sIwJx2m78dBtf+92Vjo=; b=MVfA4iMGenLYwhAI
	DxrVVUThgDgY8kx4ba60P2wLP4hs+CU98uxXqYGbYwXJdvw4vClzdb0BRyckuJWJ
	amPKwGBf34d8qdVYHY0qqnilfCeS64Efkg71SwSuri4IENVx8lCva2NbLDfPNmhH
	l6aUIN7zMiEvs41ZEHM60njab/A+By5Yff3llFFO0U4v6woANpX2DIqfbEbmCZcR
	yH9QrZPQ5geWbQZFQT+Rfm6V26yHBQ9sUbK/v18j2m4P0+En/HVuKwz3j2y+TFyy
	QRBpGiMYlv/iWTQRCvSGudlt1FB2jHrzEIaUaY8XK5L7z14cu5WfyTICRsnc6x6/
	0uJyKg==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j96c0spje-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mmc@vger.kernel.org>; Mon, 30 Nov 2026 16:15:21 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f0329e57eeso97657935ad.3
        for <linux-mmc@vger.kernel.org>; Mon, 30 Nov 2026 08:15:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796055320; cv=none;
        d=google.com; s=arc-20260327;
        b=nuEYGB2lT5XXo687yDOIL8ggAeBLvpjVVkUyfmBXLOzDWfnTW+5uqQrGJqFoW91rrJ
         WlIisTu3Ko9uHMmjEpzyZnmrV57P2R2HdHqiKyOVRsLLF4TjJKb6xzChxsOeofoGT4re
         ImxaDnKUA5jgc+Y9l6AioNemGzCiqqaLzhEgShZjcL++UNDpiqlRCMpSDtylD0d9oTq4
         lbHNIFSuHcoTWkTlMdXK0DSxlN9Xg3kvn8ZD9GNaKwUd2CC94QhyqSAJQCYXb7n0SPUL
         zk+V3ZByDJTpBrbe7Y676NvtvWnrU9Vm2lw5d2Ishvh7v4XN0vCYGDCVRBzkKwRPJxfA
         W7+A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=F3YI9k+WEb4iHyr+uDdx/Xe7sIwJx2m78dBtf+92Vjo=;
        fh=cWxNwQ8EkW+iRTDmzqZxEduNSmN9dLod03kqmo0ye64=;
        b=sG9yGMi6nB+k2+2SrHytF7OPqyKx/XpjUtsVbN9Fiwk8Gmq8TfptuuVXw2vIs8pnEO
         5m5BxnSN6gtjs/SGLLeP/RU+NGEd3NROpz0oj58UZSgtc+GQlYfr4bRDouHxRMnWuJKD
         LDKjl6MyRrSDdIJxs/iORaOXam5Q7JjVw9WD5HRn2GPgR7WeBF5ezEET32ZWsvoIbYKN
         6CXAjjtfFHJXEe7i41lDoDiJC0LS7NZDAYHZ+pOIvjA1qR5WkSJCssX0gDNoKL27K6od
         MNkEhK7EOVbjJl2bdtKYQCGQ0Qy/Nm7Rm99ATw1fFegNw3TStJHVNVXpqnLFD6i1v7wl
         HqDA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796055320; x=1796660120; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=F3YI9k+WEb4iHyr+uDdx/Xe7sIwJx2m78dBtf+92Vjo=;
        b=AgEWBpGfUiWv2Vr+ZjjRGfQ+ePA1Sft8IA9BQtZoen0Z64DDZ84Gx9HcPU0Z/ZAU82
         d1l27MSYJISF6oFn5BpWHfDz3VfvjPnH8YmZ/g8puol4y8E01Kr2CuH4bIyqU2qA6Wh8
         URLc9UPSbF85mN8NWN3l+0vG9Cqet6Rhidxuo7EaZd/aa+peRqaEUFJor1eat3xLXApy
         vfAPq/JS4FdkBs2ORsuxOi9zqOq1Vpc75N6CZp9Aw9y1fPaSdgIuegcx3R/SPbOhcgaL
         96en1J6yqX+7TSiZEtJ9M1N2K3JaTPmkXne2pPV0hK6YnSf78E4Hr84nywKZxxPz+BxU
         CTag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796055320; x=1796660120;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=F3YI9k+WEb4iHyr+uDdx/Xe7sIwJx2m78dBtf+92Vjo=;
        b=Z710aK+vnEXgqm5obVLOikiT45+4y3lz90nq4jIIJABbCmLQ1jwvIAIgwM3JCXCyFF
         YYkKacm2LqFzq8RUIJCOUU+jk2xfeynpI+mNnTZB1KFOVaGl0A9sU5WQrww6hhwsZpLl
         SbPcQFKbij5sMB50A+lZraSVTyVdAVhEBcvxxlsICvuawi4YjsYTtE1w54US9CMIwpsj
         MIpw+/9/D2O26kGHr4IflCZs4ELg6VdVIhcJzYpOs3y7AgfMkhDi9Cf6yEzyuXsCR5TO
         B8wvu3euh87UCpEomMSWAAU2Is/uDqdbrZzRGcz7P2OK0Xejn7HNb1+zsXyYZE049mY4
         uCdw==
X-Forwarded-Encrypted: i=1; AL+hErFnKsYzc2G93Epu06oc+lYydmj+huW71sd1CEWBJie6s/V6bRn6uIfZgn+l8Zm1zLJR1rulYkL1vlo=@vger.kernel.org
X-Gm-Message-State: APuU4Z81NePlrTGwuhzlkeeArdKPIb+rBHW+Ompj5xiB14ueKdAKEZ6Y
	X2+opVHr0glrdYH3197YE70SD9LHUiNIXmUujr7DmBFp7Ft5+zold7aYu26MP0WIi3Gt/NCUYhI
	03fdWPw/1QiRplAirP6uUfz7FvJB+uj2Hc+be/odIDBCBV0MoynCeWN9QaCWGWTeJtqxunxOKHN
	QT426J/PuDyhxgMp99ROWHUgRRx9nSKv8G4pvh3Q==
X-Gm-Gg: AZFdTZfHJ+Aw3R/cVMqboW19+fPSWE3D3+UiZ8wU589eSbhViXphr4WSNFvT+bPPsTA
	OVQQU7ZHZehQPoKR0H+l+2ZftvcGnpMFyXDRsC9VZFrfZ8L8WS13cRO+nawh0OeFBvim2K+NrkX
	EuToWktsmssyTCLtSzhrb28VbDEopWldctnRaCp85E2+zQhWh8UbsGQzNQTg==
X-Received: by 2002:a17:902:fc4b:b0:2e9:4b65:369f with SMTP id d9443c01a7336-2f03f1ba464mr304186305ad.34.1796055320267;
        Mon, 30 Nov 2026 08:15:20 -0800 (PST)
X-Received: by 2002:a17:902:fc4b:b0:2e9:4b65:369f with SMTP id
 d9443c01a7336-2f03f1ba464mr304186045ad.34.1796055319654; Mon, 30 Nov 2026
 08:15:19 -0800 (PST)
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261111120759.100830-1-michael.haener@siemens.com>
In-Reply-To: <20261111120759.100830-1-michael.haener@siemens.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 17:15:07 +0100
X-Gm-Features: Aa3M54oqA1kGDrULZPRaFb3uoKvRBkouzAwAZYq6O8NARifjK1haLFkbJc27LYM
Message-ID: <CAPx+jO_KCQutNC7wj5a4ZKtqmA6BKTYhzD3_s1p7a8Q=aVKPWg@mail.gmail.com>
Subject: Re: [PATCH 0/2] mmc: speed up secure erase on ISSI IS22TF128G eMMC
To: Michael Haener <michael.haener@siemens.com>
Cc: Ulf Hansson <ulfh@kernel.org>, linux-mmc@vger.kernel.org,
        linux-kernel@vger.kernel.org, Avri Altman <avri.altman@sandisk.com>,
        Luke Wang <ziniu.wang_1@nxp.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: ox-SI_fk--BTQYHaR8ugBf4XZ72AsJx4
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2NCBTYWx0ZWRfX9T+X3825+SVQ
 odn1UDTDr8c0GFHdUjBg+jgDf1ipPckQZKhMHCR+XdPnFEEWtT826x7eJktlkjIIuzAwS4qYLRT
 MPEE6IVNc3ThJvzx8w/IPXr+QS0XZHo=
X-Authority-Analysis: v=2.4 cv=OvnaWC/t c=1 sm=1 tr=0 ts=6b0da119 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=gowsoOTTUOVcmtlkKump:22 a=a_U1oVfrAAAA:8 a=sGQeBPIyqo1rP9gAvdgA:9
 a=QEXdDO2ut3YA:10 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2NCBTYWx0ZWRfX22dKIUgmnuYO
 TT921nZX6f3w5/yhLMsTHyndSK8eTS8Us7pLoeMS2NHxPZ8Znqv14a+j1zRnqfv2xkWrqJr+hnF
 bNIAxTPkM6Sn0uKUcE49Q8Tz0Ufq8hcT/OHMAKsDW18Y2LhA8vy55ShCnvW2Uj+HLSvDC16FshU
 jQCqgY0n/ZzczXYLVMuSpjHGhlyFNd5/4Inf1w8+rb1tizGJwLQIkYRPPtaZ7bFim43VnFhkln0
 z4ZKZSCP7xoZx97vF7lULjwe+PCvzAxyRIIlgNs8huheBz/fG+/hFPXmhPNAR+BpuUg1A2Rnfb/
 hlIKcmLMKhR/J+21GUGX4CcR4bItbrlczTeVpA/qO13Ap7nCjSzEDlzOSKv+pn4Ci0at8Ekc2nA
 mjJELDyqVr+2TCcRwxmJxC9iFQDH3h79WHOGviZlcbCEW7p2SnlWgzXx2wLQiEPK4gcTsFX7JB7
 KoA16akrEUFU2Zen+qw==
X-Proofpoint-ORIG-GUID: ox-SI_fk--BTQYHaR8ugBf4XZ72AsJx4
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 malwarescore=0 clxscore=1015 suspectscore=0
 lowpriorityscore=0 adultscore=0 impostorscore=0 spamscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300064

On Wed, Nov 11, 2026 at 1:09=E2=80=AFPM Michael Haener
<michael.haener@siemens.com> wrote:
>
> Secure erasing a 33.5GiB partition on an ISSI IS22TF128G eMMC (NXP
> i.MX8, sdhci-esdhc-imx) takes 5-7 hours, because the request is split
> into roughly 10000 max_discard sized secure erase commands, each with a
> large fixed overhead.
>
> Patch 1 adds the card to MMC_QUIRK_FIXED_SECURE_ERASE_TRIM_TIME, which
> brings the same operation down to about 6 minutes. It is tagged for
> stable.
>
> Patch 2 is hardening for the quirk: with qty no longer bound by
> max_busy_timeout, the 32-bit erase timeout calculation can overflow for
> cards with large ERASE_TIMEOUT_MULT * SEC_ERASE_MULT. None of the
> currently quirked cards reach that limit (the ISSI card is at about
> half of it), so it is not tagged for stable.

Even if we don't have a card at this point that needs patch2, I think
it's better to tag them both for stable.

Otherwise we would need to keep track of this, when there is another
quirk added for another card in the future.

>
> Michael Haener (2):
>   mmc: add ISSI IS22TF128G to fixed secure erase time quirk
>   mmc: core: saturate erase timeout instead of overflowing
>
>  drivers/mmc/core/card.h   |  1 +
>  drivers/mmc/core/core.c   | 19 ++++++++++++++-----
>  drivers/mmc/core/quirks.h |  9 +++++++++
>  3 files changed, 24 insertions(+), 5 deletions(-)
>
> --
> 2.56.0
>

The above said, both patches applied for fixes and by adding a stable
for patch2, thanks!

Kind regards
Uffe
