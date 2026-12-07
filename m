Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796635490;
	b=g9uL0KI+ku6BkzSaMlxJSEAKGkGr8oYtoaKDydAV1dDKjd2whMOEK0urtndKd6kB0tB3
	 VBXKYbt8Iqc5pevRAmv3VskCIzW9zkaZ9Cuycoos9/EQ6V4OmHdwuB8IlSNORielj1Y6L
	 yUbktfpRAOgmrVvHKrT3/DAacQvgh1AvBk84Xv9Yyyb9xdxRNklNi3cC562jB5Weqt9KP
	 CbhXioqYIZudKLQyhRS8Un2ZPQc99qFArcOillwqtnrpMGPs4oRh5Ha8DhD6xerXuXZEF
	 LPyAf3XvjQO9el/G/zIfofMdQ1KmYsTzDfxPk07AlHWv6pEDdT07jgt8ILMTok/bWHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796635490;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=q2LLXgfqwD+xrLJorPVwTBLDULLlABEy70l/ShybkrI=;
	b=eZScJ9LrKAx9GuwXYP4ldANPT5CHNNiltjdgjw/JdI9pHgzAAwAl6n9OdOmoUA7StMuu
	 FOgBemCJ62aukynNn6cj+GCYCaeiqgQfOIfFefVEtRV5nHj6vsn34x6m2M/3STd5IBZw9
	 rVysazRHXg4WDnDzg0Hhg7hNx6PzMjZlWLt68CNue8T4nngGP3GvW+ybCKQBX8JyWPsmE
	 rb4vFhs1niuX/nIPm0pjMUVhj76w5lr28IX/1zh/aUQdu+hzN/JdqQltWjhmdfdANmyU1
	 aOQ0fCYDm8YWzbVvaFBQ604HJZkK3qrrc7/9yUqrjI4GYbYfy1dw5D6vEnHLegcxW3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ORPzmsW+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="V/0bSY88";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DECFB606A69F
	for <linux-mmc@vger.kernel.org>; Mon,  7 Dec 2026 09:24:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DECFB606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ORPzmsW+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=V/0bSY88
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76k1Cp2372999
	for <linux-mmc@vger.kernel.org>; Mon, 7 Dec 2026 09:24:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	q2LLXgfqwD+xrLJorPVwTBLDULLlABEy70l/ShybkrI=; b=ORPzmsW+budKeNmN
	OsnawHo27GXZqN6s69C0+mbmxgxjoaLNh7+8OtN/kHgamoLOYVrbPA+DCitHvkyJ
	bBC0vODP31tI7+iuzRJMxmvy1BGuXWrpPlLG0AUwAVcHN+fm3Y+SwLzGwkxr1bSW
	nuoryOiGO32p/4CjSp43eIX2X7ommX+MrMZHmhhwQwgI+Y+5FYCnrFIc21fhDFKf
	KeibVftDd3e1tSea+XC834ooQzzt0SKKH5Y46wJ3hAReGrPTGTkrbzGlDi13U12E
	TMlcliSzP6Qkz8FRzyZors7xhBI8UiPHbVtXy5Wu3RID90f2XP+t0zlJequM5VRC
	EXV2dA==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbnj6q0q-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mmc@vger.kernel.org>; Mon, 07 Dec 2026 09:24:48 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7cc37ee6562so630150137.1
        for <linux-mmc@vger.kernel.org>; Mon, 07 Dec 2026 01:24:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796635488; x=1797240288; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q2LLXgfqwD+xrLJorPVwTBLDULLlABEy70l/ShybkrI=;
        b=V/0bSY88TNZ1/RF6fLGB6s99bHidCE4kyHbWtpW5Ubxj/5XyUlpU85FgJ6vqIdYn0z
         vP7QGGPKWv5FOw8ri4cJ7gTu1gup4btKBjXNWfIPBI3RhRmIs9v0wmHSn91BHPqffT7X
         Zlzwud++8OORQxgRvQ2On68D/SHTjPNNjChIZVqhL/28mESx9cRuJ5hlimZMcS4a8S7v
         1s3q8AhBLfMRMRsLCaeetiS9GBqhkZudhfjG/ptZWG39Cyhk2g7YR+hi5/SfwRfdFXHZ
         p8PLyVzS87B4wpf1q3DsWScRCBTMcTPPtLLgtvWqQHooNHeeAVWkdxQE6pDE2wFBz81E
         nKww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796635488; x=1797240288;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=q2LLXgfqwD+xrLJorPVwTBLDULLlABEy70l/ShybkrI=;
        b=b0sAyt7uwyANFRyvhpWN8vqdTQJ2m1QeD/E4YnCP1gghGEKAWl2e+dlBpEhlJOyZgF
         IOLZQWsyR6xxvHIpjIki1K8f6hc/tDUj++AzEa6WYCw0mQIcEmcXZKXn8OmBwbY0Ar8V
         LobmVb22jHrTe82nuz/YceyVp9ZRm1PZyXpJO64yLI/7ImLroWVQ+VnQTeyWQTNHHvQU
         HBTXO/apO1zR34pbwcC+La1oLe5lEo7nT2PSLvEeFHRQ88wMmG35BthhtbjKXscDN6UM
         iYeuDFn3FSS6pli/RBFh0V6fs4pTv3klTke9nHLo+PAQJprzH6FI1/CR6Gnrf3lIGKY9
         6HwA==
