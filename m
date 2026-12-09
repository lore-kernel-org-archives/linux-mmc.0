Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.128.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796789508;
	b=slgCi6TyMSWIENpXdip/Ter1uyajH/V17Lc4eaMFajKp0iI79c0XXfhYbfaCwDObr3Px
	 aIPwh3RPLSHCwLengU02nxYzfx9f4tsrnJK/nyZwxx0sfFeFue/iTd+jUkABxfwS0f+lY
	 6eU8Dr2QF1mgsU2TbeG/IQoa47IvY9Z8ErkHvIiU2Plb1vh4klDxOsV93YblzWhPb0V3C
	 7RwPVXQXZH4qx0t25ohcqdcecDo5d618POXgKLdyBN7YJaEg1ZcwAkdzZnC4FaSPv3WC9
	 Wiit+BIwxUN/EVyUZ1kcw32m7cc6DeAMimARk6jIEmHc7LvBs1KAJ6KR7GGzIvkfivg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796789508;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Ls6HfwYPZsoyQ1b8dfvQRlWdmnenfZWksyqqe/kIWUs=;
	b=mh8NRJxtduy3x71NQGZZw9I1bLLM9Sl739XHHX6UiR7XwB8+lhV7rFCbZXsqIiK5kBvA
	 LXuf1SrbujqPxmw+357BRQlPcQmz78FprOV59wLXHhQr/QItX22wLugWdbVSyGhyWLRJP
	 70ozh7J7TgoS6ICmAMAJKoRwImK7LrfqZZwZ/H/4gouAiYJJJtMErC0d9ZmAFY7igmuBu
	 Rc3AGB2JTBNwJY6RI2+ES+nvEs1M1wmw2p92rchYOcvWupBXRx/uV6KkjDozG/XfFDEGV
	 P/4LSUG6PBu18d8rAbHLWJnPzGShgUVTmA7tA3aUFOFKLmT9wAEu63rfiYvkney63jQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=mKjY0GDi;
	arc=fail smtp.remote-ip=209.85.128.178
Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com [209.85.128.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDA29606A31D
	for <linux-mmc@vger.kernel.org>; Wed,  9 Dec 2026 04:11:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDA29606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=mKjY0GDi
Received: by mail-yw1-f178.google.com with SMTP id 00721157ae682-8b4f4095a7aso5611297b3.0
        for <linux-mmc@vger.kernel.org>; Tue, 08 Dec 2026 20:11:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796789507; cv=none;
        d=google.com; s=arc-20260327;
        b=cX7R+9+ZuUTh8RbpzVd9I3osYH3u4LBN6eAeYRFwKI2a89F/ujZviIFYugZJQdeHor
         Rau6w6+yZYysgGdJuaIrNSuUETxtPlmfc2fpYOEu1W8fv//Pd4CELXZtfuG+9FpHOd/L
         rzy3U461S9T1vJKsHbrvIbSncwas+r4VzrpF4fknqGE4bCCmZQinUjj+g6IhbiEfc7Zs
         mHIlSeH3L/QUFSbY07cuLl4KtqAN97ePmzTZOY3sWn5hmYioZ3sq3BcKn9w9ptYaijJi
         F4Lfkv7wHpc1bZpwwrQ+kcz1drwS1TxYee+LAaRGM5hkrUjW6w40Fl7XCvKK1VG/HOwI
         h0QQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Ls6HfwYPZsoyQ1b8dfvQRlWdmnenfZWksyqqe/kIWUs=;
        fh=Q5AbToi/8Nsz4UQRTo3XCmTrzVeXIJjUZSEM8K/ABys=;
        b=l1OZIXktPdTICvgeKlbGCTCZqV9mP++FGtDAvlEWLAUMs60DY+VQFICtsfC+kAK0h0
         MF4GS/uH2sq0vejVFG7ioD78heRZnFNKdujdRo+jcsuiSrVQn5IatnLjih8VKZhChAe5
         lKiMO7N3x8idvfs4lZqjdw9RriVnUmpztMzwvw0OAkKHTMQRcPpns74kUvCrFG+NPGca
         WhlEgX4bN1pE7avrlAxGtP9i7afEWjfbkdI649T9PQDxMkW+k21e/3/Bm+VDXEzMLTVW
         5fBdcRk4D4xGO9Sn7+STMFMLX8W21y5DY8RkoMEburiSoOJ+a6qEITCQONCSH8UOZf/P
         TDBQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796789507; x=1797394307; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ls6HfwYPZsoyQ1b8dfvQRlWdmnenfZWksyqqe/kIWUs=;
        b=mKjY0GDif4W2LfWPMWaZp+mgMAYm1/O2kinVg/LhjtIMVYhQR3iNNQW1v2EEByQc1J
         d6aPca7QcNOpGiv7blknw0x1T2lYngGJWQM1bYezSptaZ3BovTgvQe1XtuTvqd2xgWlC
         Kf/LIYSzpoqEKzD7jBMtZ3XvU1meL6tH09leg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796789507; x=1797394307;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ls6HfwYPZsoyQ1b8dfvQRlWdmnenfZWksyqqe/kIWUs=;
        b=RtylPMPqjTCrga969Z+LkVmba0pp+/1kB5qlK4OwRCumVA33P2ecOnKQMx7vcDoaZ/
         SLJaFlBuE+i+xjF5n9Zym/aJKuhiguH09Jaw0Xie11v/eFoZ8IF6NqOwMRPMTJMbRKaz
         mD2Q8F+tn8gKMfzcIP9Z4ceABxDU/287s87+lZwF2Sw+wqf/1P4m03HQPnMwO1JUfd2p
         S/fkgirPmIcC4eEDs9Pg3nbgj31YbUH15pPUe74x778skV9QdbiVMjGqOs52t76BGh7p
         4qY4YS73W1FZvd//9QpImZp/hcbL42P8gq5C9zTAxqr0NSobfyEHoVw6rfHYjOkVdXVs
         0xaA==
X-Forwarded-Encrypted: i=1; AL+hErF4WfNzSrVWcafw5pig5tIx+iLZdonOU4mBQesQrF5mnZIITvCy+ssi6oiWmqfyn0iFtFQ1OoywaIU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHxZtQQ41sF5tHZyKf63cEtyo4s+f7uKS8htxqXZjWK+7y28Hc4
	Px8/L9V/1TJgXYinxcVwM1R4pZffL+X6HzeystZLQY1ucVv+NpsM1C7ylCRqgMXqrUh7UeYpIZb
	8m8D07QV+D4ikpKjq6EnAbURd7O4yKphAmpmv9LrX
X-Gm-Gg: AZFdTZf6oy8Uo2okvOFc7uF9P8osq2SGP0vUHd3h4RgDlJVCHaRnyyzkxV4wtoPJlRM
	i645lEPRnua+rEM1ejpvVvYlqIJXBCQc+A9EcJyiCTw6gx1znWqMUKZiBNproDC2tiFXnJyMbHO
	mxCHCrm2cAATKqRlTU29IUs96W+DXZV+5xxJIyWskU8Aq7dzcIhV/1R2dUplfsj7nCVb79d33G6
	STfnWhrWcnAsc85Pq8HuA6nzR76RZGQ6naDXPBPuS7N/IimIxs9iJ09dea4X5iqaknEml+L+ZEK
	gBw7yRGEAkUNgusaK8Em5yWEHx/WubK8+ujPF26LDL5gSB24BSOWcU26B3ncUYIOTs1rHG10m1g
	jzovSXGSUm7sSVukz1EAC/ts3cf1FttuUUQSW
X-Received: by 2002:a05:690c:6602:b0:8b4:ccfc:e397 with SMTP id
 00721157ae682-8b7359e56b3mr6976967b3.11.1796789506786; Tue, 08 Dec 2026
 20:11:46 -0800 (PST)
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201-gl9763e-lpm-ordering-v2-1-85e6bfac7f62@chromium.org>
 <TYZPR01MB42608E41EAF3CEFF8C611B7FD74B2@TYZPR01MB4260.apcprd01.prod.exchangelabs.com>
 <CAMdUbCNRWm6RTmAF3Hj319ri1Sg_pnoHku_BTzEZwiz9SBr6qA@mail.gmail.com>
 <TYZPR01MB426037CC656711F45A2818EED7572@TYZPR01MB4260.apcprd01.prod.exchangelabs.com>
 <CAMdUbCPA4uk-ZyRGaKJZwLvpBtpJEdjkYZD0qwUF7EPTci8D=Q@mail.gmail.com> <TYZPR01MB4260BE328B5DBEB196641F90D7562@TYZPR01MB4260.apcprd01.prod.exchangelabs.com>
In-Reply-To: <TYZPR01MB4260BE328B5DBEB196641F90D7562@TYZPR01MB4260.apcprd01.prod.exchangelabs.com>
From: Athira Palliprath <palliprath@chromium.org>
Date: Wed, 9 Dec 2026 09:41:34 +0530
X-Gm-Features: Aa3M54q28DSzRXDjIAK-edsjYs7-BjkGHnmEVXinR9pwpILASsRCpmUtlqlPeDg
Message-ID: <CAMdUbCMzPm3WeEj5XVtK3q2fFdB3EU3=RC50423szfjWexieBw@mail.gmail.com>
Subject: Re: [PATCH v2] mmc: sdhci-pci-gli: GL9763E: Fix LPM ordering and
 restore hw settings on resume
To: =?UTF-8?B?QmVuQ2h1YW5nW+iOiuaZuumHj10=?= <Ben.Chuang@genesyslogic.com.tw>
Cc: Adrian Hunter <adrian.hunter@intel.com>, 
	=?UTF-8?B?U2VhbkhZQ2hlblvpmbPlrqPku7Bd?= <SeanHY.Chen@genesyslogic.com.tw>, 
	"linux-mmc@vger.kernel.org" <linux-mmc@vger.kernel.org>, Sven van Ashbrook <svenva@chromium.org>, 
	Tomasz Figa <tfiga@chromium.org>, 
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, 
	"stable@vger.kernel.org" <stable@vger.kernel.org>, Seth Coulter <seth.coulter5@gmail.com>, 
	"ulfh@kernel.org" <ulfh@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Ben,

Thanks for confirming the 0x888 behavior and for being okay with handling
it in a separate follow-up patch!

On Tue, Dec 8, 2026 at 3:28 PM BenChuang[=E8=8E=8A=E6=99=BA=E9=87=8F]
<Ben.Chuang@genesyslogic.com.tw> wrote:
> I haven't noticed any obvious issues with the v2 changes.
> Could you also confirm whether the PCIe configuration
> space has been verified to be properly restored after
> D3cold resume?

On both system resume (pci_pm_resume_noirq()) and runtime resume
(pci_pm_runtime_resume()), the PCI core runs pci_pm_default_resume_early()
-> pci_restore_state() to restore standard PCI/PCIe config space (BARs,
PCI_COMMAND, PCIe capability, MSI, etc.) before gl9763e_resume() or
gl9763e_runtime_resume() is invoked. Our patch then restores the GL9763E
vendor config registers (AXI_REQ, HS400_SLOW, L1DLY, HS400_RXDLY) and the
AER replay-timer-timeout mask via gl9763e_hw_setting() right after
disabling LPM negotiation.

On hardware (brya/taniks Chromebook with d3cold_allowed=3D1), I verified
across 10x s2idle + 32 MB direct I/O cycles that PCIe config space,
0x8a0, 0x8e0, and the AER replay-timer-timeout mask remain intact with
zero I/O errors. To be completely transparent, our brya/taniks test unit
typically stays in D3hot during s2idle rather than cutting Vcc in the lab,
so while standard s2idle and runtime D3hot were tested directly on
hardware, the full Vcc-off D3cold restore path is verified by inspecting
the PCI core + driver resume sequence above.

Best regards,
Athira
