Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797347844;
	b=CtdoZV8bIcrmle7btJ9HoAs1GokeDhKgHkg1Acf1jgB3Jb1OnG65Ovy3gEnhcRE8yrKb
	 q0uLTGfiAHZ0cYKuvr9W4FeZHHCgC+DM6BkY1dKLX8sj/u9QUKEKVMdYi/eb4If/sGh+f
	 zyyDDEvCwgpTTJZUXCs/KPOe427oxcwtgzxAXEOqg5c0fgtTVqfE4BFv20yB8w8lMJUOb
	 DY1DWOLSRLxM3dJ9Pe1kl9Y2VMYSEGIKBlZiYszzAyhqzV4bK4rgj589SOMe68U8AQiEY
	 G8qPkv1rOa1SHhqeE4Hk9+7HeOqb2FCe5lICeV3Z2Z+0OeIKHp5mnhDozzzdECVe/YA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347844;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Vrh+2SMeBxr9SgltoomLuxOSwaDmNRtL8CuMe0+Ph+E=;
	b=2b1Xovsl/SkJkoVebV1ERtt/T2u/rDiimCT4ckBgM7XS8EhpX9Xs2GbPO/ZS1D+PduQn
	 2FsiSDVzitdcDuG1PNl+Ue+Sg98cgeBBpX9fByBTSrt2RYBFI8c0/UulaeSdW0Cpm2ZYs
	 FC4NEhN6xg+ph2/Pl7L1mL16GMjQvvMndz8AXFSZo3UrbsOjwX9sUUwh+YsjhJ/z7JXd+
	 JWjZaSq7rA0OM7VWX94Qve4dSsQpzZ7Q9n/JGmKSxbhOzfhZo8FkZ7t7phPG56Ldoi9bJ
	 uAitYZNtSHfXXUxY93mvO8BMwZrbMqWmxLhItGR8xBal7qwjT2shrYmJPvXSXX+Ubpw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=obemkw+z;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jNPXHW1T;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34590606A31D
	for <linux-mmc@vger.kernel.org>; Tue, 15 Dec 2026 15:17:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34590606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=obemkw+z;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jNPXHW1T
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1ArC3191751
	for <linux-mmc@vger.kernel.org>; Tue, 15 Dec 2026 15:17:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Vrh+2SMeBxr9SgltoomLuxOSwaDmNRtL8CuMe0+Ph+E=; b=obemkw+zK3mCwdP5
	fdAwdj3FtsU99WSSbV5/JRTRoJUIWyOhHeoeV3XN94hdTcymzhvOVIkEVxRjhic1
	fIIfmKesGMLECig2NP57iGDOkECiCUWAN/M9BnWOls9c4G4qa/U6JKY3w4//iC/A
	6mX3yBHSMp0TKfk/FbR9T0Mv88FEsg7SJOD+xwfdv9Ovw2w+OEbUw7yTgHekIMbQ
	lvV4bfyMO3Tr0uNbJ86PChmhumPYGqG3f5rEOABQgOEQsogKqwcELklbYhYXRgY4
	6Q2SI9qs+rJtzNUe/mpR0A+4jzHfoBvZW5ydDpngStBtcxnObaMbF4bB1Dr/nPWS
	2Viy0A==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk17e222w-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mmc@vger.kernel.org>; Tue, 15 Dec 2026 15:17:23 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e273be9b1aso1103491b3a.0
        for <linux-mmc@vger.kernel.org>; Tue, 15 Dec 2026 07:17:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797347843; cv=none;
        d=google.com; s=arc-20260327;
        b=JiwFbWWrN3QI3Qx2kxrRv8gQ93bj3IW9172Jhb3dtTKWYEPsD29wjBsvl2ulttf8VC
         61pRARhTI9g0Cq2LpUvqXSIglpc/FKFuMiT8cTzVpeYJDJvbGF/iM5V99GUFBKOkQx8y
         EMW1FblJuHGtk4zTQsMRzBP47tA8556aRTXhy7KzwoN0zzBHsvV4eRJTZQDCN5HdMpR1
         HNaKpyE5i2Ps2lhJAAgkSbzDsUzNzehDXzS+KouCYKH7DVAZN/TLqPqEMGLdruLMFyM0
         xDX++ZsfyPj1xgUIiS0aXevHEvly1dUMR5gfCBgT7fj5LB9uJDkC/dkYhsbodJ2jqcBQ
         /GjA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Vrh+2SMeBxr9SgltoomLuxOSwaDmNRtL8CuMe0+Ph+E=;
        fh=KkIK3O0bliFLOf1z1L0DSqPoYOFZb9UOt7uQGjGmwz0=;
        b=svL1uuhq4la7j3JhuFktuaCmfA2RAaxG0U9YZsgU2SPcNohIKoShxixuIeI3UdSey2
         Tl4qnPSu44LaFViLhg1YJ2xRZTyI/UbwEJLPAgYDfwWVUQiYVNW3KZcGxWRepqIgmldN
         I2w91js+A9C/YBp2elPm6IPBfvpb40R7uOMpNIJL2vj/Un7upS/xZ+8zn0g6f/kFC+c+
         VsbdrThNdklRFTQBeWD1vz8+R7Pq74l9kAQiNnbPqzK2fx16sJQhuIxLOU3qkPbvxOyF
         5tJsz06lHX+9FBnbCYSO9SLwnKRPG+3MDz1vRfXQYfYPJJqqFbK34A101Es6CTFemuAq
         jZFw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797347843; x=1797952643; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Vrh+2SMeBxr9SgltoomLuxOSwaDmNRtL8CuMe0+Ph+E=;
        b=jNPXHW1ThMiKCCBy2zMY3rE37M+YPX7P2l7VozgfSPz8bjLSHaVU5lEQjIeHLEV5MC
         grGJah7coHxVsDpo3bruRPSjYSAR7he7I//Nea18TBk+QaklandGb9COBFOWowesr+p/
         MLmtxau7CKwA15hjGpMhWp3/Webg4ClxOPYoVdkFpWNXCEevxa2vXS6x4YAlsexmQVvm
         CJHdfFja77cqwXvsVg+zt8uy8fNHJJAoPvyk48SxXsE812BfzWhkqu8gtqMNQy1s2nkO
         6Tu2KsaH65w6R1cYjKohr4f5+e2YK86KG2iU4wgqZgMvii2asImjdXws/Nexe9PeBX2R
         aEsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797347843; x=1797952643;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Vrh+2SMeBxr9SgltoomLuxOSwaDmNRtL8CuMe0+Ph+E=;
        b=kZ4ihS1Lu4JanjqTRw0ghT3c1C6sB5BqorGZk5n7jfS0KQ0VNAmIMcT/uYQ/6QFh3l
         b9doos0A3BkEP8p0KJAzSfwuc8chWBnbSg1gbpOgGJzWTRODWdw8YJyXJMFRh95cxfKd
         ByAlYndjAYbqAP1C4UG+2IuquDoH3s0PdDfr84d4M32U3/IYTXhwd2MhJilJIXniVuS6
         PpHVjaSjI/fTiLAItEm4Wi7+/OeYLyHMUZ6bgy6LhkmfMTyl4nX5M+iempG+YlXBoO3f
         Hyj9jvj0akc4gIOuuwf6hiJggjJfH9OSSgr7iyfUa7lCllmJMkZPwlZsbkBn5cfAgdwB
         oMug==
