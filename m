Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316127;
	b=XlvNoD53rf9LXjZ1+WeOWZorGEMd/MOpi+KfKMxICarzp/TY3e1IvygAvv4bwxk+EvTa
	 hTE0q8WuAupRT+ohTA+dwRgDzrkwOvJBhyuhT2DRBcztbMHlZKAVv9yF5eT548LkB0WiN
	 Tuc5PqLZUAvoMkrbWs2GTBzo1ZZDUByeyx2P/oOodJu2Z4JmvfaKKFdfKHxkk94f5xy6D
	 VtOEu3oV5WzWf6lEIcG15fIYo9bcNyvwJtn7TbwbxP6eDYFh5zW1uNMP/fyVr2r6kaYfH
	 3uMV1r2NRrlnm8uAexM2jC/B/dRrUokorO0eemTJpsH6uWRvx/PyUnsvsYlmrLnGFog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316127;
	h=Received:DKIM-Signature:Received:From:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:To:Message-ID:In-Reply-To:References:
	 Subject:X-Bugzilla-Product:X-Bugzilla-Component:X-Mailer;
	bh=KVNbf5DgNhZfztETaVYdauY+vSLvmR2OIRAXmjEtsIQ=;
	b=RM0ge58vP0m0xFL/7NIZQ79iaNbQGe86mHE+TsvemWzTWuFVjo8V0R7qSyzjjCQ5sAIZ
	 Rd9DhRVrSMjKN6h12v6KSrwboklMKgkkg7KohLI18lwqz5zMlI+P5VgXNdFrxTCT9fWH/
	 81g+lz+bmo6SEIU7BkXmHbMRXnxyJm3yz6glxMyWfkHHHwJCUzOaS76mCiQLpVvUWq+yb
	 KN7ZPEqdf+wSoC7BT6y4xzmKzJo/6fw62tk0CVrIPL3mhczCeR/6JMtnSZZaRjfjP+1bU
	 dTXFyVpwrfegFgy5ihWKaZ8TYiCka0ZPs6j972dpNc7u5XouB7g8XoYY1loCvu2qDng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZnnjSi3N;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5985606A32F
	for <linux-mmc@vger.kernel.org>; Thu,  3 Dec 2026 16:42:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZnnjSi3N
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A16E21F00898;
	Thu,  3 Dec 2026 16:42:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796316127;
	bh=KVNbf5DgNhZfztETaVYdauY+vSLvmR2OIRAXmjEtsIQ=;
	h=From:Date:To:In-Reply-To:References:Subject;
	b=ZnnjSi3NsgV3sFivxNuA0BIU95i399uIjFw450Tr9AR6OSb/PfDvRJnjy+V6KdXBJ
	 DLEmhcMZXLJlVP0UhdFh0NevAKmSVqzKJk7znFjcD9sgovIP/ABpRznEPm0qMd78jG
	 7p75rxAKVQyQUllik2834FDAUvfq9H8O9tce+OhbY9rHYuxhEUlSlrRrI4hkSVlu+p
	 4ewbCK8i1GAikYGpR25cszieU2K9S3FtiQYRNh3IReZZ3oft/MxAHF6fygRmJKM5UH
	 LPtQdDkCeDdRaNQP4HHFAKfQ5Ijlm1IK0ogalZJBL6pLimggvqzrlrGVZ8zYbwGjiP
	 wFyzV3hoZSpWw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96C4D3805D97;
	Thu,  3 Dec 2026 16:42:07 +0000 (UTC)
From: Christoph Hoopmann via Bugspray Bot <bugbot@kernel.org>
Date: Thu, 03 Dec 2026 16:41:58 +0000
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
Message-ID: <20261203-b204161c5-c67f9f641ce4@bugzilla.kernel.org>
In-Reply-To: <20261203-b204161c0-f8ada5b0e9d8@bugzilla.kernel.org>
References: <20261203-b204161c0-f8ada5b0e9d8@bugzilla.kernel.org>
Subject: Re: sdhci: Lenovo GL9750 SD Host Controller  - low speed, a lot of
 messages in dmesg
X-Bugzilla-Product: Drivers
X-Bugzilla-Component: MMC/SD
X-Mailer: bugspray 0.1-dev

Christoph Hoopmann writes via Kernel.org Bugzilla:

Still broken in 5.3.11-arch1-1

View: https://bugzilla.kernel.org/show_bug.cgi?id=204161#c5
You can reply to this message to join the discussion.
-- 
Deet-doot-dot, I am a bot.
Kernel.org Bugzilla (bugspray 0.1-dev)

