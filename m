Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796229694;
	b=MSLAJ0iqShRMxYlNW2fayjrQz6dAjKXZHUawOGOAV3QnwB/oMFl9PEPOt0dsHCrZJ5VL
	 //yIthd4SuOKLYAPl7LE14jIOFBZv7w5wX52we1zMKLSgo6nnb9fQ784QspbSJYE0Nq/8
	 VN59Sc2MotXzZCVY8fLimnhVn6qv86iOtw/vNkWU6Qlds4uXlGEv5TIU2VRlh27yv+It/
	 9s0W4tt0Su8/Ond0yYkAo16f80xWHXTUHr21evayP5CV1FCFD2ALlfQ456AdnSPtry/lE
	 wNxQgSi6Kf2hm8SpNxbxf8TBdvYropeNIfJH+sjF1fAxaohlJzyXLr+niTv5fhGW1Ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796229694;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=iDYpKlDUtrIRjdoz9TLmAhDG+b9d+SN+tsagbMa11VE=;
	b=SiEomqDN6sYroltXButT6E8pyMMe9yGQvJaOB1gOdMNHhIT2+okAiPPdrOqxtSNL44qj
	 hypN/Qpf3J2QG+ldQna0itoVWO0mtY+XfdixWtopSXYf3nUUVAYzsP+yBkCOUTY9kHeEJ
	 tATXAlW9rPwBAd4MN2Tb++EBVgtnYOpzTTBApuLpg9p8VSqsksQWrjOXI2ygHb25KsQwH
	 OZcsaEFAQiI5VPvFCYE/4FIbCqHegrD6kvtBrtY2847QFNkMIb1doUR8r6iZVCn2050EY
	 6m1HOYplrgRq8fJOQ3LujWlx9+Iju+rNM0txeZduWD/TSDpTmcjVyyQdEzTasmzymsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XFqbr4xV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7995606A31A;
	Wed,  2 Dec 2026 16:41:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XFqbr4xV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B40AB1F00893;
	Wed,  2 Dec 2026 16:41:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796229693;
	bh=iDYpKlDUtrIRjdoz9TLmAhDG+b9d+SN+tsagbMa11VE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=XFqbr4xVj2pg5nPG6onTFHYGwL3fB1Z7s8JFVoG6kxHQW9pnjlH2HPvd2dOl1dweq
	 1joMgAXzsjSmsudHBmFV/mQ8UKCenlypcY7MnM5wuXMmDlj3Yk5O55hFjnwG9zKV6E
	 euUwpPPs9EU4gWDc4PoNFXdKxpkatQnuQtskpqSdntdym+RhUA1XdJ4AzMK6h9BhsB
	 gKYR1b7/D5JusNDR9Q1w6axVTuBBLNOzWkQ7C09Y+jxwiOfMEvBoccH02JYAqih+cu
	 90B3q5I0olxf90VC54nMnJf9GvADthk1V7lkvqJ34ZbhrQceGsbpcYcoaJwRfJk7FD
	 bOG/9dI7BcyPw==
Date: Wed, 2 Dec 2026 10:41:30 -0600
From: Rob Herring <robh@kernel.org>
To: 1579567540@qq.com, Linus Walleij <linusw@kernel.org>
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Elaine Zhang <zhangqing@rock-chips.com>, Lee Jones <lee@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Richard Cochran <richardcochran@gmail.com>,
	Ulf Hansson <ulfh@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	Jisheng Zhang <jszhang@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	David Wu <david.wu@rock-chips.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
	Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
	Jaehoon Chung <jh80.chung@samsung.com>,
	Shawn Lin <shawn.lin@rock-chips.com>, linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org,
	mfd@lists.linux.dev, linux-gpio@vger.kernel.org,
	netdev@vger.kernel.org, linux-pm@vger.kernel.org,
	linux-i2c@vger.kernel.org, linux-serial@vger.kernel.org,
	linux-mmc@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com,
	linux-phy@lists.infradead.org, linux-usb@vger.kernel.org
Subject: Re: [PATCH 08/27] pinctrl: rockchip: Add RK3572 support
Message-ID: <20261202164130.GA3326332-robh@kernel.org>
References: <20261022-add-board-ok3572-c-v1-0-0b0fd85a31ee@qq.com>
 <20261022-add-board-ok3572-c-v1-8-0b0fd85a31ee@qq.com>
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261022-add-board-ok3572-c-v1-8-0b0fd85a31ee@qq.com>

On Thu, Oct 22, 2026 at 12:11:05AM +0800, Cunhao Lu via B4 Relay wrote:
> From: Cunhao Lu <1579567540@qq.com>
> 
> Support RK3572 pinmux, bias, drive-strength, and Schmitt controls.
> Enable input buffers during mux changes for the RGMII receive clocks.
> 
> Signed-off-by: Cunhao Lu <1579567540@qq.com>
> ---
>  drivers/pinctrl/pinctrl-rockchip.c | 230 ++++++++++++++++++++++++++++++++++++-
>  drivers/pinctrl/pinctrl-rockchip.h |   1 +
>  2 files changed, 230 insertions(+), 1 deletion(-)


> @@ -4296,6 +4503,7 @@ static const struct pinconf_ops rockchip_pinconf_ops = {
>  
>  static const struct of_device_id rockchip_bank_match[] = {
>  	{ .compatible = "rockchip,gpio-bank" },
> +	{ .compatible = "rockchip,rk3572-gpio-bank" },

This now warns as undocumented in linux-next because the GPIO binding 
change has not been picked up.

Rob
