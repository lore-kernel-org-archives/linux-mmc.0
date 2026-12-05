Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796438231;
	b=O/a0n7vndliUDebX1vMKCTGvzeEx6bWCph0AZyUMbremZCusdRGguEl5bgrW56Onzp10
	 +XIT+0j9k/YtWMTxpp9f0iDYGGoXdalNRtDlEeeez4TMNUY7IIQKmf3YnCdLMf5SH86U3
	 ElzzS6iuVzHrVXciFfmOYsw1VHc07z/MQrEU5EHmveHj7srPxDtOxUH/8dK0p/5tih8rj
	 GKuGwMrTvV4C62uqkCw6jHZL3r93nvv6k3CcMLhKbuDgeljAW7I+yKhswOO8KFFgdOP6b
	 +EqdS2sdGIfzFKdFCpQTJ7tcu+Esh9lVmosuLsY3wRdUcQ4W6kh2zp7BGoTJoFZV2QQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796438231;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=IdPSWf3F7bwHI0uoyOlzSrz0/cqxF9qUVEUSwrred1Y=;
	b=k0OYREe0+UiTLyBTj4NUwJw0Mt3hTAHCh0VeP1scXYcACUIdeeOa0ZR4k8EGY2AeQ7II
	 2EHllT4iZ3XHQkuMbZ83yrFByWptEWOQn7+DzCxQyXiWmrXBzTHLzatJFK3L2du98EoMV
	 VDoa28YBxcXgirfT+/yls2hPGGHbYwndFF/zGZpFNNjmKBODGDjNhtY4tij8DyH42utr6
	 rsWQaGTjzbKOg2+RzyQXmle0c4XpIoynBW+ElAPSYVM33WhG2Yv1d9pFf9/UhmWCyh6WJ
	 e+AoAZglZo5eQnsq1PmhUCT/5iNYqJYBBOenlfujQnsKikTYrw2IaysFDYvq6L4fIfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kezeKJEg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KSGCe5am;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A82FD606A335
	for <linux-mmc@vger.kernel.org>; Sat,  5 Dec 2026 02:37:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A82FD606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kezeKJEg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KSGCe5am
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B51VCsY2059149
	for <linux-mmc@vger.kernel.org>; Sat, 5 Dec 2026 02:37:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=IdPSWf3F7bw
	HI0uoyOlzSrz0/cqxF9qUVEUSwrred1Y=; b=kezeKJEgkHALva5h+hODiOiiPSn
	8NZLQkou6/MxMSVQulv+PS/xGc5q3SlJQG2NtBz5IWXoipvoRh0vezrFXLvNIPi7
	B/Z55kPxqFhSeIf++D758f7nvO3yvBCqx2KL/DUv3bVwBiiHFqJeRiPdxRMKO7Hs
	dCWq0SZSLoBnxOjeM0PBz7nGcWw6WjpFgQJlNxogg9yFO0jlln3xKVig+UidVnCs
	7FfOSjREiLhMWAPzqxEmmBkvbjQh8bHIdgkZX8EUlQXDtihZT+sV/tlKfrvEWjpX
	kNh7rzbZ6/Lw20e1sXqTsePXXAxRWmaXsKWOMW3cFFHJs9GZKCdVE93ZF+w==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jc3u1h02n-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mmc@vger.kernel.org>; Sat, 05 Dec 2026 02:37:09 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-341eff9e381so3528640eec.1
        for <linux-mmc@vger.kernel.org>; Fri, 04 Dec 2026 18:37:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796438228; x=1797043028; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IdPSWf3F7bwHI0uoyOlzSrz0/cqxF9qUVEUSwrred1Y=;
        b=KSGCe5amZ19bLDqv+i5Q++GFKfUfrTPeLyPG4566rqZy9hIUFowwIxCqu00ytwJvLx
         /9BTk8H5irunQLowynjDDn3ayknoK8H5sXW5iqza8UtMrPa460wlzv15B/fQiidWexzJ
         5+YHobEmQgHR53XfzQ6lUznj2A9s6Fx6ocXK+ZsPzOwgWqWxRo9JegSYRvXfOqOGwpuX
         bL0qtA3kzoUid9604pZl3XYDbEQYn95Ftf+MqN8F5Ynwy0/boT4uaokAY5sMlfDGA/bx
         Uq0O4meOE4AG48ydy6eyjfCA0PFGXBEsDhKGeQBQ79QM1Ban39sltsp8v6avajjr/DEZ
         HRwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796438228; x=1797043028;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IdPSWf3F7bwHI0uoyOlzSrz0/cqxF9qUVEUSwrred1Y=;
        b=FHmBbLd/pgtwGjO/bEhb4p8lcohBkzfUGjYh4n51I1tN/AUzTdjBfmuH6AdnSzEofk
         evtnQNfupM03ouRd+j1eCDnicg/9Zin2vbT6+uEg37n/UJ0hStURngV12VhCIi+rXvS5
         rCuLUnSMUYPsWbnzkiNtA4Vkan5hWqq6yrEBRWx2JPfqlmIi2RSXOSEjzME2dGveV0cC
         8jFl7TGBzEP77skujX7R1AoquaRXlk9TKl84xPuTjhyjeStc7IvaEH7bng5bt8LFmLDl
         AfR/RznFBZjg+Y02QNh04F2EoMxsl5ZH3Q7Qu6ysbJyvMfGOhuD2nBeXmB5egglhgHK7
         15Tg==
