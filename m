Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797379865;
	b=mQOw+hfkFU3L7SDw2mNw2JH+k4sj923LQ5oDrLovFXa2OHpzZMYsRAtC6Q8kImRxFKLR
	 sJRibpoMrYQl5ViztcYWZ2CE5YoWtscdttDaySO5pYm0T4CyDDWOM3ebEn/X2GGmxPBaz
	 U3GfRlNuivjpMJT36VZKZj96OYemy0O6TUGhuOifWFguTwks7B8CxK9lL9TeU4guxTALz
	 HEjsjtC8nVKdvzSf+NMspbUMq2HVnvuDprmKzPRjM2RLncR6uXu5ImwFFWpmNRP5oJNkH
	 0u4Pdk5F9RUJsP69622CSAyQMLX2zQVpfkfJUYVnaEI5EHKwk6BlhQ28MAY9mdwlndQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797379865;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=6+iv7SetYngmrbcVHCxSP9EkniyjJz+/QJn5B0yFAHM=;
	b=SIbV8OCgOa8Awu0BBhS7Yc3bbPyzmc64hYBFCfkUk2UQYvsP5L3LtRuCXPzeDdp23w4H
	 qOGRHH5Zh0YZlOYy8c/Hg82u7FR0eeaMA/9YClSmFWKEsPt4RDb41Rx/qYWDG2JqK5YU/
	 ORigLibvoj2/RjeZKlFoXp3JJoKU9WEkqdxOwvVopFnEpc1HRqqcXbOD9oULOa+NBzSzz
	 9Pyx+V60YgvSwB5qEArfueEH4M/iJFDAV7QbAAW0HdhICYf80/PcoXNEnUqbr8FfyLLMN
	 L85IoMsE7v4kosaLZTpT1ZbB4T2pjOwaiOpTAMb58cAKVaLAyOTYbe/A3rPi8/Gzg9A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="S/JEmDgb";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3943D606A334
	for <linux-mmc@vger.kernel.org>; Wed, 16 Dec 2026 00:11:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3943D606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S/JEmDgb
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c55ee895fc8so216012366b.0
        for <linux-mmc@vger.kernel.org>; Tue, 15 Dec 2026 16:11:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797379864; cv=none;
        d=google.com; s=arc-20260327;
        b=CIwElRdu0eZOeE61a+BDV5y3ZGpoJTO8BNSjdosues5PY7CaXybSTO4k449hJxZGqx
         EZhkQj+CdXFNuYIPCNmHOJ9Jx1py+/4BCu5CnuCUdOzUBRb8bF7H/KfEd5DTGsrbOwqr
         5hUv9iZ9dSQPzc2PdZ8gUkI891jkzmlAB9EGXl95gx3pxIg72pIrUt4dCJijXBFZvSsc
         NELy6xBf6wW8cJmdl3bm77c7j8lXRM6Xy+yY9JwZehm6faam6VdSe9gbzzsExdmTAHWY
         iI1wA47qF7IOoGhxNjhwOsIHiPYeTs1m7PhGJWx7Q/vmyzzafnyZuBkY7Klcw+Hk2hDG
         NCxQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=6+iv7SetYngmrbcVHCxSP9EkniyjJz+/QJn5B0yFAHM=;
        fh=dpvhcI20TzB3BOXYl1fXyi7YeFH9B8emeTMT1TjDdls=;
        b=GMWvYF+sPpsEgdlELGi6E0hxHAKP/WBb/Da4xj1ZrqTZnRU1kq1jM8ZqsEU52ndl2U
         ogQuzckeTgQryxKxFv0nrFlkxHtnWmjq86+zsjWSjPsryKiqDhWf3vbUkllKECMOQGsB
         VA2PxkFxIOwYNAdB/Qvk8H1iCX/zJez4bYw8P+lqMAF2rmo973BPCpiiIGylovXoYQtV
         s7b0iKqFSV0LFupBQV1m78bCEZY4RyLpXBnniM/nc0yHDunHwfWhut20fBR04rFlFX7i
         hPULKmrwV2rB0rw2WzfmBTcdd1IVodJrwxwgRJsgo6/kRBD3eLJtV+jc4WyQNZGlUgRG
         pcIw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797379864; x=1797984664; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6+iv7SetYngmrbcVHCxSP9EkniyjJz+/QJn5B0yFAHM=;
        b=S/JEmDgbanV5NQXJnHtzoTMr47lIgotR3z2XNrOH+XezUxu3/dDi+30Sw+m7drJQsi
         2bexI2+1wR2Uj7TSYMkqSDKZQikpxpxEQwBnFff6P79GgV2E99vS/uBqbgcKhkwLvu5D
         B3S5VarfWPuOwpQtoBlwa7kqC2Ur1GFhqrXU2NihB2d51G8avFw5Yt6zBqrZ0k7eqBTq
         twiw6JMcZr07wh8lLHDNffFc89K4S/cMs2SiZtUl+u6h5BjdmA5pa4Vwny9V0YCzEe53
         in0z8l2fumdmvaOQYfQ2r78QoqJWdf++1cIUKPrOqmaxx0+RSPOUXZCdyb5HNeNBUSaO
         Z2aQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797379864; x=1797984664;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=6+iv7SetYngmrbcVHCxSP9EkniyjJz+/QJn5B0yFAHM=;
        b=cramDjigo3OEpzjwbNApJ5k6ms86poP1vpL4A3NJ0hmCu/3sCO0p7f2JlSTo4Xolvd
         2/SP8jsJOsXzRJ7uKlssOqwoXnpiI5xZy96CSI41UYtdu+b4wncBFYs6euVJxZdfaHlC
         oE59zl03fdPoj75uOaVfLgvQt2URonlaNZJMxXKFCWZ7G46jFWwLJ6HDwQqTuxwcjplc
         jsiuWL/BI/NzV8KhGAxxkUHvrkPuyRUJRQZ/AtWfxGjwUj0Wg5lQFP7QX5JD2lvMgTsZ
         EOOrt576f+PCtPOc/vdpN5pmDejN5kp3ERPlYbuha/uchYHBYpICPTzaKYfCsNFjsdWp
         pxpg==