X-Gm-Message-State: AB4q+uH7rpJ5XrXLT1nH2AdP8cGUnOl4k7KiQ9hcSx7jXUa6Jt0tBlRa
	GnD6+/DHc+q92IfCRXcFkuU46+r2etp4syLMqJZ0GCHiE6kHU8u6lHZYlLvIu5akQeU5+UMhCOe
	jWxdji7rHL0wkiVxK9X1feBis9+TARavzYjFJY5oVjQNyegb7diqvvldQs/xz6m4=
X-Gm-Gg: AZFdTZcFQbjATMN8ojj/nY5URSXnjkK4KM8aqJbZedRNx7g7trY2p8QCjFVL6UpdTcp
	AzI6+EKH4Kkm+8wS61+xGvQPGdjwwPdL4qPUG7CFyqMvWqhr/G7DL2c+kMbxmobJDKKR3oQ0K7f
	c0sywIZk4rV82ZFoY9ONFdGsPNWaOPNihxXJTOptNDtW6tSLPq6KiHrwyV0I6Ur0oihMSiXh9E5
	ZsecW2cAm7OpmTBdpO3AjfvzfkUiIs7l4dkgGST01rLXR+JEOeRaQaBCXEmeeyGiOS4ppA9noyW
	4NPVzXNNjX7we1u4uqu2WEzhCsFXlhF+Se9BihRMD49W9QiEsWvW2JW8LTq52ClqM3svkglA3Y0
	r/sVCvOksysaHwjp/4wZfG9Ix5VFGs/EL3XJou2kxwozaC8Olt5nMZj4ruupgRIKrGEptfxDG/v
	hKLi5JLYa5OvMGAXP4rytfMPvg9qlkuo3QWUm9CZWogVZIw8IQe7QOeI4mujh3FMjyHvRyfP0IJ
	amsDMmuOyuWGIYeFUnRcPL6YbZP
X-Received: by 2002:a05:6102:6054:b0:7ce:a69d:b020 with SMTP id ada2fe7eead31-7daec56d605mr6995628137.5.1796635488053;
        Mon, 07 Dec 2026 01:24:48 -0800 (PST)
X-Received: by 2002:a05:6102:6054:b0:7ce:a69d:b020 with SMTP id ada2fe7eead31-7daec56d605mr6995610137.5.1796635487552;
        Mon, 07 Dec 2026 01:24:47 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:2022:3328:5af7:2b49])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17435e113sm23233691f8f.52.2026.12.07.01.24.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 01:24:46 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Mon, 07 Dec 2026 10:24:40 +0100
Subject: [PATCH v15 1/2] block: partitions: of: Attach partition fwnode to
 the block device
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
Message-Id: <20261207-block-as-nvmem-v15-1-3beab20f0f95@oss.qualcomm.com>
References: <20261207-block-as-nvmem-v15-0-3beab20f0f95@oss.qualcomm.com>
In-Reply-To: <20261207-block-as-nvmem-v15-0-3beab20f0f95@oss.qualcomm.com>
To: Ulf Hansson <ulfh@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Jens Axboe <axboe@kernel.dk>,
        Johannes Berg <johannes@sipsolutions.net>,
        Jeff Johnson <jjohnson@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Marcel Holtmann <marcel@holtmann.org>,
        Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
        Balakrishna Godavarthi <quic_bgodavar@quicinc.com>,
        Rocky Liao <quic_rjliao@quicinc.com>,
        "David S. Miller" <davem@davemloft.net>,
        Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
        Simon Horman <horms@kernel.org>,
        Srinivas Kandagatla <srini@kernel.org>, Andrew Lunn <andrew@lunn.ch>,
        Heiner Kallweit <hkallweit1@gmail.com>,
        Russell King <linux@armlinux.org.uk>,
        Saravana Kannan <saravanak@kernel.org>,
        Christian Marangi <ansuelsmth@gmail.com>,
        Eric Dumazet <edumazet@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Eric Dumazet <edumazet@kernel.org>
