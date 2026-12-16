Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441453;
	b=VrCL4dh4examAGFOUq7g+Uz0cYRgB3fkAMmUqwmUwQTizmLLegXiaOsgQgAQ6GY/9eBp
	 KJNg9Pa8NVKeQICA9bzaiaTS3y+/ZBi+hERBhPsI5BaFcQFjdB/ZRJ0GdQiOxc3KxGj3W
	 /0ASDN7F9f9Fx8IhoZi8y/rlnKJsNvLtJpCaHEnxaHQ9LX0X0tYHR+iYFphXKHVtGF2dL
	 Ld8wqN8m9a7QZCDFh2W11oBVQMeVRgaguJNEjeBBQsL66Q7b7pL/qo2/ieOxIYtZhniLq
	 9S0hyQTphPWQaEnMwpMV1nf9ohzjozdfi9wV+03JDMUpdVEfklRT41Bmz3p7RFDxHAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441453;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=JdWumO3zGP5SR8U1y6EjSbkHEhxPq5X+MuxdUSI9GyE=;
	b=iio+kRvmnPleXyqOvwPfQvzdiRxyC8fDdHZi+fxvIdZUtFG7nUNu0+CLISPy0uMNCyqt
	 iRL7K++GB4+IP4DvQttRzWK0qyHUM0LN0tpNDmNNvF49QPPQAlK+9sNGzcYBrk2OQQxU4
	 VE7zkRbqPw8tC9ZXoxHlMI8pJzEGafYK6kgh9D0N5YPVuy+XL1CwxEZLVg7sX3W2xBPfT
	 3ZKFjCNJIQOe7suqUBEzq5eNHfkWGOCBlg7FRW0b+FeXYc8DWyo35RgImZUhowqAvvNFT
	 bC7GDHGlOXmLdbu/fJEl1tniwxePMaG9xiwc3bJmmPVybJI2+EvNP5fbVvYchEWcFVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lkCMSbwd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GVuOtVy4;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4679606A33C
	for <linux-mmc@vger.kernel.org>; Wed, 16 Dec 2026 17:17:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4679606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lkCMSbwd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GVuOtVy4
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGFpNFK3501568
	for <linux-mmc@vger.kernel.org>; Wed, 16 Dec 2026 17:17:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	JdWumO3zGP5SR8U1y6EjSbkHEhxPq5X+MuxdUSI9GyE=; b=lkCMSbwdGxcBxyKE
	jbAp61XZo/ceSjVCgnxwmPxiAmLhyktdfhyz8COJEQjuIU5oiJIIq2mjttWym+3S
	GZg+2ErjfXh3PKkDu8D43wXpUPCTMRHtgxNbVwc5YFW9E/sIHuWjhSo5NqZhe+tz
	Vh+6Wf+aLNvo8gLUvZEe98BbfR7m0lWprPRlrQUiw32g7Nserq5OQWn4sQhCoQq+
	nAdfTuVjNOfKm3xmM5QsUFhLAjCwH0BudgWOy6+gkujiALFw4E8/yaUk+ybAsGtr
	Y8X0f08JFmz2n3l/SCmmWCwhPP7HV07fLdQf3q4hVQm69H+4kaPad0uMu434ge6j
	S+aI1A==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkr46j2r3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mmc@vger.kernel.org>; Wed, 16 Dec 2026 17:17:31 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b42ebf632cso1924684a91.2
        for <linux-mmc@vger.kernel.org>; Wed, 16 Dec 2026 09:17:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797441451; x=1798046251; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JdWumO3zGP5SR8U1y6EjSbkHEhxPq5X+MuxdUSI9GyE=;
        b=GVuOtVy4D9JaRjr9bI8Xbn0gKXVHViHUS0cvObFVrRGSctTw9iWXUgtVlW1nsOnaAC
         6aYH1CWDykPXQOcuZ9AZF6V8FzHjtH/ntdHB14jH4eSJ6kHh5MtgcC4s/xVFfxpsoTjP
         pqi1q3sbTJgCYW6JNT6qkpK8cHubu/hZTNYhpwEDN5c1cHYAp3YLxe6KyhNFS4nbvexl
         A/GjcXmufUF90hgsBqzGZwvhLCfxqw34NHDhxshgmkL/49jAidR/1jLq1/yQG3DbfT4T
         a0UOZZwBdPMAGzUp0FjEuzrYCJpPQrrXoOl1+geQNNgehJ+eeONw066i5tSKXkbFUo3e
         Kxxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797441451; x=1798046251;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JdWumO3zGP5SR8U1y6EjSbkHEhxPq5X+MuxdUSI9GyE=;
        b=CRgGq9MU9ZEWlcvIa8F2it2QmCFb4EktdWp7+89eLglgyHIoJ7QCsQApmJWrGQw7Bq
         ZdL0luYWbGKwVLU5w5FlNqd+xjSykieg6WxZDJNqsvN+ntHVKNPDae4+83UIlUpfRTxm
         EElIZVV/Nrm6MF/l5c79D2QNuy/JKzpyN+MV4d7xlQ7k1wqRjTUyNJAZJIBZ8XdCj4Fw
         Z5hwFexA1MFO+WwSbJLKw1jwRqAxs8eXJLXEBCmISJt+C7SsXW2aTsVpGUSifXgnSa7v
         R0rPbvVImTbEeTIHIf54Orhb32bABqVMwJ4d1KHtqajx73DVzwmyZY2MODWC+mgLOH9R
         fmGQ==
