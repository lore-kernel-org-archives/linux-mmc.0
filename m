Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798313943;
	b=FDhGt/Ih5IQpzGHBKjhOawNYYPJP5TEDnJwTD/+80QHGwRhIGRMbgrgqFZGaAxCyjBPj
	 DAzr5YiQ1DmuuqyQx12RD/4dtLKQQFCW1pgfcYGKzi44tx5nETpQ6oRMQAO5fZ4Sq3TnW
	 K5vJW1XFNxDF3siP4MYrjehFaqKfuWDzlxC48gLq5KWbGFur44txWFwKHCoiuHgU+nOTZ
	 +5HuapvAjtnhWwcsqTzmQwOS2OzC2AbRy1KZ8l4ppcRRKXODQDLOdfuxyFCdH7Gt1vYM4
	 Y+nNcnEXOg/fQiSJdTpeWxmpGpvxYXD/xbS8GUrij9uhAYV1UNWb9kuiEoPXdD4iCFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798313943;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=SLF82bH1cOfTUg1XqqiP7IZsKCwK3fKLX6/hgUdHFlk=;
	b=3EjYnD5f2wR40EtykLBbPOCZjgtzLYm7LaexTrMf6kHcGVO05VhnUVwnvroAdjNxRY0q
	 adx/x9b41SgsHyfIiYWFeW+W+3x+BkBw/vUyNMPTY9VUrYgAazKw7aL9zCNhbeKwpA+eO
	 1L9j9eEK7jSdyKDtvHP3wR0QmmA/sO4RcIgZuPK6wLHYMPuN/Q/+Ph2QOaxcMVR1Qe1Ld
	 HLIMhoswYgHlwd4K+9pbuZWqKz9aP3N0sEq5q1sY1Ei7Y9yJmwVnNL5M3LyDUq+Oz7R9O
	 aO8MwMQTANLit3blsKWNa7+TvfbExEljcjfQNuFUwT0KjYvSM6IDLfZLnGNgFowf7GQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nQ58jaQC;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XN6lcQ9l;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBA83606A31A
	for <linux-mmc@vger.kernel.org>; Sat, 26 Dec 2026 19:39:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBA83606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nQ58jaQC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XN6lcQ9l
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BQGuLT5847814
	for <linux-mmc@vger.kernel.org>; Sat, 26 Dec 2026 19:39:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	SLF82bH1cOfTUg1XqqiP7IZsKCwK3fKLX6/hgUdHFlk=; b=nQ58jaQCwrqAib1K
	WjweMMMGv0aXqC9qokb0lEfFdvSEGSNbQvAlbUFIT29WPt++LI+8f/5pL6BNqJRc
	nEozaE1Kbi5seNyo+vGqK+tADWSdHaSu2mDqGW0fF2HOuE53G3gKleqYCr7jLE5p
	A+Q2Pv8ApONKjP5IrH3Sqx7lI7zKzJapFsv5C5f+xDEyKS8V9HyTvAY7nPldEAdc
	fk/6CDfeYLREvJ8XG8R/uUrSQ+L0Fa7SfkGcC/n1N7pL+9ZDOpn6q/VCVOyPVZZS
	WzZFbWMBoI0Fctipb1bPpGlQzvPNH/eTLCdWlirDKl0WUP2yZIxGP83fmYNzzJl0
	kpiszQ==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt6v9s4c9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mmc@vger.kernel.org>; Sat, 26 Dec 2026 19:39:01 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8b5e3b5daffso5539009b3a.2
        for <linux-mmc@vger.kernel.org>; Sat, 26 Dec 2026 11:39:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798313941; x=1798918741; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SLF82bH1cOfTUg1XqqiP7IZsKCwK3fKLX6/hgUdHFlk=;
        b=XN6lcQ9lO02OqgXghqQ4Qui+H1pZRCCqwNCUXC+opHHRGo/OoLyGnB9JHH9qhXTnDN
         uo1og8UM11ZoVvmXSg2C0v1Ep2ylDsq6TOp/y+PhuWmiYlMisjKuRXQLq0FVVPy+H2Dm
         btwOCsatfnXX17MojGPQyKZ0jremYKnFYKGimRkalx5kH9L4oMwCVCgfMCimpFLUY5jR
         mJV6UJYC5TV+rUymsPxGTS44Tt6s3nTEsQhroGRNoVZBJr3Yc0Kv2Ac6i7xlYm3RP3A+
         WzoV9+VrbYGESKiyO2+mcSr+177UqWbKaOzljmupbUwpBNg7bNPquRzS+fxM8fxr9XHY
         XZdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798313941; x=1798918741;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SLF82bH1cOfTUg1XqqiP7IZsKCwK3fKLX6/hgUdHFlk=;
        b=eHJ0TxDSpEzsjOPmibIFQf66D9YsROKgTsny8RAmO1hHwWfvUSniGjSEHEsv796LWp
         GjTrsI9zECUvgZA6vXwiRY1+QzSoul8wkXC5wfn71CGyKFxvQ2pjIdZIdd5rrDXLs6f5
         HewAhAS4kb3w7Y6qpj7yxsnxsw8WhWED2GZDU/RMZF021I7Bz43VxidIOH2N+kt74HgC
         i6Hx7L7AEa6JS7NAyz85KHACHumQSEcyK+3q2YWZMdGqBr+tXmsmL0oskDYOVELYuTpQ
         kSvtZe7ekK6K/eRj3lulC/x6waOMp2fYRlPN5iWBC1dls0AHptxwDDgrVuUlMfXqYRvx
         t6Jg==
