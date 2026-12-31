Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798720525;
	b=rg49/oEPhNZiX72Zoji6nMvGHDQ1n9JmQVeFtegtiC0DZsVY+a8rJEmUTu8ZYiwvaM83
	 7lq9C86Jfxa4RVXd5akxpH8uc0rPn5QDWg4FX2hyxsnEQsXdlPjGu6URn4A26uPZ2pbhS
	 rnlCCNfdwVPsxIoXxLMHknZO/rdJDBNNKUuYk8+EgND/f0nAjapbme0XS6T+oEnnZ40FL
	 g+DiZmLoo8A684LXkBbpEIEUhdWZYOyuzFV/bkAkn0QE/gZaN78hn23mWUsdkS8Zm+1Ep
	 lkdQly6p3joIzJ5QtMWQB1/ApTSmqBAnvlElS3Ps5MfDVZJ4QtoKy9J5u3YsZdX6idw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798720525;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=SLF82bH1cOfTUg1XqqiP7IZsKCwK3fKLX6/hgUdHFlk=;
	b=vueN+prVqe52v70lbcs66xkwo6OTW4piCpmncm8+xKW7boxu63HMvT0/ClDi7Kn3zK+L
	 38FrxEDYUlegN5tL001es8XCFIJy5kWIcT21UxT1CsD6tya+t8bAzDm+h48zEQLCbzZFe
	 4DKzoEik/oNg9e2SQSEH8uNiMkImBJu73sZVcs/0ugTyNTGro4m8MTArTu7YL10Clw9VJ
	 5nsOAsUP8e0C0DerVT+Edlm9czCdX6RBH+TRH5sbkwB+1zvRhHwYCZ7MF2eC1p4mBmrPf
	 Yy7r6PRY238L0EYv2ujm+mIAruVvpa1AqGpZmXSxaYoZSb/mBkzC7oBQyTov10SmSfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VQF3GN3S;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KAyc8Opz;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06777606A688
	for <linux-mmc@vger.kernel.org>; Thu, 31 Dec 2026 12:35:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06777606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VQF3GN3S;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KAyc8Opz
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BVBWmpG3561678
	for <linux-mmc@vger.kernel.org>; Thu, 31 Dec 2026 12:35:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	SLF82bH1cOfTUg1XqqiP7IZsKCwK3fKLX6/hgUdHFlk=; b=VQF3GN3SEQ/uDvAX
	cgf8pBqJ4gRSpruw2wtmvlkXcQDRQ3voDFga9vYhjaGBVRTb4PKOKCCDF4YBfeal
	nmY3rSwvOtyQVCFYZbFwo5YNLySKEoGqMxp7QkWNJhukfWV3AjKokKxWeGkMezMk
	yBsbbeQzCowQsvS8M7oG2qQKlzI6oz3VyMA7jG+eDIrz/mWlqDA51ibT2PuGv+X1
	OiIIV+BO8WrqEfyAIjoSisgBiIp6g2/fwCI3ssaBKwJMaO40Si3ziRkCUfOAfNK0
	7hEGycH5zJI7FEada6UYZUmvER+4ELX6bRFh14B+MZZR10XnA+0YPL//vTFKLmFQ
	TQ4dLg==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jwp9783sj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mmc@vger.kernel.org>; Thu, 31 Dec 2026 12:35:23 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8f24b84d7f3so5709974b3a.1
        for <linux-mmc@vger.kernel.org>; Thu, 31 Dec 2026 04:35:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798720523; x=1799325323; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SLF82bH1cOfTUg1XqqiP7IZsKCwK3fKLX6/hgUdHFlk=;
        b=KAyc8OpznkaBuPh0uESjwh75XN2ljoRUqcvBKI0JL1OeTntYcHyJufYgE7uQJp6Jc9
         Hh9OTPDew6lVoMjrc+xR8/J+YUboMLx+495MrHfZ7IHgWpwyea6nb15qom3Is5xRvyHu
         GxJw5f9tMRQ7ORifqLyzTAxbzCGLfAFGfd3UsLiKZ1YclMpa8WhzfBe0WH14goI12eug
         BHHCxDsKzx64nZMNGJPeZMXHouaHrMhYm6p1VYR0G+2UwSHgHQyRea+7g+SgPWIOudmu
         hlxswYr1oz62DFXgkRBlSvnP/SeAgqSUuEKo/f3MStv75PiIym0io8sdcEkw9k4JIRY6
         yS2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798720523; x=1799325323;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SLF82bH1cOfTUg1XqqiP7IZsKCwK3fKLX6/hgUdHFlk=;
        b=1lZDIomN4ETDcgcrcJpktcIY6h//R44uM8wzfv8NNzJpZU7qTbjOmtewDwLmzB8hzn
         KIwepBhpxEhf8hli2fuIWxHQc73vVZuCSYs21coG3NdgFGIkvAOxrGStTCOFDVGiab0E
         zI2IEX3RImrRy30SrlyruCUv/Ip5JzSF1GIfufElE7/VN51Nv2UNnMDaiON5ygFYRANd
         13AM6cmt/UFzpKejTHdFRoUwyyWyNHSOsD/8xBOHC7Lh1GWpQtNfsWP8Sw4fJVMtwljI
         Q0FEaWuYgU99+Wqx+lDxaVkUk7JRNqkg61Fqn7VwIYLVJv8qZ8Uhh3hgrduictzz2h9b
         7Q3g==
