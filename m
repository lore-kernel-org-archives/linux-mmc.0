Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441422;
	b=AnCCSsatBy7K5ehCVffpCU3k4b9gCvfIAJ/5PQrAgEr6homvQmztL2IN32cMwsnMzqok
	 dGIw2uNYqateg5Biajsv9swn1HAOWa5nJkIuKdwfYcYbWQDcOM+KCNprGm8BbAQg7o020
	 tA12KnUGOMR/0gOVnK8zhQapWtwe589ovYERjTHdCU/m/eAk8sTC0gL/MGNKVUiei8tvZ
	 sfTN25mlQeYuLXaUveihVRfFiQY2gmqP25ZUQ7huaucsOk0R4BUB3SOtYCsb6fcWYkkX1
	 VSwLrDE9eZR85hDz0UwhDB/u+KKeZiycsJk+NSiR0I8M5jMOWiAn/ZnFuZEsnhSW+bA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441422;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=SyOVVLZPhV7sWtBaucgiF0kfITj2AyBOf0ddvWhwlWQ=;
	b=CRmgatTJNbg4Fe3FQQd9XaWbXPK3931bcjGCZGAXGkpQPC1ozHbP7vgkNzCGYUEqQ+dN
	 atU5Kmntnpecms8fykR9o917kDrHGg3Zp3u+ktkg0wPGLhxPi+G3f0HvA/5BMtj0D6XkF
	 0twCr3t3dzclW4WDZNP96dplZGjraxeke/AA90snm+j4LlcatY5xohzWtXLgimfI8i81T
	 KtohVFHao5si6JIVHgO0tGm/M+cPZbRWlyr4TPJ2TtQD5ikdzB+7dyNppK1ZQ01TfZReJ
	 dME4GUpbI6WdrMnn0V1SPYx25osRUPi2TEGaxbCGiIuHgmLQHeKA2gm1YbYnlQ6a6rA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hwAT3ZhF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fxso0ljK;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEAFC606A329
	for <linux-mmc@vger.kernel.org>; Wed, 16 Dec 2026 17:17:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEAFC606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hwAT3ZhF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fxso0ljK
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGFpFhH2019258
	for <linux-mmc@vger.kernel.org>; Wed, 16 Dec 2026 17:17:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	SyOVVLZPhV7sWtBaucgiF0kfITj2AyBOf0ddvWhwlWQ=; b=hwAT3ZhF8t/buNdR
	QP6SCT5S6vpR7LOuVRKjt10V/T0Z1a7ewNxqWc4IMwYJKIYckC9YCaI+SKHj0ljn
	gwLX9XgoK+UqPZ3gC3RWhjT898KZS4jNLQ/KzqQ9jCD6gEYyZVGAsfQj+s2Hgu03
	PptmTKWAjFyVYRAyiOyKJMB7euyKToWLu0pPQggSqiT2Mg41G83H6KglLGHzCB7P
	sunwzuAPZslj9ppFAXd9/N8TKXUXNDGpT82QB0ZlPg+WQPP4imMwXIbSGO8TRcMy
	/rHUt2h2902aizqt7kmcTdItGEzL5qx2PtvBoU4aCNHzcQQ6KhzYXqllZEuLcZwU
	A42u0w==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkse71jy5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mmc@vger.kernel.org>; Wed, 16 Dec 2026 17:17:00 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b41b099809so2150876a91.1
        for <linux-mmc@vger.kernel.org>; Wed, 16 Dec 2026 09:17:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797441419; x=1798046219; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SyOVVLZPhV7sWtBaucgiF0kfITj2AyBOf0ddvWhwlWQ=;
        b=fxso0ljKeGcdMn0GeWb+FDoMYTFCOfXYyArRtCgns+t/+zngxJKB768AMhcl9f+Lc7
         UGIbPeDtrsOyAoecVfS79laICSIoqnddfh6QRSVbG8CuRKCpOQCEzmss1GoMGybAg3vB
         vWmgsVmGxnrVcv4LVrcoowcI7zaeqkffGqI9rHeNLqtmSSWGa0SboBW6lPlJErnQMpmp
         +ssz4d0U8Pk4MYiA4+oh3xaA8eT7Kf9gQSF+ZfcvC0bzumTu6E5fdCBc2BtUdbk4sRVo
         6QN/4GlQAbCGQsJfxOzFWgX1gI/B9ZEketMHmvk/FDoMTr8Pdu075wL1NmuRYjWZdFqm
         QZbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797441419; x=1798046219;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SyOVVLZPhV7sWtBaucgiF0kfITj2AyBOf0ddvWhwlWQ=;
        b=qxp0LUdWvfekoeRjfTNcRTrjG38pkvtRU4LXfvN/yVHZ/Oc/NdwD00ujt7OPdU1QO0
         xGxZ9XdtfolrIbRSydGdIXdRiNSvND2ctt/Y3ivKqwG+/cmA9zUxdYPry2ZXm00I0kFV
         YrS062HUGL5NZAaDp3QbbR4hq+Ag2zmHaN1S8wICw/dnanWawM0KfL71m8L/8LwnflB2
         9WnrwVTYeeNKIYqdq848vO//goIfh0RNVNl9QBlCK17i5xDsuw3hEeY7iZs4rX5cvi/E
         2RL9MLiMqyACpGTfwY54Kts1wWNaW3AXZ0dQsD+QpwnbPEAOjtyCV9KZ4H23zI/5wnPA
         3a5g==
