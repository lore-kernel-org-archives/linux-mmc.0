Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797993285;
	b=layH5l1mXQ95p4Mx/l+MLnNu66rt+t24E94Dz1PTVXkR5J8w1TI5+XOL2oAboEU3NuUZ
	 0x52/3bVcFApFjh3ZmIbtOe1SGeueNFo27ldNa/cNCrZvsDDImo3rBrnvUzTLfqg4rp3h
	 hrA+79sAQXr3tVEPxclO7l7e95LnNFF98joxto5zfNyGpAH5DjpqgnVlPdV5O4QlqOJMv
	 c9q6gmxBXXuzMwZkn8SGGnfVNoL4NCecfPSZNhDLJupr06JiWbYwrSlMSyLUFzckd+UgQ
	 UP0+yYKAgJEWlsn/wpcGFsZQCtoU03b/7D5OZ7JBd+ybMH5pcFblKHdLBIPqQ49/FiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797993285;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=zBHGfcGZXtr+h4WW1tUXKS+TYEeac53Dmwau7qzNOq4=;
	b=gGNu4kqVIBL/9l4DVcnFdqEsWSqLuo1Ji+RbBcb9T5sZk4nsjrJsYRXjVll8/77M1fsj
	 X0+Z2Cbsw1la/YO5+3PvBB3WWxGdRhGaqXOUPUEE+XiuRr1tWKPgOty7x7eAXPYBg2mgp
	 86c6kX/D6E+pyY/BFe/0vitCFalvFFVWitKVD8T9G7HN2O8HK5TBtjddbH5KZNaqoipZZ
	 Fpzw4ixLxb6pAXdt7nXHBDEenXn2r8ZcIJyNbJ4FBKna/5/aRZ45uwzd91ZAPs9yKLtzr
	 WQuCpRfQRlHMG9Q7lqDpzD/3M2VzyXMfY25WZXAHIjB3hoDsa7oW5u+eXnKoHHKcRzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GVcaAKUT;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7EAF606A337
	for <linux-mmc@vger.kernel.org>; Wed, 23 Dec 2026 02:34:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7EAF606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GVcaAKUT
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so1042895c88.1
        for <linux-mmc@vger.kernel.org>; Tue, 22 Dec 2026 18:34:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797993284; x=1798598084; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zBHGfcGZXtr+h4WW1tUXKS+TYEeac53Dmwau7qzNOq4=;
        b=GVcaAKUTiZS8pr4HmpjqzjLjFvf/kotXZLoBRjWIvcydFJGo8ceBxCGvrOrc69WFaf
         FkjmoKPMcUasKIu3HFBJCQh79zx/us1BP5QYTdpuSRwcxGnjJFYTKtsfF4a4o4UthCIp
         iga1Aq+yxhl5tOp5z4y2lSCDhXriywnVOFh6YVsWonCFowMIaUSgATy9BSD9Uq3Q3SU4
         AAS1G/YejCcqQuBVYOo1jHMQWF0lDm4TBmLiE/yEsrUk4TonhmOnqNTkptoiMSAiiBEb
         Lrmq7jJPSj9YYKHRhuJLmBzaWW4XrdFbiqYbUiluSBqSU7h0f5/Rydnqrvzn9NVcZIlY
         1J7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797993284; x=1798598084;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zBHGfcGZXtr+h4WW1tUXKS+TYEeac53Dmwau7qzNOq4=;
        b=yz9mI91ixjW5fGFykMEjFS8n8zRRMknXjOKytNQq5bLAijr//Dkaj1ICZFLlWdV7IN
         16sY33qz1lkHojbZCQFokFMXho8eTMdmWqEBigLKhjH1s8Qc+o6JNCvVEExfRfxhACE9
         uJczwkFhQDSwnHiutK7/Awm2sby+fdY7uSqeCOM3c3wMmZmqxVAgazYd2l4boUAeG6YD
         h3spVhVYX/vp6jWY19yit9nm1KZBBWsSHRGjLmAFQsELBqqWJ3UQMCWvr/UShOrPGftI
         TgozzSIZ94ohmOA2dyb/qVcw/6GNCEPvko+cTYJzU3R1KY90XnU7xQO46yN7PdfRpxGz
         5yvA==
X-Forwarded-Encrypted: i=1; AL+hErGUjhc4SeyKYF9ljtFu7p/12a3EPaheeM2Sws7Jy6ebIqeCrpMDjohKLWYtB+qYAQEqTv1OT/t/NjU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEBii/wSSKYb1Mqyey03SiCvwIf6/f9gNhO5F/Bd+kW8afw0/nP
	OyVN6UED2u9SRMVJtkWMZSNA77gEGmE4ZUqIdje5o9TaH0MI2//IofIy