X-Forwarded-Encrypted: i=1; AL+hErEtKtqNsO355Pai7NszDvgQtgllD+vXIMRMX1/wgmQ7ExaNiW4Mjfpe2A1EgrwL3wtrdPwnwh3TRSk=@vger.kernel.org
X-Gm-Message-State: AB4q+uH47vNSyxKmyhYMNRUuoHaI1jkbXKXnBX+Xj5ag16YnXZC0cuYj
	z4g8pguWb0oI2Jz1X1fC7QJpUz9GRAZsBG83X7+i9WZWl24SvDLI8R5U9lowPrO0SloCfNT/6Ks
	7JDxn/fM2AGdAtTFCdNN85d3c/2LE0dkG6p41ywekFo24gyvAtNJC5yB6ZECdcXA+E2AH2GzDBQ
	TMy4DfKpIs4/+t8RnyIZBPOZlKQsgYqjz2r684lA==
X-Gm-Gg: AZFdTZdMXFWeJ+65WCVf4VEYqu+AaedqpUEktNGBAUZ+JB/Ktd4GIWnTQsOIE98GsLY
	yTklEJ1VE3LMhquUODLJP5Gsk8A2UBZiT47qcMIU+qSmWRPiYSHExlZtiJfslSpHFMY0VPmytnf
	jNkdbrtVoLMbQdTXIzhnZrWhNVCwuMY9S4Oez/kUMZJNMzmPdyN+uTX4pQB5gvrOKGgYfw
