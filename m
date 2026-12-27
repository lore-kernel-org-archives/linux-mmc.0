Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798392361;
	b=26PClewQuttHxciby64SbllsPOyN4UULrqWflCrzCA0/3O1eJ9kHePyJaKIOWYdHF+TK
	 sEPHVwnOEfLWXykrcWuoBbHvlpgMYVGU2fePCtTe1wehzsmPL/w8jTyQb24/PB2Hyp7q/
	 jk69Vg0NzaLCi5FH97U3EcWsENUujVvuHyuPYoqtnwRepXtEhn/Hqgesrf7UHYypm2bNE
	 dBYVbkglhOJm9wLU1D5uScBXBqEbyFqjDhIOfO8Hz4PsuSL6qEu86msQC6uBLxhJNbYsR
	 aMRkwgqm3jggZ912pLnHu0bLtEQsY/XohSSRNbjVoUgAtTorlz1t727UvkHRA6DVw3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798392361;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=b0Dq2qrS9KtZxtyGr9d3lE6cHQHsVHzmr+KBV5xk1Is=;
	b=UEWO2u3k7xihpIQN6Z1B5dgYyLsSR/Ui0MKkvXqh1ADzqAdDnjyMMyYwNV87uYmJegls
	 qPl5+hnZLEaPxgnDBm9qNd2eWeYVh3d3MCEb3vu0Msv0VSLGXVfD801wkrcqbBqC3dqAJ
	 8pQFwA+gSJ723AEOhvEGu3hkGXw1Y3cZOM+8l2khxsZHC29rZNgFe8913EHlS5QpIkONt
	 U4dQvje7d/zQXtuGCooGuJpCnDSt28pfYTBiQr9/g7Yl0at5jpVMfgDKxhx92rdoNiVZG
	 J38dOFZcaVJpcV6mdWxFip7d2GKUq7eZlfzpoM8JPfXbdnp0SC/3zcVAwMsvw0lwH3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=ZbLYZlyN;
	arc=none smtp.remote-ip=199.89.1.14
