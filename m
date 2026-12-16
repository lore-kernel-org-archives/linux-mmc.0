Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441428;
	b=R/IqLW4yXIbT68+BbCG+DNa/bgTCQmml4YK6X637TFrMytxNYFHb6LXArgcpgYTE/nkt
	 ckIacIbNvxUCrnOCJIp/VC7bdor/hEPxysxhtLzzGOfUjIEtJKqEVcHDpbzba8c58+4xc
	 Oximv6lcJ5Eu7+e1ngxmFBJYplFYbp/Xvg/LjEJgTTLFg95C72vOnb0kXCg8YXeY2w4ki
	 3cMAcnyIR7MVp9LfZeDWB5gVUlEvd0OPIX+V+LdLW8qWyvEa/YDvlHhdPHLZGdQKfzCt8
	 vXLKc1vX+Bh2Bf1YGLSnYt46OcUnHUNJI+zhtfdr9o5pzoMjGPKMMMGegkLC8dpoiPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441428;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=y1OQl30QjRCDtd2DxcdFZuf9EG6/pQR+XgDo3pLvPXE=;
	b=Niphydx/+xOEjPkZCrYilAoUh++1uYNKiUp6qYJElQL8aZfvy6tvywed6YJp6vQ0C/WK
	 +M0RnwqBhPPXaq6trFGousN8Vv328p2PG8k3YlD6mn4bN9wsc+CTJdiEB4F75E5fkJx8z
	 +rBqiWIDUfAqAk1vYrU67q2oozihxfcNeQPv7O0igZ0HYdQrPkxsdevyxrcc2aLEbFwM/
	 8JlUUgWShqCfQ1Tklp4SX7j83VCVpnl5Ba1DPTt8iSa968afqgxamhUn/viIwYGPyknJJ
	 i1G1ZIjutZW3YQuLoxNTsM6AcpN1M7+zDrMVvb8TUdBN/HiSIamsPmj3KhPhTpxxcCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ix95rwiP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=U1sgvw5J;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C4F1606A324
	for <linux-mmc@vger.kernel.org>; Wed, 16 Dec 2026 17:17:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C4F1606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ix95rwiP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=U1sgvw5J
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGFp5iF660696
	for <linux-mmc@vger.kernel.org>; Wed, 16 Dec 2026 17:17:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	y1OQl30QjRCDtd2DxcdFZuf9EG6/pQR+XgDo3pLvPXE=; b=Ix95rwiPjDrCgpTh
	b5aowUQAgeOU7LJPToIc8MHNHtQsKXQbOys3i69yYqiAaQiumhPJ1GKQqAYDtw1o
	ukH2TNZO9S6eCE7RUVbg8fE3I8E5g+5z5m2kUeHnPzLyGHRMJhVNyAyqP0XQlXWG
	h3ZssFlmNZvz9BdFB/X0nQThpVt4lAp285NLViZR+GU/N5W76xa5Yg1GsmMUfjU5
	8fKuPfZNAg/eKdGgh0Quc465TfWb+Kt+wBARW0fGt1vynPB/Wtsr7/2ZAiSytcjN
	eXyMQqQM2POzQ46Ikzft44LLkMsbzaNyqJi1SBEYjCocX4bXOvRRBR9UoTba1mc2
	A1mjVQ==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkhcs3ug4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mmc@vger.kernel.org>; Wed, 16 Dec 2026 17:17:07 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b9511fb4efso980996a91.0
        for <linux-mmc@vger.kernel.org>; Wed, 16 Dec 2026 09:17:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797441426; x=1798046226; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y1OQl30QjRCDtd2DxcdFZuf9EG6/pQR+XgDo3pLvPXE=;
        b=U1sgvw5J24Jq78kih4F/DlXzoV1IjimUWShSu2WpsQAmL7kbSZQdlIQz1+qU/mzktm
         5Zv96Q/kVtFHJ+fugGvfYub1EbbNWc6OOvVRWMuVnJ7ojbFdoP1BmEfcXM8sv1BDyRdj
         LnQqwcWvFiVGBr3EM3Am+pvlFh20+iKGeEu8qJ01ouD54ZC/JW8ELgpLm4GWr6IU8NMT
         RtM242yet/4hEzVl32do5M6dy29ZNW/LhKaOlsbRTgWfdynxi3ExPFuGJ0uQv3kXMVPn
         8phDlAmnuckyHqWROPWupmNdv04oHK5YwvKtW1+6gK9VWD6nHuDvWQ1FJHJs+CjHwRw7
         wE0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797441426; x=1798046226;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y1OQl30QjRCDtd2DxcdFZuf9EG6/pQR+XgDo3pLvPXE=;
        b=oqXlRJeSTEjboBmMvJcRNH4raWSI+1kjdqnD9uziwmWvv4zqvs+cdniNzdWCXIaTUk
         7Y7vKjXhXSwn3uHOTCrwJsXL95i5SV3hmV2TzRh6DsCvnRw8tyPAr5KUZ9nh3+lHBjj6
         hLMzQ2xQ7gkAh/+U/UNeJ96eZoAWdXzek3adCSVl5fNfRXZvgkxcBBjE0M5l8Fwvkiex
         /aRjF3G3y210fYnRg/0SjMsGk0g8QvMHx820fS97NOSFuBEz4VMplhz5mLR90UlvuFnH
         V/BDH/OclevagLJYbkSThkPfAza4zQKZk0CJN+D4EoxsJ6JciCdykDBsDI1wKn7j+UQH
         /HBw==
