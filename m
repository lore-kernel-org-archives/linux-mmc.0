Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796921093;
	b=VPkvdZ8DJssnWLA7OK/SthiNXQxlrVXUPZfPf7o04YhHgegvBe5Ay36gECTAv9FhvgOt
	 iLyCrZ83ZHcZMeFREab6gQliWHJKLCcGW3XGxI61RvAlSpYLA8uE73pffQ3NtbAOyKKHO
	 qLH7sLZf3/LNJO9RMPvIgAFjDiGLjAjp5M3WZcne9V7YFrlJtPbXJnvhtFPz0VmTFPro7
	 fE6O9GMankNxF6JVuE1DorQcoQR5PhEcuyXtHkf/DhW+fKtyyp9/DoHy55JKrjKE0N4B2
	 wqnPVtg8ws8lViSEzViZapLOijZac25qguxImyYeLDRckVkFGmn0swvJf2aM1U4Bshg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921093;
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
	bh=QMZCOxyu3Zh/jZZAUzceam4hjSGt2XCwU+Fj61vhyx8=;
	b=h2Iry1UHwqRfaidRlwuSFZp9AbwpIqt0Cv2MfEpJ26SzAEYzmv9J+yEtqrjW+OpM93aa
	 coMJI7QVFgRZwAWDsu7z9cd6LPr9HYvMLLljKjRhpv4DRyXIeTkFkBT8cc/Ek7WhLg/yg
	 BJfOn03Xvw94dbptauHnlPuLNb11XhBpHkQXt+xNL58RFEN07uIf+Z0n0IpIeq5b2MNrK
	 WGo7ArVH8vHEf+y8HyPWKpbTbwL5ROvwZLdx65ZOkZmD9vicNS/n+RkxAM+OjfxZD5F7B
	 dEZfwNIGwjTGfNLmxvYHR4LmR0kXKpXPcgy6TvaByj5v9EGukmFUymqqkLgmU2DcrHA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=LPXDG8Q7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.12
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazon11011012.outbound.protection.outlook.com [52.101.70.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95675606A31A;
	Thu, 10 Dec 2026 16:44:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95675606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=LPXDG8Q7
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ktLpLBFo8ZNu263ML8247sm8SpmNmZUg53lEUq6xR/GrG4/2dXC9fxPbNRp38fJNRNflUZNFeEOb7PEFYBJSgdeYltOn1Ru2mB1oKzHXVP2+mShzuHUdarGeCblTHTQuMlxlIEAUBcRTiqbTjJe5L2CLhB/Mo3RlRKZ/kPBRrKifoJdNxTNGKtbBAu3FJIy4lx06lP7CqCRJH2ZiEcrxZZZeCFRpHsh/eDPKkZ6YHVSju0iyI55CNph06oMmTE1/PtS2HODh+CpwJSJoXhLaOD9Gt2Ejinr2y1r0bKSjvL/gCbenyLv/128yRgLqD8tPMKyF6Bmitw07vhJxAKwVkw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QMZCOxyu3Zh/jZZAUzceam4hjSGt2XCwU+Fj61vhyx8=;
 b=DVtGsNhp8SliYSfrA1ClHRMBCiI2J4smmpunAe1gXCo4ftZyBiK2jtrvUyzJOIE7GdXNyXLN/C9q2lCpZe21/VTj/SregyxWgBR80JkS2LWfAypwFu/xk4Vff3LqAyzVrZEBZKwHKG15cAUtFRyNU9EkhdPIf6lCCK9aclu6NVCYkleELAijQBwZKb4bZloPdkYAUOtQxOE4Dhzz+UiqJLPaeuhLD5DjtRI7mFAAJ0T/AM62FoexDJ1OA/MGRALJrfg6XMUXfa+AGvfa32SIi4CrvJ01cHsYoNZCXjOGo8ExuWpdSuXjOe/cSOf+nVEyFx985i1lFI6jCe/Nr/giQQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.59) smtp.rcpttodomain=kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=QMZCOxyu3Zh/jZZAUzceam4hjSGt2XCwU+Fj61vhyx8=;
 b=LPXDG8Q7BNARjMlGwRW/uAUqXetWLETV4yD/sk567FsaR5OWGPVOXHHyA62cerXtxQTkBdcmB7G/qhrdQkrZcxC9lvScK9E77iSQcfNCozmPBcXpaChBFwE6cnyGbQlmzFOvaVa2up8gFjkjP9AHYyvoCJSwmazBVosA0ZfE2RGyz+Awuqfo39ed2+49ZKzrFBVtVpEysI4HeKb3MrV6pJtiRcOJwSMWMlXyrCyMyyGTLMn/auwBcZsEXvk4xd1BxQL6NeXNeslVpEAjM9ID+j+kLqBdXS0EKEXVVntoDEzave12wFuzEt18h/fFr8IdDiE1OXysmdoNrPtH40KD1g==
Received: from PR3P251CA0009.EURP251.PROD.OUTLOOK.COM (2603:10a6:102:b5::31)
 by GV1PR10MB8659.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:150:1d7::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.2; Thu, 10 Dec
 2026 16:44:43 +0000
Received: from MAD0EPF000008C1.eurprd05.prod.outlook.com
 (2603:10a6:102:b5:cafe::3b) by PR3P251CA0009.outlook.office365.com
 (2603:10a6:102:b5::31) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 10 Dec 2026 16:44:42 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 MAD0EPF000008C1.mail.protection.outlook.com (10.167.241.197) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.3 via Frontend Transport; Thu, 10 Dec 2026 16:44:42 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 10 Dec
 2026 17:45:51 +0100
