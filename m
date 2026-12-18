Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797627161;
	b=vhxx6CJNdvw1MBjzYlqaDv2JLMPN51wECre5P6o316PchE19OtlXh42N3f2ri1au2XQi
	 9DN90zosusD7I53bJ6NPlHpY1F8q55r79BZz6gjocRVJIqvXkDpMra4+IUZY9/YkyDj4H
	 Ry8W6gfFpgMyIIuhpOD4u0xlziMtVhV+JlKGLehhNuJ4r9hKFo1z4Vuz3z3Gm3SoaCyrO
	 sZrwDuYRfRjMH0I3SvMXul0PJwnpFcqrQg+s6gqPicPGyt5cowWMEH3ES+PM2pzF+AiCA
	 MWttsLPnWHCctYmpT1z3dIl1vj53qPBjOJQJKberLX/T4DXAT5YUbg/0kG1P4OiS0KA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797627161;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=QE/1BudznkWK98Kfu029G7U7IT8dtCGp6iGMoX781PY=;
	b=xm6CxEuzAD6AlAObAShaXO4WSR+6hHUDf1Rm7ae7lQ7gkSpW7s0peovuQvAp+EIo7uBp
	 nkFp06hr68YC4jkD8P285O81ClIIUj7n5ZerQdgke7OrN3PHT0Zp8G0XiT9Q6FWr0KgcW
	 PItKcP8LkNv71I1v5OaeGyX0kikaeq3l3VAoft22E8wAMMCgRAyu6PtFXyjzKdBLUaGWr
	 aMXmQPu264fEmWk8UPWClx3E7fNnqU/Yxf1Bf9YAKxxSwDrfaGnesmQsw3WvjBcNJzcNO
	 HS0ipu2LCLCg1xC8MPUKO+B0hk68VE4OwPqZAdbODnnGE3neGlUa1ka82543DF9oS+g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QT7SANwk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.173
