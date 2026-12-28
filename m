Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798458107;
	b=Fw1srSDp0aVxhgbWlxSRd49QXeP/xavG6QocwwVgFwaH4gMlo1J14pT9pUO6K47EBrnR
	 I3Lick40fV218mwjONMUBaMfUfUXD9cEsc0bXGJK7rDT3H9yJ0CUtP07XzWSO6a6/QjA8
	 5czoKcCQsxhY0siV9C4l6839gSm+MoSq3i8lNH4C7HGXfoygvdmL1Dn41YmjgFwDpvE4Z
	 VdRkRbNoUHOk1Le7QlBPxHGN5uoIycKskB2MFjmS3qJM+b0kwzluFhF/hC5z2OfOupsPb
	 PlNRBj4uZDtDosKN/SCmxj+OCTFTwfcWNXqkylZkGl+3E81bINRWUl4u6fFkLboa91g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798458107;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ntg06mxSvH3/gsnZco+blvt+8mlzggCmYYuTPnZ/nWk=;
	b=CY1gGxPllh3Kt7dAz2H7ybCBeQE6unbfNN9MfJJTJGlbbK1hKj+QK5VNCK5lky+d4iYI
	 gY2iMACbdSpLKMMLEzu/AaBWbIOAjT/KRg0iJPFra0Jos8AIFjklrhDEM+3khsWwMRVK1
	 YGX/1NHG+o8MwWA3duFKiKZ+PQtMC0WA+uIpA+pmNq1wWhi271T+9CjlKkwpN4XOjQQp/
	 i6wEMhbbooL29gzv1Gb/+aPvAt2maltkMURBElxvFpb+ejhEF93IMgblfNLJjTN5DjeeA
	 eTY0njtF+VksGtlgpJNNt+z2hOQ0VpsqwwPIq9vjltpZKemo6Xb0sh4ATu0wQtzSvQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="q/zlddhc";
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1EAF606A683
	for <linux-mmc@vger.kernel.org>; Mon, 28 Dec 2026 11:41:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1EAF606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q/zlddhc
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1cd844d8719so966187c88.1
        for <linux-mmc@vger.kernel.org>; Mon, 28 Dec 2026 03:41:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798458106; x=1799062906; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ntg06mxSvH3/gsnZco+blvt+8mlzggCmYYuTPnZ/nWk=;
        b=q/zlddhcHYaHzOiTu40W+Wx9qYX/05uy+QbjvLysc+bXcKa/pyZbJ2STFs85/z7FuT
         gUWoBF9P9mfPqksHUW3qIRoQZVcecErWeg3uu34vFOKz9/vixzKYC9f2zmUtGM+oc+z2
         S3Q7t1LlmbB4mQYZhGxTzhK5eMcrScZHoISLV7tLkhqkAaf++WBKlM8Ew7DWhCbBJOBl
         pJqiD8KxPFzVKr/EN1lBU6lNYx8u1O/hbHbE9o4kTHXUZAbze5+1SF8uXuhNZFmHJbS/
         OU9aFO7jpEQ2psMISh7D+LyYbm+Ydu/zcPOz9Rd9AekTFsG6Cdg5IK+wRuvPUMQjRrYm
         uvfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798458106; x=1799062906;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ntg06mxSvH3/gsnZco+blvt+8mlzggCmYYuTPnZ/nWk=;
        b=cpvZSeTJxYRlJDMPVLWxrHLlSxYstJYOQ8p2/KnJWo7tbhNch/fBfG7lrF95V58qfD
         KC/aKK/DhzzXSd1qKAwDFpHd1HUmdUOYWkQq/cX4JHizuHtusqOT0dQO0jvf9YrKrzxF
         6O2F6azmTbEGMqwpha2uSoCzyvDv5uw3sL2SmeDRHPyhcRVgX57dBQltCkUaaD49EcJc
         q7rBNtMgk7YNBwX3N9GSjnGeH0ab91plHjWhz/Q6W8OmfDa/pIRH1YC2NqD579AbL+DL
         Szy6V1X6mGVTZX9CYIGSNORbvFeT5Ma4U8a+hj6VTPuds/0n/V6oSpix+tI0mpMNWidX
         jLEQ==
