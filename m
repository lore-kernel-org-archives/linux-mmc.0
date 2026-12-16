Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441460;
	b=Soa97KJvSlM7yBIzKSazvQdbtPZtCZXPZxHR9EPJyoYe4svk5FZd6K/zHhxQl/zXzTB6
	 AzxW5pZuD5hJSR06KP+ZPdepJO4+k2aKEZXE9NSC+sbDcsbH3znzwwKOdDkw0EO2qtYOc
	 5N6RNgV+ex2CiPf53dBio5z28lgwf49kMUPTG+Y8xqqH7MS/a+7FPnyNvA+Vh9YNJRNgO
	 oErPx4KALth+s85yizg4r5WvYiGfBtTjuByZNdkYZTgapc8eQfW0oI1Hdv6Cj0JdBrjdL
	 Jz52ewQ5dkt4+YWLe6j49463QN817p3JbXU40enrn5VYENa57OGfGK2dmrlYn+zxaKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441460;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Joz3NZVm8IVFUI5Yu5X+R7CuFtTWBrjRHer3b53erQo=;
	b=mcSSfc6STiaf9Xhmz0Utu0gxrTd+Y888soyKfADXY+mbnfGghNmfyAi7ZtIkFaXHFQJ0
	 gWRozsyRkd1a20cAYWyCxirg6euPVOyT9faMX66QONLZwnnna0Y7WKDXxm8eBPNa3dT6u
	 3jhXS73v/yZdDVIHpQC1jEMFgOvOFgWeyW3u645a7noWOk8Ag2LfzbyU2XCT3Lb/o9wPB
	 HFtktciPFwq8mlEG0yyTKaJB1Kr+qF5I6172C4EL4oWx1fnbUvE5XYuCHigHee0IqX2H1
	 btkm2WOF2XgjMXMTzV34I+90Mb1gxBRtCyBTyR1BFoCTmeC5sghnmrb1bLjHnSa39Ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XjMVlaYP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XV9k51al;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6175606A327
	for <linux-mmc@vger.kernel.org>; Wed, 16 Dec 2026 17:17:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6175606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XjMVlaYP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XV9k51al
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGFpFUb2019241
	for <linux-mmc@vger.kernel.org>; Wed, 16 Dec 2026 17:17:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Joz3NZVm8IVFUI5Yu5X+R7CuFtTWBrjRHer3b53erQo=; b=XjMVlaYPaRJl2a/7
	A6wyWdcUwRClbL2GYqOTdfL0WbncG/4KNBnH5UekgIR5SoKYMN+0UiIZxTgmV2qL
	d5rDeRXcjijsfjrXdJpUciVMEH9LAI8cs7ig1K3YhEgDytVNeiGhw6/F7ur7k+W1
	MFnoFYVJjXb7STiQ4/ydMSyPv9qrA6quTHEeSk+ioRqoO3ChWuCIxufi5nEzBxfu
	QePs1RXi7/F37gODS9FhuHlHGwqqzVNYDxeYksER9DGmFVKUYAKIgpzdpc9wdOiL
	3a4w46SSPtxXSDR0G+ujH+0K4ix8qIQjJgSlHRgJNAZsGLNh2cVpGu7KIrrXhsaK
	dIhv3A==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkse71k3g-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mmc@vger.kernel.org>; Wed, 16 Dec 2026 17:17:38 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b5dd3ea77eso2043104a91.0
        for <linux-mmc@vger.kernel.org>; Wed, 16 Dec 2026 09:17:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797441457; x=1798046257; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Joz3NZVm8IVFUI5Yu5X+R7CuFtTWBrjRHer3b53erQo=;
        b=XV9k51al+ulyYRSr2QczdLsposy9S7a2V54Bzr4DbnME6N0qIoSi5xemHfdDYdGoue
         RN/Kg50UUMIKLZnk/AfZ1RBBDD00E5u/aVwqxtUuT+1VyJdT2vfzns18CmcdiBZ/+Xv+
         crH8rDlb9ilgnmwK5kCbHoID1nRWZgZbju7HCq4PXkChlw4tIfNKbQDKHBKpb7HU3wI6
         rGszfRf/CNjrtdx6k1ReIobQX3EftE8LWTl6xodAz+ZzLK8EX0W6exuvX6wo6Ab5FmiC
         1DmPS2H6JXIb5xH+4Mn0PxIDOniQw0Zi2pFqdJt0ZTU791GZ/Knas0V7yur2T6DSm3Fq
         DV3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797441457; x=1798046257;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Joz3NZVm8IVFUI5Yu5X+R7CuFtTWBrjRHer3b53erQo=;
        b=qOUKxxo33KUZlI4nIB1It//JMPGm7Zk6IpUe1J5x1y8W7K8YGo3/V7cuG/drgOLoi+
         ycH5jJUcb8BLAA43dnv6qV5A05B9T+q04C12tOO0AKe0YXzaK2v+WCCr4giawlnnuB1Z
         n26rh4om17D46wdfZEXWI50wkqR4Wg/KsnXWQFERX2q4S3whTAQWyXwfMxCsDxQhJRZ2
         sg8Bxe7vuMMk5pjy3CX7aM5BF2l/nYhxCz1wMccqXpHNC47J5gn3ljh3bPdiW9Kvnc8P
         Hlsy8rHmRXHxOtaHWL36VxhcyhvvUwJOTtR0JlBKhnx3QQU/fFRu2Nr/VK5qbJfrazaB
         g9rw==
