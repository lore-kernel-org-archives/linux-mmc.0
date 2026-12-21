Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797871416;
	b=joDJwiZVH88yVEC+snckqrqDOdhoLcigy4f11XvR5FCXhiPCooFtW4j612VFrtdw/WWL
	 msTyTPSf3SL1pK4A6L3h0dugAcenlc+HuXKfhkA0rpTMDQE/XRP0rsXOUqZ3DXgxkTee2
	 a0Q59d8vTvYpPLqUXUTVlMAyv95k/J2A8+jCzWBXx8ko19rDdQb4h/2LHmuVT18k2Xsqk
	 mEVtRj39rsAKjCaGPXcKTgyWSLe592Di/GGq4immGtwvsLlSVLWlRGQeXrcOt8OU5dECN
	 JnIPNTmiQwJABNX75pRJ5O+DrKi5k1OVK1dgksSkTet9JAcGYCJ0Xf2lnATSdX9inMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797871416;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=Da6w58gg3yyQ0Pq0WUyPqWhVrbCbyDmCgeqs2+SpHTE=;
	b=QUCbEblPVd2dkZ1pkcVAzkPD0FxC4+U/+FGlpmYgcF2K4ahibJ5r9CNh3IN+Qw7Sny+a
	 vS9jbo3ZKlSh1Vl05PlNPvn576d1BdVRm0NQ0soHpwH3YPGwQjljOGikvPszMHlOOTTHp
	 7JmgkBAUN/wFU6C0TB6Mi8tCZF6x33wg2Wrc4KWhl0asu8uySg4eKmbZEPmyHCmsieyEK
	 BLxHyrAggdoezoBAENldnb6njoLpjezwMGEBNTwnkpKu+//q7KZSjvowJl8Hx95DGhyZP
	 8HaTcj8FPRLKVUuWhTpp7OZDUtk7sUoeistgUXasvMiAUxXBAm4wDHVmj8EZBdHzcQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4146606A31A
	for <linux-mmc@vger.kernel.org>; Mon, 21 Dec 2026 16:43:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4146606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bdbc3dd062so10572015e9.0
        for <linux-mmc@vger.kernel.org>; Mon, 21 Dec 2026 08:43:35 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797871414; x=1798476214;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Da6w58gg3yyQ0Pq0WUyPqWhVrbCbyDmCgeqs2+SpHTE=;
        b=y22TrQowgcJnWjDlrSECuRKgB1GCE1nqfF/E3asktD20JR2Y0jGISHeBRUDwR2ZHlg
         Z9ADqjB+FpbkJtpo9g0WaMETQl1fy27cyzi4cw+m0q1ECUunIWSg9dRyx+fM6XJrd0mP
         aA3aKw2m9tHsuYJpmVHWIK/iZXjE9bkrX5vALVL2Co9Ka8o6v9oQZckAulwXG19x29tW
         8EVZfbg3F/+9DgYmmv5u4tqvgjDrfsI81tJMBnSKj+TVMkkqKeC4JjW3tA1W2JxRP0fL
         brf5U13+N3l79XfkTTlVM3NEfGA+Th4j3yVsT9WCIqe0SlhBfdpq3M4HLoyA9HXEaPsf
         rI3A==
X-Forwarded-Encrypted: i=1; AL+hErFs/b64HxlpO5AvqYIX/cDlmat+QMnLFFWVxgEcnZ8WVID814IxJT9+CqUyA4D9TX+C5KKwTtdiMBA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGvVVfmUkbSb5uXLudLRySWb/qYj0mnmQcS1VaCBRpGrVgdjN8S
	oKraZj7Sg7ONZWLTyG2qxm+ixR/awpvJeQHOUNNVR8qoyM1+bcC0Qenw
X-Gm-Gg: AZFdTZfQJ+fab86rKVW89LguygDIexzyspdG7rhkB1pPwcNnzkEYqLCs8wNYoYeBpQB
	nDn/4WL+P5vqlNjXXet7/aCGB0hhfAbf2DuBfeTs1qJRy7o6tbEldqeWOG1KMx9xMwfyh93utjo
	NuJu6enN777kR4zBwVtkqiWqnVmd2AJ8Fjp1mNQSvgAhn/QtEPmgCZUcVGHqCY+sY2us7NWi6Yk
	YmgvAhdo/EKSjXJ7pnDnbgh8YmCnvlTCI2nLibGBSJiHqsw9C343SMaZ+uY0//IYMSOiAmKy0Tl
	dORcmcEpMvYv2SbxCvgbGqFN0UfaLOI7PtE7yoOoX0EQUlCEYYLtttCRk28ewJvhHUUIj0LH5vH
	vnmSJH37txGvnwC/bm0dBOngDYFh8/WCfVve/i4e6QiwKpUpQ1twVR7a6a0/LAF8BYpLcJrWG1R
	F0cDZTHPe+sIpRJx5C4NS59F3Sd4LkK7+HziiqU1lt6xkrHU0OqgqhL0vNOxz+7VNgzXXFdiq1R
	Sie+ysKt7n7hwc3zNjoAeyJB+lPp3l9ULo4p4xCbQaPV2Dj/5OGzbWZNE6QTqcsZxgF3ijUAGli
	WRfg9P/3L0wN+6ceKCzLUuIDEyBqaweNtd/i/9OFn0QQl6Iw4LJ4tpmVdgToAnoaRE+9KoaNQzY
	TAuUZJF3voYHFDsnL9wMxPqeuVFYmiXbVbD+YyNLEdI6unQ==
