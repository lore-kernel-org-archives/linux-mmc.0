Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797621982;
	b=H7Y4Khf+f2vP5u4624X8HKJrDLQzs6mPISazqIFddLGoVXw3dI6XZ3elTpNIvrGzKPu9
	 PTt5n/vrjtQWN6n7pUICsoqGeBEKbKv5fH4miGWi2vH/I5ur5K+6xrfd4tFB0/IjH9niJ
	 +rIroFj4Mq4vetesdewJiU5un5PDl09fJB11r9zRMXkkV00NREAHzpnZgTiTXIt7eQ07p
	 IqF3bmraot9GAoyyFPpNGMcK4Aavd8UOJ8tHmmCUdZdbmi2SSkAgnEwJNEi+tMQw+ezpO
	 X21zKgJSiEgTTINn2GUkwm1O3hNrM0d+dcpso5ecKKzawIqW2LwfGkNlXoQS68uCYEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621982;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=tY2XyvKPe4vLQ+UtwMKfCw8ticwog4f8ey7nZ72inzM=;
	b=BUjPMcXFPio5YSJSbXRwcDKeUeMUOIc/I+k52ZcoQo5f3r5HM987PJ0mxT8Y+PUq99UW
	 CiQo6trNOMwcT49qUCccCHdKcPWyzXVAb43daEUYjDTtuYdcGr91iZYQAQJa+d8rzjCT5
	 mgMLO4kvd18gmLeLmxzeTMLAonPON83EvSi+fogAhe2sVKsiaV11DCVdFJ36eu1sRvBA2
	 ayd9h44YqqpDrQ0WZURuvcyLIvqHwmLXR1VvuOyDCaxi7F/oQLrpQ0hI6BZUAYZRKg1tn
	 Pg7+mVFmBvCTOifPLOv03CXqyLjjRHXUlZRoW6dxT0p4dHzhaiBD+aJ5w0FbnCG0p/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=Jh4LVvFZ;
	arc=none smtp.remote-ip=199.89.1.16
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF41F606A680;
	Fri, 18 Dec 2026 19:26:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF41F606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=Jh4LVvFZ
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jrd1T2Btxzlfvpw;
	Fri, 18 Dec 2026 19:26:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:content-type:content-type:in-reply-to
	:from:from:content-language:references:subject:subject
	:user-agent:mime-version:date:date:message-id:received:received;
	 s=mr01; t=1797621978; x=1800213979; bh=tY2XyvKPe4vLQ+UtwMKfCw8t
	icwog4f8ey7nZ72inzM=; b=Jh4LVvFZ2ur3NUj8BqDi84f8dVaJ6yt3ZbHHXe95
	l+yPP/AzJzlFFV+27UsyfzRetO59zHmWMfePBFSHlsKygUuofIbGCG60hMldvFKA
	Lbbhj5Vo6ygEpM6FW3Oi9Y1v+1Y4G7p7y8QKpoJWxW9StapcqAlUKMDMkHhQgD9o
	LohaOY/+eGub5Wb7iLIS//x9yY9gLB0ttHIC3Jm7Ht1iDBK1HB5ylCDY3HIwhbUk
	eitYRSB7iC/bO9h88NmxzHBztIJxql6zCHhyTiAxPrXhyDoTMTCq580d5ScAjPOy
	FEFyd7Zwyhz5lWQ0f2g4GxX3ON5EMpoc+uStGkfnhR9GRg==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id UiVqLCmyOQB7; Fri, 18 Dec 2026 19:26:18 +0000 (UTC)
Received: from [100.80.227.187] (unknown [104.135.182.43])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jrd1Q0GMYzlfvpM;
	Fri, 18 Dec 2026 19:26:18 +0000 (UTC)
Message-ID: <41193ca1-d362-4b5b-baf7-5ada6a51deea@acm.org>
Date: Fri, 18 Dec 2026 11:26:16 -0800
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
Subject: Re: [PATCH] mmc: core: Gate HS200 on 4/8-bit hosts and reject 1-bit
 fallback
To: Mo Elbadry <elbadrym@google.com>, Ulf Hansson <ulfh@kernel.org>
Cc: Ivan Semenov <ivan@semenov.dev>, Alex Hu <alexyh@google.com>,
 linux-mmc@vger.kernel.org, linux-kernel@vger.kernel.org