X-Forwarded-Encrypted: i=1; AL+hErE5+/vJEEBK3DKlJ9Ho1VMB4A/SDnBtkcJb99jEcgEJ93mNgDitsv6BSR6AtndOoFJejSzormv0pJQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGgvMClzAsZo+phhsosezB7eBnE7rysbFP8xNQaOg+XjX62VAb7
	31CrulZ7SpmAGQGArFCABz6HmGpUsYT/fd8FdyNOowYnLRPdJycscI5tXWFu0za+oGk4T2j6G9f
	uoAjFLnk5IRaUYiGZ12vkwaJD5JmSJZYIDQqz3nQ0qm/VNmwDnL9XXOxaffxQUgub8SS4E1A=
X-Gm-Gg: AZFdTZdLeSjSBGg9XJ3KOZbxelEkFBhau3rqYgJ/BAYB5nFTYiLP996WNVSGKBqnJVV
	lwD/kxqpzqHcrY8ol2Tboluh5pCQr0PwNIvxahzd3V65aU0x4LN1ZHW56pwuPwk24VCZ8Z6lUA/
	NhjVAaicACTBoT7NVIE5/6V1PQzr4ivMkLPiDaPzYp+LjvjddqzjSQCblayEXiQahSzejvg+MSw
	Nkcz89sMuLxlYm690Kz9GixrvKF+KSzKPS1jPhxNcGR2Tb+Pmx1QIDHGlzJroQcPbEE6PbuEwGZ
	k4UdIAwQlg1ixOUQAKIY3VJVLjEc20tFermBu+Gdg2+fT/ubh+J7sI+/0nEcRaX4hVi0a/h7EZb
	KndYp7WQ7wcxETeNeabO43mYEfZzNbGxnzlHSh+K3dQPg0MIa9hxIZrqqHB2Ca1cYUH0f4k4Hv8
	cPrJfd4auLcBb70nm6TA==
X-Received: by 2002:a17:90b:4a90:b0:3b9:47cb:f674 with SMTP id 98e67ed59e1d1-3b947cbfa3emr2738173a91.52.1797441457329;
        Wed, 16 Dec 2026 09:17:37 -0800 (PST)
X-Received: by 2002:a17:90b:4a90:b0:3b9:47cb:f674 with SMTP id 98e67ed59e1d1-3b947cbfa3emr2738151a91.52.1797441456802;
        Wed, 16 Dec 2026 09:17:36 -0800 (PST)