X-Gm-Gg: AZFdTZdHtcq9zp+Nnn65/odGZJeV4Odi4aexixrhWFKUx0vNC3IYb6n2jG9j9oIOGH4
	WljZg3J8Q7g0FhceXWlfvHkarEJcsi/4JXF3yp6PadvishIk+gCF0X4xXoAi4gleh1yUcYYxtZ3
	RXPHSj2eCkxFnDrZFanh0Zue00rgUGdqTyIOZ/3s8RyC0+r4KJJJrYtHwl+UW6B7h84XnjF79hv
	TZCspY6FvWVg1IxYg8WBWSu8e+xk4w8zjq5Iwe9N04FepavRjj6zQ9BmSF+u7eGUvOMivABOTsY
	uSrDwhQK+G/SHLSNJs85Dt0UkC/wETABQatse3EBY0CH0DqAMn10KNoJ6iIVZwgWQywRl5h8ukC
	uN+vzA/nWnwPyKvOeprQkJBwdNM5M3BJ0PlbQSYCvL3cefwGO6bwm8UnoDc3E2r7KGnGRYwhdWX
	tNL/C9bWzZF8nqrSzET5u3quRY6sbs37nL/Oi6EGCdYihjDt/r3ly56KC2769i01xMAToZzdIkZ
	SCW9G1dYjIn6dEuHh2rggZHz/ob+WAgB6CR2rN9da1jl9fFfZfMyO3ffqcAm6QB3rxbD8XGN1Ut
	qOCONmOfbOlZMVhwb73XpxxVBnFsahc/s7Qw3F5YGkpN4m19hsPfR6NNv9o9yAn5O7lLjm52bP8
	R9U7YYcXOPYYQFtQTarfVuD0guG+l3jPZtauedA==
X-Received: by 2002:a05:701a:cbe2:10b0:1b6:195b:e76d with SMTP id a92af1059eb24-1c9b8b31cfdmr3756668c88.22.1797993283821;
        Tue, 22 Dec 2026 18:34:43 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:805a:cc78:fd7f:8838])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb451f9sm37463208c88.7.2026.12.22.18.34.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 18:34:43 -0800 (PST)
Date: Tue, 22 Dec 2026 18:34:40 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: yogo.0917.sabu@gmail.com
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, 
	Daniel Lezcano <daniel.lezcano@kernel.org>, Ulf Hansson <ulfh@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Russell King <linux@armlinux.org.uk>, Arnd Bergmann <arnd@arndb.de>, 
	Alexandre Belloni <alexandre.belloni@bootlin.com>, Linus Walleij <linusw@kernel.org>, 
	Drew Fustini <fustini@kernel.org>, Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>, 
	linux-kernel@vger.kernel.org, linux-input@vger.kernel.org, linux-mmc@vger.kernel.org, 
	linux-doc@vger.kernel.org, soc@lists.linux.dev
Subject: Re: [PATCH RFC v4 08/13] Input: add polled SiRF AT550 resistive
 touchscreen driver
Message-ID: <aysx1MHm8LKg3Md3@google.com>
References: <20261220-at550-rfc-v1-v4-0-15a6f2a10d4e@gmail.com>
 <20261220-at550-rfc-v1-v4-8-15a6f2a10d4e@gmail.com>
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
In-Reply-To: <20261220-at550-rfc-v1-v4-8-15a6f2a10d4e@gmail.com>

Hi Yuugo,

On Sun, Dec 20, 2026 at 04:02:38PM +0900, Yuugo Yoneda via B4 Relay wrote:
> From: Yuugo Yoneda <yogo.0917.sabu@gmail.com>
> 
> Add a polled input driver for the SiRF AT550 resistive touchscreen
> controller reporting raw ABS_X, ABS_Y, and BTN_TOUCH events.
> 
> Preserve firmware settling configuration, explicitly stop acquisition on
> close before clearing pending interrupts, reject streaming or AUX mode
> at probe, and rely on standard touchscreen properties with affine
> calibration handled in userspace.

This looks mostly good. Just a few nits + what Sashiko reported.

> @@ -119,3 +119,5 @@ obj-$(CONFIG_TOUCHSCREEN_IQS5XX)	+= iqs5xx.o
>  obj-$(CONFIG_TOUCHSCREEN_IQS7211)	+= iqs7211.o
>  obj-$(CONFIG_TOUCHSCREEN_ZINITIX)	+= zinitix.o
>  obj-$(CONFIG_TOUCHSCREEN_HIMAX_HX83112B)	+= himax_hx83112b.o
> +
> +obj-$(CONFIG_TOUCHSCREEN_AT550) += at550-ts.o

Why empty line?

Also this file is supposed to be sorted alphabetically. I know we did
not do that for the last few additions but it would be nice to move this
driver up closer to the beginning of the list.

> diff --git a/drivers/input/touchscreen/at550-ts.c b/drivers/input/touchscreen/at550-ts.c
> new file mode 100644
> index 000000000..80cd28047
> --- /dev/null
> +++ b/drivers/input/touchscreen/at550-ts.c
> @@ -0,0 +1,123 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +/* SiRF AT550 coordinate acquisition. Layout cross-checked with AT551 draft. */
> +#include <linux/bits.h>
> +#include <linux/input.h>
> +#include <linux/input/touchscreen.h>
> +#include <linux/io.h>
> +#include <linux/module.h>
> +#include <linux/platform_device.h>
> +
> +#define AT550_CTRL1 0x00
> +#define AT550_CTRL2 0x04
> +#define AT550_INTR 0x08
> +#define AT550_COORD 0x0c
> +#define AT550_STREAM 0x44
> +#define AT550_DOWN BIT(31)
> +#define AT550_VALID (BIT(29) | BIT(30))

