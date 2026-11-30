Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.136.64.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796059887;
	b=lq8+Q+AphN1OVR84EYYkKZIlXGnQ0jpnDuPea/o4E1MwunUSYgWvcfq/pKuyAv19s+B3
	 ql3SikDuPDfJXoceMvKUNhPTgwepVcF1x62oCRsVTbI9wOVzjUxEW3UDAxfdCuu2LRq3r
	 BExUqcQnVgXfCR1iiQl/fX1GsKiplbSGMP/4iv6BtAYpPRYe/e1wkR3TJ9OEaWPA8fJaA
	 ZNjx2XcX/NVp3Bm51LqOVh6DuRb1bFCJdwZL94DkBwPVyYL8GU3SmV1z04IC1FZLS66Bw
	 Sozq1J6A7FhlGmfUZpfUYhFsn0YAKTmWxwFgLnGbbkpfkWb0sOtTSsDQwM9s2i8lnCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796059887;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-Id:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Flowmailer-Platform:Feedback-ID;
	bh=M+BnakbgY5rzoPTWu5hDQT7QyV/s7WnaU7P8D/PlAyc=;
	b=iQpNqGWOJ7GA0UcnXNP6pod5atCoMYtNJDSnZw2+A05+8PpBlUAXlAjSbdIUM+1sIpF6
	 VrlQBaA6f6dC/hTL3I/6VrtKkBKXP81U5cF2JdFGLJUOjoZOe2sHLidnrIVNvq1ca2BMi
	 37rXOAtqhq8BwOrvAOs5uFdQgWSsqs9iq7FTR0V2e6CWWkM961bX2CncrZI5lYTGDU6gN
	 vaiVHz5eYPjCMFs3N7kOuyW/rKzktFEvhN5I7SBv53RK/rskhuTa2D8HPMNBtV1wEKTCL
	 LQIi0k0+qJB9OU59rorN0SHPtNUjHEbfXrUJ/H1jEAOxC/Sa4qY4EwGiVZr541JnBIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=rts-flowmailer.siemens.com;
	dkim=pass header.d=siemens.com header.i=michael.haener@siemens.com header.a=rsa-sha256 header.s=fm1 header.b=fZ66gBGY;
	arc=none smtp.remote-ip=185.136.64.225
Received: from mta-64-225.siemens.flowmailer.net (mta-64-225.siemens.flowmailer.net [185.136.64.225])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A657606A685
	for <linux-mmc@vger.kernel.org>; Mon, 30 Nov 2026 17:31:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A657606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rts-flowmailer.siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=michael.haener@siemens.com header.a=rsa-sha256 header.s=fm1 header.b=fZ66gBGY
Received: by mta-64-225.siemens.flowmailer.net with ESMTPSA id 20261130173118f728ceefd700020766
        for <linux-mmc@vger.kernel.org>;
        Mon, 30 Nov 2026 18:31:18 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm1;
 d=siemens.com; i=michael.haener@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-transfer-encoding:content-transfer-encoding:References:In-Reply-To:Date:Message-ID:MIME-Version;
 bh=M+BnakbgY5rzoPTWu5hDQT7QyV/s7WnaU7P8D/PlAyc=;
 b=fZ66gBGYYKW4+VK/NOjUbNRC3bB1yAjddw8GjRWx3FjeLw0VaoY3Ureou4F3I0rDCe2nA7
 42Z/btMhd3EU9Hv9opYuQmXrx7/A7fB9QdVGajgmE5GjxFUyUM1IIP4F6eW4xzfxlFoSnBX4
 QgjrWiHm79YivERsva3OGy5M13GIyFsz9wbj7boxiDSItwzwZ60a8LHqCVcfqjwS6NPVTXVl
 yJtcgh7+sY2HBwGSrJgk7Z/8MyYALekpsy6BPvySc4jeD/oRG7j/it7u94PWLkJ5aWKkApmI
 kRO7B0SJmBiulhTZQD4pZxVY6UhXeKiA1B3ddUONGkgfrNFmgYaQOcSA==;
From: Michael Haener <michael.haener@siemens.com>
To: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Cc: Michael Haener <michael.haener@siemens.com>,
	Ulf Hansson <ulfh@kernel.org>,
	linux-mmc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Avri Altman <avri.altman@sandisk.com>,
	Luke Wang <ziniu.wang_1@nxp.com>
Subject: Re: [PATCH 0/2] mmc: speed up secure erase on ISSI IS22TF128G eMMC
Date: Mon, 30 Nov 2026 18:30:39 +0100
Message-Id: <20261130173039.129024-1-michael.haener@siemens.com>
In-Reply-To: <CAPx+jO_KCQutNC7wj5a4ZKtqmA6BKTYhzD3_s1p7a8Q=aVKPWg@mail.gmail.com>
References: <20261111120759.100830-1-michael.haener@siemens.com> <CAPx+jO_KCQutNC7wj5a4ZKtqmA6BKTYhzD3_s1p7a8Q=aVKPWg@mail.gmail.com>
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Flowmailer-Platform: Siemens
Feedback-ID: 519:519-664519:519-21489:flowmailer

On Mon, Nov 30, 2026 at 5:15 PM Ulf Hansson <ulf.hansson@oss.qualcomm.com> wrote:
> Even if we don't have a card at this point that needs patch2, I think
> it's better to tag them both for stable.
>
> Otherwise we would need to keep track of this, when there is another
> quirk added for another card in the future.

Makes sense, thanks for adding the tag.

> The above said, both patches applied for fixes and by adding a stable
> for patch2, thanks!

Thanks for applying!

Kind regards
Michael
