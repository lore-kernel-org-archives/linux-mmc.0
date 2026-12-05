Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796438225;
	b=TF8Nt8ca1MW49etBzkP/8r521wajFYFmYIYeQypa/fJWzS+wytJTFKyabzfo7WC0QPRT
	 3E8gd8z9SqC71Wbd84VdxFRnnJhgFbq+roO223fsJA0GgWUssqDf2H/KPb0PfqAy7KmKu
	 wL/wh/XuZqZcSRwR18zSJZGEqmUieC/tSXhagSUeF0lRdnDqW7eossXSgBum62EYctZmo
	 wS0t8mIzVesFNnuOWwxwb5nhn7Wo5vYEfvU4jNCPFMrvLwU4QwNfGgXYQih6Vk+ATdX3d
	 0QqLIrPVyYI5NrD2Gbbz094B42uHJdAuw443hFJZOS9tSfY9VvqeBiBQo7SasTCIT3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796438225;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=UG5hJJHLTEZgIJ+nf2c41cOwoKTYN0re26X9e/u7TGk=;
	b=ClEfKPKOA/YWaqFEgT43JxpmY5mpSdD7KOi4nArKO277KrR9q/wyVdt2wsAVbTzgtg/Y
	 v4afzMAHaIEVsxWY7wYD+r+Ji9tbHDHbDrQDi56hb3J7OJm6CY3ncA/CEQ1zwxznhCfBq
	 8DNHq+72/Oepq+SnbvRcgCSF5Xb86YvauuetyANVrMUIE9gbSIsrNff13mvJod0r2Y2Wf
	 9E+UGQmUSfvFJEBBTYag2ZMRTJu/w3y1+M/dMHvutpbX0JY/X5jFETeku1aioQeSOKVit
	 2IBfidS6Zr8uOffVyBD5E9ZdJ9717rXsaBlD9hasCcQLY8FEnRlOcfklduUDMHXka5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gmOBNkSI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jFqpPypE;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9E44606A334
	for <linux-mmc@vger.kernel.org>; Sat,  5 Dec 2026 02:37:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9E44606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gmOBNkSI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jFqpPypE
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B52CpIC1271083
	for <linux-mmc@vger.kernel.org>; Sat, 5 Dec 2026 02:37:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=UG5hJJHLTEZgIJ+nf2c41cOwoKTYN0re26X
	9e/u7TGk=; b=gmOBNkSIYyFod/UhHIaFO/CTDs14pB6yZog92fBzvUFr5uL1R7N
	ilarlSUw2EK9JI9vltfvqkm8doFiuS8gCi13PSwSAnX+0YHhp4AT/bZuonTXcomV
	QNMcw462p050wA4jkw5NQyN1XvqiFA7oz8xdsL7HKHk8xOFbkrPi/m9+GQ0f4xYo
	JEAa/Gxgf7urVNoo+qOTp4A7FYVV6F/EXoZ7ST+7K8kxMUal++UNhPHLx9UFtyv5
	Sc44hXJag4iwA1aF9skl84QpkTx7bx+wjIv84jQYWY3Lqosgw4KuZvQ4UIqUPOzO
	zym6snzsZFog2JRHPTHHgYyOc+3UztxBpdQ==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jc9m6g1sr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mmc@vger.kernel.org>; Sat, 05 Dec 2026 02:37:03 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-30bcb065bfdso2279794eec.0
        for <linux-mmc@vger.kernel.org>; Fri, 04 Dec 2026 18:37:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796438223; x=1797043023; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UG5hJJHLTEZgIJ+nf2c41cOwoKTYN0re26X9e/u7TGk=;
        b=jFqpPypEb4h05ncRIoKXsvHwsazb1f3QYr7p3WVNUNuNu0i8/209PCNnklEO2Qxtdq
         Het8dTQF7MOT3FKDh/7v+UMqbno81K65M9fN62I0nIVslZ5W15JsBHH3Qkwh8YuTlyNQ
         6kwvtnp8Fqc1E0fPcon4qhu6S39odeMM6qgLDCszDGHUh573KvqYmxuccCx5oQ8+nU9n
         JvDoq3FTMhN5IDx0DWgPHhwQUT/c11ZYjUcSGiH9f4rJTV6e4bO8IjHfixHdyvN58v8j
         zO95tCNwL67edFlw4LC2AM+gGPSfLkFss4W5jlHQ6tC+TyDpW0mQvJhVrpvg82f9RSmx
         5BfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796438223; x=1797043023;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UG5hJJHLTEZgIJ+nf2c41cOwoKTYN0re26X9e/u7TGk=;
        b=LB46DNbxKu1/v3eIR3ZtCNJ1894vWi8VmaPDNFCFUVGv7hsLzOcc592pZlyN4+XWKI
         +1EVLyOWRKbOSUVFA3R2SfRHHjdbnS/DVU5TMdK9CpCcWRdnz+SuMWTZDU+sfHKB7Ah3
         D9hF8X3aEQ09I6VweL7lU8oLZI0s1bnLV12SYiBB7nVRmRTKwvoGeX33kcoowb//5raW
         Iblo+cd30jy6FY934PmLMHTviUGZBI+skB1D+3Wq48VpbjKWkLrQHGvjdFjj/Yx/9Cg7
         zMvueAHgBDGQQr9laZiCEmo54iQaquuf9FNrvtIphGUigrH0iLhhTEZNRtowc77d5uDB
         YZqA==