X-Received: by 2002:a05:6a00:94f2:b0:8b7:6ffa:f201 with SMTP id d2e1a72fcca58-8ef3d33fd63mr1742900b3a.29.1797347842440;
        Tue, 15 Dec 2026 07:17:22 -0800 (PST)
X-Received: by 2002:a05:6a00:94f2:b0:8b7:6ffa:f201 with SMTP id
 d2e1a72fcca58-8ef3d33fd63mr1742858b3a.29.1797347841808; Tue, 15 Dec 2026
 07:17:21 -0800 (PST)
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207144650.711569-2-u.kleine-koenig@baylibre.com>
In-Reply-To: <20261207144650.711569-2-u.kleine-koenig@baylibre.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 16:17:10 +0100
X-Gm-Features: Aa3M54qcfRiVmunRLtSQvNWFt1NJWFVfRJvzBtitUXyCp1-6zXnKJno9-frJG8c
Message-ID: <CAPx+jO-K4Ow8kDjysL4f7F1irRPYe4hAe-VYvt7XUY7sSq_aFg@mail.gmail.com>
Subject: Re: [PATCH] mmc: Don't include <linux/mod_devicetable.h> in <linux/mmc/card.h>
To: =?UTF-8?Q?Uwe_Kleine=2DK=C3=B6nig?= <u.kleine-koenig@baylibre.com>
Cc: Ulf Hansson <ulfh@kernel.org>, linux-mmc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfX59sWiOH5hKCu
 tCp3aDaqIH6uSBLBMqcaeQWtk+EDW406K1rD0sI5h0dltTJDunSIyeFJrsd6br3eHxm7LmOJ1m1
 augwL+uPTiAN+Y6v/QtJmMlAn+RTp9w=
X-Authority-Analysis: v=2.4 cv=W8atxhWk c=1 sm=1 tr=0 ts=6b215a03 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_K5XuSEh1TEqbUxoQ0s3:22 a=IpJZQVW2AAAA:8 a=TyD2kLQs-hUWfthD7rUA:9
 a=QEXdDO2ut3YA:10 a=OpyuDcXvxspvyRM73sMx:22 a=IawgGOuG5U0WyFbmm1f5:22
X-Proofpoint-ORIG-GUID: BUKVASPI0Hx1hGE4EJZLIsiaiZ5vc5VV
X-Proofpoint-GUID: BUKVASPI0Hx1hGE4EJZLIsiaiZ5vc5VV
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfXw8Kw8gjtbAP9
 9duX0EEBL8CTFCIyZcs6MzCOdKIcNqmQfY/kuWTnSjQouP19r/c9SW+XHQAYz0PeNkD91qj/Ul3
 JGo3rS0wgIxFHmZTawXJwm5z3OvLd0S/A9jSUKQeSi7qNwKnC1ZPyNMHBV89cacKX6kRJcbD6YL
 KXktgr6TMnLlc85XWx1mkmvRv0JgAFEBuChYybdMUkjprHvA6LkV1P5D7lp1ACXnvDkyd1p659w
 Qgc7cnZI6g+MwtW2JKfTm57s2gZV7Mpz89XbyzC2SVW1p5HA9CtsouWxMBpWKYPAneXAJ7icncV
 GNG1SNHTGwhPWmpYQ6K5rYP+94UCGQ6fL5JGhbLLnOK+jSbYIEzbBJZrMQiAOaxdSjoFmOFcJZm
 Gv5SaS2sRFf+G6+ypxTjZDvuFCdeAd4WYkM4fNMBJkJAzXO/dy/lNJQOVZPToAH1ru+mGyYxMvq
 Hr96aAAXS49mTCMSrQQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150060

