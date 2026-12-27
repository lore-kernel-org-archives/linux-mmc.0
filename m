Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798406512;
	b=2jta+xAcd7Z/LooKHjIKgsrKQKxmSpk/hb03G735VQHb5N5du85ZR2q8+93jQN734v2B
	 T9WGh3Xe6XQeUYiOt1+wQIkemALxdjGjASbFPhFSuv9MwM6acB9YHXlrjlqXnbYvyuyYh
	 PLQUNZ1c/XXL1bb4wTCc/6P6ofM39d365iXsxH6/RuJGKcZ32aGxbaOiBYpu9wNrksTVr
	 pdQ0YiOf88M4W/1BUe3vswgIGT/fCY7RFVDl8BrTmq6OxO+FARWkwUGwFWIb8XDdJuNcq
	 efqD36wEolyJCn4O95Vg8ZHftAQ5IUmAnZNZ1vDoHI8McwDQLngOzeggAe+c8L4bR0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798406512;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=xC8N8x3CqjQj75n43V+6p6eeX4ccmMVC+/isyZ5tczs=;
	b=aYB0OPHgDczZe8AR647BoLeUbSJKR8RP2t4bFRa0Z4TDoIgz3ZpGA+ZAJtiZPm0gE+MX
	 EihT9+PvBeM8TGDyZQOMhGGDE8ucp0A7xhOXDyiPZJgfwSPSFW0pKkA64kd7m+7AdIDf9
	 I2pne4MiI8uKbbctLnSoopZ2ewcV+HprmV98In9mcuhWoQJtBPcDE/+gERG+Gu/+mnq5z
	 SC07ve4vEHQ7yg+zGjymr18CQ/xqA1etiFtViH5nybBRKOBfAsM1td2OIil2HkF7a0bTJ
	 X7HF+Klyk6+cDUZQa3xgOLO/NeRiYQtSznQC5SdRO5XdrI/5D+uHkUU3BcdBexDSwLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=Ng3eCIXI;
	arc=none smtp.remote-ip=199.89.1.16
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55BCE606A31F
	for <linux-mmc@vger.kernel.org>; Sun, 27 Dec 2026 21:21:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55BCE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=Ng3eCIXI
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jyC8b5K4Fzlfl5k;
	Sun, 27 Dec 2026 21:21:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:content-type:content-type:in-reply-to
	:from:from:content-language:references:subject:subject
	:user-agent:mime-version:date:date:message-id:received:received;
	 s=mr01; t=1798406509; x=1800998510; bh=xC8N8x3CqjQj75n43V+6p6ee
	X4ccmMVC+/isyZ5tczs=; b=Ng3eCIXICXCyC5g5KQVl6v3YSYQD84i2C0cRWMho
	GHSIiI5//CPmlb8pOY7Tpau8SL8lnWX/Pv0WG5YnU3jRmnZWLJ3A70tIjWTkVGUI
	lCu+FTuuoBuLneoh0FWKnWtx6U/6Dd2LUlhQIddMTIugZk332EONOh6yr8hitlIb
	ND6sTILwKdqYDBGqjKcaEbY0Ewu6Y4+tEkLYp7wxxW43byZ+Cz3/ISsQKIyF/Pv2
	XPAF3XMbkjwKgAe51KTlwdNF6XbpCQdY7xUB+ABwknDeqHAdyplrW/Sguk156cWW
	6LJg27bPH+sHtHm49ta8uXnh6OJZrQH3xnwg4ascJ8uuJw==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id AQO0rfsAXcpT; Sun, 27 Dec 2026 21:21:49 +0000 (UTC)