X-Forwarded-Encrypted: i=1; AL+hErEeK8sDZ0n87miPMPkiaxtQic1Un9p2FV87s0iroNtRCWgHwyaL8zwpNJZFxgfuWIo9ivsmSlExbms=@vger.kernel.org
X-Gm-Message-State: AB4q+uEcjFVcGo04yhnb7NbdX8wht+RY3I3wJragjhVtQ0Gq28lDmmx7
	KmfOYTupgopI+QyxyqMsKfKJhRj0CaDyPMhx2ZVpbY9t59F7s1YAoH7hOGSIAlyF8fATRXx34Hp
	PZe2cwmFt9jkNZKqNdqWGj1wMI1t1kxE=
X-Gm-Gg: AZFdTZeq0tP7ah3IrEolkFr+kkJYf/0pahxtBF4GgFPoCs7ijKDLilH1tK3Hxb7HcWZ
	RZ2/sYLFLo2m00mouR2zjDIYI+kgnmaZte5R6xb2d2IuEXAccb+VFKp6rzgu+ljKt0CY+WwVlcj
	05rvyhEco8LerU+qC9cnxa4UDqiNvN/TtL7doR6oZIL37lRQSZVPNzxjQkjHFbeyCbWkFkB0cx0
	+b97OzroYyCQUewDLzwlFaqZ1UUOKPR0CHg7BmaJ27/XM913lCndoAVFFRSbRYmVtDNNtbTworC
	CZm/Eu86QtUcaSvjF8t6hNxksPEu33Q962+q4ZogDW0JdwpAaeFrsT0qtErA0Qz+8DkI0hdRRSi
	UZbt+fzaFMpIV91jB/BDmematvnQZir9weDF/oDQ336c2ycfBKkfAUWIxp99FOdyGPGaigtVaE7
	Wqf0lYjVazQ7lHLixTvbwJcZFk0iU275fPD2nurbpViuz/Z7537mrpzf32bC9uVs+Fh9sVpA==
X-Received: by 2002:a17:906:7955:b0:c55:46d2:ad04 with SMTP id
 a640c23a62f3a-c567514b2famr27712566b.38.1797379863532; Tue, 15 Dec 2026
 16:11:03 -0800 (PST)
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Eric Muchow <ericmuchow@gmail.com>
Date: Tue, 15 Dec 2026 18:10:27 -0600
X-Gm-Features: Aa3M54o27X1tZCmF8GgO2v_7JPRuO6b7WkGH74EM_UdPjIXlnB9-xEvkzLmJNqc
Message-ID: <CADVf9grTJLJCGANMa=ThdmrWo74NKyeewgDVt+=RFAEjn3s-Ww@mail.gmail.com>
Subject: mmc: SanDisk SN01T SDXC fails Power Off Notification, system suspend aborts
To: ulfh@kernel.org, linux-mmc@vger.kernel.org
Cc: adrian.hunter@intel.com
Content-Type: text/plain; charset="UTF-8"

