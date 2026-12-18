Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797578969;
	b=zxO7HCbwPBQx2wvljjhYkLSMymIrcUcFhczPl2u6J3rJBotuRDJy51GtDcO2sqbxnObb
	 eOFx0QUE7c+k+xA4zb9NvZ/W8vk8qtxz0pLgwIb1MhUdShwEClgC3PjJ0j7NfGnUpCubd
	 fw1LsZ2QlduFENEPTU8VUrewK2EDsfX8oOLkvoP8dQotIOwXOWEmxfxC0RzFnf5Tz9Jgs
	 2L4D+ZrOa2IYFntOiUNR0mDEBU8j5D7vMCpENfESm05XrCE07kQtgTIwzqA7wx4iNZ0L7
	 z2O62IDQL+d/etRsyGEaZrkUY3d+ZyTs4vO2ReFKqrqrUI3CvmwHB84PtNDEL61cUfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797578969;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=Hna+zYby5CVx/vdZvW0de6PM10ulhQAzwYanYdEdTBA=;
	b=ILaMLtLk8Zsygi1MTXZ5j0tPNyXp6dcZSpeuEL2YLzgy9Fh5lcTx2UiaN4bjujMzV5Mx
	 WBTNuf8aKpdb8ffhQOkojGpjioA+piEAtB7QUgafLzLcQUbcHDdGLIi78KtK3ae61X1Ak
	 bMpAduEhJqc5jVxk1ELQKGXPUVJcMQv9Aou8FkzvJC872kULK8/tWY+emhgTtulJsH3c+
	 K9FoNzxe20hEHO054mJ/yyZPMBQT09sRniGo9mfi4d7H6tCC76s/udQ33b7SeKGYfT5rW
	 sAYOP2t1QS1SnXT2V4SvKLEmplhw0mmDTel51EUtjhpZZRTbXWKOnAUck05LA4P/1ZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=Dc9rFxbu;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b="DObOP/DI";
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFC72606A336
	for <linux-mmc@vger.kernel.org>; Fri, 18 Dec 2026 07:29:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFC72606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=Dc9rFxbu;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=DObOP/DI
Date: Fri, 18 Dec 2026 08:29:23 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797578965;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Hna+zYby5CVx/vdZvW0de6PM10ulhQAzwYanYdEdTBA=;
	b=Dc9rFxbukN3EFsYltjbTFqCMtOIqbR6VCZJhfaU47JW29V+nITnqxBiPTwEFaxo9SrgMYv
	C2YS4oZ3917l8aBYHG59NfsszeBFCaeNFUC7iFJRSRRKZbSSkIh7eZW96CER1CinERdmge
	O7iTpd8DxfUm75XUsA4CGRnC137zLYQgVkxKkZwePl5onwYkYorQNp+6HQDvzvnazhfeUp
	k/33bR/OYIWz31X5QvWxN/RM3wCjN4zsFh9h+ssrVDePgIPd74BPpLC4dsV+OUcYaqdbEQ
	4mabV7MHYgX7bnjN2auWqPu4AzLWrrJXsHngYd+9CCuMjIyxP01+LF7bwQLFQg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797578965;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Hna+zYby5CVx/vdZvW0de6PM10ulhQAzwYanYdEdTBA=;
	b=DObOP/DIN9vL7ADyXcxHLFUc12OT79TD/7scMt3fyK+z45PAUBy7m5sSoRerF/TfmK1wVP
	WPdKyPjaguoi8iBw==
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
To: ShanShanZhang <shanshanzhang711@gmail.com>
Cc: ulfh@kernel.org, neil.armstrong@linaro.org, khilman@baylibre.com,
	martin.blumenstingl@googlemail.com, linux-mmc@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org, jbrunet@baylibre.com,
	clrkwllms@kernel.org, rostedt@goodmis.org,
	linux-rt-devel@lists.linux.dev, baijiaju1990@gmail.com
Subject: Re: [PATCH v2] mmc: meson-mx-sdio: Use raw locking for IRQ context
Message-ID: <20261218072923.kODyqLs7@linutronix.de>
References: <20261212055706.33695-1-shanshanzhang711@gmail.com>
 <CAFBinCAO+3t2DkNV8qXNybfcG-uQarLW=y32e_+a2jmg0AKCFw@mail.gmail.com>
 <20261213123222.218791-1-shanshanzhang711@gmail.com>
 <20261216095906.F5Gj0r-y@linutronix.de>
 <20261218015817.473074-1-shanshanzhang711@gmail.com>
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
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <20261218015817.473074-1-shanshanzhang711@gmail.com>

On 2026-12-18 09:58:17 [+0800], ShanShanZhang wrote:
> Hi Sebastian,
Hi,

=E2=80=A6
>=20
> While doing that, I noticed a possible race in the existing driver.
> The IRQ thread saves host->cmd before calling timer_delete_sync().
> If the timeout callback is already running, it can complete the
> request while the IRQ thread waits. The thread then goes on to use
> the saved cmd pointer.

Right. But it does "save" the pointer, it "reads" it.

> I changed both paths to take and clear host->cmd under irq_lock.
> Only the one that gets the command handles it. I also arm the timer
> before releasing irq_lock so a fast completion can't cancel the
> timer before it's armed.
>=20
> I'm planning to send the timeout fix first and the IRQ handler
> merge as a second patch. Does that split make sense to you?

Yes. Two issues, two explanations, two patches.

> Thanks,
> ShanShanZhang

Sebastian