X-Forwarded-Encrypted: i=1; AL+hErE8o/HUKXGg9C27scu/l+v5UED8BiZ067pqQ4Wp95WKFhC9W6qbo0ovD77DQgv0/2gLCZCi/VSjdz8=@vger.kernel.org
X-Gm-Message-State: APuU4Z8RHdfgMzWyBawP1U+eB01I9/BRPjU5iZ+ir4MeAn/m06IcNDpF
	9yLnbZ87h0qhCZjtfXM0tKQTTXc4J82v+u3kVES6Ym6CLKrl5yqZR3IC0M+ftItyDWVOwERAFWO
	Lie+vSRnukLZDbs+x3+iTbClSMqjzY15Xdlc43XVdvk8NH4wTmpa9d5jkWuozR5jIhmK/puU=
X-Gm-Gg: AZFdTZcqUmW1ZewyQzKLKZPyOOMy0VqHWv4x3k+sGgXeSeE4lpPgJ3Be3x8+zYvfwK9
	2aEHqq9OiGTIvLfZIb0bNL1ZTer5Yun/x4aSkSet8HOlIpkfk2XtYPOvanrDeC9PzVY97izJeEc
	fDNqugG0DAzlCexT26/Sy7+lF5i9KOjEy/5gmDO7pZJXHodncwz1YUhF+lHArW/K2UaAj0Ok5B7
	WVmhsHYwxqH5k7Znslvbud4L4wdiV9a8cX2J59ToAAvieVPOldENc6SsqldzbFCHPYKzVswZpQ7
	XZUjMEsa1T22RbrtquthoraHJwqt8ppPLPJzlOTQVf32sFJfZD7CYbPivMjdOS1+eyvSOdfP7Q4
	bfKGWBcwycpIjKKbVa4AoO9GDJn4Fs8GXzEj+L0jkvsgpnIKZgeNNf4qcMaZmV9ex1MezgoZKEZ
	ve
X-Received: by 2002:a05:7300:56a7:b0:374:ba43:ae2e with SMTP id 5a478bee46e88-38752162d3cmr3846404eec.14.1796438222243;
        Fri, 04 Dec 2026 18:37:02 -0800 (PST)
X-Received: by 2002:a05:7300:56a7:b0:374:ba43:ae2e with SMTP id 5a478bee46e88-38752162d3cmr3846375eec.14.1796438221579;
        Fri, 04 Dec 2026 18:37:01 -0800 (PST)
Received: from hu-ahari-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c602sm17733792eec.7.2026.12.04.18.36.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 18:37:01 -0800 (PST)
From: Anjana Hari <anjana.hari@oss.qualcomm.com>
To: ulfh@kernel.org, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
        adrian.hunter@intel.com, anjana.hari@oss.qualcomm.com
Cc: linux-arm-msm@vger.kernel.org, linux-mmc@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        shazad.hussain@oss.qualcomm.com,
        manivannan.sadhasivam@oss.qualcomm.com, nitin.rawat@oss.qualcomm.com,
        ram.gupta@oss.qualcomm.com
Subject: [PATCH v3 0/2] mmc: sdhci-msm: Add firmware-managed resource support for Nord SDCC
Date: Sat,  5 Dec 2026 08:06:46 +0530
Message-Id: <20261205023648.2984145-1-anjana.hari@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA1MDAxMCBTYWx0ZWRfX29sgtnjj2JPM
 +YE3pvwkxB70SKOM2WsHF28TXrdTz3Aq1Ss8YH+EGhf7EymYVDGeSup5knBYWJtqhviAcQEtXSy
 Hy+hZXItQNX2RagnqEpo3DmtTQvpmT4=