References: <1797533676.series_3_mmc_hs200.00.elbadrym@google.com>
Content-Language: en-US
From: Bart Van Assche <bvanassche@acm.org>
In-Reply-To: <1797533676.series_3_mmc_hs200.00.elbadrym@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/17/26 10:54 AM, Mo Elbadry wrote:
 > JEDEC eMMC HS200 requires a 4-bit or 8-bit data bus, but
 > mmc_select_timing() invokes mmc_select_hs200() even on 1-bit-only hosts,
 > and mmc_select_hs200() treats a 0 return from mmc_select_bus_width()
 > (1-bit fallback after 8-bit and 4-bit tests fail) as success. When that
 > happens, mmc_select_hs200() returns 0 without restoring the previous
 > signal voltage, and mmc_select_timing() skips clearing
 > EXT_CSD_CARD_TYPE_HS200 and skips falling back to mmc_select_hs().

The claim about 1-bit-only hosts is no longer true on mainline: commit
e98f926e5a2d ("mmc: core: Validate UHS/DDR/HS200 timing selection for
1-bit bus width") added a check to mmc_validate_host_caps() (called from
mmc_add_host() before mmc_start_host()) that clears MMC_CAP2_HS200
whenever neither MMC_CAP_4_BIT_DATA nor MMC_CAP_8_BIT_DATA is set.
Furthermore, the early "return 0" in mmc_select_bus_width() for
1-bit-only hosts predates commit ff3206d2186d.

The remaining issue -- mmc_select_bus_width() returning MMC_BUS_WIDTH_1
(0) on a 4- or 8-bit-capable host after falling back to 1-bit mode --
does look like a real regression from commit ff3206d2186d. Please narrow
the subject and commit description to that case (and drop the second
hunk; see below).

 > Fixes: ff3206d2186d ("mmc: core: Fix eMMC initialization with 1-bit 
bus connection")

If this fix is intended for stable kernels (v6.8+), please consider
adding Cc: stable@vger.kernel.org.

 > Runtime testing on a 1-bit-only eMMC host has not been performed yet.

For the remaining bug, the relevant test configuration is a 4- or
8-bit-capable host with MMC_CAP2_HS200 set and an eMMC wired for 1-bit
mode (or otherwise failing 4- and 8-bit bus-width selection), not a
1-bit-only host.

 > Disclosure: An AI coding assistant (Gemini) assisted with drafting and
 > compile verification; the patch was reviewed by the author.

If Gemini also identified the bug, Documentation/process/
generated-content.rst recommends noting that in the commit message
itself (above the "---" line) rather than only in the changelog notes.

 >  	err = mmc_select_bus_width(card);
 > +	if (err == 0)
 > +		err = -EBADMSG;
 >  	if (err > 0) {

Please consider writing this as an "else if (err == MMC_BUS_WIDTH_1)"
branch after the "if (err > 0)" block instead of checking "err == 0"
separately and relying on MMC_BUS_WIDTH_1 being 0.

Also, in drivers/mmc/core/mmc_ops.c -EBADMSG specifically represents
R1_SWITCH_ERROR from CMD6, so pr_err() below will report error -74 even
though no switch error occurred. Reusing -EBADMSG to trigger the
existing fallback path in mmc_select_timing() avoids changing the
caller, but please add a brief comment explaining why MMC_BUS_WIDTH_1 is
mapped to -EBADMSG (or consider returning -EOPNOTSUPP and handling it in
mmc_select_timing()).

(As a minor pre-existing note: mmc_select_driver_type() is called before
mmc_select_bus_width() in mmc_select_hs200(), and host->ios.drv_type is
not restored on the error path; unlike mmc_select_hs400es(), which calls
mmc_select_driver_type() after selecting the bus width.)

 > -	if (card->mmc_avail_type & EXT_CSD_CARD_TYPE_HS200) {
 > +	if ((card->mmc_avail_type & EXT_CSD_CARD_TYPE_HS200) &&
 > +	    (card->host->caps & (MMC_CAP_4_BIT_DATA | MMC_CAP_8_BIT_DATA))) {
 >  		err = mmc_select_hs200(card);

Please drop this hunk. Commit e98f926e5a2d already enforces this in
mmc_validate_host_caps(), and its companion commit ca43d891b6da ("mmc:
core: Remove checking MMC_CAP_4_BIT_DATA from mmc_host_can_uhs()")
specifically removed a redundant bus-width capability check so
mmc_validate_host_caps() stays the single validation point.

The only way to reach this with 4/8-bit caps cleared and MMC_CAP2_HS200
still set is by mutating caps/caps2 via debugfs (mmc_caps_set() /
mmc_caps2_set()). Even then, the first hunk already handles the 0 return
from mmc_select_bus_width(), and gating only HS200 here still leaves
HS400ES and UHS unchecked. If debugfs consistency matters, it should be
handled in mmc_caps_set()/mmc_caps2_set() (or mmc_select_card_type())
instead.

Thanks,

Bart.
