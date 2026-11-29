Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795966729;
	b=szDWPlBG8aSXsjKSiT/lr85hGkvHTLDrKTHawrdRmnZZL5STJKQwyG16rQAG0dAywjdB
	 ZbebMdW64xSY8Ho/M4jESH4JtgUo5J04HYE93i7ueRo/NVWA45S0Bi7UWXDu9V1LmFNjE
	 rWabC/wzaMlSNjfcmRZQe23Xqi/IxPY2T67is7mGSzr8+wjK8uaDDTd1iUgHcKlVgO7NG
	 vIeHneDrdNscv/z2E1emYkGGyHto7os85i1HUAo5JQQxYuGcEFDNOSf1cZB1LnwaR+mTY
	 njA1XNJxpCrm+STEDYbxBUMzfsIbpYbtXmWGFt735ugCnzdY+0yYI59twWwDtrvRzjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795966729;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=Zi3CzC8HceJOCDj57nWEvaxekViAhVWZKh8IbIFJ1V0=;
	b=PwULj49DVKIYRUqKL7nV31+aUJ54pgXBMjphJyvuFLmPo9z2zfluo/V0QlaqYbiT81ML
	 JVBT22lyvLyg8W1jRvO00zelR4WH5H58+euxVHHOWVEElAZFPbtxMyxBCqeBylurxGkcR
	 osA19+Scv6MFUJhQWOrlJhpabB+dGv9O5YxXVSN/CI16ogvBG1ap7uahNxhZwxKyN5BVV
	 X45frrzgYHw3swUzZ+9+K3rv6Be5J3DVkixVZBBmxKCj9uYwH/LT7Mcr+/Er+290mOjTU
	 ZLk3a/UfSOsvvZk2tBKVfcR7TivQ6mj9DToC+LaLHFfQiFS9vErJxviuUgeZhjVZ9Sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=Hl99Zqgn;
	arc=none smtp.remote-ip=109.224.244.30
Received: from mail-24430.protonmail.ch (mail-24430.protonmail.ch [109.224.244.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5586E606A33B;
	Sun, 29 Nov 2026 15:38:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5586E606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=Hl99Zqgn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1795966725; x=1796225925;
	bh=Zi3CzC8HceJOCDj57nWEvaxekViAhVWZKh8IbIFJ1V0=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=Hl99ZqgnYxJyQUHqxovtXfnOsxaBMj+ruXHz3L1D2+63XKiJjWp5ru7qm9aOqSNbg
	 6fLFEu1ehHBRx67rciwfAQdOGR75fwEeBdYEPV86hWxT7W4pgClWbBn01sqOW5KXys
	 Pk9bDprpwb9nW2wffYNTgijPur7WlRCb1tVYIfGrXM+v+cWXY3gCIsZdlykzBKroJ6
	 ItaazDI6Q3KnBDbDsI43zrruCacIydK5Tc462pWPAWVXdtb4PYzAWqSBprZPsaV7Am
	 IplA0rX7BY9CObGoZaX4aFSzpaPBoV8uTvG+//tQR6WEA4MvJTwYY9lDnIRDkl7sP8
	 E7z4yOAqTPdvA==
Date: Sun, 29 Nov 2026 15:38:40 +0000
To: Adrian Hunter <adrian.hunter@intel.com>
From: wisdomwebman <wisdomwebman@proton.me>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Arnd Bergmann <arnd@arndb.de>, "Rafael J. Wysocki" <rafael@kernel.org>, Ulf Hansson <ulfh@kernel.org>, Ricky Wu <ricky_wu@realtek.com>, Tabby Kitten <nyanpasu256@gmail.com>, linux-pm@vger.kernel.org, linux-mmc@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] misc: rtsx: Avoid wakeup events from runtime resume during system sleep
Message-ID: <HS02luk8qnT_2E2woEf2GoiKBM8paX0Qt4AYXPGgczrCWtH8X5cNrHrBaBd4DkA4odEmKhM0sghtiyN9wW41l0F2CpRAQqhEvzy9ix31sNY=@proton.me>
In-Reply-To: <20261127064922.13791-1-adrian.hunter@intel.com>
References: <20261127064922.13791-1-adrian.hunter@intel.com>
Feedback-ID: 182157067:user:proton
X-Pm-Message-ID: fed6e28c56dd6ddb9f3d632ff78fef0ff66767a3
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On Friday, November 27th, 2026 at 10:49 AM, Adrian Hunter <adrian.hunter@in=
tel.com> wrote:

>     Note, this patch has not been tested at all, however WisdomWebMan
>     offered to do testing.

Tested on my HP ProBook 450 G8 (RTS522A [10ec:522a], s2idle) with
7.3.4-arch1-2. I built rtsx_pci from the v7.3.4 sources with this
patch applied and swapped it in at runtime, so the stock and patched
drivers were tested in the same boot. The SD slot was empty for these
first runs.

Writing wakeup_count, then "echo mem > /sys/power/state", woken by an
RTC alarm after 15 s (basically Tabby's badsleep.sh):

  stock:    5 of 5 aborted, "active wakeup source: mmc0"
  patched:  5 of 5 slept and resumed, no aborts

Closing the lid with KDE Plasma, which writes wakeup_count:

  stock:    6 lid closes, the first attempt was aborted by mmc0 5 times
  patched:  9 lid closes, all slept on the first attempt, no aborts

Hibernation, using pm_test=3Ddevices since I have no swap set up, with
wakeup_count written first and the SD slot empty:

  stock:    3 of 3 aborted by mmc0
  patched:  3 of 3 got to "hibernation debug: Waiting for 5 second(s)"
            and came back, no aborts

I also tried it with a card (64 GB SDXC), same boot, both drivers:

  card inserted, 3 cycles as above:
    stock:    3 of 3 aborted by mmc0
    patched:  3 of 3 slept, no aborts

  card removed during suspend:
    stock:    "card e624 removed" after resume, card gone
    patched:  same, slept on the first attempt

  card inserted during suspend:
    stock:    first attempt aborted by mmc0, card found after resume
    patched:  slept on the first attempt, card found after resume
              (mmcblk0 back, 8 MiB read OK)

So the rescan at the end of the transition picks up card changes made
during suspend. These were single runs, and I didn't see the "card not
recognized" problem Tabby had in January with either driver.

Tested-by: WisdomWebMan <wisdomwebman@proton.me>

Thanks,
WisdomWebMan