X-Received: by 2002:a05:600d:13:b0:4bd:ca55:7187 with SMTP id 5b1f17b1804b1-4bdca557379mr33516425e9.5.1797871413922;
        Mon, 21 Dec 2026 08:43:33 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2a5171sm268177705e9.2.2026.12.21.08.43.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 08:43:33 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Jerome Brunet <jbrunet@baylibre.com>,
	Ulf Hansson <ulfh@kernel.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-mmc@vger.kernel.org
Subject: Re: [PATCH 0/5] mmc: meson-gx: HS400 on the T7
Date: Mon, 21 Dec 2026 16:43:30 +0000
Message-ID: <20261221164330.335061-1-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <1jik0n3j4o.fsf@starbuckisacylon.baylibre.com>
References: <20261215224031.292008-1-tanure@linux.com> <1jik0n3j4o.fsf@starbuckisacylon.baylibre.com>
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Jerome,

On 20/12/26 18:24, Jerome Brunet wrote:
> A setting as close to the edge as what you propose here can cause
> occasional write or command errors in the field.

You are right, it is too close to the edge. On the T7 it is the upper
edge, and the default phases do not work there at all.

Ulf, Neil, please do not apply patches 2 to 5. Patch 5 enables HS400 in
the VIM4 DT, so it must wait for a driver that writes correctly on the
T7. Patch 1 does not depend on the rest and is still good to apply.

> Can you try the default phases at divider 2, without the
> tx_delay override, on the VIM4? A sweep of tx_delay against core phase
> would also tell us a lot. The sweep must separate data-write failures
> from CMD-response failures, because tx_delay moves both.

Setup: one Khadas VIM4, HS400 at 200 MHz (800 MHz / 2), tx phase 0. At
each point I first look for a CMD input delay where CMD13 works. Then I
send up to 64 single block writes (CMD24, no retry) to the boot1
partition, and read every block back at the driver settings.

One column is 2 steps of tx_delay, from 0 to 62:

  core   0   DDDXXXXXXXDDDDDDDDDDDDDMMDDDDDDD
  core  90   DDDDDDDDDDDDMMMDDDDDDDDDDDDDDDDD
  core 180   DDDDDDDDDDDDMMMDDDDDDDDDDDDDDDDD
  core 270   DDDXXXXXXXDDDDDDDDDDDDDMMDDDDDDD

  X  all writes are good
  D  CMD13 is good, but some or all data writes fail with a CRC error,
     and the readback shows wrong data in those blocks
  M  CMD13 fails or is not stable at any CMD input delay

So with the default phases (core 180, tx_delay 0), CMD13 works but every
data write fails. No tx_delay fixes it.

With core 0, I also ran 4 MiB writes with random data and compared them.
tx_delay 6, 8, 12, 16 and 17 had no error. 18 fails sometimes, 5 most of
the time, 3, 4 and 19 always. The middle is about 12, not 16.

The CMD failures move by about 21 steps between core 0 and core 180. If
that is 1.25 ns, one step is about 60 ps on this board.

> It would be great if you could test it on the VIM4.

I took meson-gx-mmc.c from your branch (c041b02d49a9) and used it on
next-20261215 with my other T7 patches:

 - eMMC: HS400 comes up with core 180 and tx_delay 0, but writes fail. A
   64 KiB write of random data gives an I/O error. On the same boot,
   writes work after I change the clock register to core 0 and tx_delay
   12 or 16.
 - SD card, SDR104: reads work, but writes fail, so the root file system
   does not mount. The same card works in SDR104 with the current driver.
 - SD card, high speed at 50 MHz (no sd-uhs-* in the DT): it boots, but I
   got 6 read I/O errors in one boot. I did not test the current driver
   at this speed, so I cannot compare.

So the T7 does not seem to place the data launch like the G12B does. I
do not know why. This is only one board, one eMMC and one SD card.

I will wait for your series before I send a v2 of patches 2 to 5. If you
prefer, I can send one with core 0 and tx_delay 12. I can also run the
same sweep at other dividers, or test a new version of your branch.
Which one helps you more?

Thanks,
Lucas
