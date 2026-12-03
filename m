Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796300580;
	b=f+U9YPgVJ6dvkq322azP+ZNCbLtEkAapzLhGm2d4Cgy32Q1d5NPjQmHHV6/UJ9721w3m
	 q7g7txiQ4rSafSLCVOeVkLIsxhbRFnTiGjBETC+YxPBET49C0Ehf7nH+I/F1KkY3b/3+y
	 FvFouIpHs4Xrrsvc6FwGR1nGP0KSF7VID/IckZ/rT+2riWl6Et9FB4KKDEW+XMj4jwOyO
	 u2XsZ+ch3227iPj30241vkosLthyRwmFGg8IRwNrQ3sOXgXYL6NWCMOaube3g7RwdUNhH
	 WNE4+q7nHcvh461wEZAQl7luKOFAsxj1crRyyWvgfx44Bka7Vdgn1V4KhDAn9WNUqBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796300580;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=byaBp7zhCq7aFaaQO+0pRr42QKT6tzKNOM1Q4ztF5Hs=;
	b=ZCaIY7TEMke+6gaSH6jNh2bGo1gZvtOKDV62spIa9PF5JdyXSo6A3Xtxt7rvst552H1F
	 167DbHjQv5k8r3Pn0pI7cqsUH/f2674/F2qr/jTGE0e3XtuKTRhL99NtYTnI17eyy9zWf
	 tI2G6/sOOPurBzr6vPKYTdzeA1jsUiRGkP4W960U4mMZOaAaqaZaFW2h40nPK16RF4Gz8
	 SKr8jQgJIFkHxzrpVAr5/5hRnIVkuIcg6W4BheTRgiWug9THkm0TX+DSX44mlZFe/xPAH
	 XHyhWbLoFvINMy84EdhT8D+SWE8D6NL5w+DtZthTHU8Gwqdz56uEmjvlGzylD1PsspA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="FpX/+Er/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SbQEmrpx;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A634D606A32D
	for <linux-mmc@vger.kernel.org>; Thu,  3 Dec 2026 12:22:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A634D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FpX/+Er/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SbQEmrpx
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AG7QN1873640
	for <linux-mmc@vger.kernel.org>; Thu, 3 Dec 2026 12:22:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	byaBp7zhCq7aFaaQO+0pRr42QKT6tzKNOM1Q4ztF5Hs=; b=FpX/+Er/wWIPi11A
	3KIYLfErUKZeuvIsULYkfaoL8Xuc3AlB2K7tq/68jbZEC4PMX/yB4ss6G7pPJGTk
	1178CtrPdEciPxVzPwAXApFnl0PfXQNqgoOt+/M2MBgCQXVYdkg9aVQYzM2hOWVC
	89uOjyMHH+gBwdNE3RXcMsUKLhCX7X6tluxtjIRIfRAfTGwqrLyCTKrKhMEj8QDW
	81XkBnVrV3dYEY0D1oMVEXIxvrXm93jZTB7x6PA9YTZoqYY6QZm7UWv585RKirbA
	D7tUh0P20J3QdYT2WF+Z2fPsAfFCyjR8n54jD29kjFPBhT4+SBe84gTv1ORp4xrf
	1SFAxw==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb3f29dnu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mmc@vger.kernel.org>; Thu, 03 Dec 2026 12:22:57 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b5a5c05993so2872688a91.3
        for <linux-mmc@vger.kernel.org>; Thu, 03 Dec 2026 04:22:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796300577; x=1796905377; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=byaBp7zhCq7aFaaQO+0pRr42QKT6tzKNOM1Q4ztF5Hs=;
        b=SbQEmrpxfMfS9AjBhJlttwCBPq0R7d4sMx++ZP9mrEqa8VLG6mUKB0/KxX7hxY1sis
         t7Iig2D0gcKAvoCQ9U7zY+PVueaiW5aFyF+fvpJ7E1Md35tTZ68cItgke7fZOs0nIQim
         D3ykeh/4kj4kgOYDgk3yY/BXfsjWmlVpUlea/n4O6J941TdZL3D5yY4Pd/hhNIYJk2Ij
         CrRwcJVsRI7T8FvfJRXvoxB5hO+pUnrW/kbWl5inS4XUd4SS2hG+ZtIcoKsa4hV9BVdW
         8iYxfHgNT7Z1zBAvQW9cIbH3yIKpMoNj/+Sa9Ll8ATQzjt7IOEeLnSxRJMtCU/hwKd2B
         N8wg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796300577; x=1796905377;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=byaBp7zhCq7aFaaQO+0pRr42QKT6tzKNOM1Q4ztF5Hs=;
        b=w6ZTYh9IngGbJGz9Z0QtduorxzaAhr770h41ckMiZ52cjk+UmPoM9otaNGG1uQQZLC
         gxOQ9vhJ7YqPnYOdj54lRgWirkCmepXM5ta4lkkeG9FAYoTbx7VnUW8f1+y9mfWDyFWA
         GHMzT+7yBDtb8QiRRT481Rr8iGEDu5tK5G6lD3bPSzbTjqRktbVDXhyiRhbK99Jts5XD
         DOmlkJiZFiSZ4RuP4GbQRYqag5H4cK2VTK/MXRErkFogOiWf/mEAtafGfStwS9+IsoKQ
         uY1EABLpgBrZHOsgm7WVqg2QLrJ+2WspFkGP46536Zj44sN49uCeYEVAO7uGeSdvd2Dy
         rTIA==
