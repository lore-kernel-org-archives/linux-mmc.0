Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796588108;
	b=MKTqIYguByHYUZidpxkCs0eFMYbfKKjAEaP5cgdiIWQpkkjPtEFsr8J6NeP84CN9OgsV
	 GX2vnCfPP+toSz7+F4WuAdVfm+UmAX74qTLWGt5qly3hc45c+h4lMjYZW3GXtFWBwh7SC
	 ZEvSYqxM2d4fLSCpdAmFJDD+ddtL+ddZ1/mp3t2F0R0YbUJagF+K7C6U3Hzwl9nec07dZ
	 4tQzC0KH8qBg4bvcneKm0Idk+LFF78uPWo3k19Duc1tP4nTpXjYVXKUo6tC1kDIZ8sVLv
	 3vQQ8V67+TztN+o5LieYGTWrv3Folda0zLOxFiCWLuD8cxiq1mJmNT9zb4Ci13O+aKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796588108;
	h=Received:DKIM-Signature:Received:From:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:To:Message-ID:In-Reply-To:References:
	 Subject:X-Bugzilla-Product:X-Bugzilla-Component:X-Mailer;
	bh=qZp+ByhZQuinhYtEhCrJJLBLlwBoJFRvTzBio1jR2w8=;
	b=lwSU3U5ukcYi45utrx6aqZCn/hYWF6iK4vjsFYKBQJlO2e/pZo4qt5f1bstffu+OUST6
	 takDa4dzkj26H9YYjPvFVSwXfHSTQgY9J/iLo86rEYo1ILu/e1PoCFg52S8QCLyrHTgnr
	 EsZcis0qLrnVXikeWaPrUTUoqdtSTw9mgKOdxXlno0im0Mtm7/yBLqmjapxLeKoMk8Q/r
	 FCVDsVYKGRjiMiHWFH3yHhL8+tN7gY8jSBUlhVx/gtaNSWXwnjn6JZ7x5xF782q4Bn+on
	 1ZICDXirTXHeWFC4g3DDQEBBzRK/g3XTCVBKOtemDj4s3wQIq7arBBACp3YOHUMfXcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JHSJqWnY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED250606A336
	for <linux-mmc@vger.kernel.org>; Sun,  6 Dec 2026 20:15:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JHSJqWnY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 892131F00A11;
	Sun,  6 Dec 2026 20:15:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796588107;
	bh=qZp+ByhZQuinhYtEhCrJJLBLlwBoJFRvTzBio1jR2w8=;
	h=From:Date:To:In-Reply-To:References:Subject;
	b=JHSJqWnY7LyITjoJk7NM71KCueeq70OE3RRGGmd6cj39YXLqBG6TZnwVctLjQQf1p
	 VwmHOrg0OV5eHBRsgYw3IJxprpOI+ZECnmz+CSVkT9Bx8sP3lHSu97klMmaYrPMWN0
	 fyZ4gimM5nVvw52KLY/fAmQU8b5vWbr2bUp0C5QfiH4CNw9vLTRZtbhfV6SL1H58Rm
	 4I0Wu8FiX3aU7K8d1pzZSMg9bQb/kym2YsmKFn38TIJvv1NNPJY6HJNK4dNyzArWSr
	 k8Rr4J12HYwleQqSOkEqvq4houhp+V7Y0kjS5b+vEBvKh6cUE2LE1OZp2A8zleOJ3J
	 85Ys8EqLue7SQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 5C5493808236;
	Sun,  6 Dec 2026 20:15:07 +0000 (UTC)
From: m via Bugspray Bot <bugbot@kernel.org>
Date: Sun, 06 Dec 2026 20:15:15 +0000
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
Message-ID: <20261206-b204161c12-c2d13c09d09f@bugzilla.kernel.org>
In-Reply-To: <20261203-b204161c0-f8ada5b0e9d8@bugzilla.kernel.org>
References: <20261203-b204161c0-f8ada5b0e9d8@bugzilla.kernel.org>
Subject: Re: sdhci: Lenovo GL9750 SD Host Controller  - low speed, a lot of
 messages in dmesg
X-Bugzilla-Product: Drivers
X-Bugzilla-Component: MMC/SD
X-Mailer: bugspray 0.1-dev

m writes via Kernel.org Bugzilla:

One maybe important addition: 

Removing and reloading the driver with the debug_quirks2=0x4 setting, effectively throttling the link to 50 MHz, only yielding 20 MB/s, seems to fix the issue for me. 

modprobe -r sdhci_pci sdhci
modprobe sdhci debug_quirks2=0x4
modprobe sdhci_pci

View: https://bugzilla.kernel.org/show_bug.cgi?id=204161#c12
You can reply to this message to join the discussion.
-- 
Deet-doot-dot, I am a bot.
Kernel.org Bugzilla (bugspray 0.1-dev)

