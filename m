Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797756351;
	b=5HDwDK27lHXu3mDuoDZEDV1P3SCWfbPnrSjmKEHQIqbwvMieJlLcMN9vj95VVwnYmmtx
	 kCmHm6c6tUPDYBrU+6bU63diB3f6yrBty9IATPyLddXDQoNvrDwoEQnBxKLPDmyutIhqz
	 RVophUHOwqfKU8uFWPoD2F8vQaYwbeDNlQzBPhMphUKsfUCU3m2NEB084nJVRQggembwi
	 ZmbJI0tLtu+8omMvzXD8sBZV05MqwpJvuwYyYlqf2w8WJa2c2Kbl2dSZmB6aDuz2HTCws
	 wqKrGteGDz1g4B4+P5ndolFoKdQ1mm9wYSA388PwYCYgWtSbRr0jFCCM8dQpGoTin7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797756351;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=M3m3IIVGKS7usW2ym2ne137rvHdEHN9FO8XZSXAmqeM=;
	b=Pw5WnYN1kSD1mLtm2ENMmsUQ87x9mhUt39Ns/pdyqWVeBfQGZ9u8J9QYDseTk67CzKhQ
	 1sGcn7SLhLShU1dmnkG+KrKhYU8aXIUiDppthXNc/ISrt0oRqdDlGaBeLGtBu0+nSMQse
	 /6/haknOV3T178uTBy4CtB88hA/z0lw2E5WBwe/7LvdQpgsTNxOwKpk7giwfxaamuiJHA
	 CquPUJAR2g1qrB7axWy8tpG+gdhOd7/9A1e544j1YxPPI+CQGrd2YasqNWdKtnyzgRZK4
	 DYEBzRH32AzNAnhTbPXofP4zKqSFJW6tmhrfjczfgrLuP9YegyW63HlJ4X2ktwXtxyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ziNFkwqu;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C081606A325
	for <linux-mmc@vger.kernel.org>; Sun, 20 Dec 2026 08:45:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C081606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ziNFkwqu
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-3282db206d3so8471801eec.0
        for <linux-mmc@vger.kernel.org>; Sun, 20 Dec 2026 00:45:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797756350; x=1798361150; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=M3m3IIVGKS7usW2ym2ne137rvHdEHN9FO8XZSXAmqeM=;
        b=ziNFkwquXdqMRUuRzcNRk40MS4TzM16MPc+Ywpm2oUdZoNaBL1mA35j8SbHqTZeU0g
         P5GGWNLcKH8VFbD3Tasc9g6JJ1Ephbf4aW3Y2qxMPbRYmLhl/KAJgctI4y7UQc7mQ1OL
         YR1fKA1E9HTkA9/5AHQ/YG1x8weqKyhsL8HgRFMaLccD84DeF+96sYaRlChYQ2LedENI
         qKTbEjs+rJqpRm7bHJEaIcz0Q1ZydrcOz2ow1Ne48TST3IFNm7ax7PKaSfCWq0al9in7
         UV5Y556e3IqbkyAofTcSTvwXe5YSFTAyyf2T9nlszC5ri0Xtbip626KZZDDcSUUidFE0
         yU7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797756350; x=1798361150;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=M3m3IIVGKS7usW2ym2ne137rvHdEHN9FO8XZSXAmqeM=;
        b=Img5zS6+PNEe7qfHe8glS94DX1fEU8xo6eMnGC7m/P2YaQ+WcQGm7XtQgUNu4zeUzh
         21+IR5R4MSndLtmlR/MzwVuvYkXb2git8KneMzUI9FJWHXXLusRh5aDy9JrPpT9QcDIg
         ah2IIospVnYrx7C8BRGCOf4Z4uVOyMKjD7jsciml0CkLnq+K8CXWJSbPGEIAIXvYuW6j
         PFtXKu5GCfmynutBXswGq1tKEXVwQWwvYce5EV/Hj54K2rU6j3nt4d9jvIt6fq2xzX5b
         mfuqvpe+8LPgN6uT9MBxpoDQdkY22ZIBDjjftBG6kSju9AO8T9Pvwvulu/U+4iTMK9lz
         23PA==
X-Gm-Message-State: AB4q+uEoalhSRYI3x9dLkAvy7TTxw95XfluMy0/AJFYVxjQOysxpXvTi
	JNeR9KwIBIe3ILXRG34UKRYXM6LRThoc5iO87vU3aDxW62K0z1cl3FjO