X-Forwarded-Encrypted: i=1; AL+hErFF5X2ojTPZmC42kpI7GBOPgsRHt0cM48/UChtC86nKPwkXm2N2AkFj8ChrWwzGqs55UCOWr/wpDKw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHvP6D1SGWA6s8i/n21msIRpCMwq/fLQ5a4ZunLOQiaRwREukbQ
	MdpKlBl5ufSfLsjQUy782oKEuNorwp8n1ob2u+nHjZKn6Yk36gFoxLH28ukhXGlexLtFvFaYkT1
	kTKFbGVuQZ3YeYriYHKnaheOnfDaMllzCpG4t0U5vix6CVYG+MqShyl2f43K7cUnE8I6WSSE=
X-Gm-Gg: AZFdTZcrm12GPgUUivj+6DA40fe5AppCSy5y3+7XA795Vp/Ioh0J/CYm8iGClFNjZ7j
	AvMm+05FL1kPFAG/3301BWjozVbzr+8pw44m7OOU6hWpGvuuc9lLsqbhwGsTLgFZ5bSaVesbZk7
	xPzCIBoz2DldqU49zcKFYgchaEIt1LKM4tuoJpY9/7ZrAFVD1LqoWb2bayhkZWC32oRTHgD4CAU
	DjhM86hE0ugeOnN21M5pEs37LJRpYIOSEaEpprvktqjrZSYHSNp46CzKz/f41pmikU8P8jlqFMO
	n9PEEfRL5l2aULCWfehUT9AZTbWy2ya4Jv/++EbGqDoqMszo7H/UmjJaVN0bZw1RR2Tn7C0vC5f
	vDRGlMBZRVMbbGB3l0IO3GEBiOsy5jdWtQYT6tc9GaZaiJachC6aYmFmeQ2zxLXjVkVorQQLZRi
	v0lmX+EJWt/FKiInV7tg==
X-Received: by 2002:a17:90b:3c84:b0:3b0:9a0d:b825 with SMTP id 98e67ed59e1d1-3b94ca261c2mr2779774a91.45.1797441426331;
        Wed, 16 Dec 2026 09:17:06 -0800 (PST)
X-Received: by 2002:a17:90b:3c84:b0:3b0:9a0d:b825 with SMTP id 98e67ed59e1d1-3b94ca261c2mr2779740a91.45.1797441425745;
        Wed, 16 Dec 2026 09:17:05 -0800 (PST)
Received: from hu-kuldsing-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351ee680sm11806311a91.9.2026.12.16.09.16.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:17:05 -0800 (PST)
From: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 22:46:12 +0530
Subject: [PATCH v4 4/7] mmc: sdhci-msm: Unwind resources when ICE resume
 fails
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-qcom_ice_pm_enable-v4-4-2c5ffbbcb1a0@oss.qualcomm.com>
References: <20261216-qcom_ice_pm_enable-v4-0-2c5ffbbcb1a0@oss.qualcomm.com>
In-Reply-To: <20261216-qcom_ice_pm_enable-v4-0-2c5ffbbcb1a0@oss.qualcomm.com>
To: Abel Vesa <abelvesa@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Harshal Dev <harshal.dev@oss.qualcomm.com>,
        Eric Biggers <ebiggers@google.com>,
        "Martin K. Petersen" <mkp@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>, Ulf Hansson <ulfh@kernel.org>,
        Adrian Hunter <adrian.hunter@intel.com>,
        Satya Tangirala <satyat@google.com>,
        "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
        Avri Altman <avri.altman@sandisk.com>,
        Anjana Hari <anjana.hari@oss.qualcomm.com>,
        Shazad Hussain <shazad.hussain@oss.qualcomm.com>,
        Ram Kumar Dwivedi <ram.dwivedi@oss.qualcomm.com>