X-Forwarded-Encrypted: i=1; AL+hErHOme5300MnWI736mEx/PJJF/zs9vkRRkCfiL8x1L0MQ+JJybiIhFYE1SigpGjH7KZ1fGQbhrsbzOM=@vger.kernel.org
X-Gm-Message-State: AB4q+uF6E7NBl5tVpW7rP8bxwA4G8fWjTig6I6givxs8NhQVxH8h/4kN
	8Nk09MDwhQkuB8HoQjU0kI1Ww+VkwsQIl2BkQXO9QExI6B1omiKSJ60u6Rcmpe36aQXTh5ktXyY
	z8/SO3T4aE+AH6kwTucz4cDqkriLkF+kUKU4ghbx8Z11t2oglawSlpXk0zV3SBhk=
X-Gm-Gg: AZFdTZe8kBiWRqHZ51Q5T4Mc++ehs5HVBtcC8uEJ/T9NXJBQrQ9FAsoQUQK5yo0fkSF
	4vI2JLL+xZj4wM5ViHlygoduj2zAr9wTPy9829SZK31FmySXa208yrHJZL5AIr/YLFZrAhcDpUG
	cfdib8kPzJ8P8+4cH3TL/qcmtnk6iwhZSWISNAcJU/4f+StAIOFcqbx4XxyCZQ6Shk+hzpepbuT
	E5ZX+qAsMr/SeKVGOTPO6jmq+9+7HwNs8kyya/ztyQwoJU+xOW2/n63kv3/zGVqWcmErqiRMIW7
	ZwMMOfRVr08q3gxjkjuavNdxx18QfRaWi1jDocm4Te4UPmo4fmA/IWgjF2iPShsoU8xC6i1VMCI
	OmOOFpIZ7SQpOzhXH4vcnVGrchwFUHV3y1MQXxHFjfoB3xVxsb5uxKVNJhCySi/YnaQ3vNPywLc
	9JqJLFiHFN6zllulcBaBg=
X-Received: by 2002:a05:6a00:b48:b0:8e1:6df7:662 with SMTP id d2e1a72fcca58-8f274da3fbbmr25536262b3a.11.1798720522880;
        Thu, 31 Dec 2026 04:35:22 -0800 (PST)
X-Received: by 2002:a05:6a00:b48:b0:8e1:6df7:662 with SMTP id d2e1a72fcca58-8f274da3fbbmr25536235b3a.11.1798720522333;
        Thu, 31 Dec 2026 04:35:22 -0800 (PST)
Received: from hu-mchunara-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246252457sm27129217b3a.22.2026.12.31.04.35.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 04:35:22 -0800 (PST)
From: Monish Chunara <monish.chunara@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 18:05:08 +0530
Subject: [PATCH v8 1/4] dt-bindings: mmc: Add dll-presets values for HS400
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
Message-Id: <20261231-sdhci_dll_presets-v8-1-e74ed06bbc97@oss.qualcomm.com>
References: <20261231-sdhci_dll_presets-v8-0-e74ed06bbc97@oss.qualcomm.com>
In-Reply-To: <20261231-sdhci_dll_presets-v8-0-e74ed06bbc97@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798720512; l=2139;
 i=monish.chunara@oss.qualcomm.com; s=20261028; h=from:subject:message-id;
 bh=I8qHxzXbpWTJNc8PoDL46ncZYfMGt5XQbPeb6miIrHY=;
 b=AOf5uZe9zFgTF2geRRG3E8ilTbmA73Hdf8FfrwNVPHGz9+OyCVN+L/AVEMlE838pFZz4myjOT
 sTD614jRHHACp9pLM71P0P6ez/0bZCcPROW/+w4J3SG6pkULAWSQCIr
X-Developer-Key: i=monish.chunara@oss.qualcomm.com; a=ed25519;
 pk=R2RFu13c+46gfzaTikqwEg+aoiYYnnwa2sLE2QOs+lY=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDA0OSBTYWx0ZWRfX+SdUrk8cmTre
 hqobr0OYQlqPuVEKDq5UhxdXqBSZZ8flarsP6hLy37NnpybVE1OvamQG4IxwLsRRzIaVWdzyU6t
 brqHhwB6i5lx7qiUP/eT+NfcFLFCUwc=
X-Proofpoint-GUID: 5d-tmOjkGQCEVTVo3topqkNm5APqRvhn
X-Authority-Analysis: v=2.4 cv=ZZ6IpcVA c=1 sm=1 tr=0 ts=6b364c0b cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=COk6AnOGAAAA:8 a=EUspDBNiAAAA:8 a=swFlU4AFZD9iDPeCbEIA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-ORIG-GUID: 5d-tmOjkGQCEVTVo3topqkNm5APqRvhn
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDA0OSBTYWx0ZWRfXxP6C4RoD2DzA
 mfLbYrtlZBQaJ64li/eCCUDaRIs70dY5KB99Lj+C7ADnNBR8hbaii0tgQ/y4NUktQh5yE15zEv8
 ozi/lMBLkmMc6xEP5bbB9LTXenXPxGuc94NpzuUJCWEl64sdYMhgl7btqCntWStcnJjbiv+9LRa
 eCwaXY1LOxvJ7f0Goa51bKuiJTwZzDNvxRKxmsf219tBuZnokW9W/CUTdIj/TjeoGJ8OOudm6in
 RwzqWrgfLQEWxgS1ns5LfXL5BYvM/LD/26ZiT9eVIrnn02JkIPRJeeTXzTulse+vMaKpwcAh6yg
 Ql47LNSNXu8OSW5skBP7fBQ4p0i/fRUFusx6BHhge5nCcsZ15W2k3YnU6ZxoR3DFQazt0e53Ies
 iXStFpS2ceiCq1lBsMjg9S+OT+2QjYuPekEEJFQ8POKBNqtFV0DDU5YLIRRiA79N9pn0oZs+0GX
 S70uQeyfTIjgUnUChww==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_03,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 clxscore=1015 adultscore=0 suspectscore=0
 malwarescore=0 spamscore=0 phishscore=0 bulkscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612310049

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

