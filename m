Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441415;
	b=pIMkTn6Mzdtdf8Vmbt5O2i/1SDKPbauTsfS4HvFghywFLnkI4LHhObkmUptjf2JxS93v
	 Uk5OAzfWYQFsjlnEWZktMKcMppRtEubGpTmZVIr3wene2tH8WWJrxqpgQpgY7lPtE9O1W
	 Kwoiwu9GCJD5aSARrnITok0t81i5dFEgOliRbslMrtP7oJWB1kyLXmd4qJnlrPWRiOOEc
	 psmLoeKSUpaOyFdZ7HrDsk52kGqfmMGHOhbQRa7FA7pVsyHhKmw+YSxh8kU27XVopHM+D
	 ZNwnHEcvqIQyt5P9zzNnK3+1rFOirTfMUQsNaioaICoavemlLLisQzugVioL44QMnEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441415;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=aVqbXmvoy//zBMWo4McETxlceHd8QVKDSorzAFttWcc=;
	b=pu+jgmHzcrXNTbLXVCWWVc5/ST5kHd/u4KF+M5MXpSGiWY/cQiMcuDlqn0n1itthe5C8
	 DHXndOfAwbU9UNpPzC2pnvsPJ7bhdeTyWuguSTIECjrLWLqKRLt59anUb3vlsWbo3sIUF
	 gCZ/p/rUtSIeK3Rs+PCIQbhYjCeNnPLKOer8BID14OpClBIIB160+mM2Dot4FoehBoBhP
	 Sphmxg9eBatL6WHBOJc0gi4FuekUdI2QxXSc/YOsYx+Lt5jgmLpPLzPe1WNDfAJaeOpmp
	 dusL7YfUUB4SMHjmtjjfbjLWs+o+ECLMD3j4fFRPsk6sETwn4/h7+Z7A02o3vtrZSMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="o/PBRkAz";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="cSf7Ti/G";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88CF4606A32C
	for <linux-mmc@vger.kernel.org>; Wed, 16 Dec 2026 17:16:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88CF4606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=o/PBRkAz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cSf7Ti/G
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGFpN2a3501567
	for <linux-mmc@vger.kernel.org>; Wed, 16 Dec 2026 17:16:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	aVqbXmvoy//zBMWo4McETxlceHd8QVKDSorzAFttWcc=; b=o/PBRkAzmKD072cG
	XY8C9k9tl2npKtWAv5rLrLULM31og4qR8NQi9BZ5ECzy2E0KBNVklQ+llLG2CuDI
	JGd+7nCo15kDIftpkCejZxfbcOXUxSFpU55o2YgFY1Gh3pIUZ+R5Qs/dppFFCKwb
	C3FxBndhYHpuAmf9BLcE+178RGineG6/Y0oe/Q5ZVCpJmmKmk1SPTUwlOoN8k+MJ
	kONlTh8m0caRgvpCP4b2plk1T5KC9Jw3OXSYBlJ+4EM4aXo/Wqejc4kKxrXE58+6
	1Hy7TsKiGfvpGeKEZx5arFQHIZhilIQifM5NUhz7L58UknTr76JnD1moWgmNxVkm
	6nNdRg==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkr46j2jy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mmc@vger.kernel.org>; Wed, 16 Dec 2026 17:16:53 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b5dd3ea77eso2042700a91.0
        for <linux-mmc@vger.kernel.org>; Wed, 16 Dec 2026 09:16:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797441412; x=1798046212; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aVqbXmvoy//zBMWo4McETxlceHd8QVKDSorzAFttWcc=;
        b=cSf7Ti/GaV9cPK6aztmeWXPrOkmHYMxrBSxoXEeexqy8t9+R5WwJeDgcHT82/9+MCH
         JlOORjxgq9sdKelo68Bk5le0K/pC+ZwrSWRqFEFtClJtOBZxmTg/lr2BztQCd+F6lNMk
         MdvjiTTLdN/DyKlCXxagpXsef8Vv7ky43wjUz91OIteNvBSKqfhzguBY1vGeqewYipjS
         bWrw9SZB73cSRH/7uw/hg2nxB68eUaWxlOjagzdFlhRVdDpkhLXYZS8s0kmoyw2YR71e
         7Kkzb7aI0C+c0fmJAu25BMH5ayxXFOsZ8B187GsIFFe1W9DRRo0tq0uXkoyANmrmbR4K
         iPgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797441412; x=1798046212;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aVqbXmvoy//zBMWo4McETxlceHd8QVKDSorzAFttWcc=;
        b=FnKX4rEhQAgostFqkaK7qPrE830vRQnt+wUp1h7t1tAOuUt17FxogRYpB3IADx0Kjx
         efW4MsIhThMQtfC+iwDVCTF/MK5Ww8KUshPkPJTbyO/L3YKOb6JwIfadmAgAwLLvLVIf
         B93FjvqAnB4x+qkRbbW1q+HmDrRtQrZUGtE7jwGqsrbjGC57E5J+XVYpmB4BM4Poghuw
         m6VH52P/Si9mepGi3xZHTZHuoqXgEzVeTuAsyJGKnCIAUEOSLzzCZq2zPv2u6Gfz4rv5
         INM8sg92JxugKpCtV9HjpfcpZlQoUQtwjQMZd1ERDexk0Z01KqjCpS2ElgI6Ar3UWxfc
         Y2qA==