Received: from mail-lj1-f173.google.com (mail-lj1-f173.google.com [209.85.208.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83543606A32D
	for <linux-mmc@vger.kernel.org>; Fri, 18 Dec 2026 20:52:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83543606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QT7SANwk
Received: by mail-lj1-f173.google.com with SMTP id 38308e7fff4ca-3b471f641e1so24525121fa.1
        for <linux-mmc@vger.kernel.org>; Fri, 18 Dec 2026 12:52:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797627160; cv=none;
        d=google.com; s=arc-20260327;
        b=P6BqSqwRW//t7ajda4z/0vMnp4DwreA8crfkEYXaSOt3DDHrwgHWH/uI1ybzA6+yhB
         G6EUbR+5KYjkCaThKd5TeQDuPr74X6keBTJrLoyX47U+d2Eu7uLxouP6gIELhUl4KHNT
         piELTz7+LiYTVf+TifvqOioY52ce7tyHCPxBqoZJtJ4EQZGw/X17a3RLflbzPqlogxkh
         dUXijLNpXVlmLXy3X+WctXzNlJKlwyRYD7p0wakY2hsmiMza+uX43qa1DlyMXXUkjXCQ
         vjSGzbFa4o0GmZFUHGYOEJrX8go1J6npkqYioQQapgH6j5bdzrm16UvkubkkbiocHeq8
         IbJA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=QE/1BudznkWK98Kfu029G7U7IT8dtCGp6iGMoX781PY=;
        fh=oZQxeVJeC5xJAX+9yHjSe6K2USV5nv5mttqlMLRMoSY=;
        b=abnvInqNtRRS4ZYCXzyelkTgYuu9YBF1PRfVEnPLyYemzp49wIYI7Kcsyxqs+yUAJU
         gVRGD2fVxf77vJ5jfWs6iTHcFQWOmYgHFIqr01gnxaSjPwmJ3zYGOKcYw+cLaTxNPpH5
         4OvwXTvSXtr+QS67tSvOpuY5ctwUN9nvvluWwOtrZpLydET1A71DbdolWAjTGSHvrLlk
         rF3EZfTuf1jVV/mcXVp5uXh8tDgcwBtce1D3nt2twTEGumfQaYZ2toT0XX80Z5h3pNMp
         M3eiLLZPJoGMbiYW3FIatMMNVTKGhI2yYyk/1y39Wo4M3bgSPNlFKputC2BZgh7BpmEp
         b5Zg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797627160; x=1798231960; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QE/1BudznkWK98Kfu029G7U7IT8dtCGp6iGMoX781PY=;
        b=QT7SANwkiC5R8Gh0t8zSLqdMXsvgjopbYNBiRaKRtQq0+uI4PTfebL598aPNmtwMER
         VjWHAn9cRahzXmTJPYAYYaER+JhRKIM+gPs1J2bTnZXcpSUfVL1sTjH6j4ctAIsqrAp/
         MAiH8MzC4sAEBXCp8Qd0OrWdLQmbXaVmh2YdeUzCy4vWvxnEf7NW/fywe+9Vdaekz9KP
         RsKg1efJetlmIn3bnOatsaQWf+bKjIoufGcFNKh4yr/xR4gmZcP/A7WD/X39gsKGcnUE
         X/0iEWcFqMOd6ipqX7G01g2WWBT5T+5DWyScboJJyyTA658mJlOYJjcGyAZOK+xwak70
         enng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797627160; x=1798231960;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=QE/1BudznkWK98Kfu029G7U7IT8dtCGp6iGMoX781PY=;
        b=AB2HzVxqw+oEA22ZYVmhlufW/pkZNr5ITCQYCzxbQOltUXPTOztLLg54cKWTru85r8
         BX2OWnISvqjfaoOSXnPJiL0Y3SCny6JvkoEdmOB3sKd39eUuZYrE3tsFVLRPYtyByKho
         bAsiyogIsgNL2YXiEH+jWea3ldb1cO1MFEkGq/KPB1o9ZCk6x2Xf40YzgUzg6BdaKXIj
         V9XvlwDdERZ82G/b1ct+6WQGtuQkBrwHLbU3/YR9avHRTFHod7EiUwy4j+ZGUSODHYKG
         LYd4WGWxamuABinls+MibRQleNkSldntPI5re719p6kx3tDba7+ARNhKGOaVkiGrv3b/
         gWaw==
X-Gm-Message-State: AB4q+uEKPOwMfCui+vbrvP+TJxECp/Wz/HxQZhMI4uuQR43b61icig7e
	1FmkDY7YclnN0mYikUAeh58LyCSCegTuNKUIxrT3CvqfAi0paXjNPS47xgoWFPkz20CPo8mie5o
	7ld/cIwmKERfz+VX3kJdbrtmNrYOgcNGwNg==
X-Gm-Gg: AZFdTZcoTNWnvyTTj4P0Etz7jcNY99ErbCxeFnvENWLRSxOqHYetE6fSGDjLZFHYqW8
	NQ07t5ubGn4wxz5TxICCCzXsvq0k2RxYM45NfUuts3a3FyF58SoeBG9ddVK6E4o3tNvqIwxozZ2
	PvontKqCfpLW/APE9YaxzkmJyDKhVqNxieySn5BT+iuEkL7oz+CVxrVPHMm3oi6As3lv7LGRi8h
	pjzZ9iPWmMyJIFBchIOflAoXMLfS5+Tnm3P1MG249CFulIWvplELMRrmWmVXqow7i3uWbQ7sjHL
	uor5axzNSR/Z6kwgXIVzATIZMY0IZUG/JoZBQooSX9hPmNt241v4iGykFrkwy4hr6rhOdMAmkv5
	iYbaRZRm/0eGU//F02V25DOqxhIopDKxJ8Xh8uomKE8ptIcRQEguUbSC5jKhPhpTwjLkBkGMW8N
	rlwMfwUWTly5PJ1Ny3
X-Received: by 2002:a05:6512:b9b:b0:5bf:b93d:a85b with SMTP id
 2adb3069b0e04-5c55ae8dfe2mr1900299e87.25.1797627159485; Fri, 18 Dec 2026
 12:52:39 -0800 (PST)
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Boris Prudovsky <b.prudovsky@gmail.com>
Date: Fri, 18 Dec 2026 22:52:27 +0200
X-Gm-Features: Aa3M54qvuQdPI5d_rgthCp5iYP1Pt3ImnLXHNVUtM7dTJQAGH_WdYvXsIGgDNLk
Message-ID: <CAN79yuJ2fypEF6B-V3NRzrnqU5b7fvLFd=dLpz09EiDhEUZVzw@mail.gmail.com>
Subject: [RFC] mmc: sdhci-pci-o2micro: Empty-slot runtime PM for 1217:8621
To: Adrian Hunter <adrian.hunter@intel.com>, Ulf Hansson <ulfh@kernel.org>
Cc: linux-mmc@vger.kernel.org, Chevron Li <chevron.li@bayhubtech.com>
Content-Type: text/plain; charset="UTF-8"

Hi Adrian, Ulf and Chevron,

Would you consider empty-slot runtime PM for O2Micro SEABIRD1?
On my Lenovo IdeaPad Slim 3 15IRH10 (1217:8621 rev 01, subsystem
17aa:38db), the empty reader stays in D0 with stock sdhci-pci.
Setting power/control to auto left it active. The O2 driver still
leaves allow_runtime_pm unset in mainline at f9a8dc781b30.

Enabling just that flag reached D3hot with power/wakeup disabled.
Inserting a card did not wake the reader. Forcing D0 did not
enumerate the card either.

My local prototype refuses runtime suspend with a card present.
It sets MMC_CAP_CD_WAKE and arms insert/remove wake and interrupt
status bits after sdhci_runtime_suspend_host(). On resume it reruns
O2 setup, resumes the host and requests a rescan if presence changed.
I tested with power/wakeup enabled.

On Ubuntu 7.0.0-31 and -34, insertion woke the reader, 16 MiB
direct reads succeeded and removal returned it to D3hot. I also
tested insertion after s2idle with an empty slot on -31 and reading
an SDHC card left in the slot across s2idle on -34.

Is there a reliable way to gate this on insertion wake support
without changing system wake policy? Which PLL and card-detect
settings need restoring after D3hot on SEABIRD1?

I used OpenAI Codex to diagnose the issue, write the prototype,
run the checks on my laptop and draft this message.

Thanks,
Boris
