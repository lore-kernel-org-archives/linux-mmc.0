Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.23
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796142067;
	b=aYkNkoJQPq7jTRAKNvxJl7cjvEsqY+FJCnm3WJnyUznkp0ZDHH7w4emxccuDkhAAE/Ra
	 3klf0/I/EDCnlOSzm8xYlrqox3G42/5Dnycd1mcH5X8fUvL7p2RblIslg9zBH+MN2OkMh
	 Gzvx1nG0xRalTW86D6kQP3PHfhtU+Nqh+FV0m16kPs9JS1Sa1P6CpZJLP2yNBR/LWj5Fo
	 JPhDzFh91ViX50i8Nh73YO9y0OAKIKoArH4bJ0XV0dskJFvu7uZOedQ/QHr0hF1KSquoP
	 fL0gOvmA04Vy76WmkDTZmXBjWCDnOtgulYwgohCBakvD42Br6gfFMD1xf1BctdOgvfg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796142067;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-ID:References:In-Reply-To:To:CC:
	 X-Mailer:X-Originating-IP:X-ClientProxiedBy:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=y4ebYOF9HK7D+5VCWnMZIpFwcY9QpQy9kpGE1mFBQLQ=;
	b=RY286bEDQHb0fodwv0Q+EUmV+vFgNCAWpsabMyYHKsLrfdjetoBovpKQxlEX2ShD6bqg
	 6qsInkB3i3oMCDwiVJFBmgnqmEzrgjxAOMimVhHuqbKQovP+MfRTbEmdhaVabaJN9Z+NA
	 h982PlGRP19Bt36jQHHrU34UGXw7Yze04A3DZmlAQsYUci9Zw9BcHiFfxFH+D+hCsCprg
	 SAeKlCVMKw4akWyiIBDq8hcUjix9ee9Jmac5APQHVbjPX8oApAJL43Def6hwiexSpMA9B
	 f6wuQTws9WzjmG5FVO6XFBR6Yd+0X92qOP12WAD4jBkzUNQy4L/nHtKpNxQBr0CuzXA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=LCBunyeL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.23
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11011023.outbound.protection.outlook.com [40.107.130.23])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C65B606A68E;
	Tue,  1 Dec 2026 16:21:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C65B606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=LCBunyeL
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KUW+bue19vs0zs02d+4KwWUx+uZvWTKEXZnz841fkCVScflantvFIMkAjOGWx3KoeIopY5BUolRibsIUO1dZQnf8wV/OYSd2T6DioK9kHcQ5na4DIcWMISOtzobf+/6U8E75fDbLGPVIvepiGbGD3CftzK2XYV/mPmkLXV2UFEC4tKdej2bqurR0OJm4YNPxxGO8ggBciJgJTvPl0U5e8Iw98al70Hp/6n8BUwDRUintJ9x7sRy8oA6/LkB0codXGIyQxhjBfuz3d9tvWy9fRn7agQ5Ah+E/7VXlXkQU2Hxtksq2t8dM8GlW09u2zLH1WiQc0gDd6/obkNdHS++35w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=y4ebYOF9HK7D+5VCWnMZIpFwcY9QpQy9kpGE1mFBQLQ=;
 b=vWgQy875B1AHkd7NQBqZEyXdfTSAvbu8cwOcNW86gFs9YCNdbulfkTqsvcAJXiI5vsZALM80IilQOCc4JpaA+Eil4vCiN+ziTbmdae3GmD/EYAL4/tnqHHjmPp6T77qeKJMixwWXCt6JL491p7aKGy/L4Mqp1u1Zez2wbf94cwsLil2AnTyPOl82q5umiv+NELa/GI6zW+tktdqqHXBXZuoxO0yQ2ICikjIJyOmbILu9WHUHjFqgIDkC11snnDdlgR1RpgE8Tlp41+m8uvOmA4TS5JZ8eNEB6tqSDR1g9aIngLNrFGY1uXoT28cMtyXwdTDv2PCbvgRWOquKMAn4aQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.60) smtp.rcpttodomain=kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=y4ebYOF9HK7D+5VCWnMZIpFwcY9QpQy9kpGE1mFBQLQ=;
 b=LCBunyeLIqM07zZf884ac+mjkNsZUFPlt7RH2qposW8LPdxzI7tqS0Vh1b5bteRwhawgFQ24ap29Tg0Qrfn0/ZLQGZlzDuKDc4YskHGJhRZ2k20iBmfVzJ3t7gjbeAqj2o7tfemJs72AnK057hCviOlkD+DxF6saJOpvilEvuWOyHzlOfZ4EW2NQTFvF9ovUv0eDTnp5CT0CdTeAXkKm9Da3wlJOghUGT1FLTKdl9EJAKc/aVqdPsbOXTagIowaTTbu0OOGneZtAmoK/yWhDhfEYT4qdpKWswuYKbho56AY+cqe1f+BfvP7AeLFf0X5OTDYJTKKPl2BwMxYjaNIUVQ==