X-Forwarded-Encrypted: i=1; AL+hErFg35qtUaS7i0Gpu5f10JNMQr02wkLcxATqxyRQn363bhQRL9H4qBHH70VRD6bBmsQd5nunI4I99bs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHrVZmMxQKa6I35gnmpIj6g5lf4n5zr3OQiVo8hU+4eewn4tJUQ
	PW9//P+tboTZhNX9YdiLgI4NCTQsqhtuzg8aqRoR9tQcd/wT38h3RdMbySzN+ZNLSncNwheL9Di
	dGlXjIKL2OAcnxeMQeAjg3yVatp2o5fl+o5FNu6aY1Y5TmOyizhANZD3rV3NYEtlApbTnUnM=
X-Gm-Gg: AZFdTZd6EsryvL9OnoU6AIZAXfgGvnusOZD9KMhs+O7AZKG3Ec0OJV/V+T1/163ZE4P
	8WMmfyPlBp4HXBr46BaY6uIblGjLp4Xs9t/73gQsXq+NzUaK5uobASco8WVf5afFmQjoUC6hPrc
	D28/5Gpqjv99dQUVhbb/trzJ9w/RaxAEjnZwBNAsYJzn7yEQvievKKSa0Rz3xgAmmRqGa51WLTW
	lHBaIYwG1Rcjw8yUXQeOytPY4bY55pyTQQV0uoVeCzSog78pgFFvBt4Fq9y+xhh+65dzLuv5dwr
	QZZziL8Vx2slFst7E0kj7grK0Fzd6Q2jawXycwFQAbVxdikdOg3Gw5dQhsPx0nyu/TKj85KbZyH
	Yv7bUY+kdeliJYaJL6bbcINoapPbtoBK+RAVmBCzDYFKPX7fba0R915oc7HPD9IysB80LMVEPVy
	H5Hpar1T/Awl5eLw+1Zw==
X-Received: by 2002:a17:90b:39cf:b0:3b8:6d65:d43b with SMTP id 98e67ed59e1d1-3b94604b302mr2688934a91.50.1797441412147;
        Wed, 16 Dec 2026 09:16:52 -0800 (PST)
X-Received: by 2002:a17:90b:39cf:b0:3b8:6d65:d43b with SMTP id 98e67ed59e1d1-3b94604b302mr2688895a91.50.1797441411627;
        Wed, 16 Dec 2026 09:16:51 -0800 (PST)
Received: from hu-kuldsing-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351ee680sm11806311a91.9.2026.12.16.09.16.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:16:51 -0800 (PST)
From: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 22:46:10 +0530
Subject: [PATCH v4 2/7] soc: qcom: ice: Wait for HWKM BIST to complete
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
Message-Id: <20261216-qcom_ice_pm_enable-v4-2-2c5ffbbcb1a0@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=V4roQuni c=1 sm=1 tr=0 ts=6b22c785 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=JtEK2LMLIELB5vQj_oIA:9
 a=+jEqtf1s3R9VXZ0wqowq2kgwd+I=:19 a=QEXdDO2ut3YA:10 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-GUID: iv-RJRYw82XVX9R8UYEV5LPZG7T3iAVc
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2OCBTYWx0ZWRfXxabSfPinNVe9
 GHsLu5ZE/eMptWzpZJhzVbLpQn1GXAFDSrLs0hqEa4f9wPcnJE4pawDUnn2sqVj4xvtli+2SQFS
 K77lhvXAAfywxH1cWJqJIBsZsCDlBio=