Received: from hu-kuldsing-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351ee680sm11806311a91.9.2026.12.16.09.17.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:17:36 -0800 (PST)
From: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 22:46:15 +0530
Subject: [PATCH v4 7/7] soc: qcom: ice: Add runtime PM support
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
Message-Id: <20261216-qcom_ice_pm_enable-v4-7-2c5ffbbcb1a0@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2OCBTYWx0ZWRfXzeoVatrUcfaG
 6u+6OZ8lXFWBACRxAX7xrvBiJLzwZnfuWUTRqxktzQ6XbfwgtdiaBhk6PHg6Hbmz27hQ7fxi1Vy
 lSyQngEaAtubksV6BKL6DbVYAqItAM4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2OCBTYWx0ZWRfX0P2ucwW+AKJM
 jBTP2eBjwHw56vSbXQKvjzIEf805n/eq1XCi5AZa2MX0ScAkXkBulN8IcEavrNJhOoE3294l8Bo
 ikwK/8MjZBWFryqyyZYonE2A2MGz1qw8lTMZZm8KbWuthDMsog5PNiOKkiTOj7Egx01FZa+rL6J
 i6p4jVv0dA/uBgg1I8or8++b/4Ud6YX0tXDMfNPjtBbYJoiYSxRfqogBL1mBFMr1CLtaMabY6al
 oLECAbGr4MgBi4X/dkQlPp4LBOfJMw1sqX20HG5ZSMxNcbAVzbW7/FhkDkojtDvTBWF77mG1IC6
 IWSCCw9iqdUc1lmmBUoH8UqBMNarCkX+J5nx61ZNFoo9m17wBk6QgHk5jHkUOwBzAxuG0qRpJAU
 JHCJOsNrnDHisg82uuMThEfEkoNgoivNeKedkjDqse+PlC1WHMWinOgTEU17mW3EVxghjEWg3T+
 XAtN9XWxbiqrXu1nIow==
X-Authority-Analysis: v=2.4 cv=aognmiZV c=1 sm=1 tr=0 ts=6b22c7b2 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=bR2QH9-G_WpG7zdwSgUA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-ORIG-GUID: tcATI6puooRYRpfWDpZ7o0EmNZT_AtAT
X-Proofpoint-GUID: tcATI6puooRYRpfWDpZ7o0EmNZT_AtAT
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 phishscore=0 adultscore=0 priorityscore=1501
 clxscore=1015 impostorscore=0 malwarescore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160068

On platforms with separate ICE instances for UFS and eMMC, the clocks of
one ICE instance remain enabled even when its storage controller is
suspended. Add runtime PM support to gate these clocks when the
corresponding storage controller is idle.

Use a runtime PM device link to manage the standalone ICE power state
along with its storage controller. This removes the need for explicit
ICE suspend and resume calls for standalone instances, while legacy ICE
continues to use storage-managed clock control.

Track clock state to avoid unbalanced clock operations during resume
failures and driver cleanup.

Signed-off-by: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
---
 drivers/soc/qcom/ice.c | 122 +++++++++++++++++++++++++++++++++++++++++++------
 1 file changed, 107 insertions(+), 15 deletions(-)

diff --git a/drivers/soc/qcom/ice.c b/drivers/soc/qcom/ice.c
index b1c5bd4fb797..54ee16e74190 100644
--- a/drivers/soc/qcom/ice.c
+++ b/drivers/soc/qcom/ice.c
@@ -5,6 +5,7 @@
  * Copyright (c) 2013-2019, The Linux Foundation. All rights reserved.
  * Copyright (c) 2019, Google LLC
  * Copyright (c) 2023, Linaro Limited
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
  */
 
 #include <linux/bitfield.h>
@@ -16,6 +17,7 @@
 #include <linux/of.h>
 #include <linux/of_platform.h>
 #include <linux/platform_device.h>
+#include <linux/pm_runtime.h>
 #include <linux/xarray.h>
 
 #include <linux/firmware/qcom/qcom_scm.h>
@@ -111,6 +113,7 @@ struct qcom_ice {
 	struct clk *core_clk;
 	struct clk *iface_clk;
 	bool legacy;
+	bool clocks_enabled;
 	bool use_hwkm;
 	bool hwkm_init_complete;
 	u8 hwkm_version;
@@ -317,11 +320,14 @@ int qcom_ice_enable(struct qcom_ice *ice)
 }
 EXPORT_SYMBOL_GPL(qcom_ice_enable);
 
