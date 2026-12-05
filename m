Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796430128;
	b=FlbmYEHyDu9HL4KKDts510T2V/O2dylGhVSrQyMOid7TpTt9k5/IeqTgD3UtPkgTxC8D
	 u4eVhob9dO/ZMSvxKt3sptyfcXtdb81db00RxmEgRtiBXXMGxVDoAmCdMNMcOXTh06ZH6
	 zwylSgqF6GnU406MqhwnKDOSVdswqNaGVvJ6NAT8cOm8m0brnh/11DyJQaaZpzIyvHorn
	 jzXTx1QHiS+4A14P9mJbkQPjB7+oJt3MY5PiA1JHlbtturMg5DxSn6JHHphgW/wB2bFhA
	 1jJOKQg1Wu6LnFhB8vB/qZ15Tpb6Uy2gZM8rcbSmVIeOF037xl2b6HZ2/MbqHKHjN3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796430128;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=/LwRpu2qVHVOSfm6uRGS4YtS7NNi5Ops/PpaMsb+ArY=;
	b=wKwxF4Fa4YAu4Oeto8zOM5bId6rZavvZAgCiQk/jhY5vsUpeqbSTztw9FTG9GU3Tllrr
	 X+GdMW3+6es4kizFLhEU758qe9i7si9qyn4+OiJD3+phGmtNqTz4wkPRv6zklFKZCJuHd
	 ysEtkYsVqJ2iMcnlLCGPTySt5uC8o4HGZHRZrJQ/f1M+hIjacPBYE6NW7aCDXm5RY8ACb
	 2+UnSyLXW6dYHRfPZ4O2CTkf8aVzN3Qt+nxBNL0mS2Yax7KC902qB5QKMHk3igLD40Oiq
	 BBwSbNmEpDlB97fGg6PwlFvbM5+xhhS8mfABVN2h0/t7m5Iss8flQknYymU/HbT+hiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Tcwa2TZ1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZCcWLUi9;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E775B606A32D
	for <linux-mmc@vger.kernel.org>; Sat,  5 Dec 2026 00:22:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E775B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Tcwa2TZ1;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZCcWLUi9
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4LbfQM3196518
	for <linux-mmc@vger.kernel.org>; Sat, 5 Dec 2026 00:22:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=/LwRpu2qVHVOSfm6uRGS4YtS7NNi5Ops/Pp
	aMsb+ArY=; b=Tcwa2TZ1OwHmsTO+2TZMitmAGKxrcaX0YnHaOsGp0/G+CQ5tOBq
	Ru5QKi2tLWkPpBYHbXu1L5tqn5k0ZGqzob4NwTTPTw3lm1hhJ/sqc/9N1OZoqKYb
	nflJdKaGKUdISsbZf9wsX7bpPYA15U6Zb3mAYW6FrAKeJ4ZGRaEANSFvIpVlKrwg
	HHf0BEXG6ODajhQ5i5SAm9P7ZrXVXIkGpOpWmpDXw7Hk+3miKMARsh8RDz2Q6FcQ
	zeSkhKhitFeiGIjZV9Sqgn+TlG1AQfAFnaqszKglzgn7zwlWncqHwaiNugxQZXd3
	cz2Vau37m2BQB6FFcApHVzSVqtn3Nm1h0zg==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jc3ttrq12-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mmc@vger.kernel.org>; Sat, 05 Dec 2026 00:22:06 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-383ec96a7deso2719436eec.1
        for <linux-mmc@vger.kernel.org>; Fri, 04 Dec 2026 16:22:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796430126; x=1797034926; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/LwRpu2qVHVOSfm6uRGS4YtS7NNi5Ops/PpaMsb+ArY=;
        b=ZCcWLUi9j6IPOX9mA4ws8xXlCO9CEIh2ZoYVeSyO/NrTnMrWdk9i+nwpPiXfMx4fbi
         pMFpPV0Os96JXgKvgnIFZ6k+FU6r4bJ/aaWreg0BMApbFhhmblgobHCJblOVx9FIQAYr
         dpB4Go2yZ+TvG7pY/45ytLSCMP2wSKuhdQtarfJSHDR3eljruZN7z9jIJYU+vWgsHij4
         LytOn3i8W7P9NxUCJLtJx8HuGWxPLkSJaZ30cNWDn6Lx5rn+AUdGGHZ3ro6ovMCeOIz4
         slkoB34xXTmjADYsSAwxs15ic+9GR1PbIuerC2OYnIn45BvoCXqlwpZ3n22GVqSR8y3a
         htjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796430126; x=1797034926;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/LwRpu2qVHVOSfm6uRGS4YtS7NNi5Ops/PpaMsb+ArY=;
        b=mIKxQLfBjSrlmSkhKbgDzJ/jJdHztv+GYdzaD9maSzBKlTkj6TjE8YY1C+XdYwu7XZ
         UEzLhm37TbCw2oXdT3tGqo3pyDiqI6nNU6+AcemzJoheZo0cV7okBE37x3AQ8HgehsZ1
         d1NSQWeWsIZJfQQzWpopDHvidXZ7HGZA0HcjkkLdmnbrSe531QOl+PPN0/NU1J4zw2Vm
         Ws32khjLGWtZve7H4uMQKzm05SRj8uK1caH1Vsoeh2x+OwCz13xkEHqC4FdvbrQBzT3a
         +caDD0lSvEUehqWAXlJQ37Z9euHKsE+BgFZhd4pvv4xbrctHbqilSR+tThq8PphjwuMs
         Fjlw==