Received: from DUZPR01CA0185.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4b3::11) by AS2PR10MB6400.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:558::20) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 16:21:00 +0000
Received: from DB1PEPF000509FE.eurprd03.prod.outlook.com
 (2603:10a6:10:4b3:cafe::9e) by DUZPR01CA0185.outlook.office365.com
 (2603:10a6:10:4b3::11) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 16:21:00 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 DB1PEPF000509FE.mail.protection.outlook.com (10.167.242.40) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 16:21:00 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 1 Dec
 2026 17:22:18 +0100
Received: from localhost (10.48.86.101) by STKDAG1NODE2.st.com (10.75.128.133)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 1 Dec
 2026 17:20:59 +0100
From: Christophe Kerello <christophe.kerello@foss.st.com>
Date: Tue, 1 Dec 2026 17:18:43 +0100
Subject: [PATCH 4/6] mmc: mmci: allow variant init to return an error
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
Message-ID: <20261201-stm32mp21-sdmmc-remap-v1-4-950e0f9abb43@foss.st.com>
References: <20261201-stm32mp21-sdmmc-remap-v1-0-950e0f9abb43@foss.st.com>
In-Reply-To: <20261201-stm32mp21-sdmmc-remap-v1-0-950e0f9abb43@foss.st.com>
To: Ulf Hansson <ulfh@kernel.org>, Rob Herring <robh@kernel.org>, "Krzysztof
 Kozlowski" <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, "Linus
 Walleij" <linusw@kernel.org>, Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>, Russell King
	<linux@armlinux.org.uk>
CC: <linux-mmc@vger.kernel.org>, <devicetree@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, <linux-stm32@st-md-mailman.stormreply.com>,
	<linux-arm-kernel@lists.infradead.org>, <linux-arm-msm@vger.kernel.org>,
	Christophe Kerello <christophe.kerello@foss.st.com>
