Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796300585;
	b=w7HbjjIge82LCAztnK24uBcqZzf3zs71yz1Jy5Pj9rXulfzc9upvK9XS5scDxPOn9qqw
	 QWZ+5SLCQ+cbpfn+sr0pdtEzdE02les53i/4wn/exXUmooNEdeoxFlU3NLpsix37mul4P
	 a1KZkRk1QMJna8bzVKu3QnvPMtjS/XAketCJUwl9VRNJckPMAlebKy7LuqFYI7chfxOQ7
	 NWNqQW/hvROUHJEXJPcNK2w/JsTmkqvo6rEH57gJJfIfekpIyLz39utGt0HNMvvfG2xcf
	 ck0rnFimOasPBowvs96wL8wY30FEAZWYPByRpAR5CKg7c9xjM1nMoZ7DYi6nN1O4qWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796300585;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=clzBb0y6+O2uuMXyXE9G9wWxYrDnT1Y41tB/iYQhipo=;
	b=lYTRiBrB6ayooRXgI9RSsxcKIQL8tCgNlWF5c/FxKTsygvpuUmZrIHxm50la016KMgfR
	 W7ZncbZOnUbA5bfEimyJkgqX9Tbm/9gMVCkZnrkKJfW/aSN4VqM63NJ48tB+iDAAP3JYw
	 kDDBl0sMI/uIsww8egSw9Srta6+pu9v/Q6jcOyFGIvpMC1YTEaGNQEb/rS7xrbA/dw5Hg
	 Jm/num0KDRL32moEIrIYUpSENJ4Tj949tUvRwavYVn3aLvlSdr8fXeuCz7kowwk38QC7V
	 nNtMpEhqYRKwq2U49zkyTVftK/jb8GwN9P3TrCL6XVkdUzdW2+MjLptJWL6KeO87dFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Utd9j4wb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WbwMr3ss;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1992C606A338
	for <linux-mmc@vger.kernel.org>; Thu,  3 Dec 2026 12:23:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1992C606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Utd9j4wb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WbwMr3ss
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3BrGGh3390720
	for <linux-mmc@vger.kernel.org>; Thu, 3 Dec 2026 12:23:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	clzBb0y6+O2uuMXyXE9G9wWxYrDnT1Y41tB/iYQhipo=; b=Utd9j4wb1fgX3iZu
	LlfXbRbveH3aPx8C2ED1xb360TykZ9aHXngUOhM2efs+Ah6c3voyApTz5V22CodI
	eqputHW2LwxMRROFnz0bPAq4haXnLwbQPDlS6FAEoyISKdSHP5Lbz9ZxgXSJpo9s
	K6agTZvoVElQuzcDYceDBEpLV6ziOQBa1L/m4BC5dnMP+rRFkQPGjhCvjhJAdM1E
	dEn/P0QeitesjuO5+z0b/tQNT3DvcSkn3jRny7HF1PyohR/GHIwJwqY65Kj4ZQVx
	uQ8vxxu60T3AagSK3nX8Eiyz9UF1z2tu2M0VG1F/v+YbIGefOgiiNyRcUq5+xu45
	xLcmag==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb7xq03gq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mmc@vger.kernel.org>; Thu, 03 Dec 2026 12:23:04 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b539019e1aso6148042a91.0
        for <linux-mmc@vger.kernel.org>; Thu, 03 Dec 2026 04:23:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796300583; x=1796905383; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=clzBb0y6+O2uuMXyXE9G9wWxYrDnT1Y41tB/iYQhipo=;
        b=WbwMr3sss9+fGuT/f1SemSQYIDfeCEzIlSlIkgzsgkGE7K6xQwwUJQkGvnwY7jgY4q
         L0+2LchpdMkNyrd2dQlHfw6CmTdR/S54cudR84TN3ylLBpAC36OftvaVM5GUpGDZRUKD
         ipmnhZdwa1Ln3TtwnrquWX5EsUtxRlWkmFzYJKDM16p8kCuzKgM55VWVpLobfJkzOmEF
         lCdLla6h2n/xHZL+2sgIBsodlZZF4QFj/ER8ldE5XIqiHSffbCFIljcFwxbunsp2ZKas
         4AJCDV+ts1EDXj8uDag96uTG1jWJM1+HJX44KAHB/aAIpvk48P4gc9c9XaK2O+8Hi3lW
         gk6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796300583; x=1796905383;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=clzBb0y6+O2uuMXyXE9G9wWxYrDnT1Y41tB/iYQhipo=;
        b=OrtfLWgYlIUSpeq+qZXVEBCBYEYCSS08I5fSYiipBckYnSG1fUqi6eBoYfJQHridVX
         JmPdLWOKSHdxWGLPDNJStrj5sL5pHjRlIrA6qVwxjDW7q3sfdEf9dAVEukC3Q8yQALNX
         f+ZOQKFDqp8k8BB1KrMlQ1I9fbhjOiUFfuesflvUn5cQb0fXH3UuEcW+ArgrP4/AtX9Y
         V8lh/FeVVUdObLyCdYOyHbcXsOhzzZiL2h8d48ligooFu6NpdWL6nynTYNdTZEJsljKp
         WjOsD3ZKdYcpvWMtrzxJAIRC4YCKDS1zq8QjnhdbiBZUuXoOVyR59koWJUqgcknDONzt
         /Spg==
