Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796430136;
	b=LJyre1hufEFLGtGRBtrtLcFBrxfyWxXMK8N5diGfKBao5WkGzeL0Mx4zcfY++s5VAYpd
	 hmlooR+ROkioOwKg10lxvDHVDgRs61VRRKvnvQgW+5AcXsg/HDl7vSMRBtcmMa14ZBKQ1
	 qFy9KDkU3DDBR/9tILGKKoPCKsT7vMlDknj9NmSlRk4X/vM6MNnAGA3ri/a4PguzeFebl
	 3U3qpY/e1n2rVqVc0Duf6+dYb9Vii/IhVnavuGyyEhX6x7fc6FJEU5T9cTw64x+pXRUTn
	 EPu7wdLhh18vVhf9qXR43PDXt9i1khCqZ5ZjQt03Y668FIxfx9M6F0pCcjfhrx1vSIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796430136;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=h4AC99SLdPiDQMppdoQqhfmn5if1Ps0mceW2NFmb4B4=;
	b=xM8bOyb3/8GsmP/eb+noLTXld6oWNG1ORkEdD6CeBxPE7hVh8AEDwnGnJLWzqtfWHF+6
	 pyrwWH7bff6ZnFcZyD6SWVfoNRJ1Qa8f3GVl1+7jLHH3XBKcRS5OrTvlLSbEPYs1V5LpA
	 Di0n0lXpRqRBjTtgRiZQbQguaIBj1OH9IQo7339nT2BW5AjoAhJEI1AgAR3Qv1ckYMUGY
	 qoVHteXUwgd+oarzEVInGDkYthxxqAAGg7LP0gvbau5fzEGcpIsticN6VmX5fug7XKuJa
	 2baAqC8ImQgVINGcc/Ioj1saUIoNSNwvTJPcSbWJzxk7hurV3wCRA+0bq/q1Sfu/0Sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nnFl6E9u;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WU0isupp;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C159E606A330
	for <linux-mmc@vger.kernel.org>; Sat,  5 Dec 2026 00:22:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C159E606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nnFl6E9u;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WU0isupp
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4Lc7GW1573093
	for <linux-mmc@vger.kernel.org>; Sat, 5 Dec 2026 00:22:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=h4AC99SLdPi
	DQMppdoQqhfmn5if1Ps0mceW2NFmb4B4=; b=nnFl6E9uUwXytbK0cmLZcRApxxB
	USfOYOcPRoyHxgh7zEtEAHlnqCMA+YZ2gPJfUAC80mAnN3XJ1QEM2UgDvcygsm9s
	K9D6/Xvzaf65oLg61CzSRwFrLdTPsGhZHoZZbigaVuWJ08DitP42AXnrNs0Q+qKf
	iRfjPbDVA+BrGUXXAk+KwksZmocfDtQfXNRPJrvStrvjCVVk9huznELJsyQUMtAe
	dSuVNOY1GO+vExwgdz96SMQ5qBba+SeTK3zDQ7PKMXOAYDKbGgJjvSI0oEHj6/Dm
	IhfKsc/SVwFf4FSq8DlkV+niYaG8Zu0IlQ2GF9ldNJoSSUTQ43htIDWqhag==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jc3u1gq27-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mmc@vger.kernel.org>; Sat, 05 Dec 2026 00:22:14 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-386a65fca25so2928112eec.0
        for <linux-mmc@vger.kernel.org>; Fri, 04 Dec 2026 16:22:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796430134; x=1797034934; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h4AC99SLdPiDQMppdoQqhfmn5if1Ps0mceW2NFmb4B4=;
        b=WU0isuppVGrGoEKSNc+dm2CXWUjBATKx6TkKIBCs9Xwb/G/eGhlcwLlBUDW732mZWi
         Pk4MwhFLRqUntpb02W+mbMxPZkGY1VDxGuRbRj/WwMEIwOp6qfLN8NzDYMEAdNH28wip
         hAUYpcTZ1hY8+UDe4tsyVCCt0Pk2VrtXF0epJ30osyTyCrS/9Zie1UVs36sig1E5sliu
         4PLgNkvuLZBiyIDctM052LnV0n/eB1pa6diLfmD6u/q5L+OLYBHFUzU5DoPO/HWEb2k/
         FS8rs+cQ+nM62cUacQPEIj796sdC5iyxL1EpQV/Bi2Kfj5UbWy0JjkUYlQ4q6FoNje1H
         NZrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796430134; x=1797034934;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=h4AC99SLdPiDQMppdoQqhfmn5if1Ps0mceW2NFmb4B4=;
        b=HIevs/B5eFBwqIckUMQwZCkt6zOdtG816EyzwKSTSWviZ6a/xVd0JvI0OS3yrpnxAz
         AsR0bN+yHOEzSeip7+07FZtYNj1VBO+aML56bvq40+9zDKwSI5TugUvSFg6a5F40s32M
         JO2P+MWC480S6wJc9EagOOJ2S/LeCR++cVWwhd/PwjeOmvvR/PTfm8MDPzOb//UHUr9k
         FkknXuPSBpk6MLZAW8Ys+n3/dgP6LoV2SjdSSEerHs7dBp+ulym2CUwV+9eZr0JqGPDy
         HhU7TKKpG9hHnhgp6+164Bq58MZUQDhMFaInJ7joMN4P6n3xcj60T/x8Sxd2P7RXEfol
         oZDQ==