X-Forwarded-Encrypted: i=1; AL+hErEPm+dVFOEEwNFM3yaC1+RmHYLJswh8dhI5GlyKn//hyfCxu/OQhrGXylk2smwLwrYnpzrl1MGhr8M=@vger.kernel.org
X-Gm-Message-State: AB4q+uEBlFf24Wf7LsdOiW4Sp/2RQ15u2Y2ZdosVC1NVbGLaMIM1lWJ9
	GF4gw56Rre+9Yydrp2av9i7/CjpvQbQDgULKrBkyqPzmFY+zcf+tlJAZ
X-Gm-Gg: AZFdTZdN47r/WirVH5hyGX/+nZOxt8gHwehze3yZtfmb5w77ixYg2b2saAdrUwXCPA3
	K8OvjvofBWzuVa0+2HwsK0ZtBllgtfqqIcLwJoG/1YfvQqjYQDXxlAMw4U3KANooH9aa4w7kGKu
	GDU+yOQzQumC5NgFrDZhcvn3Jyq8m1Dzv8DJn2X7IyQXqsbcYAFGFOWBbvrgsYOFPdwhbV+sEvE
	mzWUC5we3S9XDS6kkc2rPsknz+d/Md70dQ/R6Cz8RyOCcnQu1CQflU7rvOQ424gi6/oEbjKR0oe
	BcGZFIXrnc1P2bpp+5Q0Ap1t4BByIXc7v4Mkv97HEvM0xkURlkSHvbbKd09LPCvd9ZzKN59vy3+
	xFAoDexEDpu890mYqMqS7aUImPInfPWABcFDwidQ+zFeXmDebkHaOBZdT/RPI5zea2KaDX1JbkK
	q88p4wde19iZpHk15C8FGpGdsSv2ywpBsbgJiqH/HOcUZZnJ2aKKGvrTaQfGATB6nryrk5O+41e
	Dd9sTjEzt0All1Cj0cD40Wd21ofgO9vR1n48MSMp4nunmQuUIf9/OrbdTPL5zcAuk7V/4zGZepY
	f+RuTFP5IrzZ5QrORKsjs10L7dfSHB5iaazEge4C7gb4v50azeYcywYOUTk5WhYxSlN9WPflO37
	mZ58UjPMS7HuEJN1n5xL8eBdcXHAh7rWm1wjysH3tiZBrlfOnpCPrYN66ZRM7y8MdHCRG9+2DN7
	Vo
X-Received: by 2002:a05:7023:c9e2:20b0:1b2:46ca:242e with SMTP id a92af1059eb24-1c9b6883f1amr18600547c88.14.1798458105824;
        Mon, 28 Dec 2026 03:41:45 -0800 (PST)
Received: from akhil ([59.98.25.88])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c8a84sm94277752c88.11.2026.12.28.03.41.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 03:41:45 -0800 (PST)
From: Akhil Arul <akhilarul324@gmail.com>
To: ulfh@kernel.org
Cc: gregkh@linuxfoundation.org,
	arnd@arndb.de,
	linux-mmc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] mmc: alcor: add AU6625 quirks for DMA, UHS and the clock edge
Date: Mon, 28 Dec 2026 17:11:40 +0530
Message-ID: <20261228114140.291086-1-akhilarul324@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261216110458.234251-1-akhilarul324@gmail.com>
References: <20261216110458.234251-1-akhilarul324@gmail.com>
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

Hi Ulf,

A second machine has now been tested. Someone who found my out-of-tree
version of this fix reported it working on an HP Pavilion Gaming
15-dk0xxx, AU6625 with subsystem 103c:85fb (mine is 103c:8742), on
Ubuntu 24.04 with a 6.8 kernel.

The stock driver showed the same symptoms there: "can't disable ASPM;
OS doesn't have ASPM control", then "Timeout waiting for hardware
interrupt" and no mmcblk device. With these quirks applied to the 6.8
sources, plus my local workaround that clears ASPM on the link, an 8 GB
SDHC card was detected as high speed in about a second and its vfat
partition mounted, with no timeouts or CRC errors. They have not
measured throughput or tested hot-unplug.

Their report is public here:
https://gist.github.com/A-Akhil/4524b702782edbf6dcbf8edf1c43e8d3

Thanks,
Akhil Arul