X-Forwarded-Encrypted: i=1; AL+hErGm4Z32ktBYFfdE3yIKRsVREAOEh/8lcqUtLodIeAMEd5CEqYYK50TN/4OWerG0YIFceuHTZQ9qBhc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGV8IOmqvBtKP7xbF3ko8WRdVmBz7VTK/ufjp2Hj3FS3HGs5xtR
	HkNSUlek1oOcpAryjbX9j1h3fvFS7at5XfKEt8In7mAH4fFJq5OJBiUXBG63GtrW9e/qYB0PpOO
	8hvJEu2XhsIGXencfLQskY2iiu1nk17tLT95PSu6j8eXOceEI43hlmur5RR0cRQA=
X-Gm-Gg: AZFdTZfIJQXLnGemVL0IL+/hdvpf4u6RpZAAIjQeHP5zdqaHa4f8xgrTiHkP8kWJrQM
	kYZIXUmZj5LrY6UdTAV18GVXlPPK9Koy3CYfDD9LujTIVYLJlVVe9QXwnOyGLV9Yc5YyB5IdDhN
	Pziuo1q0O0DYnmL4/5sQRxHYN3c5PrtpVuj0mjalP8Cf/sR1BRPzzRV96cfctTuocMtGinH8IYY
	U14KEN/PaV9H6zHp0BilA/PspKkeCbQQnjbyZSikVRJpaJf6Td4pS196P4pjHhF0xoxtvEMgbnH
	T/N88qrr+GLEs2mYPMkVrBTwkaicJMM+mwsbUPE6OvoaTnOMESJo32gG91Vf0c3kcqPhSOLcoYI
	eXE6pz2Gxt8RS4KfhzwagpTUUtsXjvv28+sskUAEn7MtMYWxJBc5pd/npyVsL5t4sVz6SaXYPK+
	jBejJJHHdjt39K6GPvmRo=
X-Received: by 2002:a17:902:ef12:b0:2f7:6c31:2784 with SMTP id d9443c01a7336-2f77233b4b8mr129488965ad.25.1798313941448;
        Sat, 26 Dec 2026 11:39:01 -0800 (PST)
X-Received: by 2002:a17:902:ef12:b0:2f7:6c31:2784 with SMTP id d9443c01a7336-2f77233b4b8mr129488775ad.25.1798313940969;
        Sat, 26 Dec 2026 11:39:00 -0800 (PST)
Received: from hu-mchunara-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f79964a40dsm73418445ad.47.2026.12.26.11.38.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 11:39:00 -0800 (PST)
From: Monish Chunara <monish.chunara@oss.qualcomm.com>
Date: Sun, 27 Dec 2026 01:08:49 +0530
Subject: [PATCH v7 1/5] dt-bindings: mmc: Add dll-presets values for HS400
 and HS200 modes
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
Message-Id: <20261227-sdhci_dll_presets-v7-1-d1dce62f3ddd@oss.qualcomm.com>
References: <20261227-sdhci_dll_presets-v7-0-d1dce62f3ddd@oss.qualcomm.com>
In-Reply-To: <20261227-sdhci_dll_presets-v7-0-d1dce62f3ddd@oss.qualcomm.com>
To: Ulf Hansson <ulfh@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Adrian Hunter <adrian.hunter@intel.com>,
        Abel Vesa <abelvesa@kernel.org>,
        Monish Chunara <monish.chunara@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-mmc@vger.kernel.org,
        devicetree@vger.kernel.org,
        Monish Chunara <monish.chunara@oss.qualcomm.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Sachin Gupta <quic_sachgupt@quicinc.com>,
        Ram Prakash Gupta <quic_rampraka@quicinc.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798313931; l=2139;
 i=monish.chunara@oss.qualcomm.com; s=20261028; h=from:subject:message-id;
 bh=I8qHxzXbpWTJNc8PoDL46ncZYfMGt5XQbPeb6miIrHY=;
 b=CJ3QIbwJ5BePlod1agpzYvLqHmR3bs982TFagycesJF7MQgJIqOF1MYrPHILhHOdtCqmcvkFX
 CfMgJvTGbVBDEQPAVb52k2RKTHqpfBEjHBv3R7DsYmdgqvO+oam9rZ/
