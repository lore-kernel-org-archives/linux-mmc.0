Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316132;
	b=qZuBjoPH0cJxLj15TFSsKwfAkvJ2VU7wNBkBRwbCFd29jyCncoDCVPx698rnnfhCl6yv
	 YRRPJCGaMrOstOOPUZCXnYcreXgralEkJXKs2eXo/9FW4EXBBhkBXa3Kjy34/kIqFIPG3
	 ByGls2qGqaga/3gTrwUl23ua3rnKb7v7AUI8I7xS+W43JfZgDDLQnvdcHD54cMOCKwkXr
	 IV8q6cyH4vf+3pympWM7vbbSDG8Mo/0SJcrGJaF9dn8VG1LKdP7Cmd6X9TEFwbwAqEmIp
	 ZNE+74FDoUdDbETOw7oGhvxZZThodI7kTWL+n5Z8OyklVquvpKnWMAOUTAPIXyBIErg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316132;
	h=Received:DKIM-Signature:Received:From:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:To:Message-ID:In-Reply-To:References:
	 Subject:X-Bugzilla-Product:X-Bugzilla-Component:X-Mailer;
	bh=raFq2xC81uqbPlNmEl95/RKVHYMtwHH4hk/d+z04Q/U=;
	b=RQxSwGa9APxGowhKqYOwd47BcvwrJ0hQzwEwD7mvIbt6k8pSBw5oXeCvOXYkb12fIagI
	 APpxIFABiPxvgu+pc4lofRRzyuQy16JC9tip3/YO2gOkgt9s4U7DdFRQe0sKPisno5KS9
	 /kxNaRT89fRyQV75sobMycDvw/Pv4m4oo/IvkaTUiDZR6QibIWdTwZfm56CwRQMZE8JLy
	 eQJFNqAkhxYXHeWJ/UQsMBIAhdWSExaMLQ1DayU9cWxtq4sEzaK2aEv19CPi7G0e/ugem
	 uxt3Vh2BYR6QccoFDNnBDqj71d52+n29Pnau+ATTdRJ6P4Kv+TLVsXZ+UgOC9W6lYeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GUvLdMJH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D389606A32C
	for <linux-mmc@vger.kernel.org>; Thu,  3 Dec 2026 16:42:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GUvLdMJH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2A4351F00893;
	Thu,  3 Dec 2026 16:42:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796316132;
	bh=raFq2xC81uqbPlNmEl95/RKVHYMtwHH4hk/d+z04Q/U=;
	h=From:Date:To:In-Reply-To:References:Subject;
	b=GUvLdMJHVdeJzI+mEmbpmurwJQwiwBpBivi2CpSPPkQPGQg0JNUL7Gj+sY3IKyfCy
	 qPnoRBdfPRw+Ulzaal/wfWwumq11oQ5r614dpwNfFbquSVE0uezo1gf8hqKfH797fE
	 MbwJ/5PKHSl2puXyJScMDLGT2IDIT6/rRY/CuGKWDHpBnVh2BcPHASdG/tSjFnh4gv
	 aIofpcrtCAX9TFTKVnqBhzSEM3kgOkjfOoRrimL5IJKJe1zonJ/Gf0q7IqbwQhvZZE
	 k1h/gbfNK7A6/QXJUhPWvoOfjT3B8YPG2sI/KzS9jqNwltzdVQHi2jrllaMccfmfuD
	 hQolbP4kVAUcA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1CA8C3805D97;
	Thu,  3 Dec 2026 16:42:12 +0000 (UTC)
From: gruberm via Bugspray Bot <bugbot@kernel.org>
Date: Thu, 03 Dec 2026 16:42:00 +0000
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
To: linux-mmc@vger.kernel.org, ulfh@kernel.org
Message-ID: <20261203-b204161c7-570341b0c3af@bugzilla.kernel.org>
In-Reply-To: <20261203-b204161c0-f8ada5b0e9d8@bugzilla.kernel.org>
References: <20261203-b204161c0-f8ada5b0e9d8@bugzilla.kernel.org>
Subject: Re: sdhci: Lenovo GL9750 SD Host Controller  - low speed, a lot of
 messages in dmesg
X-Bugzilla-Product: Drivers
X-Bugzilla-Component: MMC/SD
X-Mailer: bugspray 0.1-dev

gruberm writes via Kernel.org Bugzilla:

Slightly OT:
could someone with a GL9750 based card reader test their device for data writing integrity on a recent kernel?
I'm on kernel 6.1.62 using the integrated GL9750 of a Lenovo Ideapad 5 Pro.
I tested 4 different SD cards:

1. cp some_ubuntu.iso /path/to/sdcard/1.iso
   cp some_ubuntu.iso /path/to/sdcard/2.iso
   cp some_ubuntu.iso /path/to/sdcard/3.iso

2. sha256sum some_ubuntu.iso && sha256sum /path/to/sdcard/*.iso

3. No matching checksum, the copies on the SD cards all differ.

When I run Windows 11 on the laptop, the GL9750 writes files with correct checksums to the cards, so I assume it's a bug and not a hardware issue.
I verified the SD cards also with an external SD card reader on a second computer, they're OK.

View: https://bugzilla.kernel.org/show_bug.cgi?id=204161#c7
You can reply to this message to join the discussion.
-- 
Deet-doot-dot, I am a bot.
Kernel.org Bugzilla (bugspray 0.1-dev)