X-Forwarded-Encrypted: i=1; AL+hErHmKySD3UmxG0riJW42M32JtdOX1tWK5cK9iFRhi76VHPnZ2kUptvJVKanPMFfXEFvQfsazuDtNyxg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHgJBW9GRBP3/RMWf6Uz/KmFEkfI2/M96sqG/Zdp5GDk0HG/Vf/
	XyaO7kgOrlxC+WxeHjgEKGf2p4/qRKmnA6Ee6zT5tFqI4NWOTncHH6p9HoOlCHdjnq8aG6ealfS
	DTVxIrPSYpcN1ZGbZ0j9AU+5PE370NrOxh/V6cUVX17McTT3g4cZWBPkmtMBk52o=
X-Gm-Gg: AZFdTZe/2jlNoVW8lJ+HTJCXD/RU6MimkcUXo/AIKpaS/UfJCAuqrmgSeqdJ7SiCmWY
	MUP+rk2tukXHH2dAKCjJNqSxSxwT9Y824NsZWdbIJRRuxQuy88/i9uuwP/hBT06bZcL3xTdYuzA
	jyDATXlGHNl+cDOCnKLsPuyD6Uj+9pzccE8tZYaBiQDCyj06sgHFJkJ9tZZapVU8c5NJKNlgP9u
	kpxm7iD+usktNRbP172wwg4Q6XVNHtYV3hmzdqnGicX44AjcXfi2lbJfIbBDnkONe8i52yxX3oX
	zesoPw79uxO1uF8bT8qvjfLewZC3Q1SVCdOTlmdV1y/azhuDCe/iQ6bztj79LZ4h1IkCBecHdZ+
	HR2Tem7R24Kt+yekr72MEQKUk8gy5pYnqesFZQSavuXRr+6BnttbXXQ1TsYW/vCqKK7IErQI5tc
	Ns
X-Received: by 2002:a05:7301:618b:20b0:387:4ec4:82ab with SMTP id 5a478bee46e88-38751fc2c36mr3045257eec.3.1796430126089;
        Fri, 04 Dec 2026 16:22:06 -0800 (PST)
X-Received: by 2002:a05:7301:618b:20b0:387:4ec4:82ab with SMTP id 5a478bee46e88-38751fc2c36mr3045227eec.3.1796430125444;
        Fri, 04 Dec 2026 16:22:05 -0800 (PST)
Received: from hu-ahari-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bb368sm16370025eec.10.2026.12.04.16.22.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 16:22:04 -0800 (PST)
From: Anjana Hari <anjana.hari@oss.qualcomm.com>
To: ulfh@kernel.org, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
        adrian.hunter@intel.com, anjana.hari@oss.qualcomm.com
Cc: linux-arm-msm@vger.kernel.org, linux-mmc@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        shazad.hussain@oss.qualcomm.com,
        manivannan.sadhasivam@oss.qualcomm.com, nitin.rawat@oss.qualcomm.com,
        ram.gupta@oss.qualcomm.com