Hello,

I have a SanDisk 1 TB SDXC card that repeatedly prevents my laptop from
suspending. With the card inserted, s2idle suspend aborts when writing
the Power Off Notification bit fails:

    mmc0: error -84 writing Power Off Notify bit
    mmcblk mmc0:aaaa: PM: dpm_run_callback(): mmc_bus_suspend
[mmc_core] returns -84
    mmcblk mmc0:aaaa: PM: failed to suspend async: error -84
    PM: Some devices failed to suspend, or early wake event detected

On a fresh boot, 30 consecutive suspend attempts failed with this error;
with the card removed, suspend succeeded on the first try. Over the two
days before that, the journal shows 7 successful suspends against about
210 failed attempts, the failures coming in long streaks.

To reproduce: boot with the card inserted and close the lid (s2idle).
The errors above appear and the laptop stays awake, retrying.

My setup:
- Kernel: 7.3.6 (CachyOS); it also happened on 7.3.5. I have not tested
  an unmodified mainline kernel.
- Reader: Genesys Logic GL9755 [17a0:9755] rev 01 (subsystem
  1043:202f), sdhci-pci, built into an ASUS ProArt PX13
- Card: CID 035344534e3031548690e79601016c00 (manfid 0x03, oemid
  0x5344, "SN01T", hwrev 0x8, fwrev 0x6, 12/2022), SCR
  0245848700000000, UHS-I SDR104, SD cache enabled

A runtime cache flush succeeded at SDR104, so CMD49 writes don't always
fail on this card/reader combination (shortened trace):

    mmc_request_done: mmc0: ... cmd_opcode=49 cmd_err=0 ...
bytes_xfered=512 data_err=0
    mmc_request_done: mmc0: ... cmd_opcode=48 cmd_err=0 ...
bytes_xfered=512 data_err=0

Once, at boot, enabling the cache failed the same way before a retry
worked:

    mmc0: error -84 writing Cache Enable bit
    mmc0: error -84 whilst initialising SD card
    mmc0: new UHS-I speed SDR104 SDXC card at address aaaa

I can't tell whether it's the card's firmware or something about this
reader. Since the GIGASTONE "ASTC" entry already uses the same two
quirks, I'd suggest that treatment here: turn off Power Off Notification
and also the SD cache, since the suspend path doesn't explicitly flush
the cache when the notification is skipped. Something like this in
mmc_sd_fixups[] in drivers/mmc/core/quirks.h:

/*
* The tested SanDisk SN01T card (12/2022, revision 8.6) fails
* the Power Off Notification write with -EILSEQ on a GL9755,
* aborting system suspend. Disable the cache too, since the
* suspend path does not explicitly flush it when notification
* is skipped.
*/
_FIXUP_EXT("SN01T", CID_MANFID_SANDISK_SD, 0x5344, 2022, 12,
  cid_rev(8, 6, 2022, 12), cid_rev(8, 6, 2022, 12),
  SDIO_ANY_ID, SDIO_ANY_ID, add_quirk_sd,
  MMC_QUIRK_BROKEN_SD_CACHE | MMC_QUIRK_BROKEN_SD_POWEROFF_NOTIFY,
  EXT_CSD_REV_ANY),

I've been running with those two settings applied locally, from a small
unsigned out-of-tree module (so the kernel is tainted) that clears both
feature bits and power-cycles the card before mmc_block binds it. In the
first tests suspend succeeded 5 of 5 times with the card inserted (4 on
7.3.6, 1 on 6.18.65 LTS), one of them overnight. Files written right
before each test suspend read back intact after a remount, re-inserting
the card applied the workaround again, and two benchmark runs per
configuration showed no clear slowdown with the cache off. It is still
in use on 7.3.8, and I have not noticed the error again.

This is a distro kernel, so I'm happy to try a patch or a mainline
build, provide full boot/suspend logs or the module source, or turn
this into a proper patch if that's easier.

Thanks for taking a look,
Eric
