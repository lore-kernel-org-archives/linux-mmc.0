Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796037166;
	b=1Bw8KyHtACQpYoRvRfEbxOoN8/s9ha6uNkcJQFxXXgdCs7q76vFcdb5u11oQ5U5UqMPj
	 X0wtKaRla7qEJqRNSa1z+FOmjmg2jFhcrYxYSEwodmpKIZWHJ9Yal1/A0BT8xObBbo3IP
	 UcZV2essAM8xgZErL3yuuCIH8PyQrsNBwfTP0GP2ZNn1f/CO7iGicJtxr4a+FOfCVMBuf
	 O7Kuzkq5eQLn4PJ+WlQJx7N2QaKsCyd5jU5Scx7XS1M+Fp8HGMx0ceyeS64vsWxOwMpa4
	 bTc7gqkyoN/ZZ4CeRDh3WwJckh1Ys6bjmCwODUJQQ/LdNhtr/hcVWeaSrw506CzabmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796037166;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Mime-Version:Subject:From:In-Reply-To:Date:Cc:
	 Content-Transfer-Encoding:Message-Id:References:To:X-Mailer;
	bh=+u4ca99rF9xfyluq7A9fgLidTONUYg6HyaIP5S4qJ9k=;
	b=xOigYPuF9gkDEX7vQP5SqO1MP3SBwNcbKCLee2D0eoQv9F+sscwqFLHCfbfqsOzMsK6i
	 CEzO0DLcSERCo32K3G+1zB8ts0pZ8dpeTMWK/Za+V8vMMnq4wTtH/ii4oSVk8SkSjpK0q
	 /8RdoyTGFZU9lM+nosQSlIkBZ0hQNyFt8uxcFDGdH4XKHgbszKZQ05EZ22x5jftAC5X30
	 fpChIeXBJ5StDOpYQBS6MQlxBCttZI+PKgCB7XCmAzVyDiykIY/+HtxCiOlPGYx44dEE6
	 lkHloy8dPFPBWbqKuaRXG67C4M7CJTy69nr3jscCAq13mcQfBqnhzX9D6C+R4aHrj6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mzW7FG29;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A70F606A320
	for <linux-mmc@vger.kernel.org>; Mon, 30 Nov 2026 11:12:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A70F606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mzW7FG29
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-49412eb1474so6875551f8f.3
        for <linux-mmc@vger.kernel.org>; Mon, 30 Nov 2026 03:12:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796037165; x=1796641965; darn=vger.kernel.org;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+u4ca99rF9xfyluq7A9fgLidTONUYg6HyaIP5S4qJ9k=;
        b=mzW7FG29KT2XKpsrt/wVPQ96WZKjV4zjBCOHv+w0WVnTm3H+h2cDd0pEpbGrh1PdX6
         ncNghyzDTKdReltJcN0EFilg35LTKECcLF5J6KtYBEuBlMg9i1g3e/ya47JmSPn2kVWr
         qDUX1ejyIe66DR4S3bR4RQYx21rSRmwSS4nxxaPrmV+8vC+wUi+Q2wRmaBhEi15sp3nJ
         385In6Wjd4OE2BzexdChFeKXZCGnuFPOEfMfGscV8qYs6Jo/s1nPEHpmvRR22yTinPIq
         9zs4vpbXR4VUAnS8O78zUvZ8E92dU3GpflGEFEXkzerU+IqZ05g//7jdapfuQc34oa4Y
         3h8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796037165; x=1796641965;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+u4ca99rF9xfyluq7A9fgLidTONUYg6HyaIP5S4qJ9k=;
        b=RPmn/xu5iHK6iJ2D1Ujb18ZJFwJmzXp438mBk8a6yKvdB7RspBRgZVp41x+rexbnit
         p1BgIsAB68I9hu3VevntV9M2tK0znwRY8juATr0/JR7kLMpLnkqRGFMvYngXI4GgooyN
         Zn0HaEo5xEiW8wVPuUdAtYICE0yVzpt1adCnZk2AySDj8didblwN03z+RkyqJECQK+Vd
         yvJiOw5OL4TgDYluVRwd0eBfazFcVQOSCjpAhMY5SVEUXLk8SLokkCmgnY/CRu6pOHlE
         tvB+Q6/tGemkunVzXVINd7Aoo/aqnVAEm3LnztYWtk5B0c8Y1Q6rTwexBp8Lmt6iHabU
         DE9A==
X-Forwarded-Encrypted: i=1; AL+hErEyhcpWQGofjtl7oje4FCm1B0F/iuJwYvhB4Zb4EEX55PL6JKfiYboK6L+VkMLIkHOyfJYUoMkmIRc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Z4cZ3q+dbj9GgFUxOZoXQuiBLhbiXPtaCrtkUwGsnkLjF3p/C
	/vEtI6iqvz1erToEulNhNNcTS65yDI3tM85OEJpz1/ahbKSsSb1C11A=
