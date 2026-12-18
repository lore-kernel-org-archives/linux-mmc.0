Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596556;
	b=i59DAh6CoWAuP9MbUAV4yqUHG5PwPzrdIrDGjz7ryMNq0XZf0GPDY0rM+v3HYnXTGqzG
	 6/9eVaHxxKO0txpIaj1IEQUxNZqFeeB8YC+cIofk9y+uooGshSBCxk9rGiEvBHUcoZsk4
	 e1/hC2FhPvOHjOWb9cEtKu4xzMJ+LcgIsOmAlugHyHvr6T0YGIc8P8lZq1niVLC8aKKrJ
	 YxsTo+eDN1dPeMUywBbqAPwxjlw7qSyugQwHKTjvyEs57BdDf1lwqZ3HpNLPJHIFB/D6b
	 md6Xe3q1hH71YlW6C6VZVDdMwgcNwcSVMUN6Oab7F6y08m8gd1Hd1VI2PZN0OmRiW5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596556;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:To:Cc:Subject:Content-Language:From:
	 Content-Type:Content-Transfer-Encoding;
	bh=UqK9Vva1OCm7vyjGt8GiOhYacc495clfKNYghfgofN0=;
	b=jtY9yaNz1WfiRMBgCy6XqOxWnwfSUHuED12HywS0ACcvSjXp4GLgw4i67HR/0IwkZQLa
	 S/CAGsGUPdpxycVb9XWMaZ2+u0TdnYFcShIPk5/okHoHn8ulvk05dMc3VnKDvMYhft3yx
	 JAFdfmA/g5XkN47YypAkjg163Kju/7DUa8lJCgNuJmAa/1K58IiJNXgtZh2j4pbRSM7CV
	 PYXoNvuMB9jRTAOTwEHm+OSIa15kti/DQ3Qpg71n/IsugrNf5LPjA1YrEAmZHVfVz+/Pt
	 XtPb+b85uMX6GX84+k3UUHZSyZerYVr1RzapfHXYX7QpLfUQDalOt0ThduM9LiBZALg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vCJ7JKjo;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35430606A32D
	for <linux-mmc@vger.kernel.org>; Fri, 18 Dec 2026 12:22:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35430606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vCJ7JKjo
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-49412eb1474so1218760f8f.3
        for <linux-mmc@vger.kernel.org>; Fri, 18 Dec 2026 04:22:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797596554; x=1798201354; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:from:content-language
         :subject:cc:to:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=UqK9Vva1OCm7vyjGt8GiOhYacc495clfKNYghfgofN0=;
        b=vCJ7JKjoECdEmCoeYAHu2MZuNHmpGP/y7fS++R13YyEOsT1HSr+FudXlM3fTYbfjQe
         KvfdYWdlwFpq6sbuzlVqS3ZDJ26nwyF/2aOqRKbBC/ZSnM7eJd5YkibQWp+X3PTjALH+
         hxFn4jsRU8T1Loo8a0kf2xAPDAbmCTn2kjWFciBhHDYMnimBbVlAbb95UUYDbLD5GlNZ
         IhwlP2Tnnaz7C/SL7Mp5JB38caP33GdQkvNVZEyKAwzUhCim8+alM36JxYQGRJHsmBfs
         VlkT+Mk/zj9szqB/iEgkafZZq0VP73i8+vF5Ok8vTmuGdNFl8wSMUTnfa39dEjL7gWiB
         uh5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596554; x=1798201354;
        h=content-transfer-encoding:content-type:from:content-language
         :subject:cc:to:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UqK9Vva1OCm7vyjGt8GiOhYacc495clfKNYghfgofN0=;
        b=vyliszvZTr2E4kFh9pSjfSouXoeHiRG3afrKJ93GCpjrT/FUMFA1v7zSpT18gA3ClS
         VC8f7EiFPAOoc7GpffUbJb2bEMjS1eV7bUgx9x3PS3VS+oC5wvniopnQjyGA9lIYD45j
         kjU8QscmXw0/rdu3zBsmT7EpGM037aOqUq3/lDZ3/NrA2GXZu/U7/osyjh/ZKvCF3hG1
         +j6oKheiuRZ7+jklCvMHVjWDOZmKUX9ta2gJxy4UnJvpnc34qC6y6pYso80H3vCRo2ON
         ccESlmMNr8BvpqHGDv26QjqyYLikCrxSdE+6WTD3YlYpb2CNMmIkVJlwl857oIv2bMLI
         eWQg==
X-Gm-Message-State: AB4q+uFlOsn2f6C1VVu4qM7em1vT0dxhNvZoiRJLoCsQpAJbKpO8nCiS
	4b7bqqd/QK/TXTbDWUxK8QgkECnfx31j5Fug9i1V92nMtyMqf/HC9o8qjb2Sow==