Cc: linux-mmc@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-block@vger.kernel.org, linux-wireless@vger.kernel.org,
        ath10k@lists.infradead.org, linux-bluetooth@vger.kernel.org,
        netdev@vger.kernel.org, daniel@makrotopia.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Christoph Hellwig <hch@lst.de>
X-Mailer: b4 0.14.2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyNyBTYWx0ZWRfX8pc1VAL2612j
 UOmK73ZBmG3ugF+jzp1qh0pLTIR9NWD5QWmKkLZIRnjirGEKXoUZ1HVVzgwGtNfsl3cE7pxkB6T
 6PkKN48wzjGzyTKc6CE1LlmhXC4YVZg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyNyBTYWx0ZWRfXzhI2eUH2tQQ+
 YxcgWeT/gprG4DAdbsNSAMFELbnVUWZ4QBGiMm5IwfJVB3QicIvbTK+CB3l3eC2rODgrD+lEvbT
 i+HxSBPx1j3SPWe7sOJYzX4Ty03Hji4ueVgMBKoKGS4V6oW7po0KTjIsUCS2asc4Y8JuzOJ+Pgm
 mV+IgHrC76JHlPuq2C0acRrfFYGrJ+VXjYIhRcvV/qJRDxaOf5kXxAhLy29lilypGEK5Mje/NTB
 c9+nbBQvT8v11WWVxjLnDiWnQMpgLz86aKodK0Yk9fNgHTfax56fBQ8H8EwMmSaZfyytMBLapvG
 NvBYIGHu19NmSqlUJ+JkCvnGPLsnv3Ne4yBFH5iptpl6qB5k6g4TADnOa2k+mzAMpWmNJf/QtIc
 EVjlM8TO1N1/MNMBmNg+V6ul3I5tKuKrQ5wDq2T5FYQwFB76If10xeLdyklE4HMIMLpHRVglGUA
 fxmqL5wdLFDCZ7T879w==
X-Proofpoint-ORIG-GUID: z8pWL90nLxTa9njeyh6uqpF12iT_811X
X-Authority-Analysis: v=2.4 cv=LJbz05W9 c=1 sm=1 tr=0 ts=6b167b60 cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=VwQbUJbxAAAA:8 a=_IYX2gaGVZBpxN60pRUA:9 a=QEXdDO2ut3YA:10
 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-GUID: z8pWL90nLxTa9njeyh6uqpF12iT_811X
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 phishscore=0 spamscore=0 suspectscore=0
 impostorscore=0 bulkscore=0 clxscore=1015 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070027

The OF partition parser reads offset, size and label from each
"fixed-partitions" child node but does not associate that node with the
resulting partition block device. As a result a partition has no
of_node, unlike the whole-disk device which gets its firmware node via
add_disk_fwnode().

Carry the partition's device tree node through the parser and attach it
to the partition's block device with device_set_node(), mirroring the
whole-disk case. This lets consumers describe per-partition properties
in the device tree (for example an NVMEM layout on a partition node) and
look them up through the partition device.

No functional change for existing users, partitions without a matching
device tree node simply get a NULL fwnode.

Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Reviewed-by: Christoph Hellwig <hch@lst.de>
Reviewed-by: Ulf Hansson <ulfh@kernel.org>
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 block/partitions/check.h |  1 +
 block/partitions/core.c  | 20 +++++++++++++++++---
 block/partitions/of.c    |  3 +++
 3 files changed, 21 insertions(+), 3 deletions(-)

diff --git a/block/partitions/check.h b/block/partitions/check.h
index b0997467b61a54a8a621b9c155c8329289649460..326081499d9a6be730dbd659c110449cfa06921f 100644
--- a/block/partitions/check.h
+++ b/block/partitions/check.h
@@ -17,6 +17,7 @@ struct parsed_partitions {
 		int flags;
 		bool has_info;
 		struct partition_meta_info info;
+		struct fwnode_handle *fwnode;
 	} *parts;
 	int next;
 	int limit;