Received: from 011.lax.mailroute.net (011.lax.mailroute.net [199.89.1.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01B03606A31A
	for <linux-mmc@vger.kernel.org>; Sun, 27 Dec 2026 17:26:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01B03606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=ZbLYZlyN
Received: from localhost (localhost [127.0.0.1])
	by 011.lax.mailroute.net (Postfix) with ESMTP id 4jy5wL4SGyz1XM30w;
	Sun, 27 Dec 2026 17:25:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:content-type:content-type:in-reply-to
	:from:from:content-language:references:subject:subject
	:user-agent:mime-version:date:date:message-id:received:received;
	 s=mr01; t=1798392350; x=1800984351; bh=b0Dq2qrS9KtZxtyGr9d3lE6c
	HQHsVHzmr+KBV5xk1Is=; b=ZbLYZlyNh4dgT3BmaxhrLmyEoBUkDdRUL/9npCuC
	fvYeMuA08yujO+1IzzFSQhzkC1egAzGAruxS1MII1WBesvfaWJTqQ8+dNM9yhd+B
	PYgN3hfrFdxefY75dX5Fl45ZYxwIMIexKil63QYpZmyyUsTz6tU2nifhsSyZNp2N
	Fel2fSgLjmWioyyASxpKn7u71YzgI4b+8CLtmQELQ2d6St1uvc/v5xLHsoOlLNYY
	UkjWagUqf9x/U7feORR7ysId6Qcow1/PgqSf0Ftf5brAjrPbgi54Ct0Pr5kilI87
	Em09ZBIdFn/vQNmj8SxgqvHXFbwMd9EF2G/e0jK41VYLXA==
X-Virus-Scanned: by MailRoute
Received: from 011.lax.mailroute.net ([127.0.0.1])
 by localhost (011.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id 1kWkYyB0VMUT; Sun, 27 Dec 2026 17:25:50 +0000 (UTC)
Received: from [192.168.51.14] (c-24-6-239-25.hsd1.ca.comcast.net [24.6.239.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 011.lax.mailroute.net (Postfix) with ESMTPSA id 4jy5wG47pQz1XM30r;
	Sun, 27 Dec 2026 17:25:50 +0000 (UTC)
Message-ID: <66213853-5959-4a5d-bb34-1646381f58b7@acm.org>
Date: Sun, 27 Dec 2026 09:25:49 -0800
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
Subject: Re: [PATCH] mmc: core: Stop card detection before devices are shut
 down
To: =?UTF-8?Q?Paris_S=C3=B6zbilir?= <paris.oss@icloud.com>, ulfh@kernel.org
Cc: linux-mmc@vger.kernel.org, adrian.hunter@intel.com,
 michael@allwinnertech.com
References: <20261227170911.424618-1-paris.oss@icloud.com>
Content-Language: en-US
From: Bart Van Assche <bvanassche@acm.org>
In-Reply-To: <20261227170911.424618-1-paris.oss@icloud.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 27, 2026 at 20:09:11 +0300, Paris S=C3=B6zbilir wrote:
 > Stop card detection from a reboot notifier instead. It runs before
 > device_shutdown() takes any device locks, so a running mmc_rescan() ca=
n
 > finish, and no new one can start afterwards.

__mmc_stop_host() only disables host->slot.cd_irq. Host controllers
that use their own card-detect IRQ (such as sdhci, dw_mmc, or mtk-sd)
or mmc_detect_card_removed() on I/O errors can still call
_mmc_detect_change(), which does not check host->rescan_disable and
re-schedules host->detect.

Since mmc_bus_shutdown() and mmc_host_classdev_shutdown() return early
from __mmc_stop_host() once host->rescan_disable is set without calling
cancel_delayed_work_sync(&host->detect) again, host->detect can still
be re-armed and enter mmc_rescan() (up to its rescan_disable check)
after the reboot notifier runs while device_shutdown() shuts down the
host controller.

 > Keep the call to __mmc_stop_host() in mmc_bus_shutdown(). It now norma=
lly
 > returns right away, but it still stops card detection for a host that =
was
 > added too late for the notifier.

If a host is added too late for the reboot notifier, calling
__mmc_stop_host() in mmc_bus_shutdown() still invokes
cancel_delayed_work_sync(&host->detect) with device_lock(&card->dev)
held, leaving both the deadlock and the NULL-pointer dereference
unfixed for that host.

In addition, mmc_bus_shutdown() still unconditionally dereferences
host->bus_ops->shutdown (and bus_ops->shutdown() callbacks such as
mmc_shutdown() and mmc_sd_suspend() dereference host->card). In
device_del(&card->dev), device_lock(&card->dev) is released after
kill_device() and again after device_release_driver() before
kobject_del() removes card->dev from devices_kset->list and before
callers clear host->card and call mmc_detach_bus(). Thus, both a
late-added host and a concurrent mmc_remove_host() (e.g., hot-unplug
during device_shutdown()) can still cause mmc_bus_shutdown() to
dereference NULL host->bus_ops or host->card.

 > @@ -686,6 +701,9 @@ int mmc_add_host(struct mmc_host *host)
 >  	mmc_add_host_debugfs(host);
 >
 >  	mmc_start_host(host);
 > +
 > +	host->reboot_nb.notifier_call =3D mmc_host_reboot_notify;
 > +	register_reboot_notifier(&host->reboot_nb);
 >  	return 0;
 >  }

blocking_notifier_call_chain(&reboot_notifier_list, ...) runs in
kernel_restart_prepare() / kernel_shutdown_prepare() before
device_shutdown() calls wait_for_device_probe() and
device_block_probing(). Because many MMC host drivers set
PROBE_PREFER_ASYNCHRONOUS (or can defer probing), mmc_add_host() can
run concurrently with or just after the reboot notifier chain while
wait_for_device_probe() waits for it to finish.

Calling register_reboot_notifier() after mmc_start_host() widens this
window: if mmc_start_host() runs while the notifier chain holds
reboot_notifier_list.rwsem for read, it enables scanning and schedules
mmc_rescan(), while register_reboot_notifier() blocks on down_write()
until the notifier chain has finished, missing the notification
entirely. Moving register_reboot_notifier() before mmc_start_host()
does not fix this either, because mmc_alloc_host() initializes
host->rescan_disable =3D 1, so an early notifier returns from
__mmc_stop_host() as a no-op and mmc_start_host() resets
rescan_disable =3D 0.

Instead of adding reboot_nb to every struct mmc_host and registering per
host, consider registering a single reboot notifier in mmc_init() that:
- sets a core-level shutting-down flag synchronized with
   mmc_add_host()/mmc_start_host() so late hosts never start card
   detection, and
- iterates existing hosts via class_for_each_device(&mmc_host_class, ...)
   to stop them.

One minor note on __mmc_stop_host(): it has no internal locking, so if
mmc_host_reboot_notify() runs concurrently with
mmc_handle_undervoltage(), both can pass `if (host->rescan_disable)`
and call mmc_gpio_set_cd_wake(host, false) and disable_irq() twice.

Thanks,

Bart