X-Forwarded-Encrypted: i=1; AL+hErG7eoSv0FisVX5zzy/UY2b6t5T0AN2wAiEJLDmR7FWetX+SYhBFht/iF8LaWFMO+OT0xdxNWE9CbQQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFk/D3nj6cK/0hvGCB7qaDtMGj0XCZ9tSW6icvwESmbkdGd0rm1
	oUMw4f0Woiwcw80cmw3JQYPRutaQviYc6MKMLTeUFSZorDv3PjSTKGOWjBFaCnuy+Sa+06Xgppb
	fAM9PiBiZFPMppl5cgA9J9TpmNusDn34A4W6CBRlLa00LkS8URgMoK/HnXOitMgjoQWXloow=
X-Gm-Gg: AZFdTZcMKem4B/GZye0q9dAUMXoOiRZX2de8TduZwnoOd6a/feKMGyWs/TGI5oDT3Mu
	h+b4bnOvOH5ptR8pOQrgSbFVCk8AZjO+ZwrZnaobzriQh3+9UP0O5v/qsGu6khtUMv+zHG1dC9B
	yyV4T+0x8v75xzHIepeqZblWwnis37whyI7ervoDd1bo/2A7B1bcXXbmCns7mh2yDzyql9iI7GL
	7c5/dVngzW9usj2RbKbrlUuif6hbYSCWqNrLjEO9tK5tdFBK9izl5KxydKBPOASQOibQ9Kw+p2c
	m5XHYVM2VrFr7iECjfr20ArQ/KtxZBuQ6XcExUvUAhB3wsmIa6NU1lldozCKiQJNVhoJjXLOknt
	n3oJoMAznEWXFYBWpPx8c21MqBsKVO/XN6CmQcKK8mMpHfzKUgfqbUhh/Jg6XJwSD5oJP/covo+
	1JwSyrrtFW7g4juW/icg==
X-Received: by 2002:a17:90b:3845:b0:3b9:4877:abda with SMTP id 98e67ed59e1d1-3b94c73a09fmr2730365a91.5.1797441419237;
        Wed, 16 Dec 2026 09:16:59 -0800 (PST)
X-Received: by 2002:a17:90b:3845:b0:3b9:4877:abda with SMTP id 98e67ed59e1d1-3b94c73a09fmr2730331a91.5.1797441418691;
        Wed, 16 Dec 2026 09:16:58 -0800 (PST)
Received: from hu-kuldsing-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351ee680sm11806311a91.9.2026.12.16.09.16.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:16:58 -0800 (PST)
From: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 22:46:11 +0530
Subject: [PATCH v4 3/7] soc: qcom: ice: Fix error path on resume failures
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
Message-Id: <20261216-qcom_ice_pm_enable-v4-3-2c5ffbbcb1a0@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2OCBTYWx0ZWRfXw0usvypmFccd
 7CHLC4Bl5elyWGD5gme+jaumaVIO4lSj4FPARYindXsZTXVpTnZwMhdw0YiLdA2lvozPs+/rPpv
 Hb8kgtrsQ0O5e9vMRf6r6WVTLp5QYoA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2OCBTYWx0ZWRfX+aUBD46naXcI
 NpaIChMIKr/+7Rs38gZnFEfsEquizM2jGdAJFRuAQcicIvhl6f0am8kL8Tmp5pgUwT5FTrCnhyb
 YEpXMFI9WpGzkDUpAMXm/3jpT6+JryEw2BhBS24qNooVeGVEPZWr9Ztp/s81eiXVQB2OPfKseVL
 Fzg4vZ4caud8zsiT7ArW32UslBu42JfEVRVp9TWSXY5f4fR5XPn74i+/eFUgJpyq2CjCRLYtgmf
 EqlaPFcRQXEhF3IIGKNWbuR29tNNz8bV5ZqTIUMGVrJNdrRDccFe7T7nNxeDtMo61ml7zI8mCAG
 jABEd9aTJ76WfYH84SjA1pxhfSpOWMg1Z4HN97gjJ5J57x4bQdQyqfx3aWa+YMhJuAUrdJf5DZt
 ODnffPy/GdQ24Bqcb6/RHVkeQiIji5QZOU+JKNi3fBMbu1NE9cnJMPuAdSG95pMUUrN3fmynFkR
 XNvNl22jdzdNCMg+TxQ==
X-Authority-Analysis: v=2.4 cv=aognmiZV c=1 sm=1 tr=0 ts=6b22c78c cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=XPUVvQuQpbHyghfjq9QA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-ORIG-GUID: U7juaQKKcL_UFeVqR5VYNs3Zzei9O46V
X-Proofpoint-GUID: U7juaQKKcL_UFeVqR5VYNs3Zzei9O46V
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 phishscore=0 adultscore=0 priorityscore=1501
 clxscore=1015 impostorscore=0 malwarescore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160068

The ICE clocks are enabled before initializing HWKM and waiting for the
BIST status during ICE resume. If waiting for the BIST status fails, the
error is propagated directly while leaving the clocks on and
hwkm_init_complete flag enabled.

As a fix, disable ICE clocks and clear hwkm_init_complete before
returning error to the consumer.

Fixes: 2afbf43a4aec ("soc: qcom: Make the Qualcomm UFS/SDCC ICE a dedicated driver")
Cc: stable@vger.kernel.org
Signed-off-by: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
---
 drivers/soc/qcom/ice.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/soc/qcom/ice.c b/drivers/soc/qcom/ice.c
index 50211e428a0b..d2e1dd88219c 100644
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
+		clk_disable_unprepare(ice->iface_clk);
+		clk_disable_unprepare(ice->core_clk);
+	}
+
+	return err;
 }
 EXPORT_SYMBOL_GPL(qcom_ice_resume);
 

-- 
2.34.1

