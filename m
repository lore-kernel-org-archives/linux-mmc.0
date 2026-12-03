Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796300604;
	b=KV23iI8uZWQ23SD/QPtGTBRVIXQhLMUwkbdQEoSA9qcmEnFM5rTM0tn7MR1kgaweEYJa
	 wa8uk5iKMo9kOK8gV0gvWkFjvhAqimBOmeizZLatVPZ3cjuKlH+ZCdsthhewrgehv/7/O
	 DlToerEfPIMkFjo32AdvTqtsnhWFx0XvsNTi4di85H1Qy/lhVcUJF4ZHgS/oB3SBaWJwh
	 nOuqmJAVXxsMs7FdFzMz8N63h7OM9gksTaXFf68IbJkIXH6ojx5jlawrWX5wOBptl6QMV
	 UmPIjMuTpZvZd4VpMtR20Tuhnqcihso26X7v5ig8uRoxCpqHz/t+r/mqEnkeJBmHjsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796300604;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=9x+b9q0jhxCDG0l8Bj72sz/csNn3khDG8STh6l7aLlo=;
	b=CY5C0GawSCTRmoTM3sRUnFMKCBPDOaYFddQQcyAqhpZLHNHSxQAAkedg0EsoNOUpnPlJ
	 wMGPt6d/kq6LIksYU+C6vA6DCchl22iX3Nbgsw1ECHIPial7P/yYc2s6iDfa83Jq1BGQm
	 90SX7nKukJWv08NiCKQiyUB8o/A/Hbnxbi3Ly3khJFVmJF+0LaYzVxu7yEPA2Gt6yS9B0
	 JNqt/2v/l4Q8kuqn9vlea+4zjd0K69sur9r5lriWS/KaoDaPRgcV/qmYp1y5GBikXgRGr
	 7lsIoTBFY/fTxy5UxuPcVOKkd+ccX9ATQOAOhVJG4JS54N+kuulWQScpxNaebb705pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Qvzl9eZ1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Rmxzwz7L;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62E8F606A334
	for <linux-mmc@vger.kernel.org>; Thu,  3 Dec 2026 12:23:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62E8F606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Qvzl9eZ1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Rmxzwz7L
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AGVAd192070
	for <linux-mmc@vger.kernel.org>; Thu, 3 Dec 2026 12:23:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9x+b9q0jhxCDG0l8Bj72sz/csNn3khDG8STh6l7aLlo=; b=Qvzl9eZ1VvGmIMrV
	rzd3B9oor831s1b2G/gqatUqOKwixMQHh9BZbnZ5dT7Mg8IVnA/C8jXqfZNNAu2m
	T3bIrcFLe6e950XfHRg3kdO3AMnLWoPpxt6hOJvqhvCK3/G9lGSoWcoAeB7g1QEh
	j6JqiEwxmqotSOYoNgp5DvXloOy1nhVWb4jRLcBQNmQICHJWVajh5Kk+kdHY6n10
	ilXS1K5h8YPiI8FiCSMzJxoCtlhws+BHNEH52HvCudKh4td6N0vlsgvxFICkBh+X
	ckJzMv+ftILxnM+khDzptikDLM2AlYzx4BCOn91Fdgr3d6VKfGXUTGcGHttxTkK3
	hEPHSg==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb6cnrjgr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mmc@vger.kernel.org>; Thu, 03 Dec 2026 12:23:22 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b40b011aa4so8445387a91.0
        for <linux-mmc@vger.kernel.org>; Thu, 03 Dec 2026 04:23:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796300601; x=1796905401; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9x+b9q0jhxCDG0l8Bj72sz/csNn3khDG8STh6l7aLlo=;
        b=Rmxzwz7LRb8TsY2STUqO4uT6NZ+PWoZGTFCFySb1u/UZrWJQU1BUCf+oe2Vhda52E7
         Jx0DztJQgRCIKr3giLGRItEv7HLr3FNrV522BYSulxoQJ6fiQcuqPkdMp+vphvc2MkLh
         C36bRt7PwzmCcE+swJ8evK+ekjLqTGY1Bscf3gDAsboF+F6ZZ82yhhvie7spNj26X8y4
         raxsESxRU+g/39Dh186b+hCCmcZdeJyjnQSNNUMylVzhBFrmZgrByvW8F3DZ3B9qrdrm
         dk5FAYfEiOYtqFSOF0KECQzVEmNCk9e+GugySVEwE+PSMecuGBB+CfK3thBNztZFCYGc
         ylDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796300601; x=1796905401;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9x+b9q0jhxCDG0l8Bj72sz/csNn3khDG8STh6l7aLlo=;
        b=0yVQiHKQT0nom55BaEkohJbT/lpUE1qs0zAWWZxPvkj9JkXz8+4HMVREpElHePQhKM
         PIinbdVXL4oyrioiJB8V1WE+CImjmMSyOoTcOnnHPT5QA5k4ntSCmAG8P9VDg1eXovuB
         FMtF8s6iYK4BXpL9cWmAz9Q86a9WIHonLH8jQB2DuiS1YE2yftW+9PJTiA+6o/wMg/Os
         GySHZ9rec/IfeTrPoJMTceQdnawr4GqddCeqXYL454vBLQdiw5JzmJCV0H8UBfiJbFWd
         aQ3FC/tWDLukERZoTJXpGLqW1tTz+XwtBrU92Fv2Fl/gNCJg2pUkgO0zkIsmgNSunnwt
         +2Yw==