Received: from [192.168.51.14] (c-24-6-239-25.hsd1.ca.comcast.net [24.6.239.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jyC8X6z5YzlfvpH;
	Sun, 27 Dec 2026 21:21:48 +0000 (UTC)
Message-ID: <b8f77bb0-81ed-4599-9af7-45d416d27c6f@acm.org>
Date: Sun, 27 Dec 2026 13:21:48 -0800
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
Subject: Re: [PATCH v2 1/2] mmc: core: Stop card detection before devices are
 shut down
To: =?UTF-8?Q?Paris_S=C3=B6zbilir?= <paris.oss@icloud.com>, ulfh@kernel.org
Cc: linux-mmc@vger.kernel.org, adrian.hunter@intel.com,
 michael@allwinnertech.com
References: <20261227210328.774104-1-paris.oss@icloud.com>
 <20261227210328.774104-2-paris.oss@icloud.com>
Content-Language: en-US
From: Bart Van Assche <bvanassche@acm.org>
In-Reply-To: <20261227210328.774104-2-paris.oss@icloud.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 28, 2026 at 00:03:27 +0300, Paris S=C3=B6zbilir wrote:
 > @@ -2355,13 +2355,32 @@ void mmc_rescan(struct work_struct *work)
 >  		mmc_schedule_delayed_work(&host->detect, HZ);
 >  }
 >
 > +/* Serializes starting and stopping card detection, for all hosts */
 > +static DEFINE_MUTEX(mmc_detect_lock);
 > +static bool mmc_shutting_down;
 > +
 > +/* From now on, mmc_start_host() leaves card detection disabled */
 > +void mmc_block_host_start(void)
 > +{
 > +	mutex_lock(&mmc_detect_lock);
 > +	mmc_shutting_down =3D true;
 > +	mutex_unlock(&mmc_detect_lock);
 > +}
 > +
 >  void mmc_start_host(struct mmc_host *host)
 >  {
 >  	bool power_up =3D !(host->caps2 &
 >  			 (MMC_CAP2_NO_PRESCAN_POWERUP | MMC_CAP2_SD_UHS2));
 >
 >  	host->f_init =3D max(min(freqs[0], host->f_max), host->f_min);
 > +
 > +	mutex_lock(&mmc_detect_lock);
 > +	if (mmc_shutting_down) {
 > +		mutex_unlock(&mmc_detect_lock);
 > +		return;
 > +	}
 >  	host->rescan_disable =3D 0;
 > +	mutex_unlock(&mmc_detect_lock);
 >
 >  	if (power_up) {
 >  		mmc_claim_host(host);
 >  		mmc_power_up(host, host->ocr_avail);
 >  		mmc_release_host(host);
 >  	}
 >
 >  	mmc_gpiod_request_cd_irq(host);
 >  	_mmc_detect_change(host, 0, false);
 >  }

There is still a race window here if mmc_host_reboot_notify() runs
after mmc_start_host() drops mmc_detect_lock and while mmc_power_up()
is sleeping:

1. __mmc_stop_host() runs before mmc_gpiod_request_cd_irq(), so
    host->slot.cd_irq is still negative and is never disabled (nor will
    mmc_host_classdev_shutdown() disable it later, since
    host->rescan_disable is already 1).
2. mmc_start_host() then continues to power up the slot, request
    cd_irq, and call _mmc_detect_change().
3. Because cancel_delayed_work_sync(&host->detect) in __mmc_stop_host()
    can return before mmc_start_host() queues host->detect, the worker
    that subsequently runs mmc_rescan() has no synchronization edge with
    __mmc_stop_host()'s write to host->rescan_disable.

More generally, mmc_rescan() reads host->rescan_disable without
mmc_detect_lock or READ_ONCE()/WRITE_ONCE(), which is a data race with
__mmc_stop_host() and mmc_start_host().

Reading host->rescan_disable under mmc_detect_lock in mmc_rescan()
(safe since __mmc_stop_host() releases mmc_detect_lock before calling
cancel_delayed_work_sync()) and re-checking mmc_shutting_down under
mmc_detect_lock in mmc_start_host() before calling
mmc_gpiod_request_cd_irq() and _mmc_detect_change() (powering off if
shutting down) would close this window.

Thanks,

Bart