X-Forwarded-Encrypted: i=1; AL+hErHB9R1bfK53Pet7q341LbqZGBh5GdeBQ0KnNU/xnl3TAUo5i5GLyuRz1Pgw4BFn5j2moQ6Fnqiiyaw=@vger.kernel.org
X-Gm-Message-State: APuU4Z/pUyQf9rHaDQ630jgogr7Ie5/n2hNV3JS37hJ11ar1hqc35M/q
	x/C4pg4r1GtMWHUSg8i5YsE62kvqi7Z6/ewvr24Bsqe2+W4AuWFit9v+bbxp80dCbr0kQwz409E
	jOKKdiS/ecOLoMZG0q8TriPUP+SReGDPKcnirOWedM5rCu9v6J0m2hTKKiAHapKEENAS1q2Q=
X-Gm-Gg: AZFdTZfKgawX399+WFI8C5zXx5q2ZIU+2FdfkXVrCmuX4NPYAprSiwrcCwFrVf5oIzb
	jGAYojrJPdSIo340dw5It6d6woqo+BUTHzjwF9BQZ2Rai3alim4Xa/26w03gt2UN5fGtZAWpwm5
	zEckQJNJ2cXnlwS1r5clicZ8Q8rySBhj1ySxCFsndEW6000K3+ChzaMsJgY/jj9S6kbLCiwF41G
	Eq6l6F5DNiTQ7LVWPgHVJTWWh9b2Ld1vIujLVu2k5jax7uFTQ2+DxMusIvSAhZItgf0WPRIayS6
	x9rBch3PcmbC6j46KZm6RcFEtu+SCmJRPDA8KQCHF3Op/8EMLWKN7T/XibgCsGaBS13uOFD7FQu
	+KWwo8kvyvSDxGJFsS+jIGIScAcYNgkTcmaVhI7QTVnrQC3JophdoXtlQRj8IoyR6pUWnV56LYH
	lVNcKBNQ==
X-Received: by 2002:a17:90b:554e:b0:3ad:6090:a189 with SMTP id 98e67ed59e1d1-3b41c95be86mr44880233a91.45.1796300583095;
        Thu, 03 Dec 2026 04:23:03 -0800 (PST)
X-Received: by 2002:a17:90b:554e:b0:3ad:6090:a189 with SMTP id 98e67ed59e1d1-3b41c95be86mr44880192a91.45.1796300582623;
        Thu, 03 Dec 2026 04:23:02 -0800 (PST)
