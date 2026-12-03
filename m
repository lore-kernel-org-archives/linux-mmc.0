Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316012;
	b=sSpROWxn5ciDofJ8utYpBZ53aGa25pBLAMwVCxABI9mMQDzIXffxAdHJiQCuQ5LlOgq6
	 dx/mVs1bRtjbleuFMauqMZGJAFUta6jYWKGJE0RELkTwy5kOBVQZytRv3GrgIcQGpLflr
	 jXhvU9hYRjAgWdonHeqtX2m/JVmht2NVHmd1tP0PntJ2mVdbFqgn6kCGgIv8PPrsPX5q3
	 IFXYCBfDABXjREvnLhXN2C9RirWkiKP4J8CBuioXf7wJquYAj2bs89z85FL3gUTCEjOjS
	 KQ6F04X5sLPCeESFhQwHxLxJWornProFqWWLjLgaOhywPuo99uL2JuxlwTKRYslqpvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316012;
	h=Received:DKIM-Signature:Received:From:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:To:Message-ID:In-Reply-To:References:
	 Subject:X-Bugzilla-Product:X-Bugzilla-Component:X-Mailer;
	bh=yxk7cP9vKUUvf1zrofYjwWJuj0ZYc/oXEHga/el8zWY=;
	b=WxscxZMs5mBHsBooaTLVM/nonkxvXozXnmzkBiULgCZC84cmj7GnJ3X7l7lGGiuzIGMc
	 amilWqraCbjl5pp8XXaep7G3N8dze/BHY6HamfhVfasXJFMLrYPe3YxFvWXqcx86Ff+tZ
	 fmmdUc611+CQem22oiiF3xZVT0XiXNMLf89SN3mss16p0vF0qKllcMcgHxvKqPOdkNH7U
	 WHKBj1ErXJTrstbnpSX16gXh9HVp3+Azqn5o0qON+2QvpwQahgh/yK0KeGRTknLJ7CbjE
	 AdXb5naxPhlARh9IXUIomKSSQdIs/mCNj5Qv2hJgZaEQtxyjw0LKDwAlQTHQLIhQiNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="F4XNgx/N";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 480DA606A322
	for <linux-mmc@vger.kernel.org>; Thu,  3 Dec 2026 16:40:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F4XNgx/N
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DF5131F000C1;
	Thu,  3 Dec 2026 16:40:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796316011;
	bh=yxk7cP9vKUUvf1zrofYjwWJuj0ZYc/oXEHga/el8zWY=;
	h=From:Date:To:In-Reply-To:References:Subject;
	b=F4XNgx/NGaAVRFJke9mbFeAUHnOXILaIHfmmTA1403FdPnVGXVXLJX37Rbg1x20Ts
	 ltIMws8wJmLzgiIOZx+iHK12QBnBRyjBXYeTfnoPlg+pEsAGAYjLjqmbs+NUe5/Sab
	 gFmbmWEDdDTE9S2rEKXcwQ62StSx2SoI6/f5K406zLTfqRAZMg5ZaCCRTQDxc9zS3U
	 kDccC8ooX+YPyAF6EwJQEv7XXNIEhOasYw80mW5D+7Agw4G+TlXt8hGrrvxHZ8Ix2g
	 4OJOnL/ekNq1SIcdtDxmJKzgAV9mRinUU6McFe+XbQ3tDRKz7Q2bfXEqMU6WkBchpx
	 w5V07PNYA8PfQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3CC33805D97;
	Thu,  3 Dec 2026 16:40:11 +0000 (UTC)
From: Georg Gottleuber via Bugspray Bot <bugbot@kernel.org>
Date: Thu, 03 Dec 2026 16:40:13 +0000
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
Message-ID: <20261203-b219284c8-8bbc7d610703@bugzilla.kernel.org>
In-Reply-To: <20240918-b219284c0-db72da0a4ac7@bugzilla.kernel.org>
References: <20240918-b219284c0-db72da0a4ac7@bugzilla.kernel.org>
Subject: Re: sdhci_pci module is blocking low power s0ix sleep with GL9767
X-Bugzilla-Product: Drivers
X-Bugzilla-Component: MMC/SD
X-Mailer: bugspray 0.1-dev

Georg Gottleuber writes via Kernel.org Bugzilla:

Hello GRbit, can you please give me more information? What is the exact problem? Which kernel did you test?

I was unable to reproduce the high power consumption in suspend mode with TUXEDO InfinityBook Pro 14 Gen9 Intel, kernel 6.17.0-111019-tuxedo, BIOS N.1.13A14, EC 1.16.00.00.

View: https://bugzilla.kernel.org/show_bug.cgi?id=219284#c8
You can reply to this message to join the discussion.
-- 
Deet-doot-dot, I am a bot.
Kernel.org Bugzilla (bugspray 0.1-dev)