X-Gm-Gg: AZFdTZfcMVYrNLYJh5N218YMaM3SJd8Vb/g8ZKQf6CPLU0Q0NoXGjsfEwnwti5WLZaL
	erlb4KnQOmuNrN8nKFf17ZAWo9zhh2ko1ONBUfP9xbVwzz2Umfl2JUnomBLCiqnxOMMszf4j/KE
	WjiC67/4mPUPApXwZ3Mx7fMGaKl4qqVaiCMMBLpEqm2eFkwLzx3zSHEL1CV28aA6fbCz0sFtmgP
	Tzuxr9ti+id42/pxaFIygN7g2TNwpHyNzzIrUj0jXMxHe6vi8PLIQ6uf4CC3x3bNO84r+BBLyxG
	IOMqCRBuBVB8YYG0n2HFO20xt8n/h59/bUAgS8YP6mkORCP4zIRfQLUXwYmXH9dKjVqBtTeEjFD
	saM9V2e6L4f4QzEyJDbdD8SH5vMiaCoBpDWaLXjyg1JM7LugwkdSHy5pSEFFuagdmun/Qxsdev6
	X05a+Eih/0njz6NijvaKaonx2y+1rP7zpVpcU8SDVujyPC6UtEos/R1pUSid5aUH/7OvXfpY8pG
	kOHiLLX8YjBwFVx+Nq9rMRRWj2bjoagARGMVlzvPykRFEJVwxDpq2xPhiG+1fW4BtmE/QgyVGOn
	LxpB/Q5IXEgPYDjI6dit1L22J9ZQfahbz2+u8ILjCUkeIvUgJmCXRr192+wYLJfS4dFu7hQK9Zp
	gJiJUClKEAR7EoLlYrx5JHz2kj9cdqScsdou+4D5iGvnTD+SnYNlkTeLspJgsy+JAZyC66g==
X-Received: by 2002:a5d:64c9:0:b0:4ab:f0ca:853e with SMTP id ffacd0b85a97d-4ed70addac1mr2836854f8f.10.1797596553620;
        Fri, 18 Dec 2026 04:22:33 -0800 (PST)
Received: from [192.168.1.11] (adsl-dyn163.91-127-234.t-com.sk. [91.127.234.163])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm19601212f8f.33.2026.12.18.04.22.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 04:22:32 -0800 (PST)
Message-ID: <d5d963c8-6137-4ec4-8acb-58fc0b809c78@gmail.com>
Date: Fri, 18 Dec 2026 13:22:31 +0100
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Ulf Hansson <ulfh@kernel.org>
Cc: linux-mmc@vger.kernel.org
Subject: mmc: sd: ADATA High Endurance microSD (manfid 0x1d, 12/2025) times
 out on SD cache flush
Content-Language: en-US
From: Lukas Belak <lukas.belak1@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Ulf, all,

ADATA High Endurance 64GB microSDXC cards (A2) manufactured 12/2025
intermittently fail the first SD cache flush after boot. I reported it
to Raspberry Pi first and was asked to bring it here:
https://github.com/raspberrypi/linux/issues/7865

Kernel log:

   mmc0: new UHS-I speed SDR104 SDXC card at address 0001
   mmcblk0: mmc0:0001 00000 58.0 GiB
   mmc0: error -110 writing Cache Flush bit
   I/O error, dev mmcblk0, sector 0 op 0x1:(WRITE) flags 0x800 phys_seg 
0 prio class 2

So it is the CMD49 write of the Flush Cache bit in sd_flush_cache()
that returns -ETIMEDOUT, not the later check that the bit was cleared.
The card keeps working afterwards. When the failed flush belongs to an
ext4 journal commit, the journal aborts and the root filesystem goes
read-only; otherwise the boot just continues.

Card (4 cards, identical apart from the serial):

   manfid 0x00001d  oemid 0x4144  name 00000  date 12/2025
   fwrev 0x0  hwrev 0x0  121737216 sectors
   ext_perf: 18 (cache and command queue advertised)
   ext_power: 01
   queue/write_cache: write back

The full CID, CSD, SCR and SSR of one card are in the issue linked
above.

Cards of the same model and the same CID name from 11/2025 (121802752
sectors) show queue/write_cache = "write through" and have never shown
the error (47 boots in the journal of one, 15 cold power cycles in a
row on it). I have not captured ext_perf of an 11/2025 card yet and
can do so.

Frequency: 3 of the 4 cards from 12/2025 have shown it. On one card,
2 failures in 13 cold power-ons and 2 more on warm reboots. It is
always the first flush in early boot (issued by systemd-growfs-root),
which then takes 8-19 s instead of under 1 s. Not power related:
reproduced with the official 27 W supply and no undervoltage flag.

System: Raspberry Pi 5, SD host sdhci-brcmstb (brcm,bcm2712-sdhci),
kernel 6.18.60 from Raspberry Pi (6.18.60+rpt-rpi-2712), also seen on
their 6.18.34. Root is ext4 on dm-crypt on the card. This is a vendor
kernel; I have not reproduced it on mainline. Command queueing is not
in use on these cards.

The SD Physical Layer spec (4.17) gives the card 1 second to complete
a cache flush. quirks.h has no entry for manfid 0x1d. Would an entry
like the following be acceptable, or do you prefer another way to
handle it? Untested sketch:

	/*
	 * ADATA High Endurance microSD cards manufactured on 12/2025 time
	 * out on the SD cache flush. Cards from 11/2025 do not advertise
	 * the cache.
	 */
	_FIXUP_EXT("00000", 0x1d, 0x4144, 2025, 12,
		   0, -1ull, SDIO_ANY_ID, SDIO_ANY_ID, add_quirk_sd,
		   MMC_QUIRK_BROKEN_SD_CACHE, EXT_CSD_REV_ANY),

I have an affected card on a board I can power-cycle and am happy to
test a patch or collect more data.

Thanks,
Lukas