X-Developer-Key: i=monish.chunara@oss.qualcomm.com; a=ed25519;
 pk=R2RFu13c+46gfzaTikqwEg+aoiYYnnwa2sLE2QOs+lY=
X-Authority-Analysis: v=2.4 cv=BKgmP1QG c=1 sm=1 tr=0 ts=6b3017d6 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=COk6AnOGAAAA:8 a=EUspDBNiAAAA:8 a=swFlU4AFZD9iDPeCbEIA:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-ORIG-GUID: n-bLK8niw9lNq9GXbQRRdypLMZvosT3R
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI2MDA3OCBTYWx0ZWRfX56WT8cgUdCZV
 vMs2rhrHyELhxoO9FFJWvi3UP4TWgsaoR7d1LvA99iUVCGRDSeSt2081XSjM9gitTTkuDxqflRa
 FZLg539ShWeIKJGQHY3ZgZwcgyw8/DfKfCtZOZH98a0ukT0kPRtX3VEPbEgXwEITXSUGWH5Orhc
 wv48TUYFLs1eQL3sJJysP/6g3Km6f0eClon+LBSV6S/79OA/+uGRgnJvmZci63KcU4rF2by/lYE
 9cMypediCEujVWYdTRJQDlrvF3gA9tperfRWQPHwoO5xxNA9yR7x21lXzMblkr5CDUF+hvH10/e
 XanvWU4Y6EK7oNXEVRJZYgWQ0aYASg0NOdhZNbU7pCIRrzWRRSgqGLdYeehkC8fuRvyjYWmk3kF
 E7AAZPDLQkicha7p20rcsRiPucnBd5pvRMsaIfnVNZWpoFl+1UM3sAwcdj7Ygy1FLmpp1DOuLIB
 zewrLvcP/5nWwSK2fqA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI2MDA3OCBTYWx0ZWRfXwZs0iCzCynqF
 f8CBS0FPyS3qNuZx67t9ej4X/vNmpnYDAhWX8VyOgVqf4XKY4LFeJ4zG6IJXxtVYvL2LjypzbxS
 JpCiJ3nto6OfZdpQqnSW3ETQBSKHEVs=
X-Proofpoint-GUID: n-bLK8niw9lNq9GXbQRRdypLMZvosT3R
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-26_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 lowpriorityscore=0 impostorscore=0 suspectscore=0
 clxscore=1015 malwarescore=0 bulkscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612260078

Document the 'dll-presets' property for MMC device tree bindings.
The 'dll-presets' property defines the DLL configurations for HS400
and HS200 modes.

QC SoCs can have 0 to 4 SDHCI instances, and each one may need
different tuning.

Co-developed-by: Sachin Gupta <quic_sachgupt@quicinc.com>
Signed-off-by: Sachin Gupta <quic_sachgupt@quicinc.com>
Co-developed-by: Ram Prakash Gupta <quic_rampraka@quicinc.com>
Signed-off-by: Ram Prakash Gupta <quic_rampraka@quicinc.com>
Signed-off-by: Monish Chunara <monish.chunara@oss.qualcomm.com>
---
 .../devicetree/bindings/mmc/qcom,sdhci-msm.yaml    | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/Documentation/devicetree/bindings/mmc/qcom,sdhci-msm.yaml b/Documentation/devicetree/bindings/mmc/qcom,sdhci-msm.yaml
index cc43a3ea1d41..798c2ea4582c 100644
--- a/Documentation/devicetree/bindings/mmc/qcom,sdhci-msm.yaml
+++ b/Documentation/devicetree/bindings/mmc/qcom,sdhci-msm.yaml
@@ -153,6 +153,28 @@ properties:
     description:
       phandle to the Inline Crypto Engine (ICE) hardware block for this controller.
 
+  qcom,dll-presets:
+    $ref: /schemas/types.yaml#/definitions/uint32-matrix
+    description:
+      Per bus speed mode DLL register presets for SDHC instances with the
+      artanis DLL. When present, these are used instead of
+      qcom,dll-config and qcom,ddr-config.
+    items:
+      - description: HS400 mode presets
+        items:
+          - description: DLL_CONFIG register value
+          - description: DLL_CONFIG_2 register value
+          - description: DLL_CONFIG_3 register value
+          - description: DLL_USER_CTRL register value
+          - description: DDR_CONFIG register value
+      - description: HS200 mode presets
+        items:
+          - description: DLL_CONFIG register value
+          - description: DLL_CONFIG_2 register value
+          - description: DLL_CONFIG_3 register value
+          - description: DLL_USER_CTRL register value
+          - description: DDR_CONFIG register value
+
   iommus:
     minItems: 1
     maxItems: 8

-- 
2.34.1