X-Gm-Gg: AZFdTZcADlpFWryIZBMgCHIaN2dylmulwOq3Mri0cGJMPJnZCUquwgLLHJokJC+mwLC
	dIMFYOBrFmio3VJJ2lNUAAPSAb/Pa25tccVxwj0XB/WCVzs9aYj2JjX5tK7o52Q5OLFEs2x8+/F
	ReAnueJ2hqQ58wwHV/l2KXJby2fSPcXWryBgoAeDrIWjNUrNBzoZskCzeJGXmtxMjxT+gbZxav9
	Mgk+YDJ4HFu2Ns+RlblNwkp+fOHJGSCEtY7G0WAdnT+BMZAjzdWzfSdYNZ/TppLMfNWrcZnStTD
	1S/YkdjPf9R9kaYapvzTNiBHfhlaeh8KtFuCBKqsyF5M4TXI1OWOYK2dFo2iH8ANHZYZxpp/tvU
	cvr0CcOUxSBYkUl7tGWZeuWf1X2+BmoAI99h5EkUNyoL+l/lKRIHmXYqtBPFaaKvKZiVXtXgeMe
	aP4s2VZPE+KM9a0Yllg3j4zFbE5la9OfCyPdnSEO9mVHzvuA+4yw29zSwY9mdHdu0ZrANm6nBl1
	qOnC0EbmkxdHwbylZ04OcxLUvwcNWxJlvCd4H+x4zGMl5UztV3Xip/cdZo3qyfL45UfosK2SuZm
	Se62uApZuvv7im3pvZlXahu9aruWvY4HBVUKpZT8a8WGkRMeGg7cDIezS4WH4bRLZDDqURGMcmk
	dhcI=
X-Received: by 2002:a05:7300:1496:b0:387:6822:49c with SMTP id 5a478bee46e88-38a9a4c7798mr6228995eec.31.1797756349581;
        Sun, 20 Dec 2026 00:45:49 -0800 (PST)
Received: from DESKTOP-0MCCH07.localdomain ([103.250.137.32])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3376d4sm13944976eec.13.2026.12.20.00.45.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 00:45:49 -0800 (PST)
From: Prachoday Sutar <prachodaysutar7@gmail.com>
To: shawn.lin@rock-chips.com
Cc: linux-mmc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Jaehoon Chung <jh80.chung@samsung.com>,
	Ulf Hansson <ulfh@kernel.org>
Subject: Re: [PATCH] mmc: dw_mmc: don't send CMD0 when no stop/abort command is prepared
Date: Sun, 20 Dec 2026 14:15:32 +0530
Message-Id: <20261220084532.5637-1-prachodaysutar7@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <14aa66ff-4301-4e0e-bfc4-7e835f8bea09@rock-chips.com>
References: <20261219092008.18685-1-prachodaysutar7@gmail.com> <14aa66ff-4301-4e0e-bfc4-7e835f8bea09@rock-chips.com>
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

Hi Shawn,

On 12/19/26 18:13, Shawn Lin wrote:
> The reason dw_mci_prep_stop_abort() prepares a stop command even for
> non-multiple-block data commands (single-block read/write, tuning,
> GEN_CMD, etc.) is a controller workaround, not a strict SD/eMMC protocol
> requirement.  On the dw mmc IP, after a data error the controller
> may not generate the Data Transfer Over (DTO) interrupt if there is data
> left in the FIFO/data path; issuing a stop/abort command with
> SDMMC_CMD_STOP flushes the data path and guarantees the transfer can be
> completed and cleaned up.
>
> Given that this is already a controller-level workaround rather than
> protocol-mandated behavior, why not prepare a CMD12 stop for all
> non-CMD53 data commands in dw_mci_prep_stop_abort()?  That keeps
> stop_cmdr non-zero for every data command (so we never send CMD0),
> leaves the state machine in dw_mci_work_func() untouched, and only
> requires changing dw_mci_prep_stop_abort() to default to CMD12 instead
> of returning 0.  It is also consistent with the existing handling of
> single-block READ/WRITE, tuning and MMC_GEN_CMD.
>
> What do you think about it?

Thanks for the review and the explanation. I agree, that is the better
fix: it is smaller, it leaves the state machine alone, and it still
flushes the data path after a data error, which my version skipped for
these commands.

If the card has already gone back to the transfer state, it may reject
the CMD12, but that can already happen after a failed single-block read,
and the stop command's error is not reported there, so I don't see a
problem with it.

I'll send a v2 that makes CMD12 the default in dw_mci_prep_stop_abort(),
with a Suggested-by tag for you.

Thanks,
Prachoday