X-Mailer: b4 0.17-dev-79e7b
X-ClientProxiedBy: ENXCAS1NODE2.st.com (10.75.128.138) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DB1PEPF000509FE:EE_|AS2PR10MB6400:EE_
X-MS-Office365-Filtering-Correlation-Id: b3606c20-f944-411a-ffd5-08df4fc7165b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|1800799024|82310400026|376014|7416014|10067099003|56012099006|260925022911599003|260925021311599003|260925021911599003|261026140227099003|261022105027099003|261021121427099003|261028144727099003|261021123027099003|261102123227099003|261009223027099003|22082099003|18002099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	Q8uL5NCHXJkb4ZV/UFfkDn9sb/1XgOI8BMgXLxhHutex+QApjvc4GPpwYrLYpzwT3EQBu4BvUQp7bN78l8ZkyA2aiEODmM/106sF507jMfzrFV1GXmvIM6/mtEIRB3+Bu9Fz+P+rylFGybUG6pOtOqoG7ul5/1YS7F25BVyiuEOKmYOG8jdW2Yn2RjwcJZpZD+MJpOcCYB3pH9zhoIHGLpVllhFPaBISK0v/EKP9/RuKz6WVieWMd2xbmuvsIlLLwEXlgRNOmXN/6Xwi8jOgyzbgispuLkpIjjSsWzTLj273FnCbHAnsGrrhLJaXtDEwX+XXOsxF28C5WLzYzAlM9Os3ryCyhDn+HwhTERz2tb3v5nC2Kjmc87gs7dpZrGD4XjcJzufwE/Wb6juWcKCPUrdnIrvqWIq6wbtwNNwZqAtrZZlTUbI4bAAP8izWc7recSRevw9vyD3wFSZvvdqK/GKk4OEI/BkCpvQYGC1ZhYSBollxM484BF2ylnd/GarAdno77IlWYrRhYHeGF27C2g+RPfo3n7yAejGIKPdJrfVHcVjBRu0bJK9nBx0xQ+ZcxVZH9e31Ez+2fw9GtGx8Ruu07tzPs6CTb96y9zrQImM4F72kVBn77Kl2gdcT6KuxGopclxtOm16f4ItMZ4YRT++HJ8Wvldh7qjeA3p2T/gr0mLbX4WDc9fAKUNwfLVwm
X-Forefront-Antispam-Report:
	CIP:164.130.1.60;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(376014)(7416014)(10067099003)(56012099006)(260925022911599003)(260925021311599003)(260925021911599003)(261026140227099003)(261022105027099003)(261021121427099003)(261028144727099003)(261021123027099003)(261102123227099003)(261009223027099003)(22082099003)(18002099003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	g2ldiXm64ujHi5BW0+Csm/RMYXbXbOWXIPyPsVlzNFCkwj2NuwAlHpRPSSmbg5HnCFTmHyvs/raFXIms1CvyEqrOU4ncQ8cGIAlekpHM8ac/BqmBxrkgT1BIJ1sAPkmUxw3urbOELWLMgCMbaYCRYKQTT8SuuLdE7XRZE5pJ4ETbABWlXakBYrLRgVxc8lauhEtjsZ6rwNOFNLHKW760/yalM4YjmS3I9kWlsPatvl2YCvQJQH6IiqR+cvZCR0OhSzOVAwOarzORRgVb/YW+P+AEkYXwRvOf3u3NGQ281FVcNMHAKREXrBg8F6Xqmx5oWf31FZ/WGQqbYTE2JjvLqkzDMmIUaO7IPLeEeEwvqBG3kYk82BY0TOUS9XSkVu62+3R+4U/m+teLP/aEIxvG7aPKm4vsWLErXYQu8edIonzn4zj4SALu0x9qrL7WxGxD
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 16:21:00.0885
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: b3606c20-f944-411a-ffd5-08df4fc7165b
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.60];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DB1PEPF000509FE.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS2PR10MB6400

The variant init callback can't report any error, so a variant has no way
to abort the probe when a resource it can't work without is missing.

Make it return an error code, and abort the probe when it fails. All the
variant init functions return 0 for now, so no functional change.

Signed-off-by: Christophe Kerello <christophe.kerello@foss.st.com>
---
 drivers/mmc/host/mmci.c             | 25 +++++++++++++++++--------
 drivers/mmc/host/mmci.h             | 10 +++++-----
 drivers/mmc/host/mmci_qcom_dml.c    |  4 +++-
 drivers/mmc/host/mmci_stm32_sdmmc.c |  8 +++++---
 4 files changed, 30 insertions(+), 17 deletions(-)

diff --git a/drivers/mmc/host/mmci.c b/drivers/mmc/host/mmci.c
index f05d9cd5cc31..3d1457412093 100644
--- a/drivers/mmc/host/mmci.c
+++ b/drivers/mmc/host/mmci.c
@@ -46,9 +46,9 @@
 
 #define DRIVER_NAME "mmci-pl18x"
 
-static void mmci_variant_init(struct mmci_host *host);
-static void ux500_variant_init(struct mmci_host *host);
-static void ux500v2_variant_init(struct mmci_host *host);
+static int mmci_variant_init(struct mmci_host *host);
+static int ux500_variant_init(struct mmci_host *host);
+static int ux500v2_variant_init(struct mmci_host *host);
 
 static unsigned int fmax = 515633;
 
@@ -1190,22 +1190,28 @@ static struct mmci_host_ops mmci_variant_ops = {
 };
 #endif
 
-static void mmci_variant_init(struct mmci_host *host)
+static int mmci_variant_init(struct mmci_host *host)
 {
 	host->ops = &mmci_variant_ops;
+
+	return 0;
 }
 
-static void ux500_variant_init(struct mmci_host *host)
+static int ux500_variant_init(struct mmci_host *host)
 {
 	host->ops = &mmci_variant_ops;
 	host->ops->busy_complete = ux500_busy_complete;
+
+	return 0;
 }
 