X-Forwarded-Encrypted: i=1; AL+hErHbEHM76UdFV/sDO8FyiP4Fv6zCXBQEQ4MAwqhACQvN4K0KJt8zB5NZ3f+TLORqT/bMfLc2bI0b9ww=@vger.kernel.org
X-Gm-Message-State: APuU4Z8FK1o2DSUuF+KiooboszfPNruecMvRRAeTgxDf9xLl0apJ5gey
	9MERAfeeUvJi8iQaRnMxDrBb0rznFv7q/NBwzbuwDueYBD6op78DmtGwaor3SYqv8KLnkw/gS23
	f5/iACN0DQ+cnpX9j2ofNhFzBTDR4qMbovi/q/D1i3o+ZpbU82rizzQUf20J/jokcs3qSgGQ=
X-Gm-Gg: AZFdTZcIyi6KGmOaPgdxUWjtLldyD6WGV5cN4XTYz12W3Pbu5opyz/IPBvJ3F3CjoxD
	Bx8r+0Po6qVQkDjXqpy9fLa+yTA7oXTXQb6Z8zarQ0PxSzgb8lPF+HFdDDvmEFx4ufR89kgojqA
	DdJfCTltVdNWS1mSDdtJLMZKlKhG2mRHMmvgcw10xhe+LGJolXS8h7XcHRNPnPo8UbRiA6aLXeF
	khKFtukWzcYN1B1g5r6oJGoPvuot38XSnsiJHTirdSKHXg0Po9VUuvMBfcQb/QMZLyDyfPCAbFN
	DCdfQU2Q4DsK2aW5rDt7SQGEgmcYflXOXYZtjaSDX/x/ozGFWjSsyk0VIRfd/JucEC96ZsogyVo
	kzh8rJ7Ou3TOdl/+Oi+VTnt8XpVorGQOnDdwXiULSekTjrViMIRBOyvuMDtP/BCMFZI5eDQKW1m
	q/diA5lA==
X-Received: by 2002:a17:90b:3148:b0:3b3:cab4:5060 with SMTP id 98e67ed59e1d1-3b41c8ffa9fmr46082630a91.17.1796300577099;
        Thu, 03 Dec 2026 04:22:57 -0800 (PST)
X-Received: by 2002:a17:90b:3148:b0:3b3:cab4:5060 with SMTP id 98e67ed59e1d1-3b41c8ffa9fmr46082592a91.17.1796300576574;
        Thu, 03 Dec 2026 04:22:56 -0800 (PST)
