Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316150;
	b=25WTOpSfD5C5iJP0yAgBWuipC0+1AJJJQTgZH8Pz4kpQ3qJ5BSUbNvquJUbOHYUMzWq2
	 hkq91D2ATvEViO1+YXOmJkrlrxV1ubI/2+k/evgjwJuarWiLWHAewcpoNzwp9ctqskWaN
	 kU78YITIqXnb3mrZJfYBjPQjmmE8QyZVbSkC/CCi9S+eQekVZk/u0hmopuR4OXch/U2q+
	 PvoD5wph+bbjGhG/O0UavkRSs3TD84wGsAQF8LtC2i0b4CigpARGoMmtVS7XOnq0hqNy5
	 PF9RybfvJ00dFg3AAmNAixfZsahrWVSWZEq7iJd3lX4j339o+tcmG9gYOr2bUdK3ENg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316150;
	h=Received:DKIM-Signature:Received:From:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:To:Message-ID:In-Reply-To:References:
	 Subject:X-Bugzilla-Product:X-Bugzilla-Component:X-Mailer;
	bh=00/+aMR+LMOB1cPGs0MuPuAspxtMpN6EJUORu0j/L2o=;
	b=YrOeMwnDRpTQNM8vO2mLG2qD2GDdJ2vALH6uaNBZ7tBM51VlAbh0V5S9aC3DWictIsy0
	 HfmR21rOm+hDbJqtfoXG5tJIsaEThpkmvYiJBvkq4qopzUZLdVFRSQfHeDdjFu2uBPF0y
	 /EESYlqCVNBZN0JQ6k/VuWfT4gKvtPLoB93m1bNP8u8CcAsMze5moxFp/YCE3BgkcWyjW
	 VIs9z4DoE75h9DLXPgoYdKZWA4keeWRAZfgNdM8nlLi81D+1fz+q1M0LRgfigLXM0czgv
	 BKkmVnizxrd+giCAlHdJZs/KsYMRbHwYPcQGnW8xIcNis+49E0g9pOsfF+nOd7vcSWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="JNblT/7e";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10CF2606A330
	for <linux-mmc@vger.kernel.org>; Thu,  3 Dec 2026 16:42:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JNblT/7e
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E180A1F000C1;
	Thu,  3 Dec 2026 16:42:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796316149;
	bh=00/+aMR+LMOB1cPGs0MuPuAspxtMpN6EJUORu0j/L2o=;
	h=From:Date:To:In-Reply-To:References:Subject;
	b=JNblT/7eL6ENyU0cVTIsyhBlEfnLvOsP6Mfy6ruhp/fNYbnTLsctUiQ5wHxZ4O82T
	 JPLG42wBRvmCGXamCj51EJLKarp5N7nZ32od3GGohXqIsV8amJ8ALCTJK8CN8pISNz
	 CRb/j/ntDGydWglTYERP2fcj9101R2BMnFq0s2gMp1fPuenMQjLkf34/0B1o0L3vKA
	 KVOYLmzHs9hmy+FXCmhdT1v3wn0d+/eM38+aUYasRQNmmzCxQcZM1Ex+tJ1tNfiKae
	 5s3ri9GeLaN3DytfbTjZyHJhlCNt6JaXCo81EfXvF87cCBkx6w3tpJNSkn66MtBT53
	 uBaHh6tJkV+2g==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3C4D3805D97;
	Thu,  3 Dec 2026 16:42:29 +0000 (UTC)
From: QwertyChouskie via Bugspray Bot <bugbot@kernel.org>
Date: Thu, 03 Dec 2026 16:42:24 +0000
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
Message-ID: <20261203-b221781c1-d0c8ff40c825@bugzilla.kernel.org>
In-Reply-To: <20261203-b221781c0-ce6231a8450c@bugzilla.kernel.org>
References: <20261203-b221781c0-ce6231a8450c@bugzilla.kernel.org>
Subject: Re: mmc_ops.c: Excessive tuning timeout causes significant boot
 slowdown
X-Bugzilla-Product: Drivers
X-Bugzilla-Component: MMC/SD
X-Mailer: bugspray 0.1-dev

QwertyChouskie added an attachment on Kernel.org Bugzilla:

Created attachment 310496
Boot log after changing timeout to a reasonably small value

File: post-fix.log (text/plain)
Size: 66.11 KiB
Link: https://bugzilla.kernel.org/attachment.cgi?id=310496
---
Boot log after changing timeout to a reasonably small value

You can reply to this message to join the discussion.
-- 
Deet-doot-dot, I am a bot.
Kernel.org Bugzilla (bugspray 0.1-dev)