X-Forwarded-Encrypted: i=1; AL+hErH1VfXmx3JOgDllkQL1dUFqRmfalF4ed5+BxyEMpBa+nKyVixsSAnkt6cW5XXsTcXeFpmGooQfW5AM=@vger.kernel.org
X-Gm-Message-State: APuU4Z8LhIx81QusnMzowr7OUH1ZW/O8aP+rh8k+5/rnSFsAsvWjUwe0
	CNRdnkL2PNJGyD0uLr/PsASFY35P9tPR3hki5pWskFgQY+w3E5ox9L0wiMK8KjvjoHDLFH9AUBp
	MrlKO/rRq0blNOSloz7ZlvBwX2tApA8btEyiiyX2eEvI/FyJCBfNAAev3EnYi/VtBoVNsFms=
X-Gm-Gg: AZFdTZfWDpbBwQyiniXaS+iJOUs02cPJGJevj9IFomHuECDwEkf+idsSMLK/ETyC1ac
	wXHRYwZP5LqUXNALNYyuWgad3mGbE98IvkA20d0BMfRq8FfZnU9cqEHsS7Z/gY9zKC7+fVimss+
	ChrsBGTKPW7S4oN+tnNfAcT3j4+EzfhDNWjm7iECj6s4Hof3mYCs/qXkkibPzu5XlxNH9kw59x3
	2QX3ffkaRYpYwI0n2fhCmZenHQjli3bU7USFgp+9FM4YVyWQV6pGdf3IRb3NMmwxD6C9gsH3MNo
	lz/d4wa9Pgh7/hWQTwUW59eYmTXg/Q7wblU8VY5OZz/OGh8VqwEDPFNiffrGMkU0Yhahz5Fvox+
	rA83W+78GdwZO6IYlsrC3Y/BBIWrTlh6rkndffN8PUmklp8/SP4m+7D6/S18I5yv2RPaM8iA3Mn
	20mT6uzA==
X-Received: by 2002:a17:90a:e70c:b0:3ab:4f1:4f7e with SMTP id 98e67ed59e1d1-3b41c92a182mr46035978a91.28.1796300601416;
        Thu, 03 Dec 2026 04:23:21 -0800 (PST)
X-Received: by 2002:a17:90a:e70c:b0:3ab:4f1:4f7e with SMTP id 98e67ed59e1d1-3b41c92a182mr46035947a91.28.1796300600922;
        Thu, 03 Dec 2026 04:23:20 -0800 (PST)
Received: from hu-kuldsing-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c764a033sm4320952a91.1.2026.12.03.04.23.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 04:23:20 -0800 (PST)
From: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 17:52:27 +0530
Subject: [PATCH v3 6/6] soc: qcom: ice: Drop exported resume and suspend
 APIs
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
Message-Id: <20261203-qcom_ice_pm_enable-v3-6-86f79ce468b5@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: BhlUisyjdmkNHkaL5PIQbcfp637EPvgN
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0OSBTYWx0ZWRfX5+n2RneSjHzw
 j0EQV5pVm1cE3n3HZ2g/KnjM1esJSOM1r6IBWUn3OGgAwGhUzaCBpaRA8qilDYyJBRr8yXDwM2a
 LZUcbokq8A95pA0b7/lZQ85zUz/rWX8=