Received: from hu-kuldsing-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c764a033sm4320952a91.1.2026.12.03.04.22.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 04:22:56 -0800 (PST)
From: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 17:52:23 +0530
Subject: [PATCH v3 2/6] soc: qcom: ice: Wait for HWKM BIST to complete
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
Message-Id: <20261203-qcom_ice_pm_enable-v3-2-86f79ce468b5@oss.qualcomm.com>
References: <20261203-qcom_ice_pm_enable-v3-0-86f79ce468b5@oss.qualcomm.com>
In-Reply-To: <20261203-qcom_ice_pm_enable-v3-0-86f79ce468b5@oss.qualcomm.com>
To: Abel Vesa <abelvesa@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Harshal Dev <harshal.dev@oss.qualcomm.com>,
        Eric Biggers <ebiggers@google.com>, Ulf Hansson <ulfh@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        "Martin K. Petersen" <mkp@kernel.org>,
        Gaurav Kashyap <quic_gaurkash@quicinc.com>,
        Adrian Hunter <adrian.hunter@intel.com>,
        "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>
Cc: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-crypto@vger.kernel.org,
        linux-mmc@vger.kernel.org, linux-scsi@vger.kernel.org
X-Mailer: b4 0.15.2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0OSBTYWx0ZWRfXzCyNugDw86gp
 TPx5BSINB+xCfQ6htEwgKCTJ1QTcNfH0BWp9K0zVkaK0tXo91e3zXtKAehPJa/jvDaxRsMpbFKw
 vwfk1I4jZlT2HYaJYIUfv65I0ZRLrjBku52N9/Yv66w+3s6ExGEWkrVgPmLaB4ALZsCJHQprakG
 05+UvthGTnjfpONb0ajXl55cv0qhikAUTsXSUQ7ISvmsTbHpNIA/4qrM6nGDuqKS2/mBm54JXah
 s/e3WTcxqOcTySPuN3cjbo8FnuIXxN1aF40Lskgnseh0TlRcBKfQMhBoBKGO4uiSRTtrEnkkbrR
 mMwKSvbQqSmUk+3IXTF78d1qPlSyTUe+BtLvNHEdVaYpAz9REYKjHZazPSvtMrNfU2iATEm5u1a
 zAegSxeG0lyAUwDHti6VJmFIey0ZEGnsq/4BJq2i5lJ+EduGpPKC5PQPyFgpdQD+Ruw9KG+q9l6
 EXa2D6AtD7SIiBdPiLA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0OSBTYWx0ZWRfX5niIOdBUeplx
 Btp7WF7ny5gI2WgYbv+7g3W1GNVAAyvsB4YUPF7XNsR2DfDDNwFPTc/SBuZoMWOY7Yjnm/whKGt
 qMs6KU7EM2qQAVBQDjDjro4DSN/DuEw=
X-Proofpoint-ORIG-GUID: uuOGS5m2arKzve-EkljtBLFGdYZV-wWJ
X-Proofpoint-GUID: uuOGS5m2arKzve-EkljtBLFGdYZV-wWJ
X-Authority-Analysis: v=2.4 cv=QYPzLcbv c=1 sm=1 tr=0 ts=6b115f21 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=JtEK2LMLIELB5vQj_oIA:9 a=+jEqtf1s3R9VXZ0wqowq2kgwd+I=:19
 a=QEXdDO2ut3YA:10 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 phishscore=0 clxscore=1015
 impostorscore=0 malwarescore=0 adultscore=0 bulkscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030049

qcom_ice_wait_bist_status() waits for the ICE BIST to complete, but
checks the HWKM BIST status only once. The HWKM BIST may still be in
progress at that point, causing a spurious "HWKM self-test error"
message.

Use readl_poll_timeout() to wait for the expected HWKM completion status
before reporting a self-test error.

Fixes: 7cc6e0c34b21 ("scsi: soc: qcom: ice: Add HWKM support to the ICE driver")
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

