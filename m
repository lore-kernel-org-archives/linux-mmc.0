Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796617204;
	b=sdl7CQwLOxQwxeZr3HJox75S3IU/8CdRTwUEgyt5/zYcf9RlygUksrMGr/6zNN1U9i1g
	 Dk2ssz3+kXn32utgmfjPp5P+OiU7sAfcjtS8q+3jwvpZvV0cMVzqbAiDZj5vdzm5PJQg9
	 rRwdV0OzFXqVKgmeGWCH+V5RkheWwoZPPX91CQoU+KmKk+Elpw/Ck2ATonnmH5PDIGF+G
	 ycEOXZZZ1/mXUh0RAhXzUvql4aZbj8jWghVIgh95P0YsZGi7wJt1f/FRCQ74uzBWeMQgj
	 uS12YrgMYU7sQ1MTBQVS127utQSlIk/XJ6IhAXmTh5hdhladgmbgJcYLRfR6aZvhxfA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796617204;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Lowq2ydAn0mNMTavXrn4DmKTMakwFLhsXcwfBqXOKgM=;
	b=NPNQPE/n/0dIqfYcU2wxkzoGESXAg3+9qRV3UAR4ZSSxE0aNo3pPqLoKhYh5HHpP4kUI
	 vm+wHysj14quz5UqrhfqLgYcpcyfEbMpF7bRxK5HOGIcciulxXJ6mcAXX1Yzp5b2YVlBv
	 URZUnV1XqWv8x+I+P65+1HUXcAVS7u0bWeDt2VR8rQdqjT302iMcfMXwssXWtKbq2KJ+J
	 DacCe5jtZevGQfNvZw3CTzqRMgWJKHRAlLoKMI2SDqZ/SwATL8/K7xkAUPJuyILJjXfKx
	 HYboFBtg0KkDVCNDY2pKhP0NI3OEu8lNN2JpBNCWHMYNwoHDUQt/SUVSu3/31USZDGw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=adWeyLxm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.49
