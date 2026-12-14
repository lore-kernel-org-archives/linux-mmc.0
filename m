Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797269113;
	b=ShJrxRQy0RE+fe/KfKMaUAK11wuYxYrxsBAp3YE2bKLrZhpG9kglfq/6Er35BAMoNnLN
	 64da2UqtpZ8tPmAoY7dDqNB5tHffjvJa4mIPPVdnQB5bxes9w8znmJ4TLYDd9s5sQyVVq
	 +mMTyad+3DLzXg80soxL77qa3KivrtCI3KEBs+fJU4oesC9PVeUGA2XmiQGELqxe7446v
	 TZzUbbgls6vfTOjOCIHtieLeKq5P0C6cTtnjs1juolLC6qzyWvgPxFNqOgbiG0aVyEc6Y
	 xysIRhntoyWt1+g2bbXSRWH07dKzZYlcifVsogUdAfazcub02Qeq256K2HHH+/p9RWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269113;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=88DQblfywQuGmfMjdOZDHmUSjp/0Q1acIzuS3N539O4=;
	b=r5VbsJIwiXqBY4c/2CcLvd4ZKOlSvqnx87o9t7nqI4v7xXBZQoOvMuiyxoz8ERBBk3WJ
	 EKZH6TEgvHgwOfNQ7N4TdZigl9gNDaN3yOtP6Kx7xfe2Os56S7K2c85H6dahyRyiLO2/f
	 ozRshQKgZLgqhkJI8nXPxRZ+UdV8SBEfV/p8ztm+HVEewfUbSwktf9nVWf31DjgbS3GPw
	 pdDQhW5JaRfV33pbSvCA0HWIYGs4zPuHMZWT90Cscx3D8dU/IbyamRvcAMAwv4SGdkyXm
	 mVicJ+mTIJTEQcfS0twyIGUNKwiuqmq2pMUQsCkxak6xVAWBDocTfPKLBRCnoeiSDtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=EkfJwOQ1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A66F8606A31D;
	Mon, 14 Dec 2026 17:25:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=EkfJwOQ1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B00951F01566;
	Mon, 14 Dec 2026 17:25:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797269113;
	bh=88DQblfywQuGmfMjdOZDHmUSjp/0Q1acIzuS3N539O4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=EkfJwOQ1i4XDNQ/ymb0FbXsPH75tm2fXI3LDHWzbW8qD+8PutVH4MAazWYEgpULfZ
	 sZTaj+A3M2OWjhbQ+pWniceisLfxw2ldeIeUPY79tMsZ2rts0/rERA0q+a/gDe8CVH
	 rBIKwl7JeibcXR3kkmDjpVveUJS9wh32+lk+5zeM=
Date: Mon, 14 Dec 2026 18:18:12 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Cc: Adrian Hunter <adrian.hunter@intel.com>, Arnd Bergmann <arnd@arndb.de>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Ulf Hansson <ulfh@kernel.org>, Ricky Wu <ricky_wu@realtek.com>,
	Tabby Kitten <nyanpasu256@gmail.com>,
	WisdomWebMan <wisdomwebman@proton.me>, linux-pm@vger.kernel.org,
	linux-mmc@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] misc: rtsx: Avoid wakeup events from runtime resume
 during system sleep
Message-ID: <2026121404-myth-prudishly-8747@gregkh>
References: <20261127064922.13791-1-adrian.hunter@intel.com>
 <CAPx+jO_3HcGBE3yo-b+v0VEuxhbsjLby+63kec0PP4_u8OG3uQ@mail.gmail.com>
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
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAPx+jO_3HcGBE3yo-b+v0VEuxhbsjLby+63kec0PP4_u8OG3uQ@mail.gmail.com>

On Mon, Dec 14, 2026 at 05:17:48PM +0100, Ulf Hansson wrote:
> On Fri, Nov 27, 2026 at 7:49 AM Adrian Hunter <adrian.hunter@intel.com> wrote:
> >
> > Userspace such as KDE Plasma writes /sys/power/wakeup_count before
> > entering system sleep, so that the kernel aborts the transition if a
> > wakeup event is reported.  On machines with a Realtek PCIe card reader,
> > suspend then fails:
> >
> >   PM: Wakeup pending, aborting suspend
> >   PM: active wakeup source: mmc0
> >
> > During a system sleep transition, the card reader gets runtime resumed,
> > for example by mmc_claim_host() in mmc_queue_suspend(), or by
> > pci_pm_suspend() and pci_pm_freeze().  rtsx_pci_runtime_resume() then
> > calls the SD slot card_event() callback, which calls mmc_detect_change(),
> > which reports a wakeup event that aborts the transition.  Plasma writes
> > wakeup_count before hibernation too, so hibernation is affected as well.
> >
> > The rescan is not needed then, because the mmc host class .complete()
> > callback always triggers a rescan at the end of the transition,
> > including when it is aborted.
> >
> > Skip card_event() while dev->power.is_prepared is set.  The PM core sets
> > it after the PCI device is prepared and clears it before the device is
> > completed.  The PCI device is prepared before, and completed after, its
> > mmc host descendant, so every skipped card_event() is followed by that
> > rescan.
> >
> > Fixes: 5b4258f6721f ("misc: rtsx: rts5249 support runtime PM")
> > Reported-by: Tabby Kitten <nyanpasu256@gmail.com>
> > Closes: https://lore.kernel.org/linux-mmc/a242799a-d427-48e1-85ef-923f34df843a@gmail.com/
> > Reported-by: WisdomWebMan <wisdomwebman@proton.me>
> > Closes: https://lore.kernel.org/linux-mmc/MiymQuzpi87stsM7XA5bfyMV6n_W41wNq15OMA_RnicheHtlyXzpdRw6_hg8wwrkFdSclRgrh6ZqKLg1xpBSUA7cBxO6sX0eIPHg3Mx2tw0=@proton.me/
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Adrian Hunter <adrian.hunter@intel.com>
> 
> Greg, I decided to pick this up my mmc tree, please let me know if you
> have any concerns with this.
> 
> So, applied for next, thanks!
> 
> Adrian, perhaps we should add a common helper function that returns
> the value of dev->power.is_prepared, as ideally drivers shouldn't
> access these members directly. Anyway, others are already doing it
> like this, so we can consider making that change on top.

No objection at all, thanks.
