Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316010;
	b=ncvtHgAX8Yb4mFRWMdexo3ShCLzzoaq9vBT8IFIi0N+KqsUnuSWxaREFOHZCcGmrbLcw
	 5aFHk6jWsy139MM4tcI+BVZnP3+hsAFEowtlujmjQuIM5nuLNmHDoCCRfJmwLO5dAdwkh
	 7VURzeo7I/sj8W+YltvLYW9XIH5oP/vRDNUADaxyCYvcomJms4GJamwlMVAyeczjeP3qa
	 T2+rM6QUOWrpHIM9w6/S7ZrJIPP2zl+mHwF75dZWosL4irvsyNozeVytLW12n3rFaeC/r
	 pRIysnZLB59VZ2ryii0+OAsbm+4nwS3n1iLVeU3Xf2SAoKIk7OThuGeXO6z0Shktqig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316010;
	h=Received:DKIM-Signature:Received:From:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:To:Message-ID:In-Reply-To:References:
	 Subject:X-Bugzilla-Product:X-Bugzilla-Component:X-Mailer;
	bh=7ZHiu+blBFsbm94l+OwwcUtzlool+KuiKKZWwQvciKY=;
	b=UK1roCZTl1PytWeWc/Uc8qeJf1w804oACq5PmdqyQQ2hS5evluuhpTU0sOn96X12YdBf
	 k7FEnoExFctZqL4aZ6FBHK2o4MRKWnBKzn1dXgmnoaS7Hl6CcLPBp5lw9x3B2VrjEW7QE
	 ADmLyH6DbxBYo2LVQq4xyzt/uyYvhf5+R07UitEjgA1lUfWSHa81nAJLlHEnWDyKK2CNK
	 gl9ZhFybW7aSEpSe4WhmparKer5v1uy9pYHSsR81RoVLe3/W8yh0mfzRF/Re4qhvGJwRp
	 c7JL+3/ItG4iGfWd/5vJ8fG1336jUB903eowU4KL9EMuduhBtnHOqTALWHzGJBC9Aig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="UI/vH0Yy";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30F1E606A322
	for <linux-mmc@vger.kernel.org>; Thu,  3 Dec 2026 16:40:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UI/vH0Yy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE9BF1F000C1;
	Thu,  3 Dec 2026 16:40:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796316009;
	bh=7ZHiu+blBFsbm94l+OwwcUtzlool+KuiKKZWwQvciKY=;
	h=From:Date:To:In-Reply-To:References:Subject;
	b=UI/vH0YyBkAuoipOnTDNT/2qvX+9k0WpROw7hZiXzUOpo2oxepKjr04k5JbEEBl9q
	 s4avjuxksaPYlWTOnbaMP8+K/6ofNP8HjuD92xHu+MdWPRwVh2tnXcI94OLlxm6dla
	 HFJJ2VUpQp35HNQmk+r1Wh7DG3TvUD1jW/YNAqj9z5l7KfemrdkzMdPYOp+0J52Vjg
	 S2lcNgiMqZLDulAEn8thPU7Xd7t1yIim3KWNGsYbxiaoaaRjyaqdW/aIQ5obLtsw7+
	 G/QMsbsFPfPVzHCnzZHHovPB2OorOLoF07ekjGeBzJUVhHCymUMGOscH7w2KZb858D
	 MuJNETX6XN3bA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 999B83805D97;
	Thu,  3 Dec 2026 16:40:09 +0000 (UTC)
From: GRbit via Bugspray Bot <bugbot@kernel.org>
Date: Thu, 03 Dec 2026 16:40:12 +0000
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
Message-ID: <20261203-b219284c7-73b08f30e656@bugzilla.kernel.org>
In-Reply-To: <20240918-b219284c0-db72da0a4ac7@bugzilla.kernel.org>
References: <20240918-b219284c0-db72da0a4ac7@bugzilla.kernel.org>
Subject: Re: sdhci_pci module is blocking low power s0ix sleep with GL9767
X-Bugzilla-Product: Drivers
X-Bugzilla-Component: MMC/SD
X-Mailer: bugspray 0.1-dev

GRbit writes via Kernel.org Bugzilla:

Problem persists in many kernel versions. The only way to fix it is to disable Card Reader completely in BIOS. I guess the card reader, or some other part of the board is faulty.
I tried many kernel boot options regarding power management, driver modules, etc., nothing helped. No software workaround was found.

View: https://bugzilla.kernel.org/show_bug.cgi?id=219284#c7
You can reply to this message to join the discussion.
-- 
Deet-doot-dot, I am a bot.
Kernel.org Bugzilla (bugspray 0.1-dev)