X-Gm-Gg: AZFdTZfyr/tDU6qc+ovSem8FgK2+GkpeWXAwEph+AKese2Ol2qlf0w90FDnVY6qfEez
	NgIln6aeVh7ekQabKk3bYuNMg5P1lXM5GRzC+wQ+6pMWV3yX559C1AeH9vWSmZfPixPTWxxQM9z
	jqOZoz1SjRRHrtMbEPVlm+R8HKLUAJU1y5oh1x0cXR7Zglg8EUsrZIjodV9CNORWVc2+OjZyyN+
	jGtbrDCgsFFfbCxlSu6Sg34BQ3ipsu8LceJwE1+AwBOvuu/i3FFppa9QpuWsWJriCG5OD+gF0Ul
	t+Ogup7RmjuKDaiNyFZ9FWCD+11pnuacYFs5XLZjYnIflExBUDeCMPjjy+wfx6dJFnQAtrkW35b
	ClB+1zHDddvXrjTz+nucS0LV7SfnHHqx5EUYoDTeUpQbCFzJyTbcXfT82wqzYeOPJQY7eo+Ix01
	4efMiEYUXiDxMf7NoiI04DPINn4cxKvWrw9V5++ZpEAG7dar/lBV28qCNwmRyWphIIaX5LP11TJ
	/njc+BC86I5AUgIoDB3xUPcTQ3utqysjXE6iEAav7wDjAUAWwc6eIbhYjXfzzL6ook/3NOpc1N5
	s4E1HXCyF5PsfvrkTXXEm9JXQ8ZqMA2qOqd5PdS1r5ZuHjaIVbqi1piisgq5Sj72BQ8+JYke/RK
	mBO/3SA==
X-Received: by 2002:a05:600c:638f:b0:4bb:6752:8400 with SMTP id 5b1f17b1804b1-4bb8881a2bbmr614522255e9.17.1796037164772;
        Mon, 30 Nov 2026 03:12:44 -0800 (PST)
Received: from smtpclient.apple ([151.35.252.201])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6c61e53asm70131340f8f.59.2026.11.30.03.12.43
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 30 Nov 2026 03:12:44 -0800 (PST)
Content-Type: text/plain;
	charset=us-ascii
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH 1/4] mmc: dw_mmc: add central watchdog and convert CTO
 onto it
From: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
In-Reply-To: <bf549398-4d4b-4944-8cb5-8f62c9939c85@linux.dev>
Date: Mon, 30 Nov 2026 12:12:32 +0100
Cc: Lee Jones <lee@kernel.org>,
 Shawn Lin <shawn.lin@rock-chips.com>,
 Ulf Hansson <ulfh@kernel.org>,
 Jaehoon Chung <jh80.chung@samsung.com>,
 Marek Szyprowski <m.szyprowski@samsung.com>,
 linux-mmc@vger.kernel.org,
 linux-rockchip@lists.infradead.org,
 linux-kernel@vger.kernel.org,
 Sebastian Reichel <sebastian.reichel@collabora.com>
Content-Transfer-Encoding: 7bit
Message-Id: <A31CE74C-6AD3-4884-B0BB-F1D7726B283E@gmail.com>
References: <1787817486-137277-1-git-send-email-shawn.lin@rock-chips.com>
 <1787817486-137277-2-git-send-email-shawn.lin@rock-chips.com>
 <awRdY6Xw5scc5V7-@venus> <5b7318ff-b41e-45f6-8127-d42eab0dcb67@linux.dev>
 <80B31457-E1F0-4FED-B0A6-AF331889D274@gmail.com>
 <bf549398-4d4b-4944-8cb5-8f62c9939c85@linux.dev>
To: Shawn Lin <shawn.lin@linux.dev>
X-Mailer: Apple Mail (2.3901.200.71.1.16)

Hi Shawn,

> The CRC error case may come from the abort command which didn't
> disarm the watchdog. Could you help test the patch below:
> 
> https://lore.kernel.org/linux-mmc/20261123191703.179283-12-lee@kernel.org/

Tested on the ROCK 5B+: plain v7.4-rc4 against v7.4-rc4 plus that
patch, five boots each, alternating.

 v7.4-rc4           "Data timeout, state 3" once in 5 of 5 boots
 v7.4-rc4 + patch   "Data timeout, state 3" once in 5 of 5 boots

Tuning succeeded in all ten (phase 59, 69 or 70), 36 to 70 ms after
the switch to 198 MHz. The warning comes 0.4 to 2.5 ms before the
"Successfully tuned" line, and there were no other mmc messages. So
the patch does not change this warning here.

The message points the same way in all ten boots. dw_mmc prints "Data
timeout" only when the data events are the ones being watched, and
state 3 is STATE_DATA_BUSY, so the request is still open and waiting
for data-over. That is a different case from a watch left armed after
the request has ended, and it matches the one boot I traced earlier.

Francesco