X-Forwarded-Encrypted: i=1; AL+hErGJEs0GhH5S+VqO71sQpJS3ziCJUW3gd7z/9Gp0PN7hOnuTL6qKAbBSxJH38xQw1TdgyWV3ccXpvAk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGu3JB4jtTZhhT+X+fCFCD4D6Azx9Q+ka3hblry7Aed0LzN25PT
	Nd8VAu9GFhaIZLBVX3L+M0azD/iWPQKcZR4XQL++lSfrAyaKhJpam/I5L+AoUuw+2QIHgVXi6pk
	kub/ecVS+4pDDp0vg2E0E8rrBUXuHvv8o/nKvazY0pdTC7UuKrG0PaMLYJFeXYw8=
X-Gm-Gg: AZFdTZdx4WqrCa0w6Ji2dmER2K1qFC0Grr1pxf9AZMbwlarH7Z0muHUBb/WwxYcYahY
	ynQcJe76AFabGR0QBeABu+KQ6TLZTcnjISowFBxtFflT0p8ULZFxxofzViN6so28pjnDDFuDAi9
	YqgLTs9wcGQHOru6TQB+FrADHgzlQF3YuHODOOBqYHyP8Y6HbW1zcyADPcsK3c21nrkU34Wtt/W
	ecmNoaq/mg7SZNEn4jp78dWkEDMH3cwJH2LYgiaSorRRD2H/+uuxjtHEuGq0deFpJ/4Ft/nMOyG
	e2G2r5/7OEzOnOHN0xPOb83u7iuuFCEDFVtdhfyFdg9dO/VAQbD84GAcOLZIxwMq8mjnC2AgcPA
	o8dy7RoDjON9Z9wOv8D2fsqcAYUrijwNKrOMROut0G5LgHulRcnrxTEbAj1WvltMxe4y9wJZcCB
	bl
X-Received: by 2002:a05:693c:65d5:b0:387:44b0:947c with SMTP id 5a478bee46e88-387521d138amr3587337eec.42.1796430133624;
        Fri, 04 Dec 2026 16:22:13 -0800 (PST)
X-Received: by 2002:a05:693c:65d5:b0:387:44b0:947c with SMTP id 5a478bee46e88-387521d138amr3587309eec.42.1796430133002;
        Fri, 04 Dec 2026 16:22:13 -0800 (PST)