X-Authority-Analysis: v=2.4 cv=drBOmFg4 c=1 sm=1 tr=0 ts=6b115f3a cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=bm7uJUhLXrpyL1Jry5kA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0OSBTYWx0ZWRfX8I271b1mH/Rr
 LV85uhNgNIFCbiQT5BJd7OYio9L5v3TsWs4tyekPw9hOeBOs57QkoJkv0n1vNfGba4dwA9TcCCv
 u7mSmpJJWQTx4qWs+6Qfa7p6WQFHNYFOotd7vG831l6f920LEe35humJKF3TZZ4X6FPm/qoYIJ3
 4oSs+RED90t+omp6X9oXvxl9lgeJ4iY5B/HrXJHJRR3QXu/+fDyrjwL30eAdvKMtX4XhxQQhDOd
 r0X21/OJBPvzwHtuRe/QNEUbLGqzFc4vQMWHBoDEZOv3aRc0Q7WXIHv5p7VsSh6C7COp8zifTGl
 utcsG/Zk/eiizll113TbBjEE5SJr8Z1jqCUU55PJjmmk/hUZbDK1kbkUnBFAI9QQFpPYQo1APi+
 A0N8p6M1us811ubUv+9PXksFoaaBcW7HLr8RCGCVLpVRxOvtNjpo/rVU32ZVY+i3d2/ejIQ49Rv
 +Sp3+b/3DetazA18+pQ==
X-Proofpoint-GUID: BhlUisyjdmkNHkaL5PIQbcfp637EPvgN
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 malwarescore=0 bulkscore=0 spamscore=0
 suspectscore=0 clxscore=1015 priorityscore=1501 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030049

Now that storage consumers rely on runtime PM device links for ICE power
management, qcom_ice_resume() and qcom_ice_suspend() no longer need to
be exported.

Fold their implementation into the ICE runtime PM callbacks and remove
the public declarations.

Signed-off-by: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
---
 drivers/soc/qcom/ice.c | 19 +++++--------------
 include/soc/qcom/ice.h |  2 --
 2 files changed, 5 insertions(+), 16 deletions(-)

diff --git a/drivers/soc/qcom/ice.c b/drivers/soc/qcom/ice.c
index 1fe1f1bb21c9..6246bbf8968d 100644
--- a/drivers/soc/qcom/ice.c
+++ b/drivers/soc/qcom/ice.c
@@ -344,8 +344,9 @@ static void qcom_ice_disable_clocks(struct qcom_ice *ice)
 	clk_disable_unprepare(ice->core_clk);
 }
 
-int qcom_ice_resume(struct qcom_ice *ice)
+static int qcom_ice_runtime_resume(struct device *dev)
 {
+	struct qcom_ice *ice = dev_get_drvdata(dev);
 	int err;
 
 	err = qcom_ice_enable_clocks(ice);
@@ -363,26 +364,16 @@ int qcom_ice_resume(struct qcom_ice *ice)
 
 	return 0;
 }
-EXPORT_SYMBOL_GPL(qcom_ice_resume);
 
-int qcom_ice_suspend(struct qcom_ice *ice)
+static int qcom_ice_runtime_suspend(struct device *dev)
 {
+	struct qcom_ice *ice = dev_get_drvdata(dev);
+
 	ice->hwkm_init_complete = false;
 	qcom_ice_disable_clocks(ice);
 
 	return 0;
 }
-EXPORT_SYMBOL_GPL(qcom_ice_suspend);
-
-static int qcom_ice_runtime_resume(struct device *dev)
-{
-	return qcom_ice_resume(dev_get_drvdata(dev));
-}
-
-static int qcom_ice_runtime_suspend(struct device *dev)
-{
-	return qcom_ice_suspend(dev_get_drvdata(dev));
-}
 
 static unsigned int translate_hwkm_slot(struct qcom_ice *ice, unsigned int slot)
 {
diff --git a/include/soc/qcom/ice.h b/include/soc/qcom/ice.h
index 4bee553f0a59..b17f2df0b75c 100644
--- a/include/soc/qcom/ice.h
+++ b/include/soc/qcom/ice.h
@@ -12,8 +12,6 @@
 struct qcom_ice;
 
 int qcom_ice_enable(struct qcom_ice *ice);
-int qcom_ice_resume(struct qcom_ice *ice);
-int qcom_ice_suspend(struct qcom_ice *ice);
 int qcom_ice_program_key(struct qcom_ice *ice, unsigned int slot,
 			 const struct blk_crypto_key *blk_key);
 int qcom_ice_evict_key(struct qcom_ice *ice, int slot);

-- 
2.34.1