X-Forwarded-Encrypted: i=1; AL+hErEgSFgFlTqn1JRx1QS6qDLMy/C0co0JNzwc4Oi7H/jG7l6/8+Z2hepqBXhaUN7BMX+avobveiCo1hQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFZeVV6Uq7giLCHNi8GRm/0pXqi14XvIZ0C24Y86nVEfHmi0eDd
	qsbJVsSJvxBF0d47qyrzkeoCOZC4L0kWlrFhtVc+TGwAEU51p6jeBHpx23XjB0xLMDJXXQammce
	DMP/M088w0pON0Hn7fQFs/rEEk4Jld9wv6oallVjAt7GJElgMJAzd7q8Hu3Agj5ltqJ9o+kA=
X-Gm-Gg: AZFdTZc1oEXVHCqrhh2Ikqk7/dW7o0KsXjZ3DefMZSBsSDZzdqb2czqjE6UbdqiwRi7
	lxVPWnmU7JVWoYLV2wlO1UNpR/F7/m5KOHgtBTGWhDQ7XoCbhI/t7u+kqeqIPPPGl6Pf5maziFJ
	J9YRZud8nu0vmSrQqL8U/A26EmkW1vnFWpFFyKpnulBqE9BkpZ3smO3tBwmdLw3hGQRJMeFsBbb
	Lt6vjUQXm/bUgnwJIlzJ3F2UaMP4QZG0kpauucVwSXZoxj1auGhsLOWMyq3OvZVTgUch5bp1BA6
	4cFZhHnzaLD5FMWqmtPQBTyDKu6wZn5BWR6v/beKkXLNuGjiEmVv2Xhwumbo99ZO9HNb3vley+w
	Hf3t4PePDFh9ayaB3Hv+FV5c7NZ56MK8laZMFkqJZdAW/IcVdIfMUou/hPcqDDcrjmh+88bSBVH
	1t7OzthTAk1o8BOzwfMw==
X-Received: by 2002:a17:90b:2681:b0:3b5:29e:11b0 with SMTP id 98e67ed59e1d1-3b945ee47fcmr2806941a91.17.1797441450508;
        Wed, 16 Dec 2026 09:17:30 -0800 (PST)
X-Received: by 2002:a17:90b:2681:b0:3b5:29e:11b0 with SMTP id 98e67ed59e1d1-3b945ee47fcmr2806901a91.17.1797441450001;
        Wed, 16 Dec 2026 09:17:30 -0800 (PST)
Received: from hu-kuldsing-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351ee680sm11806311a91.9.2026.12.16.09.17.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:17:29 -0800 (PST)
From: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 22:46:14 +0530
Subject: [PATCH v4 6/7] soc: qcom: ice: Distinguish legacy and standalone
 ICE instances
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
Message-Id: <20261216-qcom_ice_pm_enable-v4-6-2c5ffbbcb1a0@oss.qualcomm.com>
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
        linux-mmc@vger.kernel.org, linux-scsi@vger.kernel.org
