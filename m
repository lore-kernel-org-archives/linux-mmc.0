Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796617451;
	b=f1Hobb5G5ai+I2hd3zviePHTCNQHnC4O6ZEbh65Y6jAPYlWAJzmQYEsiyWYWYp6elqei
	 fHSorHPd6Vnp7JkFJ6RfNZVFl3yi/WC1GW46vE9Xh9gUTaUqRT4rqzbxH/l3I2IX+D1zc
	 OUxEeXL5ZaPsN8vlH0DV0vzWpvq5p+bjEk6FG3TPkDJKcKq7Hv/cpNlKescuwpdFpOQHw
	 kZKB07LX25rKeTIQPNp64uAM+v3F5Uz8rBpJ9QL8oLO+Dhl8WDpnOHxh1jr1bFnAeqWfK
	 soJa5Vc7c41KrVp3PM1GF3fLZXq4uRUH9Fw94uBTMEhsSnlXs+BpM2aAsMh22a4zjLQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796617451;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=GS9hCuZYj42ktKqkQvKUwIBXW003yZEpQ4YeHjDFvJ8=;
	b=RYWRUwUrIWPE2CHAQ8T51/pBK6Oonf8zzPBToWftSLqjwG0yZZiSbLdELyxD+JA4Z/fU
	 mfNly3mtsioCm+sr0PyM4UbDlh5BCszTUPAH2mu2jhcr93Zs+WSyRVeyhokgFl4Cw5Uhd
	 kQmmEIU4jR+nRvCAW9D9O1+wPeJ9eA0MnxOa+MPPRU2S70Nb2i3vfBfZIKFs99g1tpm3S
	 qZrfX3eRv+uwHxuVtPKErjYqeW+w3JcwxC5e0fbzL/NpEWZKW85k8SXlbYwt8he2bYhN+
	 DQznW4huX8DSwQ92EdTTPQwAKA/YfZiwlYut70aJRcyObgLuxKrjT8RjC4wUp7BQUpg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=kiN9aYH5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