Cc: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-crypto@vger.kernel.org,
        linux-mmc@vger.kernel.org, linux-scsi@vger.kernel.org,
        stable@vger.kernel.org
X-Mailer: b4 0.15.2
X-Authority-Analysis: v=2.4 cv=Y55tIReN c=1 sm=1 tr=0 ts=6b22c793 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=YQgLZjDbzEmy5HfURNkA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-ORIG-GUID: fnWKmt_kQ6EbQLLC52UFga6NiZsMiBtt
X-Proofpoint-GUID: fnWKmt_kQ6EbQLLC52UFga6NiZsMiBtt
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2OCBTYWx0ZWRfX/J1mV96bgqp+
 SMZlRInvnFVzD9WGiNTKW9r9WLEWx+wPiI8P8LhC0x7P0Fz1nft7mU/HbizDmDhS5uAs/KBDltf
 TCxsWW2d3OmF/9bHPKaecgnhIbUX8Fk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2OCBTYWx0ZWRfX4Izi4vlD7e86
 KcnD1eUupNCGATuf6cGIl03RwT6V0P6Vds8bXt/uW3zZP2oIV98a399n5sxNvFmQv7zTK8iEZ8E
 rVHtiUG0ewazvnAy/8+j4ap5EUe00uXDc+xMy2KiYoj+ZxYWRQpJSiZj6AJWwijnQoF0NfaLXIj
 BEwPHRFRJw0C/ozZNDL6D+K79V/2Fc5GfIxcMQLdRbojx3cf7ZWM8IJb1Idldigpb3wNA0nDUNm
 6SgVhKwuT9y2/Xuy86hqxOBVQUKAmDUlGgiW48DnkeTGDAEJKiBKFWGVJ53rhV9SqF8D4smV3Fg
 0mUVFsITi8KmofKoWtCKNeNS6DhVlxc5fyJGBHhCMNRHtezLdY2YXrhC1UY0Lhwagtb7cCFtI7d
 dtL8yrCXorqEv220tmn50LXEVgIIJY/qrc4jt7OHxq/0LD80SP1g0VEC5hmmuIBw8xyLXlYYfqm
 Agy8L0kSscsa7GHzRCw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 malwarescore=0 suspectscore=0 spamscore=0
 impostorscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160068

sdhci-msm runtime resume enables the bulk clocks and increase clocks
performance vote before resuming ICE. If ICE resume fails, the callback
returns with both resources held while the controller remains runtime
suspended.

Drop the performance vote and disable the bulk clocks on this error path
so that a failed resume does not retain clocks or performance votes.

Fixes: c93767cf64eb ("mmc: sdhci-msm: add Inline Crypto Engine support")
Cc: stable@vger.kernel.org
Signed-off-by: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
---
 drivers/mmc/host/sdhci-msm.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/mmc/host/sdhci-msm.c b/drivers/mmc/host/sdhci-msm.c
index d4957d41760b..2ad9212c6125 100644
--- a/drivers/mmc/host/sdhci-msm.c
+++ b/drivers/mmc/host/sdhci-msm.c
@@ -2978,19 +2978,26 @@ static int sdhci_msm_runtime_resume(struct device *dev)
 	if (msm_host->restore_dll_config && msm_host->clk_rate) {
 		ret = sdhci_msm_restore_sdr_dll_config(host);
 		if (ret)
-			return ret;
+			goto disable_clks;
 	}
 
 	dev_pm_opp_set_rate(dev, msm_host->clk_rate);
 
 	ret = sdhci_msm_ice_resume(msm_host);
 	if (ret)
-		return ret;
+		goto disable_opp;
 
 	spin_lock_irqsave(&host->lock, flags);
 	host->runtime_suspended = false;
 	spin_unlock_irqrestore(&host->lock, flags);
 
+	return 0;
+
+disable_opp:
+	dev_pm_opp_set_rate(dev, 0);
+disable_clks:
+	clk_bulk_disable_unprepare(ARRAY_SIZE(msm_host->bulk_clks),
+				   msm_host->bulk_clks);
 	return ret;
 }
 

-- 
2.34.1