X-Forwarded-Encrypted: i=1; AL+hErGKwIeJXDHlvRtw3KJBE4HDHGqTdTczFEsbLbVrbVNoomdT2DSYXYwrX5MJgD/71wU8aZODo5URpM0=@vger.kernel.org
X-Gm-Message-State: APuU4Z+4XW2snmhLD/QukU0183wEtK1FhDdqF5utuCwkqUILm9cZ34e4
	OHSY78b+4afHdl5bDanKriwMvytq8iGUWyC6lDYMlb+60SpdZ5Vsjnwcme+a+D0QnqWKoLKrqK3
	FOFMgx5MqPlcVclK8jP2AWg04X+GmvDhvxnodqNI3COsmKhnIlayseFyDC0UuG9g=
X-Gm-Gg: AZFdTZd+ZPZ18f3gyVS+dTqFyBZaRddklSDuKatZLtcAzJywyoGVH2arEM4ha8qUN1o
	ri+SgEc+YgpCjfsdwoqCV4XUB1AUa0b+llo2130AJCLlRWGRl/0f847av1bJkptYI4Kkvh8f2nl
	Fw/uJmRboZH7YgNfgUPMmGn1URHhuV8KhHWEcxD1OxbFDm4ofNK0pX4guuvJpHS3hgVkeP7jzNz
	eDRLu+QaxUjM3FcHvx/4p2/HrtCqEXcXJSioW2PTY7zerhzAdi48v9B6ZNQUeRQUOSulWmqi66U
	oL1TJefGhnCPExaArlbS1z9776fGxh2qzW1bT/xaZuBR65oR9SV+XhHjWVYfngoiPV+NLDw/F9X
	A5QMSybXcU0vwEoefQEc/rHrXOxyvEHoxTJm5fIJhjFumLepfV8r7nBCyniT9ax1TMP98bbxlJp
	cS
X-Received: by 2002:a05:693c:39c1:b0:36e:aa5c:7851 with SMTP id 5a478bee46e88-387521be87dmr3735942eec.27.1796438228437;
        Fri, 04 Dec 2026 18:37:08 -0800 (PST)
X-Received: by 2002:a05:693c:39c1:b0:36e:aa5c:7851 with SMTP id 5a478bee46e88-387521be87dmr3735896eec.27.1796438227779;
        Fri, 04 Dec 2026 18:37:07 -0800 (PST)
Received: from hu-ahari-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c602sm17733792eec.7.2026.12.04.18.37.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 18:37:07 -0800 (PST)
From: Anjana Hari <anjana.hari@oss.qualcomm.com>
To: ulfh@kernel.org, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
        adrian.hunter@intel.com, anjana.hari@oss.qualcomm.com
Cc: linux-arm-msm@vger.kernel.org, linux-mmc@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        shazad.hussain@oss.qualcomm.com,
        manivannan.sadhasivam@oss.qualcomm.com, nitin.rawat@oss.qualcomm.com,
        ram.gupta@oss.qualcomm.com
Subject: [PATCH v3 1/2] dt-bindings: mmc: sdhci-msm: Document Nord SDCC
Date: Sat,  5 Dec 2026 08:06:47 +0530
Message-Id: <20261205023648.2984145-2-anjana.hari@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261205023648.2984145-1-anjana.hari@oss.qualcomm.com>
References: <20261205023648.2984145-1-anjana.hari@oss.qualcomm.com>
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: n1E2Ci1E14wXABKQ11bSiEc3kXGJI0oT
X-Proofpoint-GUID: n1E2Ci1E14wXABKQ11bSiEc3kXGJI0oT
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA1MDAxMCBTYWx0ZWRfX+AVTSkqbpFY2
 yrAINkJZggsceNKv5W5jU0VDwG3KNad33hBmjoVY1N3gkefwxJs7AnqUAN5Wc+bQ0QhTwZyutSK
 y5Q4ijGxPIsz0ASJ1WAblkbRaoB+1pFCFlr8gswG3ArXiuCPigVh0NCP/YwfMmRVTzkeIjDB4Qu
 qv4XHTBnfbnM301MJyDejudocg0bY9MQKDkXzTqAElgmV9/xV+hcMME3lbi0fEqjLHQHgxZjWp2
 fdpqP3N+xw8V399h6C64qZKGYKCQvGFp9EedRs0C2f/mQBLzqRzUjh0SHFS9srpCuyerwjWFHoG
 k5V9/1chmFIsch72hZ/8wZeJ5wm76H8sKr9PKG80mf1+Oh76MWC2doud+yvjx6hZpSxXFOPQ+2I
 FdMWo9tmPMJ9h+3q5Ct7Yvs+ZRLaFtBsjgD4vP9G+ordswQMrT6VUil0H/YKnk/Y4lIxxM7JWND
 Q1xDA/e3finwddhz1jQ==