-int qcom_ice_resume(struct qcom_ice *ice)
+static int qcom_ice_enable_clocks(struct qcom_ice *ice)
 {
 	struct device *dev = ice->dev;
 	int err;
 
+	if (ice->clocks_enabled)
+		return 0;
+
 	err = clk_prepare_enable(ice->core_clk);
 	if (err) {
 		dev_err(dev, "Failed to enable core clock: %d\n", err);
@@ -334,29 +340,85 @@ int qcom_ice_resume(struct qcom_ice *ice)
 		clk_disable_unprepare(ice->core_clk);
 		return err;
 	}
+
+	ice->clocks_enabled = true;
+
+	return 0;
+}
+
+static void qcom_ice_disable_clocks(struct qcom_ice *ice)
+{
+	if (!ice->clocks_enabled)
+		return;
+
+	clk_disable_unprepare(ice->iface_clk);
+	clk_disable_unprepare(ice->core_clk);
+	ice->clocks_enabled = false;
+}
+
+static int qcom_ice_do_resume(struct qcom_ice *ice)
+{
+	int err;
+
+	err = qcom_ice_enable_clocks(ice);
+	if (err)
+		return err;
+
 	qcom_ice_hwkm_init(ice);
 
 	err = qcom_ice_wait_bist_status(ice);
 	if (err) {
 		ice->hwkm_init_complete = false;
-		clk_disable_unprepare(ice->iface_clk);
-		clk_disable_unprepare(ice->core_clk);
+		qcom_ice_disable_clocks(ice);
 	}
 
 	return err;
 }
+
+static void qcom_ice_do_suspend(void *data)
+{
+	struct qcom_ice *ice = data;
+
+	ice->hwkm_init_complete = false;
+	qcom_ice_disable_clocks(ice);
+}
+
+/* Initialize ICE after storage has enabled its resources and reset ICE. */
+int qcom_ice_resume(struct qcom_ice *ice)
+{
+	if (!IS_ENABLED(CONFIG_PM))
+		return 0;
+
+	return qcom_ice_do_resume(ice);
+}
 EXPORT_SYMBOL_GPL(qcom_ice_resume);
 
 int qcom_ice_suspend(struct qcom_ice *ice)
 {
-	clk_disable_unprepare(ice->iface_clk);
-	clk_disable_unprepare(ice->core_clk);
+	if (!IS_ENABLED(CONFIG_PM))
+		return 0;
+
 	ice->hwkm_init_complete = false;
+	if (ice->legacy)
+		qcom_ice_disable_clocks(ice);
 
 	return 0;
 }
 EXPORT_SYMBOL_GPL(qcom_ice_suspend);
 