Received: from localhost (10.48.86.101) by STKDAG1NODE2.st.com (10.75.128.133)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 10 Dec
 2026 17:44:40 +0100
From: Christophe Kerello <christophe.kerello@foss.st.com>
Date: Thu, 10 Dec 2026 17:39:26 +0100
Subject: [PATCH v3 5/7] mmc: mmci: allow variant init to return an error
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
Message-ID: <20261210-stm32mp21-sdmmc-remap-v3-5-025f882cf760@foss.st.com>
References: <20261210-stm32mp21-sdmmc-remap-v3-0-025f882cf760@foss.st.com>
In-Reply-To: <20261210-stm32mp21-sdmmc-remap-v3-0-025f882cf760@foss.st.com>
To: Ulf Hansson <ulfh@kernel.org>, Rob Herring <robh@kernel.org>, "Krzysztof
 Kozlowski" <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, "Linus
 Walleij" <linusw@kernel.org>, Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>, Russell King
	<linux@armlinux.org.uk>
CC: <linux-mmc@vger.kernel.org>, <devicetree@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, <linux-stm32@st-md-mailman.stormreply.com>,
	<linux-arm-kernel@lists.infradead.org>, <linux-arm-msm@vger.kernel.org>,
	Christophe Kerello <christophe.kerello@foss.st.com>
X-Mailer: b4 0.17-dev-a1972
X-ClientProxiedBy: ENXCAS1NODE2.st.com (10.75.128.138) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MAD0EPF000008C1:EE_|GV1PR10MB8659:EE_
X-MS-Office365-Filtering-Correlation-Id: 8fc11658-07f1-4be9-d195-08df56dce3e2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|82310400026|36860700016|1800799024|23010399003|56012099006|11063799006|6133799003|261009223027099003|18002099003|22082099003|261028144727099003|10067099003|261022105027099003|261102123227099003|261021123027099003|261021121427099003|261026140227099003;
X-Microsoft-Antispam-Message-Info:
	aXodxO0Sca6kl4Fpc0m7YrsLjEgYEMleGha7pfxfmsWvhSdCfChzCpU5kHOU/YTcOzmAavgwJw0McRvihKmHm6doGyqQZH6snOBaatgzusSYFlqLxqVsj/kcNFa3XjDUK5XQmzNpIgiWVuzSilLX5l4tioMH4aynJOy/V+aKLGTuFNDuN/MTTeaY3Fqj1RXHzmvFD+8dWAGjOKIR4XNxFZx/1lXVNIqOOpMsY9nTrjVT/9Up+d6NBSwL5NeJGx2sA1wFVb2+vFGozD+XiuPLya4fNw7VkLOoqjzXHMXWLtyGDFFdR6Cq4KqBEdoajWGIUn8rV3IP/WySMD2scmHJpAXryiItqOh9Al9syXpZaa4Icq9vGVIcBIVRhSqEPp7i+AzRGC07qk45WuRU7lWS46+UkUEPHzQL86PQMi/dN0NfCOGDY+WlGtGfmN9bFj5LetnSFDYKH2AQM5a3mshR3P9ofSowZc59HI1PlnPcp9jZZduuGFUsi4ibOFBhTAokH0gBNhQw8eikDhIn3icLpQlsRyoYs3GeG+1JLL3xUCjiYtZg1V60k19eHe4afRfTKsxWlA3n3bj2MNpPdyArtyRbpbp8nunIyTIT4+bDRrEEPSQdCA44LwuLLLlMTVvdEQmEXSc+bC8H4dgf+vv5tPVHX2BL4WNf0D8MRdXarmML0b2MdF6NCFOZiVJP0uUu2c0nhbxGyiq4DlmwBudHFA==
X-Forefront-Antispam-Report:
	CIP:164.130.1.59;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(7416014)(82310400026)(36860700016)(1800799024)(23010399003)(56012099006)(11063799006)(6133799003)(261009223027099003)(18002099003)(22082099003)(261028144727099003)(10067099003)(261022105027099003)(261102123227099003)(261021123027099003)(261021121427099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	9Nb2KDiX4Hznrx9JRBvxQLPLOdP0zZrnb0dRckIfB8gb8dauFF75Tx674X1+AOdG9ZCf/15c4FCF0kXxWs1j+FHsAPVigX43cGf8UxoP4NO5JBzZrglAQqw4cyTAWBDTT11Yg1x4PvH+JOt3Z3DYXIh794gTUgY4GZHKO+v4SlnK3aBkmFZ5/nSdw7tBV4LFqUUOjpXd/3Re9hJPNZV0LaefDRIoDtHO/zCJGCiEpr3emHKAISFqXQyweI+srO/Wybr2VJcjNAybynt6pxdvEO0cGN0XP5Uifs2STJCwgWZtFGraEsaY+k4ypaCC3rwiZZY6JHsXzcb+dFZwcIVRIB+y58vQW0CeAO/G4CkBffAoBgRtrW14FHQNN7o+ZwEyoinLvmauPT7NFNVgvpmaoFVLg8Pn21q73If3/JV47A43IUQ7qb2V2lqigmiQ6nWl
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 16:44:42.4945
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 8fc11658-07f1-4be9-d195-08df56dce3e2
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.59];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MAD0EPF000008C1.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV1PR10MB8659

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
index 7fa38024c3c8..35b2568eff2f 100644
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

