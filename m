Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.191
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797296472;
	b=1vxNAb9XwJpUFeuggJiHnGnd0+E2un9PImFMOtKPnTss40/hIMCem5Lda4zKapSQeQ/3
	 D7DGSyrjWRxoqynvbOkHMD24gQ8JheQfnTpFcQkHkGH53bb0RbpEyD/bn/DnpJ8zXXmjD
	 s0WmLn2hEMUYB1uIByeef5ZBfHDyW4MHrywKMZnacjnhxsW6wLTbth7UNJ90AMhi4jR+3
	 AxV1WzNo3GDNy305vVwp3mrF/Ftm/DaEO7d8tuI1ry0oa9tZOQfM+hyG+0yow/RZDL5MJ
	 G/JSwX6ldqxvKJksCnQ2DykXgVnHk9G3cnaKM3Rdl1CKzEOW9r9ngjXD94EeP4MLmHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797296472;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Cc:Subject:To:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=CQcZkr8haYF28iETtPQIgy3OeZy4A0DL5CwUnaFIOGI=;
	b=YUICv9ybandeZCD6HuZXRDpmjCcMX4N1Y8F2bDTgcV6YHFNCpFmoaz1MBHlslArzRRBO
	 hfsqPaWvcK4yDhyT7/lFq7Peof2F3P6HSXPtqRSH5+rfYzosvMXpLDuQrtq/m54DP8oCf
	 7Vx7UW0pR2ZUucl93Qi8nT5yELQqrt67v2P8xP3v4YOc6Q4+j0fRG2PZ89EUY1DJ25jCP
	 uVVG57F1ZK7IYWhkgrKDN06h3NtBjzzA+S9d7Dl3Nn4lMeR+qptmBxquO8NDFdHVHXmAe
	 7yZA6ACaq0H5NKpaSBQfrFctML3LicZpRaMG0n6ixNxN9d8w9Pgf8SAThOwxGwTz/nQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="c6/3fpbh";
	arc=none smtp.remote-ip=91.218.175.191
Received: from mta0.migadu.com (out-191.mta0.migadu.com [91.218.175.191])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47FEB606A31F
	for <linux-mmc@vger.kernel.org>; Tue, 15 Dec 2026 01:01:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47FEB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=c6/3fpbh
X-Envelope-To: linux-mmc@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=N5Q36gQsJ3s6H4fYMh15SIPaTposU3d2if7uPTNjXqo=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797296469; v=1; x=1797901269;
 b=c6/3fpbhoaj/VKOxpCB0VDACsvnpFDjwM0+ff92dPT2Osd+zOkc0B1Eswrvbg5ZYG3K/J7Kx
 rfyEfiAVD2Ku/bEUxQI2pDgKZfVnAL9TD2fWx/rwqd8wgVxcN5CFsmxdp1bXfILNTANpP9wpAg4
 +xfz320JcxtarZfHxPzFWihg=
X-Envelope-To: linux-mmc@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 1997cce7baef6c39;
	Tue, 15 Dec 2026 01:01:09 +0000
X-Mizu-Trace-ID: 1997cce7baef6c39
X-Migadu-Flow: FLOW_OUT
Message-ID: <6e0d6dac-34cd-427f-b17d-d351efe5f3ca@linux.dev>
Date: Tue, 15 Dec 2026 09:00:57 +0800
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
Cc: shawn.lin@linux.dev, Ulf Hansson <ulfh@kernel.org>,
 linux-mmc <linux-mmc@vger.kernel.org>, Jonathan Corbet <corbet@lwn.net>,
 Randy Dunlap <rdunlap@infradead.org>, linux-doc@vger.kernel.org
Subject: Re: [PATCH] docs: mmc: add introduction to writing SDIO function
 drivers
To: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
References: <20261201160619.3367015-1-shawn.lin@rock-chips.com>
 <CAPx+jO8XifDwQ=_xr6FT+08_kPSJc8VXDfokQGK4L1vH28bZQg@mail.gmail.com>
From: Shawn Lin <shawn.lin@linux.dev>
In-Reply-To: <CAPx+jO8XifDwQ=_xr6FT+08_kPSJc8VXDfokQGK4L1vH28bZQg@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