diff --git a/block/partitions/core.c b/block/partitions/core.c
index b5c59b79ca7cbb28d4d93478ee1c80908f76ee9f..eee954df1ac6ef7dd4f02ad5c9d49aed778bf015 100644
--- a/block/partitions/core.c
+++ b/block/partitions/core.c
@@ -11,6 +11,7 @@
 #include <linux/sysfs.h>
 #include <linux/ctype.h>
 #include <linux/vmalloc.h>
+#include <linux/property.h>
 #include <linux/raid/detect.h>
 #include "check.h"
 
@@ -110,8 +111,17 @@ static struct parsed_partitions *allocate_partitions(struct gendisk *hd)
 	return state;
 }
 
+static void drop_partitions_fwnodes(struct parsed_partitions *state)
+{
+	for (int i = 0; i < state->limit; i++) {
+		fwnode_handle_put(state->parts[i].fwnode);
+		state->parts[i].fwnode = NULL;
+	}
+}
+
 static void free_partitions(struct parsed_partitions *state)
 {
+	drop_partitions_fwnodes(state);
 	vfree(state->parts);
 	kfree(state);
 }
@@ -139,6 +149,7 @@ static struct parsed_partitions *check_partition(struct gendisk *hd)
 
 	i = res = err = 0;
 	while (!res && check_part[i]) {
+		drop_partitions_fwnodes(state);
 		memset(state->parts, 0, state->limit * sizeof(state->parts[0]));
 		res = check_part[i++](state);
 		if (res < 0) {
@@ -247,6 +258,7 @@ static const struct attribute_group *part_attr_groups[] = {
 
 static void part_release(struct device *dev)
 {
+	fwnode_handle_put(dev_fwnode(dev));
 	put_disk(dev_to_bdev(dev)->bd_disk);
 	bdev_drop(dev_to_bdev(dev));
 }
@@ -294,7 +306,8 @@ static const DEVICE_ATTR(whole_disk, 0444, whole_disk_show, NULL);
  */
 static struct block_device *add_partition(struct gendisk *disk, int partno,
 				sector_t start, sector_t len, int flags,
-				struct partition_meta_info *info)
+				struct partition_meta_info *info,
+				struct fwnode_handle *fwnode)
 {
 	dev_t devt = MKDEV(0, 0);
 	struct device *ddev = disk_to_dev(disk);
@@ -343,6 +356,7 @@ static struct block_device *add_partition(struct gendisk *disk, int partno,
 	pdev->class = &block_class;
 	pdev->type = &part_type;
 	pdev->parent = ddev;
+	device_set_node(pdev, fwnode_handle_get(fwnode));
 
 	/* in consecutive minor range? */
 	if (bdev_partno(bdev) < disk->minors) {
@@ -449,7 +463,7 @@ int bdev_add_partition(struct gendisk *disk, int partno, sector_t start,
 	}
 
 	part = add_partition(disk, partno, start, length,
-			ADDPART_FLAG_NONE, NULL);
+			ADDPART_FLAG_NONE, NULL, NULL);
 	ret = PTR_ERR_OR_ZERO(part);
 out:
 	mutex_unlock(&disk->open_mutex);
@@ -564,7 +578,7 @@ static bool blk_add_partition(struct gendisk *disk,
 	}
 
 	part = add_partition(disk, p, from, size, state->parts[p].flags,
-			     &state->parts[p].info);
+			     &state->parts[p].info, state->parts[p].fwnode);
 	if (IS_ERR(part)) {
 		if (PTR_ERR(part) != -ENXIO) {
 			printk(KERN_ERR " %s: p%d could not be added: %pe\n",
diff --git a/block/partitions/of.c b/block/partitions/of.c
index 53664ea06b6540e3d1155141adaafac7286f2d21..4fc7c80c407de42b2b31be2c82e0e6bc2a30c9e3 100644
--- a/block/partitions/of.c
+++ b/block/partitions/of.c
@@ -3,6 +3,7 @@
 #include <linux/blkdev.h>
 #include <linux/major.h>
 #include <linux/of.h>
+#include <linux/property.h>
 #include <linux/string.h>
 #include "check.h"
 
@@ -62,6 +63,8 @@ static void add_of_partition(struct parsed_partitions *state, int slot,
 		partname = of_get_property(np, "name", &len);
 	strscpy(info->volname, partname, sizeof(info->volname));
 
+	state->parts[slot].fwnode = fwnode_handle_get(of_fwnode_handle(np));
+
 	seq_buf_printf(&state->pp_buf, "(%s)", info->volname);
 }
 

-- 
2.34.1