Please aling values with tabs.

> +
> +struct at550_ts {
> +	void __iomem *base;
> +	struct touchscreen_properties prop;
> +	u32 ctrl1;
> +	u32 ctrl2;
> +};
> +
> +static void at550_ts_poll(struct input_dev *input)
> +{
> +	struct at550_ts *ts = input_get_drvdata(input);
> +	u32 data = readl(ts->base + AT550_COORD);
> +
> +	if (!(data & AT550_DOWN)) {
> +		input_report_key(input, BTN_TOUCH, 0);
> +		input_sync(input);
> +		return;
> +	}
> +	if ((data & AT550_VALID) != AT550_VALID)
> +		return;
> +	touchscreen_report_pos(input, &ts->prop, data & GENMASK(11, 0),
> +			       (data >> 12) & GENMASK(11, 0), false);

I think FIELD_GET() will work nicely here.

> +	input_report_key(input, BTN_TOUCH, 1);
> +	input_sync(input);
> +}
> +
> +static int at550_ts_open(struct input_dev *input)
> +{
> +	struct at550_ts *ts = input_get_drvdata(input);
> +
> +	/* Polling keeps the interrupt sources disabled. Preserve CE settling. */
> +	writel(ts->ctrl2 | GENMASK(15, 14), ts->base + AT550_CTRL2);
> +	writel((ts->ctrl1 & GENMASK(7, 4)) | BIT(11) | BIT(10),
> +	       ts->base + AT550_CTRL1);
> +	writel(3, ts->base + AT550_INTR);
> +
> +	return 0;
> +}
> +
> +static void at550_ts_close(struct input_dev *input)
> +{
> +	struct at550_ts *ts = input_get_drvdata(input);
> +
> +	writel(ts->ctrl1 & GENMASK(7, 4), ts->base + AT550_CTRL1);
> +	writel(ts->ctrl2 & ~GENMASK(15, 14), ts->base + AT550_CTRL2);
> +	writel(3, ts->base + AT550_INTR);
> +}
> +
> +static int at550_ts_probe(struct platform_device *pdev)
> +{
> +	struct device *dev = &pdev->dev;
> +	struct at550_ts *ts;
> +	struct input_dev *input;
> +	int error;
> +
> +	ts = devm_kzalloc(dev, sizeof(*ts), GFP_KERNEL);
> +	if (!ts)
> +		return -ENOMEM;

Please spare a few empty lines to separate logical blocks.

> +	ts->base = devm_platform_ioremap_resource(pdev, 0);
> +	if (IS_ERR(ts->base))
> +		return PTR_ERR(ts->base);
> +	ts->ctrl1 = readl(ts->base + AT550_CTRL1);
> +	ts->ctrl2 = readl(ts->base + AT550_CTRL2);
> +	if ((ts->ctrl1 & ~0xffffU) || (ts->ctrl2 & ~0xc2ffU) ||
> +	    readl(ts->base + AT550_STREAM))
> +		return dev_err_probe(dev, -ENODEV, "unexpected TSC state\n");
> +	input = devm_input_allocate_device(dev);
> +	if (!input)
> +		return -ENOMEM;
> +	input->name = "SiRF AT550 touchscreen";
> +	input->id.bustype = BUS_HOST;
> +	input->open = at550_ts_open;
> +	input->close = at550_ts_close;
> +	input_set_drvdata(input, ts);
> +	input_set_capability(input, EV_KEY, BTN_TOUCH);
> +	input_set_abs_params(input, ABS_X, 0, 4095, 2, 0);
> +	input_set_abs_params(input, ABS_Y, 0, 4095, 2, 0);
> +	touchscreen_parse_properties(input, false, &ts->prop);
> +	error = input_setup_polling(input, at550_ts_poll);
> +	if (error)
> +		return error;
> +	input_set_poll_interval(input, 10);
> +
> +	error = input_register_device(input);
> +	if (error)
> +		return error;
> +
> +	return 0;
> +}
> +
> +static const struct of_device_id at550_ts_of_match[] = {
> +	{ .compatible = "sirf,at550-ts" },
> +	{ }
> +};
> +MODULE_DEVICE_TABLE(of, at550_ts_of_match);
> +
> +static struct platform_driver at550_ts_driver = {
> +	.probe = at550_ts_probe,
> +	.driver = {
> +		.name = "at550-ts",
> +		.of_match_table = at550_ts_of_match,
> +	},
> +};
> +module_platform_driver(at550_ts_driver);
> +
> +MODULE_DESCRIPTION("SiRF AT550 resistive touchscreen");
> +MODULE_LICENSE("GPL");

Thanks.

-- 
Dmitry