在 2026/12/15 星期二 0:18, Ulf Hansson 写道:
> On Tue, Dec 1, 2026 at 5:06 PM Shawn Lin <shawn.lin@rock-chips.com> wrote:
>>
>> From: Shawn Lin <shawn.lin@linux.dev>
>>
>> Add Documentation/driver-api/mmc/sdio-function-drivers.rst to describe
>> the bus model, host claiming, the probe/remove sequence, register and
>> data access with their buffer requirements, the interrupt model and
>> power management, along with references to existing drivers for further
>> reading.
>>
>> Signed-off-by: Shawn Lin <shawn.lin@linux.dev>
> 
> Thanks for doing this! I decided to apply this as is, for next, thank you!
> 
> Although, there are a couple of improvements that I think we should
> add on top, see below.
> 

Sure, will improve it to top. Thanks!

>> ---
>>
>>   Documentation/driver-api/mmc/index.rst        |   1 +
>>   .../driver-api/mmc/sdio-function-drivers.rst  | 212 ++++++++++++++++++
>>   MAINTAINERS                                   |   1 +
>>   3 files changed, 214 insertions(+)
>>   create mode 100644 Documentation/driver-api/mmc/sdio-function-drivers.rst
>>
>> diff --git a/Documentation/driver-api/mmc/index.rst b/Documentation/driver-api/mmc/index.rst
>> index 8188863e5959..d7ef4179d8a8 100644
>> --- a/Documentation/driver-api/mmc/index.rst
>> +++ b/Documentation/driver-api/mmc/index.rst
>> @@ -12,3 +12,4 @@ MMC/SD/SDIO card support
>>      mmc-async-req
>>      mmc-test
>>      mmc-tools
>> +   sdio-function-drivers
>> diff --git a/Documentation/driver-api/mmc/sdio-function-drivers.rst b/Documentation/driver-api/mmc/sdio-function-drivers.rst
>> new file mode 100644
>> index 000000000000..0482ecc556bc
>> --- /dev/null
>> +++ b/Documentation/driver-api/mmc/sdio-function-drivers.rst
>> @@ -0,0 +1,212 @@
>> +.. SPDX-License-Identifier: GPL-2.0
>> +
>> +=================================
>> +SDIO function driver introduction
>> +=================================
>> +
>> +This document describes how to write a driver for an SDIO function
>> +(sometimes referred to as an SDIO client driver). It covers the driver
>> +skeleton, the bus access rules and the interrupt model that the MMC core
>> +expects drivers to follow.
>> +
>> +Bus model
>> +=========
>> +
>> +An SDIO card carries one or more functions. Function 0 is the card
>> +itself and is managed by the MMC core; the remaining functions (1-7) are
>> +the actual devices. For every present function the core registers a
>> +``struct sdio_func`` device on the SDIO bus, which is described by
>> +``include/linux/mmc/sdio_func.h``.
>> +
>> +Function drivers bind to these devices with ``sdio_register_driver()``
>> +using a ``struct sdio_driver``. Matching is done through the vendor and
>> +device id, or through the standard interface class::
>> +
>> +       static const struct sdio_device_id my_ids[] = {
>> +               { SDIO_DEVICE(0x1234, 0x5678) },
>> +               { SDIO_DEVICE_CLASS(SDIO_CLASS_WLAN) },
>> +               { }
>> +       };
>> +       MODULE_DEVICE_TABLE(sdio, my_ids);
>> +
>> +Use the ``SDIO_DEVICE()`` macro for specific devices and
>> +``SDIO_DEVICE_CLASS()`` for standard function classes. Device and
>> +vendor ids are defined in ``include/linux/mmc/sdio_ids.h`` and new ids
>> +should be added there. The ``class``, ``vendor``, ``device``,
>> +``max_blksize`` and ``cur_blksize`` fields of ``struct sdio_func``
>> +describe the bound function.
>> +
>> +Bus claiming
>> +============
>> +
>> +All register access on an SDIO function requires exclusive access to
>> +the bus. This is done with ``sdio_claim_host()`` and
>> +``sdio_release_host()``, which wrap ``mmc_claim_host()`` and may sleep.
>> +Every call to ``sdio_readb()``, ``sdio_writesb()``, ``sdio_enable_func()``,
>> +``sdio_claim_irq()`` and friends **must** happen while the host is
>> +claimed. Failure to do so triggers a ``WARN_ON(!host->claimed)`` from
>> +the core at best, and corrupted transfers at worst.
>> +
>> +.. note::
>> +
>> +   Never hold the claim for long periods of time, since this prevents
>> +   the core from servicing other functions on the same bus.
>> +
>> +Probing and removing
>> +====================
>> +
>> +A typical ``->probe()`` claims the bus, enables the function, publishes
>> +the driver data and registers the interrupt handler. The core has already
>> +programmed a sensible default block size before ``->probe()`` runs.
>> +``->remove()`` must undo this in reverse order, and this includes
>> +releasing the interrupt (see `Interrupts`_). The following example shows
>> +the expected sequence::
>> +
>> +       static int my_probe(struct sdio_func *func,
>> +                           const struct sdio_device_id *id)
>> +       {
>> +               struct my_dev *dev;
>> +               int ret;
>> +
>> +               dev = devm_kzalloc(&func->dev, sizeof(*dev), GFP_KERNEL);
>> +               if (!dev)
>> +                       return -ENOMEM;
>> +
>> +               dev->func = func;
>> +
>> +               sdio_claim_host(func);
>> +
>> +               ret = sdio_enable_func(func);
>> +               if (ret)
>> +                       goto err_release;
>> +
>> +               sdio_set_drvdata(func, dev);
>> +
>> +               ret = sdio_claim_irq(func, my_irq_handler);
>> +               if (ret)
>> +                       goto err_disable;
>> +
>> +               sdio_release_host(func);
>> +               return 0;
>> +
>> +       err_disable:
>> +               sdio_disable_func(func);
>> +       err_release:
>> +               sdio_release_host(func);
>> +               return ret;
>> +       }
>> +
>> +       static void my_remove(struct sdio_func *func)
>> +       {
>> +               sdio_claim_host(func);
>> +               sdio_release_irq(func);
>> +               sdio_disable_func(func);
>> +               sdio_release_host(func);
>> +       }
>> +
>> +``sdio_enable_func()`` polls the function ready status for up to
>> +``func->enable_timeout`` milliseconds, so it must not be called from an
>> +atomic context. Likewise, ``sdio_claim_host()`` can block, so the IRQ
>> +handler must not be used to claim the bus on its behalf (see below).
>> +
>> +A block size is only needed for multi-block transfers. Calling
>> +``sdio_set_block_size()`` with 0 selects the default, the largest size
>> +supported by both the card and the host, capped at 512 bytes; the core
>> +does this before ``->probe()``. A driver overriding it is responsible
>> +for using a value the card actually supports, as only the host limit is
>> +checked.
>> +
>> +Register and data access
>> +========================
>> +
>> +Two classes of access exist, and the buffer requirements differ.
>> +
>> +Single byte access (CMD52)
>> +--------------------------
>> +
>> +``sdio_readb()``, ``sdio_writeb()`` and ``sdio_writeb_readb()``
>> +transfer the data inside the command itself. No data phase is involved
>> +and no data buffer is needed, so the value can be passed or returned
>> +directly.
>> +
>> +The ``sdio_f0_readb()`` and ``sdio_f0_writeb()`` variants address the
>> +common area (CCCR and FBR registers) instead of the function's own
>> +address space. Note that ``sdio_f0_writeb()`` only accepts addresses
>> +0xF0-0xFF unless the card advertises the lenient function 0 quirk.
>> +
>> +Word access (CMD53)
>> +-------------------
>> +
>> +Word access is provided by ``sdio_readw()``, ``sdio_readl()``,
>> +``sdio_writew()`` and ``sdio_writel()``. These are implemented as small
>> +CMD53 transfers on a DMA-able scratch buffer owned by the core, so
>> +drivers can use them without allocating anything.
>> +
>> +Bulk access (CMD53)
>> +-------------------
>> +
>> +``sdio_memcpy_fromio()``, ``sdio_memcpy_toio()``, ``sdio_readsb()``,
>> +``sdio_writesb()`` transfer a data phase. The MMC core builds a
>> +scatterlist directly from the buffer supplied by the driver and the host
>> +controller driver maps it for DMA. The buffer must therefore be:
>> +
>> +- A single, contiguous, physically mappable allocation. Use
>> +  ``kmalloc()`` (or similar DMA-able memory, such as the linear part of
>> +  an ``skb``).
>> +- Not memory obtained from ``vmalloc()`` and, when
>> +  ``CONFIG_VMAP_STACK`` is enabled, not memory on the stack either.
>> +  Such buffers are not part of the kernel linear map, so
>> +  ``virt_to_page()`` on them yields invalid pages. With
>> +  ``CONFIG_DEBUG_SG`` enabled the kernel will BUG(); without it, DMA
>> +  silently corrupts memory. With ``CONFIG_VMAP_STACK=n`` the stack is
>> +  direct-mapped and the ``virt_addr_valid()`` check passes, but DMA on
>> +  stack data is still not supported.
>> +
>> +Buffer sizes should be aligned with ``sdio_align_size()`` for optimal
>> +performance. The core splits larger transfers internally, but only
>> +within the one linear buffer supplied by the driver.
>> +
>> +Interrupts
>> +==========
>> +
>> +An SDIO function signals interrupts with a dedicated DAT1 line. Function
>> +drivers register a handler with ``sdio_claim_irq()`` and release it with
>> +``sdio_release_irq()``. Both calls must be made while the bus is
>> +claimed.
>> +
>> +The handler is always called by the core with the bus already claimed,
>> +and it must not sleep. Consequently it must not call
>> +``sdio_claim_host()``, ``sdio_release_host()`` or any function that
>> +sleeps. If more work is needed, hand it over to a workqueue and signal
>> +it from the handler.
>> +
>> +``->remove()`` should release the interrupt with ``sdio_release_irq()``.
>> +If a driver leaves its handler registered, ``sdio_bus_remove()`` warns
>> +("did not remove its interrupt handler") and force-releases it.
> 
> I think it should be worth mentioning that we also have SDIO functions
> that manage these interrupts as out-band irqs, thus independently of
> the DAT1 irqs. This works perfectly fine, assuming the SDIO function
> driver takes the full responsibility for these and plays along with
> the expectations from the MMC core.
> 
>> +
>> +Power management
>> +================
>> +
>> +The core suspends and resumes the SDIO card as a whole. Function
>> +drivers may implement ``struct dev_pm_ops`` and assign it to the
>> +``drv.pm`` member of ``struct sdio_driver``. Both ``->suspend`` and
>> +``->resume`` must be provided: otherwise ``mmc_sdio_pre_suspend()``
>> +tears the whole card down on removable hosts so it can be re-detected,
>> +and only warns on non-removable ones.
> 
> I would rather re-phrase this to say that the SDIO functions driver
> should really implement the struct dev_pm_ops. The
> mmc_sdio_pre_suspend() is mostly there to support legacy behaviour.
> 
>> +
>> +To support wakeup from a suspended host controller, check
>> +``sdio_get_host_pm_caps()`` and call ``sdio_set_host_pm_flags()`` with
>> +``MMC_PM_KEEP_POWER`` or ``MMC_PM_WAKE_SDIO_IRQ`` as appropriate.
>> +
> 
> Besides the above, I think we should elaborate a bit more on what is
> typically required to be implemented by the SDIO function driver to
> properly support system wakeup irqs.
> 
>> +Reference drivers
>> +=================
>> +
>> +These existing drivers are good reading material:
>> +
>> + - ``drivers/net/wireless/marvell/libertas/if_sdio.c`` - shows
>> +   probe/remove, CMD53 transfers from DMA-able buffers, and interrupt
>> +   handling.
>> + - ``drivers/net/wireless/ti/wl1251/sdio.c`` - shows power management.
>> + - ``drivers/net/wireless/broadcom/brcm80211/brcmfmac/bcmsdh.c`` - a
>> +   full featured driver with block mode transfers; the retuning helpers
>> +   are used in ``.../brcmfmac/sdio.c``.
>> diff --git a/MAINTAINERS b/MAINTAINERS
>> index e7652ab2061a..4faaaca812f1 100644
>> --- a/MAINTAINERS
>> +++ b/MAINTAINERS
>> @@ -19320,6 +19320,7 @@ L:      linux-mmc@vger.kernel.org
>>   S:     Maintained
>>   T:     git git://git.kernel.org/pub/scm/linux/kernel/git/ulfh/mmc.git
>>   F:     Documentation/devicetree/bindings/mmc/
>> +F:     Documentation/driver-api/mmc/
>>   F:     drivers/mmc/
>>   F:     include/linux/mmc/
>>   F:     include/uapi/linux/mmc/
>> --
>> 2.25.1
>>
> 
> Great work, thanks again!
> 
> Kind regards
> Uffe