Received: from mail-yx1-f49.google.com (mail-yx1-f49.google.com [74.125.224.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE31A606A31F
	for <linux-mmc@vger.kernel.org>; Mon,  7 Dec 2026 04:20:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE31A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=adWeyLxm
Received: by mail-yx1-f49.google.com with SMTP id 956f58d0204a3-67921b515a7so2547973d50.2
        for <linux-mmc@vger.kernel.org>; Sun, 06 Dec 2026 20:20:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796617203; cv=none;
        d=google.com; s=arc-20260327;
        b=DPy0O9l4CkCI3hasReQofDF8TcCT7OPTbi0pcF09pjt+YKNfDIXv04AiH8WpXjMbTM
         0cTgnuY0ZdxdIp07nM2I2ccfvCJy46UOwKgQzzEULxcDStjDlUvz6gjz5aJdsFekFl+c
         CWJDg0bLpL4B26bvKn5UHgKdBIXFCgk+j86cyOih7uWlkweHtPXObIPYu/EXGSB4ibXg
         56/CY0uLB0hn9fFjdvnh1SYrxgWFUJn16h1XakCILZ7LjROT0slHfsNTfoleLeVE4ndq
         +qmGPeNQJw2i8PzbbYHxyg27LxQ92oYdIILLarFrm7lPoNTbCrkVs16PCGFTdWgGPbCc
         PyRQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Lowq2ydAn0mNMTavXrn4DmKTMakwFLhsXcwfBqXOKgM=;
        fh=NiRnvF7zQu2fnba8gbe9fyV1R0SQ9VvSaJHC0KLEJBg=;
        b=RMPC43+YK1XLJYbieFOxmBcszufh77gU955s8m4qtnUG2YxEzg2MwZqiu/L447tRUe
         9pUGq9iO33UsQtBy6L4OAhTUtC6eJstREpykl4k3yJAfuLrHTIs+ZKmwY8WhPHud6f2N
         4J6lhhy6J+ebnq5pTvEQGwFABZMyRr5sl/Cz8Zs86/RO7CMMKoTay8IZv+0N29ZvWrdG
         sC5BHBS0CTRKD8DNsyKXOZoZVnv0mB7AD/aT70DkF2Zy/x32tMGtOGNOHcVxbwY30jry
         Rt8BBNI1n729/YSqwB0hMPgmgfeuPVnuuMs5j6XtZPjslM6hWan1pyy6Z628HxMFg/JS
         l6Xw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796617203; x=1797222003; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Lowq2ydAn0mNMTavXrn4DmKTMakwFLhsXcwfBqXOKgM=;
        b=adWeyLxmTA6nnHHCe1T9vuFJVWeB1orkQmIhr6zkc7gnjMCTguc1phJdgzTwm0oq+4
         TkdW0Ark2ZjyiQxrg3gF5WdJBCNZwW9jqZEAL6YzwFMaHwPtbsgqX3BPxGvHBvwKAvJC
         scVN4eebZkQ71Xp+qYAO5ppKnr24eZvNhBATQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796617203; x=1797222003;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Lowq2ydAn0mNMTavXrn4DmKTMakwFLhsXcwfBqXOKgM=;
        b=h99sdv2BjOupQGtCyM0tAxIwryF+7CK1vCgFqO3XHf3Fa84swzCtRj0lq/4Ekf5UnS
         iGqO0QNasjtt7YzU3gTMELO4kGoOQk05hiM/I1WJQoPYxUuhUHkNSfDenGJCzR2Z6VNF
         8sscz4FVtGNCUO/pi+zfK2NNTvUwyuFu433w7sfCMCSh2tRX/QbLOtqkM4/TZmvY4MmP
         6ZYtdlaDaU3Zv0rV/8soIfkvVAQhSdhLy43cibRHJJKaRJQKYABn7UAfpKg1VwBQiPyr
         L7+9Ic/QpksBWlc+7y4Q/kyXjKWgiy1y10O8YnmZcS7Aev4h6hjTBra+++p/PNZWVPrn
         89lw==
X-Forwarded-Encrypted: i=1; AL+hErFU/Mc3bgWxohlOaJmbnJz5RzERaHSkmKWHHB+xWPLLIf9uRG0741BceoKhfMMz1mtQnqxI09utnYQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uG+LP7w3+bN/xRYlaSa+Lhe4vCqPZoED0EKRQ+qaaijs6NotQ4x
	AYkqH0g8Tm7Gfr3ALPWHvIuq/xVsjq2yT6yYzV8ESgT8ASBHxvtB0aXu8RFsZlCNyFedVVYuBBC
	qjoWxobk8LXV6EKwKcAF1k78MwaOzzLh28iU4dP2u
X-Gm-Gg: AZFdTZetXEPDX814RHWIFEYBR220nSN8BVxnRjvLTqI7CcSi5vnlrQydFaSRFx7TFNC
	Y5tUC6UD79B6MqCkwgvvV25UKNYxQdMTf+ACX6uOrNk9Cil2x4+eqzG5SWD+7yy/G9PYtyZQfhp
	krHxKnECL9uCb2XlHGQlrB01/mABesrFvsaq2lshGElUTEWn1TTSdPOb5GSNmwt2L1sVyndKa2H
	ZzYLEwD6opfalxiQk+a0DY/VgBbkhhPVDYyL/OxYU5QDey4sM/fMd+ly43ZlVjgpGniwmWzAsae
	mD5u/DP9+G3ZH9NNNHUGZY2KKaMbhlkibKrU3XfWVmfWFmjciJ0VlFdqn5rXx0RdkO6HZN/SABe
	rzzUQaznVCEMgeMPrbbbciYlYBaakolxPwA5b
X-Received: by 2002:a05:690e:438c:b0:67b:e219:e623 with SMTP id
 956f58d0204a3-67f72480847mr2824566d50.104.1796617202798; Sun, 06 Dec 2026
 20:20:02 -0800 (PST)
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201-cqe-recovery-fix-v1-0-404b8d26fdcc@chromium.org>
 <20261201-cqe-recovery-fix-v1-2-404b8d26fdcc@chromium.org> <eae1e3b9-ae05-42d0-b42a-030a6d9242d9@intel.com>
In-Reply-To: <eae1e3b9-ae05-42d0-b42a-030a6d9242d9@intel.com>
From: Athira Palliprath <palliprath@chromium.org>
Date: Mon, 7 Dec 2026 09:49:51 +0530
X-Gm-Features: Aa3M54q0VmDTsCai1HsY5GJlUYz6_NFLgTw8jLVtirCnwrLxtsDEv8aCrzDFV-g
Message-ID: <CAMdUbCMY3cLikNL02wfYaYP0VRH1OgchoF1ky_3HUXyPmqwB8A@mail.gmail.com>
Subject: Re: [PATCH 2/2] mmc: cqe: Reset card on finish halt/clear failure and
 before final retry
To: Adrian Hunter <adrian.hunter@intel.com>
Cc: Asutosh Das <quic_asutoshd@quicinc.com>, Ritesh Harjani <ritesh.list@gmail.com>, 
	Ulf Hansson <ulfh@kernel.org>, linux-mmc@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Adrian,

Thanks for the detailed review =E2=80=94 all of your suggestions make sense=
:
- I'll split this into two separate patches (cqe_recovery_finish() error
  propagation, and resetting the card before the final CQE retry).
- Drop the unnecessary pre-clear of the reset flag before mmc_cqe_recovery(=
).
- Rename `ret` to `finish_err` and use `return err ?: finish_err;` in
  mmc_cqe_recovery().
- Rename `cqe_recovery_reset` to `cqe_reset_needed`.
- Keep local declarations in descending line-length order in
  cqhci_recovery_finish().

I'll follow up with a 3-patch v2 once we align on patch 1.

Best regards,
Athira