X-Mailer: b4 0.15.2
X-Authority-Analysis: v=2.4 cv=V4roQuni c=1 sm=1 tr=0 ts=6b22c7ab cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=dvM3yqK1JUlnHtMH7MIA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-GUID: yqzpgCr9rkaKVH_Hcup7USnkqBLXi4Mk
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2OCBTYWx0ZWRfXyBY6dCSWLhJt
 nGbQ3Kt93J0yFj6AeFA6hQH9qk0cWfxzZ1t0LWlfuUwX0C+eSqEAzyKP7QeSgsRVE2ZuJLjDJ3l
 W+2YZrLtE+uSEizyvpbNRCrKObNpzSQ=
X-Proofpoint-ORIG-GUID: yqzpgCr9rkaKVH_Hcup7USnkqBLXi4Mk
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2OCBTYWx0ZWRfX7cJH2zV4yE1a
 LId2ogfr9DSxKhLlRxxKbkPccfS4cVwS9h5wtgL/zxChRqgOWi5rFmk2q0skYcNecjSRlTe3166
 USQb4wYdOLxJqodDY64b5O2oku/n/S7nDOxGRnoB8GxQ32Tk/6ytmpfV4fx6MDcXIzdvnuDBQ8M
 rcIStl4Pwc5c2p5MyqxUDnceC5xKPYpv9+49XhMiVpa4Vupp2UvLUoR4CcFX8Ihiyi9BCZSdcDR
 r3yjNhMeHuP4kWj+EXHRoQ+OvwUu32IPg4L8olXKc8l5vLpEez/WLt88nlu/P8ga/vO+RSzhxl0
 W8TO/RddzzpojB5TGI7Or+aNPOwsbcMgqRcipmg0FpJcov+MXcXPszv5nkHzeEGRQZv4gLmux0Y
 0BLcLlb6oWqn/i7YgzNaxWXCVdObkp3DuL0Wjf7YaGIeGR1gLUuiHh7PTb0pU5hcrS0ELQjq5gG
 WaJUh+yUWGUiw8OhDKg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 phishscore=0 lowpriorityscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160068

Legacy ICE create an ICE instance using the storage device, while
standalone ICE implementation use a separately probed ICE device. Record
which path created each instance so that their PM ownership can be
handled separately.

This prepares the driver to distinguish PM ownership in the following
runtime PM change.

Signed-off-by: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
---
 drivers/soc/qcom/ice.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/drivers/soc/qcom/ice.c b/drivers/soc/qcom/ice.c
index d2e1dd88219c..b1c5bd4fb797 100644
--- a/drivers/soc/qcom/ice.c
+++ b/drivers/soc/qcom/ice.c
@@ -110,6 +110,7 @@ struct qcom_ice {
 
 	struct clk *core_clk;
 	struct clk *iface_clk;
+	bool legacy;
 	bool use_hwkm;
 	bool hwkm_init_complete;
 	u8 hwkm_version;
@@ -576,7 +577,8 @@ int qcom_ice_import_key(struct qcom_ice *ice,
 EXPORT_SYMBOL_GPL(qcom_ice_import_key);
 
 static struct qcom_ice *qcom_ice_create(struct device *dev,
-					void __iomem *base)
+					void __iomem *base,
+					bool legacy)
 {
 	struct qcom_ice *engine;
 
@@ -594,6 +596,7 @@ static struct qcom_ice *qcom_ice_create(struct device *dev,
 
 	engine->dev = dev;
 	engine->base = base;
+	engine->legacy = legacy;
 
 	/*
 	 * Legacy DT binding uses different clk names for each consumer,
@@ -660,7 +663,7 @@ static struct qcom_ice *of_qcom_ice_get(struct device *dev)
 			return ERR_CAST(base);
 
 		/* create ICE instance using consumer dev */
-		return qcom_ice_create(&pdev->dev, base);
+		return qcom_ice_create(&pdev->dev, base, true);
 	}
 
 	guard(mutex)(&ice_mutex);
@@ -764,7 +767,7 @@ static int qcom_ice_probe(struct platform_device *pdev)
 		return PTR_ERR(base);
 	}
 
-	engine = qcom_ice_create(&pdev->dev, base);
+	engine = qcom_ice_create(&pdev->dev, base, false);
 	if (IS_ERR(engine)) {
 		/* Store the error pointer for devm_of_qcom_ice_get() */
 		xa_store(&ice_handles, phandle, engine, GFP_KERNEL);

-- 
2.34.1