On Mon, Dec 7, 2026 at 3:47=E2=80=AFPM Uwe Kleine-K=C3=B6nig
<u.kleine-koenig@baylibre.com> wrote:
>
> The consumers of <linux/mmc/card.h> don't need all the structures
> provided by <linux/mod_devicetable.h> but only a handful:
>
> $ git grep -Eho "\<(acpi_device_id|amba_id|ap_device_id|apr_device_id|aux=
iliary_device_id|bcma_device_id|ccw_device_id|cdx_device_id|coreboot_device=
_id|css_device_id|dfl_device_id|dmi_(device|system)_id|eisa_device_id|fsl_m=
c_device_id|hda_device_id|hid_device_id|hv_vmbus_device_id|i2c_device_id|i3=
c_device_id|ieee1394_device_id|input_device_id|ipack_device_id|isapnp_devic=
e_id|ishtp_device_id|mcb_device_id|mdio_device_id|mei_cl_device_id|mhi_devi=
ce_id|mips_cdmm_device_id|of_device_id|parisc_device_id|pci_device_id|pci_e=
pf_device_id|pcmcia_device_id|platform_device_id|pnp_(card_)?device_id|rio_=
device_id|rpmsg_device_id|sdio_device_id|sdw_device_id|serio_device_id|slim=
_device_id|spi_device_id|spmi_device_id|ssam_device_id|ssb_device_id|tb_ser=
vice_id|tee_client_device_id|typec_device_id|ulpi_device_id|usb_device_id|v=
chiq_device_id|vio_device_id|virtio_device_id|wmi_device_id|x86_(cpu|device=
)_id|zorro_device_id|cpu_feature)\>" include/linux/mmc/card.h $(git grep -l=
 mmc/card.h) $(git grep -l mmc/host.h) | sort | uniq -c
>       3 acpi_device_id
>       2 amba_id
>       2 cpu_feature
>       4 dmi_system_id
>      75 of_device_id
>      10 pci_device_id
>       1 pcmcia_device_id
>       6 platform_device_id
>       2 pnp_device_id
>      43 sdio_device_id
>       1 spi_device_id
>       2 usb_device_id
>
> acpi_device_id and of_devcie_id are already provided by
> <linux/device.h>, to continue providing sdio_device_id
> <linux/device-id/sdio.h is included. The remaining users get the
> respective definitions via other includes such that
> <linux/mod_devicetable.h> can be dropped.
>
> The change passed a build test for aarm64, loongarch, m68k, mips,
> parisc, riscv, s390, sparc and x86_64 using allmodconfig.
>
> Signed-off-by: Uwe Kleine-K=C3=B6nig <u.kleine-koenig@baylibre.com>

Applied for next, thanks!

Kind regards
Uffe


> ---
>  include/linux/mmc/card.h | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/include/linux/mmc/card.h b/include/linux/mmc/card.h
> index 9dc4750296af..aa69a99bf0f8 100644
> --- a/include/linux/mmc/card.h
> +++ b/include/linux/mmc/card.h
> @@ -8,7 +8,7 @@
>  #define LINUX_MMC_CARD_H
>
>  #include <linux/device.h>
> -#include <linux/mod_devicetable.h>
> +#include <linux/device-id/sdio.h>
>
>  struct mmc_cid {
>         unsigned int            manfid;
>
> base-commit: 253f86660c1f882fbf554db5eaa34bc5d66dc7e8
> --
> 2.56.0.rc1
>