X-Authority-Analysis: v=2.4 cv=baT+w+PB c=1 sm=1 tr=0 ts=6b1378cf cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=hNDKmeto-yZLI-7jkN0A:9
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-GUID: rDnNBV6ixyXPcMXOYVAd1STJHoL1sleQ
X-Proofpoint-ORIG-GUID: rDnNBV6ixyXPcMXOYVAd1STJHoL1sleQ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA1MDAxMCBTYWx0ZWRfX0kz1Yu2PBjho
 zDikxSndfwbSk2RVbZtSNFHNmRF76KsLCXwgxlj1rFrhFnB5LUs3IeRvnEKlHYVKeEbJEm25ZB3
 joAVZtFJenpVX2zh6zXN2ypqoQt6kiLumNyWVVKV15f0u/TFMeiCNtgjXrlqmQpE1GTY8K4RVHH
 NT5mm+LioQfIgDBxl/F6U++7L8v3zwN7EZ5KLRLHXIbPMn3+65+zM+K7TL3fFgLEfPM3yOlVMUM
 pxlqVB6h32gu4Ktc4mYIimRN3hgvW/MsyWeLsdGYXXRbKUGRImsyF9VJIwvak3iptdjzVXPvRLe
 y6bzPJIKkro0qzOSBDE5+tz/T/K4tLczxO5uwnSGFFFlIT/7aHqJ6TkFcUO9kkHoiYLW3+4zSKn
 3jqQpxvARFu4vofOqocHm7KRVZ4iHWPQ9yUaFQebgupyXAMlSvU4d6R2mJMMmEbkOELcxKIexVi
 9KtyV/kmGrjGeVMuApw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-05_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 adultscore=0 impostorscore=0 phishscore=0 suspectscore=0
 spamscore=0 priorityscore=1501 lowpriorityscore=0 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612050010

On certain Qualcomm automotive SoCs such as Nord, platform resources
including clocks, interconnect bandwidth, resets, and regulators are
owned and managed by firmware rather than directly by Linux. The
firmware abstracts these resources behind logical power domains and
exposes control through the SCMI power protocol.

This series extends the sdhci-msm driver to support this
firmware-managed model. Instead of directly programming GCC clocks and
PMIC regulators, the driver operates through two logical power domains
attached via devm_pm_domain_attach_list() with PD_FLAG_DEV_LINK_ON:

  - "power": controls the SDCC rail. The device link created by
    PD_FLAG_DEV_LINK_ON drives the full runtime PM lifecycle; no manual
    pm_runtime calls are made on the domain device.

  - "perf": the SCMI perf domain driver dynamically registers the
    supported clock frequencies as OPPs by querying firmware at probe
    time. Clock rate selection uses dev_pm_opp_find_freq_floor() and
    dev_pm_opp_set_opp() on this domain.

Patch 1 adds the Device Tree binding for the new "qcom,nord-sdhci"
compatible string, documenting the two power-domain properties and the
absence of clock, interconnect, reset, and regulator entries.

Patch 2 introduces the firmware-managed variant in the driver. A new
sdhci_msm_fw_v5_var descriptor is added with its pd_data populated;
probe detects this and selects firmware-specific platform data and ops.
The new ops implement clock rate selection through the perf domain OPP
path and route suspend/resume through SCMI power-state transitions
rather than local clock and regulator management.

---
Changes in v3:
- Fix uninitialized ret in sdhci_msm_runtime_resume() [sashiko-bot]
- Fix unused label out in sdhci_msm_runtime_resume() [sashiko-bot]
- Fix ignored error from msm_fw_set_clock_rate_for_bus_mode() in tuning [sashiko-bot]
- Switch to devm_pm_domain_attach_list() to fix pwr_irq use-after-free in remove() [sashiko-bot]
- Fix log messages to use desired_rate instead of pre-multiplication clock [sashiko-bot]
- Fix %d -> %u for num_pd_names format specifier [sashiko-bot]
- Fix probe comment to describe PD_FLAG_DEV_LINK_ON / DL_FLAG_RPM_ACTIVE correctly [sashiko-bot]
- Fix Co-developed-by: trailer missing hyphen [sashiko-bot]
- dt-bindings: drop reg-names from required [sashiko-bot]
- dt-bindings: fix 9-digit reg address in example [sashiko-bot]

Changes in v2:
- dt-bindings: drop redundant "bindings" from subject [Krzysztof Kozlowski]
- dt-bindings: remove driver implementation details from commit message [Krzysztof Kozlowski]
- dt-bindings: document that CQHCI is not supported on this interface [Krzysztof Kozlowski]
- dt-bindings: drop redundant description from iommus property [Krzysztof Kozlowski]
- Fix host->runtime_suspended not updated on fw_managed runtime PM paths [sashiko-bot]
- Fix NULL deref and PM refcount underflow in sdhci_msm_remove() [sashiko-bot]
- Remove redundant pwr_dev RPM refs under PD_FLAG_DEV_LINK_ON [sashiko-bot]
- Fix unused label fw_detach causing build failure with CONFIG_WERROR=y [sashiko-bot]

Anjana Hari (2):
  dt-bindings: mmc: sdhci-msm: Document Nord SDCC
  mmc: sdhci-msm: Add support for firmware-managed resource platforms

 .../bindings/mmc/qcom,nord-sdhci.yaml         |  88 ++++++++
 drivers/mmc/host/sdhci-msm.c                  | 189 +++++++++++++++++-
 2 files changed, 270 insertions(+), 7 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/mmc/qcom,nord-sdhci.yaml

-- 
2.34.1