+static int qcom_ice_runtime_resume(struct device *dev)
+{
+	/* ICE register access must wait for the storage consumer to resume. */
+	return qcom_ice_enable_clocks(dev_get_drvdata(dev));
+}
+
+static int qcom_ice_runtime_suspend(struct device *dev)
+{
+	qcom_ice_do_suspend(dev_get_drvdata(dev));
+
+	return 0;
+}
+
 static unsigned int translate_hwkm_slot(struct qcom_ice *ice, unsigned int slot)
 {
 	return ice->hwkm_version == QCOM_ICE_HWKM_V1 ? slot : slot * 2;
@@ -581,6 +643,7 @@ static struct qcom_ice *qcom_ice_create(struct device *dev,
 					bool legacy)
 {
 	struct qcom_ice *engine;
+	int err;
 
 	if (!qcom_scm_is_available())
 		return ERR_PTR(-EPROBE_DEFER);
@@ -602,25 +665,33 @@ static struct qcom_ice *qcom_ice_create(struct device *dev,
 	 * Legacy DT binding uses different clk names for each consumer,
 	 * so lets try those first. If none of those are a match, it means
 	 * the we only have one clock and it is part of the dedicated DT node.
-	 * Also, enable the clock before we check what HW version the driver
-	 * supports.
 	 */
-	engine->core_clk = devm_clk_get_optional_enabled(dev, "ice_core_clk");
+	engine->core_clk = devm_clk_get_optional(dev, "ice_core_clk");
 	if (!engine->core_clk)
-		engine->core_clk = devm_clk_get_optional_enabled(dev, "ice");
+		engine->core_clk = devm_clk_get_optional(dev, "ice");
 	if (!engine->core_clk)
-		engine->core_clk = devm_clk_get_optional_enabled(dev, "core");
+		engine->core_clk = devm_clk_get_optional(dev, "core");
 	if (!engine->core_clk)
-		engine->core_clk = devm_clk_get_enabled(dev, NULL);
+		engine->core_clk = devm_clk_get(dev, NULL);
 	if (IS_ERR(engine->core_clk))
 		return ERR_CAST(engine->core_clk);
 
-	engine->iface_clk = devm_clk_get_optional_enabled(dev, "iface");
+	engine->iface_clk = devm_clk_get_optional(dev, "iface");
 	if (IS_ERR(engine->iface_clk))
 		return ERR_CAST(engine->iface_clk);
 
-	if (!qcom_ice_check_supported(engine))
+	err = qcom_ice_enable_clocks(engine);
+	if (err)
+		return ERR_PTR(err);
+
+	if (!qcom_ice_check_supported(engine)) {
+		qcom_ice_disable_clocks(engine);
 		return ERR_PTR(-EOPNOTSUPP);
+	}
+
+	err = devm_add_action_or_reset(dev, qcom_ice_do_suspend, engine);
+	if (err)
+		return ERR_PTR(err);
 
 	dev_dbg(dev, "Registered Qualcomm Inline Crypto Engine\n");
 
@@ -693,7 +764,9 @@ static struct qcom_ice *of_qcom_ice_get(struct device *dev)
 			return ice;
 	}
 
-	link = device_link_add(dev, &pdev->dev, DL_FLAG_AUTOREMOVE_SUPPLIER);
+	link = device_link_add(dev, &pdev->dev, DL_FLAG_PM_RUNTIME |
+			       DL_FLAG_RPM_ACTIVE |
+			       DL_FLAG_AUTOREMOVE_CONSUMER);
 	if (!link) {
 		dev_err(&pdev->dev,
 			"Failed to create device link to consumer %s\n",
@@ -709,7 +782,7 @@ static void qcom_ice_put(const struct qcom_ice *ice)
 {
 	struct platform_device *pdev = to_platform_device(ice->dev);
 
-	if (!platform_get_resource_byname(pdev, IORESOURCE_MEM, "ice"))
+	if (!ice->legacy)
 		platform_device_put(pdev);
 }
 
@@ -756,6 +829,7 @@ static int qcom_ice_probe(struct platform_device *pdev)
 	unsigned long phandle = pdev->dev.of_node->phandle;
 	struct qcom_ice *engine;
 	void __iomem *base;
+	int err;
 
 	guard(mutex)(&ice_mutex);
 
@@ -774,6 +848,18 @@ static int qcom_ice_probe(struct platform_device *pdev)
 		return PTR_ERR(engine);
 	}
 
+	platform_set_drvdata(pdev, engine);
+	/* Without runtime PM, keep the standalone ICE clocks enabled. */
+	if (IS_ENABLED(CONFIG_PM))
+		qcom_ice_disable_clocks(engine);
+	pm_runtime_set_suspended(&pdev->dev);
+
+	err = devm_pm_runtime_enable(&pdev->dev);
+	if (err) {
+		xa_store(&ice_handles, phandle, ERR_PTR(err), GFP_KERNEL);
+		return err;
+	}
+
 	xa_store(&ice_handles, phandle, engine, GFP_KERNEL);
 
 	return 0;
@@ -793,12 +879,18 @@ static const struct of_device_id qcom_ice_of_match_table[] = {
 };
 MODULE_DEVICE_TABLE(of, qcom_ice_of_match_table);
 
+static const struct dev_pm_ops qcom_ice_pm_ops = {
+	RUNTIME_PM_OPS(qcom_ice_runtime_suspend, qcom_ice_runtime_resume, NULL)
+	SYSTEM_SLEEP_PM_OPS(pm_runtime_force_suspend, pm_runtime_force_resume)
+};
+
 static struct platform_driver qcom_ice_driver = {
 	.probe	= qcom_ice_probe,
 	.remove	= qcom_ice_remove,
 	.driver = {
 		.name = "qcom-ice",
 		.of_match_table = qcom_ice_of_match_table,
+		.pm = pm_ptr(&qcom_ice_pm_ops),
 	},
 };
 

-- 
2.34.1