Received: from mail-yx1-f47.google.com (mail-yx1-f47.google.com [74.125.224.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F633606A321
	for <linux-mmc@vger.kernel.org>; Mon,  7 Dec 2026 04:24:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F633606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=kiN9aYH5
Received: by mail-yx1-f47.google.com with SMTP id 956f58d0204a3-67db0791748so2938522d50.1
        for <linux-mmc@vger.kernel.org>; Sun, 06 Dec 2026 20:24:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796617450; cv=none;
        d=google.com; s=arc-20260327;
        b=ewSK9mJUFm5JQ3csrXOxa49r/zzVjjYnX7pE8igup90mdMl/0GFI6P20j6RZt7UArN
         rTWhlzfQmYAapGWZQXpL4mkEQ+/oyW1P7ASv/z9giQAf1WOCRVgVbNQvmJn8jGk4BL6u
         m/yFusCcbNr05naizqQjgkCjTBgdlMEZqTnB6bHWQdQmQkSh1Tp+Wd8HhABetjb/KX/y
         RRhMeM/nRDlV9xfalLACSgT9UrM8vYF5ZhC1Oaq9HutwjZw70V9Au0lqWCoY64G1f7w0
         lMc4yTrH9P9NEynFQfBRhI//jKYgfxoVW90JH51z8m5/cgzoBsJhPO8Y4DjIXyDc3/lT
         8XFQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=GS9hCuZYj42ktKqkQvKUwIBXW003yZEpQ4YeHjDFvJ8=;
        fh=BrY9DIWZoLttv9wK83qJvjESJe3N0uE+zbQ2NApAEwE=;
        b=B5+kaimPuf73tJ4l8geCJpd6rAGzuObWhZatr/pRLueo+8NPUMKFFKtu0+WI9zn/jT
         MyykXVYuopbeoZn8TgsvYftheR09oSAUrMTqKxo8FijGeXFu1BULsBAYZVnNf78xSifm
         u1Oh2oFmL7vcqDj0nWiHSxPb5w0cKZ+pGZ9OWpQYz8WUMsj9scm9lMnavKx1Yqw2sFuw
         aZSYs3kWiGU/lr1U8tSIdQesULQuETHp6MhRDtxweOb00+kTpJUeaOkmNA1g1m81Ti4/
         08lkRTUApT79hy2l0DNG3vZMyACpMeMiDplHicV7ULpaOF0kFxKYJNHgmZ5KvpuFjVIc
         d2Xg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796617450; x=1797222250; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GS9hCuZYj42ktKqkQvKUwIBXW003yZEpQ4YeHjDFvJ8=;
        b=kiN9aYH5TcFgwARR1cVplILPJq6PFwGF3mQDAnlAgwHt7F7B5K0QhFVyVJTIdRpwAt
         NMdty2ZwZivOcQYAbprjRk5J1ELsZb0OZmCU5eRo2PdUW5RMq5nsZ4BAVAjfu4OiVavQ
         GWLrf77hIb0KaZNtbWb4opaJcjbiGOPpjrC1U=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796617450; x=1797222250;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GS9hCuZYj42ktKqkQvKUwIBXW003yZEpQ4YeHjDFvJ8=;
        b=gaBSAJWShmXhhSvfiO1sf5l4+cchb8A3BrWEeQOoTix7/KlnNF4CxJ18loP80WoFpr
         SQGhG0NanJpew5IL+EezoRIk6wrFpcktaTNS84E7z65fjSrS+osQ7x8S5SmHvEEsyXXu
         YhbstsPadi18rA6NOC1d6amoBeoMNxWMI1AleToMokUqgrTN3gX2K16+I2l9RDmU0J1I
         iqq9s4d7PSGmcMfo6J9ABOhrf5pFhnssaOCEB68w4nTXyNcqonhZnI+H4BJsV4yftT4k
         0Xuv3pWjmHeekOegDDisf6LTrPpSkkdHLFHiE21V9Ir77lFTgy/9iJ3pYPFU2rvNocw9
         ZC0Q==
X-Forwarded-Encrypted: i=1; AL+hErFM0QOErPDRCgtBiMtHpdNBuFH4n8eS9hG4wIDVwWLLU45UXReVmtr8Msd5aihvVT/VEAopDKjbmug=@vger.kernel.org
X-Gm-Message-State: AB4q+uFelMJZne0fy/QIPasRzpUkYAZfSj1zl65tXblZLsXorhaj98GZ
	5WfFc2gloNRlP5mYeSjPLxnqc4ghrqbvZCsBLLFnTIe4LJtPfSw6sMGHs9YQVMZuQsLIzflD+0w
	Axkcj/6XiRUlh+pCx52DueN0cecMmsItstK/m/1fC
X-Gm-Gg: AZFdTZeZEADnepHYMumXNLU21UjPkzvTb7fTlWSnVae9n02YJu355sea5jfH4AAbOX/
	owXeC9sXKWLUXT8ndHJZAIVMy0dK++VBmFPdImRBxGL5Lbmuw8XPEw/JAJ6AGZTPYwlm2FKHpqm
	WRpjjPe2nbwNWk3HxkPSIq9+UoLBEULLKDizCGxuN4wQCvFzNSRlKRdJdB57mkbqffp/Cu32wjv
	UPHYL7NOs7ysUpBqZOgd7Cp/owfKTFc3ATdHP+MyJoXsEXdW9MRsT/DDaI5f+V2T2XKdpT5fZw9
	x08CzGt2BMAz3bo8Rjmsbx7tA7rWaasGXFoYBLvAIn9cHgOMl02HqRRoc6yUt880mtJ4gHax9xw
	xuuAeCqniYkHVxX++xxuQtgZylO46M2DCQ9/4
X-Received: by 2002:a05:690e:4006:b0:67d:ab26:f8d9 with SMTP id
 956f58d0204a3-67f72411eacmr4688611d50.56.1796617450218; Sun, 06 Dec 2026
 20:24:10 -0800 (PST)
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
 <CAMdUbCNRWm6RTmAF3Hj319ri1Sg_pnoHku_BTzEZwiz9SBr6qA@mail.gmail.com> <TYZPR01MB426037CC656711F45A2818EED7572@TYZPR01MB4260.apcprd01.prod.exchangelabs.com>
In-Reply-To: <TYZPR01MB426037CC656711F45A2818EED7572@TYZPR01MB4260.apcprd01.prod.exchangelabs.com>
From: Athira Palliprath <palliprath@chromium.org>
Date: Mon, 7 Dec 2026 09:53:57 +0530
X-Gm-Features: Aa3M54prCGcuXtMGXA71XnIpFmMtyJljYEnmINFIIhNtRZGSsFktP2xcJTUDegM
Message-ID: <CAMdUbCPA4uk-ZyRGaKJZwLvpBtpJEdjkYZD0qwUF7EPTci8D=Q@mail.gmail.com>
Subject: Re: [PATCH v2] mmc: sdhci-pci-gli: GL9763E: Fix LPM ordering and
 restore hw settings on resume
To: =?UTF-8?B?QmVuQ2h1YW5nW+iOiuaZuumHj10=?= <Ben.Chuang@genesyslogic.com.tw>
Cc: Adrian Hunter <adrian.hunter@intel.com>, 
	=?UTF-8?B?U2VhbkhZQ2hlblvpmbPlrqPku7Bd?= <SeanHY.Chen@genesyslogic.com.tw>, 
	"linux-mmc@vger.kernel.org" <linux-mmc@vger.kernel.org>, Sven van Ashbrook <svenva@chromium.org>, 
	Tomasz Figa <tfiga@chromium.org>, 
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, 
	"stable@vger.kernel.org" <stable@vger.kernel.org>, Seth Coulter <seth.coulter5@gmail.com>, 
	Ulf Hansson <ulfh@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Ben,

Thanks a lot for the review and for pointing out PCIE_GLI_9763E_MB (0x888)!

On Mon, Dec 7, 2026 at 8:54 AM BenChuang[=E8=8E=8A=E6=99=BA=E9=87=8F]
<Ben.Chuang@genesyslogic.com.tw> wrote:
> One more thing: I think mailbox register 0x888
> (PCIE_GLI_9763E_MB) may also need to be restored when resuming from
> D3cold.
>
> Other than that, I have nothing else to add.

Since the driver currently only reads PCIE_GLI_9763E_MB during
gli_probe_slot_gl9763e() (to check CMDQ_OFF / ERP_ON) and does not cache
any per-slot saved register state yet, would it be okay to handle saving
and restoring 0x888 in a separate follow-up patch on top of this one?

To make sure I implement the follow-up safely, could you confirm:
1. Should the driver cache the value of 0x888 read during probe and write
   it back inside the GLI_9763E_VHS_REV_W window on resume?
2. Is writing the saved 0x888 value back on a D3hot resume (where power
   was not lost) safe, or does 0x888 contain any write-1-to-clear /
   action-trigger bits?

Also, if you're happy with v2 as-is, would you be okay with adding your
Reviewed-by or Acked-by tag?

Best regards,
Athira