-static void ux500v2_variant_init(struct mmci_host *host)
+static int ux500v2_variant_init(struct mmci_host *host)
 {
 	host->ops = &mmci_variant_ops;
 	host->ops->busy_complete = ux500_busy_complete;
 	host->ops->get_datactrl_cfg = ux500v2_get_dctrl_cfg;
+
+	return 0;
 }
 
 static void mmci_pre_request(struct mmc_host *mmc, struct mmc_request *mrq)
@@ -2298,8 +2304,11 @@ static int mmci_probe(struct amba_device *dev,
 		goto clk_disable;
 	}
 
-	if (variant->init)
-		variant->init(host);
+	if (variant->init) {
+		ret = variant->init(host);
+		if (ret)
+			goto clk_disable;
+	}
 
 	/*
 	 * The ARM and ST versions of the block have slightly different
diff --git a/drivers/mmc/host/mmci.h b/drivers/mmc/host/mmci.h
index 3a053e40d113..35fe0616eb7e 100644
--- a/drivers/mmc/host/mmci.h
+++ b/drivers/mmc/host/mmci.h
@@ -386,7 +386,7 @@ struct variant_data {
 	u32			stm32_idmabsize_align;
 	bool			dma_flow_controller;
 	bool			reset_on_resume;
-	void (*init)(struct mmci_host *host);
+	int (*init)(struct mmci_host *host);
 };
 
 /* mmci variant callbacks */
@@ -490,13 +490,13 @@ void mmci_dmae_error(struct mmci_host *host);
 #endif
 
 #ifdef CONFIG_MMC_QCOM_DML
-void qcom_variant_init(struct mmci_host *host);
+int qcom_variant_init(struct mmci_host *host);
 #else
-static inline void qcom_variant_init(struct mmci_host *host) {}
+static inline int qcom_variant_init(struct mmci_host *host) { return 0; }
 #endif
 
 #ifdef CONFIG_MMC_STM32_SDMMC
-void sdmmc_variant_init(struct mmci_host *host);
+int sdmmc_variant_init(struct mmci_host *host);
 #else
-static inline void sdmmc_variant_init(struct mmci_host *host) {}
+static inline int sdmmc_variant_init(struct mmci_host *host) { return 0; }
 #endif
diff --git a/drivers/mmc/host/mmci_qcom_dml.c b/drivers/mmc/host/mmci_qcom_dml.c
index 67371389cc33..7c45170f9025 100644
--- a/drivers/mmc/host/mmci_qcom_dml.c
+++ b/drivers/mmc/host/mmci_qcom_dml.c
@@ -197,7 +197,9 @@ static struct mmci_host_ops qcom_variant_ops = {
 	.dma_error = mmci_dmae_error,
 };
 
-void qcom_variant_init(struct mmci_host *host)
+int qcom_variant_init(struct mmci_host *host)
 {
 	host->ops = &qcom_variant_ops;
+
+	return 0;
 }
diff --git a/drivers/mmc/host/mmci_stm32_sdmmc.c b/drivers/mmc/host/mmci_stm32_sdmmc.c
index 2e5135fcd326..9c4098ce9b73 100644
--- a/drivers/mmc/host/mmci_stm32_sdmmc.c
+++ b/drivers/mmc/host/mmci_stm32_sdmmc.c
@@ -745,7 +745,7 @@ static struct sdmmc_tuning_ops dlyb_tuning_mp25_ops = {
 	.set_cfg = sdmmc_dlyb_mp25_set_cfg,
 };
 
-void sdmmc_variant_init(struct mmci_host *host)
+int sdmmc_variant_init(struct mmci_host *host)
 {
 	struct device_node *np = host->mmc->parent->of_node;
 	struct sdmmc_priv *priv;
@@ -757,11 +757,11 @@ void sdmmc_variant_init(struct mmci_host *host)
 
 	base = devm_of_iomap(mmc_dev(host->mmc), np, 1, NULL);
 	if (IS_ERR(base))
-		return;
+		return 0;
 
 	priv = devm_kzalloc(mmc_dev(host->mmc), sizeof(*priv), GFP_KERNEL);
 	if (!priv)
-		return;
+		return 0;
 
 	dlyb = &priv->dlyb;
 	dlyb->base = base;
@@ -775,4 +775,6 @@ void sdmmc_variant_init(struct mmci_host *host)
 
 	host->variant_priv = priv;
 	host->mmc_ops->execute_tuning = sdmmc_execute_tuning;
+
+	return 0;
 }

-- 
2.43.0

