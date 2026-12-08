Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796720108;
	b=R40oElsfti0rXenCCK3eiaMTFmam5EfbwmC5aok387vE+Fq1POtcjE7LbEzFItFu1SEx
	 XI+nut645nBjt8OA1zWBGtEZll5bjhK+5W7SV1RpEg2nwZsD0dpnRf3o7TmSMuOUaQLHj
	 w5Htlh6A1pO3dCDiy6UxXO7LDMj1cdDhXdiVXerGMwZg1LZtUMPQXNccDZv00tqU4SIIc
	 NIc5J8qSS4Pzl3feWz+IjhW1V8YfU90QAW8yCy+DxPm8LfGsl5ioes4t+q3qIDqC05M8H
	 qIFxegh379kFakXlsYzyY4WGBaixiEPr7Sw69xi3zx/67eijwnzwWOpA4aWC1bvaTtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796720108;
	h=Received:DKIM-Signature:Received:From:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:To:Message-ID:In-Reply-To:References:
	 Subject:X-Bugzilla-Product:X-Bugzilla-Component:X-Mailer;
	bh=qF9xClyoi/puBdeeTKecik0BCe/rcoKUOQb7JPMa0ic=;
	b=qAZDOTQCv/iWjFKRr9VyK+HxQ+Znmc9kczA66xHUnYwmVtOzOyDY9H7eajfyNb0l9NuU
	 RfajjzSbu7wKTJfACTpIAbwT9K6Pqcd70S/hTPZCp37rliB7o5Xy9XQ9wYuxdHDlvLTQ/
	 QP0XFkAOKk4T+IGdHoEfV8xTVE65s6lH8cl0ME4Rm08s2LE2b8eGzoUdCi/uM1/MvCmRJ
	 ZBWHlzXIROooOkRaOe2oTG1jZXXNVWNKUAou4dRrNoytLCdH/4NQICC8XW6Yx5kzuGC0F
	 20Ld69Ep+KOhjDH9Vw/Wp04bcZOxJx8YNPXC/NEMBdpXusY8C+kGaCjHgDstROV5+rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H4WTIk2K;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 057D1606A31D
	for <linux-mmc@vger.kernel.org>; Tue,  8 Dec 2026 08:55:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H4WTIk2K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B159A1F0092B;
	Tue,  8 Dec 2026 08:55:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796720107;
	bh=qF9xClyoi/puBdeeTKecik0BCe/rcoKUOQb7JPMa0ic=;
	h=From:Date:To:In-Reply-To:References:Subject;
	b=H4WTIk2KuztlSyyaTZCjjRrHCwCD2SRGFRbBwVNnYJEq8vRW5sR+5KXKpsP/LA4Wl
	 pwShbw7ZSIhGo4CDcrOheGFmrJWvCI5zvS8xbU1Jr2WOIpbGX3auIgwIEYm3i8qu3h
	 fY1JJDLI7w5dkz+FEUoEKl/rfRSGsqhdHd9lu7mQPh9NvCOB7f/Dd4rgPfuJjzDpxF
	 6gRRysJKv9hv7YJw0HRSpasEnlEQARgIK0ADYxzJQ64MUzrFWeUuGk/6qgvshubPdE
	 9izJ41PpHLpNagMpZVCnNRD9xHQdLN39A9AbscBrzvwsEMBAV8s6gxXwilnMTmXO7w
	 TrRbAF4Vs/RHw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 993A83924A7C;
	Tue,  8 Dec 2026 08:55:07 +0000 (UTC)
From: m via Bugspray Bot <bugbot@kernel.org>
Date: Tue, 08 Dec 2026 08:55:17 +0000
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
To: linux-mmc@vger.kernel.org, ulfh@kernel.org
Message-ID: <20261208-b204161c14-542093fb4d3b@bugzilla.kernel.org>
In-Reply-To: <20261203-b204161c0-f8ada5b0e9d8@bugzilla.kernel.org>
References: <20261203-b204161c0-f8ada5b0e9d8@bugzilla.kernel.org>
Subject: Re: sdhci: Lenovo GL9750 SD Host Controller  - low speed, a lot of
 messages in dmesg
X-Bugzilla-Product: Drivers
X-Bugzilla-Component: MMC/SD
X-Mailer: bugspray 0.1-dev

m writes via Kernel.org Bugzilla:

This works on GL9755 with 7.3.0-11 on latest Ubuntu:

# show values
sudo setpci -s 72:00.0 64.l 78.l 800.l

# make writeable
w=$(sudo setpci -s 72:00.0 800.l)
sudo setpci -s 72:00.0 800.l=$(printf '%08x' $((0x$w | 1)))

# TX1_DLY from 5 to 3
m=$(sudo setpci -s 72:00.0 78.l)
sudo setpci -s 72:00.0 78.l=$(printf '%08x' $(( (0x$m & ~0x70) | (3<<4) )))

The clock stays at 205 MHz, the transfer speeds are around 30 MB/s for my test card. For testing, I rebuilt the kernel module and loaded it:

Defines below PCI_GLI_9755_MISC in drivers/mmc/host/sdhci-pci-gli.c:

 #define PCI_GLI_9755_MISC	    0x78
 #define   PCI_GLI_9755_MISC_SSC_OFF    BIT(26)
+#define   PCI_GLI_9755_MISC_TX1_DLY    GENMASK(6, 4)
+#define   GLI_9755_MISC_TX1_DLY_SDR104 0x3
+#define   GLI_9755_MISC_TX1_DLY_DEFAULT 0x5

New function before sdhci_gl9755_set_clock():

static void gl9755_set_tx1_dly(struct pci_dev *pdev, u8 dly)
{
	u32 misc;

	gl9755_wt_on(pdev);
	pci_read_config_dword(pdev, PCI_GLI_9755_MISC, &misc);
	misc &= ~PCI_GLI_9755_MISC_TX1_DLY;
	misc |= FIELD_PREP(PCI_GLI_9755_MISC_TX1_DLY, dly);
	pci_write_config_dword(pdev, PCI_GLI_9755_MISC, misc);
	gl9755_wt_off(pdev);
}

In sdhci_gl9755_set_clock():


 	if (clock == 200000000 && ios->timing == MMC_TIMING_UHS_SDR104) {
 		host->mmc->actual_clock = 205000000;
 		gl9755_set_ssc_pll_205mhz(pdev);
-	} else if (clock == 100000000) {
-		gl9755_set_ssc_pll_100mhz(pdev);
-	} else if (clock == 50000000) {
-		gl9755_set_ssc_pll_50mhz(pdev);
+		gl9755_set_tx1_dly(pdev, GLI_9755_MISC_TX1_DLY_SDR104);
+	} else {
+		gl9755_set_tx1_dly(pdev, GLI_9755_MISC_TX1_DLY_DEFAULT);
+		if (clock == 100000000)
+			gl9755_set_ssc_pll_100mhz(pdev);
+		else if (clock == 50000000)
+			gl9755_set_ssc_pll_50mhz(pdev);
 	}

An expert should check and say if this is complete garbage. I tested it twice in fresh environments.

View: https://bugzilla.kernel.org/show_bug.cgi?id=204161#c14
You can reply to this message to join the discussion.
-- 
Deet-doot-dot, I am a bot.
Kernel.org Bugzilla (bugspray 0.1-dev)