Received: from hu-kuldsing-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c764a033sm4320952a91.1.2026.12.03.04.22.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 04:23:02 -0800 (PST)
From: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 17:52:24 +0530
Subject: [PATCH v3 3/6] soc: qcom: ice: Fix error path on resume failures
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
Message-Id: <20261203-qcom_ice_pm_enable-v3-3-86f79ce468b5@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0OSBTYWx0ZWRfX89pm0yInO5JW
 +OzJQuXUre/C2oZYhy1O6+4u/id3QD0cd5ubrcXNSSURQkmlVYmBNFE+oYUeQj4tkjsh9/8EBqM
 KommbGnyA7T2RaZ6J0tlWl4Ne3B77bA=
X-Proofpoint-ORIG-GUID: vw6R_cdcp9atuRNa-_0tsxu-WxYZVhup
X-Proofpoint-GUID: vw6R_cdcp9atuRNa-_0tsxu-WxYZVhup
X-Authority-Analysis: v=2.4 cv=cMh1IVeN c=1 sm=1 tr=0 ts=6b115f28 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=XPUVvQuQpbHyghfjq9QA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0OSBTYWx0ZWRfX7/D8hB/Iz6/M
 YH2jPqgItkrrlcLh+T6XTHIG/EhMlVfDXdLQ4SuHg4o9CKAvo8tzu+EQGhXU8RTiMNpi1D4MenH
 /bu6XKNBmJpnVDpu44HRHZlMPfq1GqXtgMKmAS3p8n4Co8/hFWuDvRXxl0xWC0yNDRZJ73vx/ky
 cP4dp4Dpf/LjbfdJU6zDA8zp7V2qWccfCXgUAHBvF8BjZrAb0aE3nudWJ8vQsgNjGsZkPcNJeFO
 /8fKmk9FLre3waKBWTpeogpJa+8Hy3XyIF60Ig39kEDeryZBzeOasP6r1hISHrDz8t1mKiQDSA8
 AogYAI9jHXueWN98MwDASTpISwcaF0dlqJRvhGPkNC9yCeZ34HETUr2rIe4lvM710jPdY0Wie9K
 ojR3IUif0cNG0LSGHCkqaiRJKEUtnl2Eqz+1PyZRJS/eOJ7rQrRKwml9j8yi92obk2qzpRFdUx6
 Vkf0jRsnoPbYlXZkv+Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 spamscore=0 bulkscore=0 priorityscore=1501
 lowpriorityscore=0 phishscore=0 impostorscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030049

The ICE clocks are enabled before initializing HWKM and waiting for the
BIST status during ICE resume. If waiting for the BIST status fails, the
error is propagated directly while leaving the clocks on and
hwkm_init_complete flag enabled.

As a fix, disable ICE clocks and clear hwkm_init_complete before
returning error to the consumer.

Fixes: 2afbf43a4aec ("soc: qcom: Make the Qualcomm UFS/SDCC ICE a dedicated driver")
Signed-off-by: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
---
 drivers/soc/qcom/ice.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/soc/qcom/ice.c b/drivers/soc/qcom/ice.c
index 50211e428a0b..beeaa6708206 100644
--- a/drivers/soc/qcom/ice.c
+++ b/drivers/soc/qcom/ice.c
@@ -334,7 +334,15 @@ int qcom_ice_resume(struct qcom_ice *ice)
 		return err;
 	}
 	qcom_ice_hwkm_init(ice);
-	return qcom_ice_wait_bist_status(ice);
+
+	err = qcom_ice_wait_bist_status(ice);
+	if (err) {
+		ice->hwkm_init_complete = false;
+		qcom_ice_disable_clocks(ice);
+		return err;
+	}
+
+	return 0;
 }
 EXPORT_SYMBOL_GPL(qcom_ice_resume);
 

-- 
2.34.1