Subject: [PATCH v2 v2 0/2] mmc: sdhci-msm: Add firmware-managed resource support for Nord SDCC
Date: Sat,  5 Dec 2026 05:51:48 +0530
Message-Id: <20261205002150.2655647-1-anjana.hari@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: toQSlHtbuDRz2eiNS1_IvGmJdO4shmub
X-Proofpoint-GUID: toQSlHtbuDRz2eiNS1_IvGmJdO4shmub
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA1MDAwMSBTYWx0ZWRfX/HNnzu1pXbQz
 bcbQA8Yhs4jVt5xC/s7jxX/lHd43QzSygEss9H4BTK1gKoNGZ3uTJLDh7W8bmoe79UsYZi0dsri
 SiXFnzRUGfqQK3vO47q+LY2Ns2JfrqE=
X-Authority-Analysis: v=2.4 cv=DsXDa2/+ c=1 sm=1 tr=0 ts=6b13592f cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=-G20AFQS6myY4aoz9Y0A:9 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA1MDAwMSBTYWx0ZWRfX9ed4k/ILMoqi
 bVI/6G3GgvAShlQ60Lws2WP9cXqaRx4I2aT0AHyxuo09N2lfmyryHDjCDYVS0N0fg7pqrfD0jke
 VurERUHfYR67pE9chaSvtv9acVsunI6WloNyy17Cw4eQ3yrnZLOy0j3L379tQtoYIyix2QQq3tG
 ThCyUMM680naLksZFCnrGTxIeqHCG8Wxd05oO5AMOFblMqC2kQxHaZvdbtsVai6iGL0MkOfWFf5
 bkKD6UAp3rPrKajWYkWvdl4ywSagabjBbm+RYg7/ukLA7N4WdV1j0BZYzPyFwmGentPV2MIOT/r
 +D9tAbwWMOHx1T0q4rU2J0MpaThbLzF9n1iQCQo6pyfM9rd0NEvpfATnz+i72lbx7YxADvbIguV
 Upz4Vu1C7BdK0QuGDQL39Tfju41+fv52cVADKQw6iAUQT1dy1147R9WMJHprg+Rj/eV+EOvsY8W
 xFXnRW/Z3Xvv0CmxV6g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_05,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 malwarescore=0 spamscore=0 priorityscore=1501 clxscore=1015
 bulkscore=0 adultscore=0 suspectscore=0 phishscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612050001

On certain Qualcomm automotive SoCs such as Nord, platform resources
including clocks, interconnect bandwidth, resets, and regulators are
owned and managed by firmware rather than directly by Linux. The
firmware abstracts these resources behind logical power domains and
exposes control through the SCMI power protocol.

This series extends the sdhci-msm driver to support this
firmware-managed model. Instead of directly programming GCC clocks and
PMIC regulators, the driver operates through two logical power domains:

  - "power": controls the SDCC rail. The driver requests power state
    transitions via pm_runtime_resume_and_get() / pm_runtime_put_sync()
    on the domain device, which are forwarded to firmware as SCMI
    power-state messages.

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

Changes in v2:
- dt-bindings: drop redundant "bindings" from subject [Krzysztof Kozlowski]
- dt-bindings: remove driver implementation details from commit message [Krzysztof Kozlowski]
- dt-bindings: document that CQHCI is not supported on this interface [Krzysztof Kozlowski]
- dt-bindings: drop redundant description from iommus property [Krzysztof Kozlowski]
- Fix host->runtime_suspended not updated on fw_managed runtime PM paths [sashiko-bot]
- Fix NULL deref and PM refcount underflow in sdhci_msm_remove() [sashiko-bot]
- Remove redundant pwr_dev RPM refs under PD_FLAG_DEV_LINK_ON [sashiko-bot]
- Fix unused label fw_detach causing build failure with CONFIG_WERROR=y [sashiko-bot]

Signed-off-by: Anjana Hari <anjana.hari@oss.qualcomm.com>
---
Anjana Hari (2):
  dt-bindings: mmc: sdhci-msm: Document Nord SDCC
  mmc: sdhci-msm: Add support for firmware-managed resource platforms

 .../bindings/mmc/qcom,nord-sdhci.yaml         |  89 ++++++++
 drivers/mmc/host/sdhci-msm.c                  | 192 +++++++++++++++++-
 2 files changed, 275 insertions(+), 6 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/mmc/qcom,nord-sdhci.yaml

-- 
2.34.1