X-Authority-Analysis: v=2.4 cv=f73dl+yM c=1 sm=1 tr=0 ts=6b1378d5 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=gEfo2CItAAAA:8
 a=EUspDBNiAAAA:8 a=o3jdfBYt8dMtDUvNEAUA:9 a=bBxd6f-gb0O0v-kibOvt:22
 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA1MDAxMCBTYWx0ZWRfX4zB1nRxLu2Yr
 iRrXxVyH1KConAzGeeciLgKPAQ9ppmsk8de0WJ16m09TF52lcEp2jaOFpHgnKURAkUshcP2q1N5
 aB5LGTXqUyIU4uTKPFepfqipWbGiD6o=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-05_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 bulkscore=0 suspectscore=0 impostorscore=0 adultscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612050010

Add Device Tree binding for the Nord SDHCI variant of the Qualcomm
sdhci-msm controller, where platform resources are managed by firmware
through the SCMI power protocol rather than being directly accessible
to Linux.

Unlike existing sdhci-msm variants, this binding does not require
clock, interconnect, reset, or regulator properties. Instead, platform
resource control is abstracted behind two logical power domains:

  - "power": controls the SDCC rail power state.

  - "perf": exposes the supported clock frequencies as OPPs populated
    dynamically by the SCMI perf domain driver at probe time via the
    SCMI performance protocol.

Both domains must be listed under power-domains with their names
declared in power-domain-names.

Signed-off-by: Anjana Hari <anjana.hari@oss.qualcomm.com>
---
 .../bindings/mmc/qcom,nord-sdhci.yaml         | 88 +++++++++++++++++++
 1 file changed, 88 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/mmc/qcom,nord-sdhci.yaml

diff --git a/Documentation/devicetree/bindings/mmc/qcom,nord-sdhci.yaml b/Documentation/devicetree/bindings/mmc/qcom,nord-sdhci.yaml
new file mode 100644
index 000000000000..59f794ac47ec
--- /dev/null
+++ b/Documentation/devicetree/bindings/mmc/qcom,nord-sdhci.yaml
@@ -0,0 +1,88 @@
+# SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/mmc/qcom,nord-sdhci.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm Nord SDHCI Controller
+
+maintainers:
+  - Anjana Hari <anjana.hari@oss.qualcomm.com>
+
+description:
+  SDHCI (SD Host Controller Interface) present on Qualcomm Nord SoC.
+  Clock and power resources are managed by firmware through an SCMI
+  server, so no clock entries are required in the device tree node.
+  This interface does not support command queuing (CQE/CQHCI).
+
+properties:
+  compatible:
+    const: qcom,nord-sdhci
+
+  reg:
+    maxItems: 1
+
+  reg-names:
+    items:
+      - const: hc
+
+  interrupts:
+    maxItems: 2
+
+  interrupt-names:
+    items:
+      - const: hc_irq
+      - const: pwr_irq
+
+  iommus:
+    maxItems: 1
+
+  dma-coherent: true
+
+  power-domains:
+    maxItems: 2
+
+  power-domain-names:
+    items:
+      - const: power
+      - const: perf
+
+required:
+  - compatible
+  - reg
+  - interrupts
+  - interrupt-names
+  - iommus
+  - dma-coherent
+  - power-domains
+  - power-domain-names
+
+allOf:
+  - $ref: sdhci-common.yaml#
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+
+    mmc@b84000 {
+        compatible = "qcom,nord-sdhci";
+        reg = <0x00b84000 0x1000>;
+        reg-names = "hc";
+
+        interrupts = <GIC_SPI 261 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 227 IRQ_TYPE_LEVEL_HIGH>;
+        interrupt-names = "hc_irq", "pwr_irq";
+
+        bus-width = <4>;
+        no-sd;
+        no-mmc;
+        non-removable;
+
+        iommus = <&apps_smmu 0x1580 0x0>;
+        dma-coherent;
+
+        power-domains = <&scmi34_pd 0>, <&scmi34_dvfs 0>;
+        power-domain-names = "power", "perf";
+    };
-- 
2.34.1