X-Proofpoint-ORIG-GUID: iv-RJRYw82XVX9R8UYEV5LPZG7T3iAVc
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2OCBTYWx0ZWRfX0cFSnTGr2adX
 C464IYz+vP8wXOz9Ho0AVBH739h+lR1l3FMZpV+zdzMMtcyGgCmTeKQb3zQ+KY4GjSkHGdFKhO7
 hkdAjR3k9QaJPstg0QIzf09Uoj/mCktDpyCwWYFlVE+MIdLy6dN7mjg1BrNu6dzFxP9iAQ59JOX
 qamqLS5qgcvmTiOgXmRIQ5MMZerGKCh7yhT2m2qbRKqY5MJjnIU0BQWG8nqVy4Xs7b6shvACtz6
 IGIcfgYT70qYrRb19AOFCSb12o17PjtF/eeudikhfguNmG/yJfbhsOn/4Xy7NqHl8GLoWjxULaq
 rmAI+3ffXe4g14Eijn8egnwUky8umsW4TFHFg0/9MS0BeIt29PkLUKRRMX5vhMY8iVMC1UOrpVy
 C+T645oatariLnxp8mu8X6coIgmsVCTS2+wUwBNk4cngSyK5ZSPdIAs1bExwlz7EF+N/URS6X2N
 XUz/xKMsrEeYbt+0zyA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 phishscore=0 lowpriorityscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160068

qcom_ice_wait_bist_status() waits for the ICE BIST to complete, but
checks the HWKM BIST status only once. The HWKM BIST may still be in
progress at that point, causing a spurious "HWKM self-test error"
message.

Use readl_poll_timeout() to wait for the expected HWKM completion status
before reporting a self-test error.

Fixes: 7cc6e0c34b21 ("scsi: soc: qcom: ice: Add HWKM support to the ICE driver")
Cc: stable@vger.kernel.org
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
---
 drivers/soc/qcom/ice.c | 22 ++++++++++++++--------
 1 file changed, 14 insertions(+), 8 deletions(-)

diff --git a/drivers/soc/qcom/ice.c b/drivers/soc/qcom/ice.c
index 65114fd76f77..50211e428a0b 100644
--- a/drivers/soc/qcom/ice.c
+++ b/drivers/soc/qcom/ice.c
@@ -229,6 +229,7 @@ static void qcom_ice_optimization_enable(struct qcom_ice *ice)
  */
 static int qcom_ice_wait_bist_status(struct qcom_ice *ice)
 {
+	u32 hwkm_status;
 	u32 regval;
 	int err;
 
@@ -240,19 +241,24 @@ static int qcom_ice_wait_bist_status(struct qcom_ice *ice)
 		return err;
 	}
 
-	if (ice->use_hwkm &&
-	    qcom_ice_readl(ice, QCOM_ICE_REG_HWKM_TZ_KM_STATUS) !=
-	    (QCOM_ICE_HWKM_KT_CLEAR_DONE |
-	     QCOM_ICE_HWKM_BOOT_CMD_LIST0_DONE |
-	     QCOM_ICE_HWKM_BOOT_CMD_LIST1_DONE |
-	     QCOM_ICE_HWKM_CRYPTO_BIST_DONE(ice->hwkm_version) |
-	     QCOM_ICE_HWKM_BIST_DONE(ice->hwkm_version))) {
-		dev_err(ice->dev, "HWKM self-test error!\n");
+	if (!ice->use_hwkm)
+		return 0;
+
+	hwkm_status = QCOM_ICE_HWKM_KT_CLEAR_DONE |
+		      QCOM_ICE_HWKM_BOOT_CMD_LIST0_DONE |
+		      QCOM_ICE_HWKM_BOOT_CMD_LIST1_DONE |
+		      QCOM_ICE_HWKM_CRYPTO_BIST_DONE(ice->hwkm_version) |
+		      QCOM_ICE_HWKM_BIST_DONE(ice->hwkm_version);
+	err = readl_poll_timeout(ice->base + QCOM_ICE_REG_HWKM_TZ_KM_STATUS,
+				 regval, regval == hwkm_status, 50, 5000);
+	if (err) {
+		dev_err(ice->dev, "HWKM self-test error, status=0x%x\n", regval);
 		/*
 		 * Too late to revoke use_hwkm here, as it was already
 		 * propagated up the stack into the crypto capabilities.
 		 */
 	}
+
 	return 0;
 }
 

-- 
2.34.1