Received: from hu-ahari-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bb368sm16370025eec.10.2026.12.04.16.22.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 16:22:12 -0800 (PST)
From: Anjana Hari <anjana.hari@oss.qualcomm.com>
To: ulfh@kernel.org, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
        adrian.hunter@intel.com, anjana.hari@oss.qualcomm.com
Cc: linux-arm-msm@vger.kernel.org, linux-mmc@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        shazad.hussain@oss.qualcomm.com,
        manivannan.sadhasivam@oss.qualcomm.com, nitin.rawat@oss.qualcomm.com,
        ram.gupta@oss.qualcomm.com
Subject: [PATCH v2 v2 1/2] dt-bindings: mmc: sdhci-msm: Document Nord SDCC
Date: Sat,  5 Dec 2026 05:51:49 +0530
Message-Id: <20261205002150.2655647-2-anjana.hari@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261205002150.2655647-1-anjana.hari@oss.qualcomm.com>
References: <20261205002150.2655647-1-anjana.hari@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: gX3vEsfWWHwAfJ0ulcFC_O9Dwuwlg-Iz
X-Proofpoint-GUID: gX3vEsfWWHwAfJ0ulcFC_O9Dwuwlg-Iz
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA1MDAwMSBTYWx0ZWRfX4iTf4YQIRlCo
 RKdmQvajz5m2ckfDmZd38v15476Aj1f5S4iRARftvnGbsSkYXOGEdvyZOk6eJqQb8sEkIUM90vj
 X5GzzmrQtg2eV06fkUFeTB7e/VGcv4doS1Fp6wm5e2MHvbgsKhq8Zfa4HZVp7YUdm8t1wfu22MX
 mUoVirXAWsTIzHtRhsZ5sGTz42s60wHJ6K+a0gXO0ODl6GXm9zvv/4+Xu7RvquYhGa1mpApFWFN
 0e9H7hmNtE81vOuahipzqh6EEYRA0Z9Z7nPPxPUhighgEw3rhnXTsJFd5JTWZqita2wex4Cim7T
 J9bjn55QbwUh5vr8rWUk4sIO/XqwiSI2hblGiI6auhclUi9giirzaWoJbFtzp2RrU+lMsPREfN0
 Zj/X+PYiHPZT/NSomsXPuQO9nbvqsYsOHufPo50Yd7uogrlYEbRbIee3cTTyeYYiMMO7QRs8uq3
 uwx6xLPeWbWNnF7QqDA==
X-Authority-Analysis: v=2.4 cv=f73dl+yM c=1 sm=1 tr=0 ts=6b135936 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=gEfo2CItAAAA:8
 a=EUspDBNiAAAA:8 a=o3jdfBYt8dMtDUvNEAUA:9 a=bBxd6f-gb0O0v-kibOvt:22
 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA1MDAwMSBTYWx0ZWRfX+oDKFkMiFm+t
 bL1mLtya3vusFTxlXOnxpRZpvrEu8LNItP15WKkQk7G0pC0tm080EmSMkJGwcLKxTV771ZNwNqk
 2m4ghOEWD0wTyoD22nORZHmkd7ZveY8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_05,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 bulkscore=0 suspectscore=0 impostorscore=0 adultscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612050001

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
 .../bindings/mmc/qcom,nord-sdhci.yaml         | 89 +++++++++++++++++++
 1 file changed, 89 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/mmc/qcom,nord-sdhci.yaml

diff --git a/Documentation/devicetree/bindings/mmc/qcom,nord-sdhci.yaml b/Documentation/devicetree/bindings/mmc/qcom,nord-sdhci.yaml
new file mode 100644
index 000000000000..883a607accb6
--- /dev/null
+++ b/Documentation/devicetree/bindings/mmc/qcom,nord-sdhci.yaml
@@ -0,0 +1,89 @@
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
+  - reg-names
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
+        reg = <0x000b84000 0x1000>;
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

