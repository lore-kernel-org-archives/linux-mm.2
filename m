Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D8C0F606A32C
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 08:51:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=R3BCRODs
Received: by kanga.kvack.org (Postfix)
	id F2A0C6B05B2; Thu,  3 Dec 2026 03:51:02 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EDB486B05B3; Thu,  3 Dec 2026 03:51:02 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DCA846B05BE; Thu,  3 Dec 2026 03:51:02 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id B2A566B05B2
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 03:51:02 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 42B4C1A05DF
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 08:51:02 +0000 (UTC)
X-FDA: 85502051964.27.58DE38B
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	by imf21.hostedemail.com (Postfix) with ESMTP id 2F3541C0003
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 08:51:00 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=baylibre.com header.s=google header.b=R3BCRODs;
	dmarc=pass (policy=none) header.from=baylibre.com;
	spf=pass (imf21.hostedemail.com: domain of ukleinek@baylibre.com designates 209.85.128.44 as permitted sender) smtp.mailfrom=ukleinek@baylibre.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796287860;
	b=NLAfPHKcFsYM7H+/vRDAVgJX0YpdIK2HUpeig6JoWppW5gdI2I1aJaC9UVjtCs1dJEVMCZ
	blw4PXTB6Pen9ZSmjgLuuo7ASUhgF1j8L3/HrLH2eyk1Qrv1Rsj70wWLMwG4Htxw32fYyM
	umGbkszT7mFhBYI2yyBlCRocKpI1iVo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796287860;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=tOm1DROR7dehcmGQigHpam9p1j+DWX0YPGvFgFoMa1I=;
	b=Scea4ESJRSSBj2MatLCb6cLmUndqp+GYJhPeJWr4RUyf3i0SK1TRDM6a8EyBZclRG+8uHr
	JlhLWApmUx1RzaTOHtlGkehHCfZr3rwS8yIdd6n79A4QpWQwMe5XUYotM5YJrmL/30d9kZ
	upbadS2iUxTlfoiIErqQvsP4hsS2qzA=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=baylibre.com header.s=google header.b=R3BCRODs;
	dmarc=pass (policy=none) header.from=baylibre.com;
	spf=pass (imf21.hostedemail.com: domain of ukleinek@baylibre.com designates 209.85.128.44 as permitted sender) smtp.mailfrom=ukleinek@baylibre.com
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4a207b02a2cso101323075e9.1
        for <linux-mm@kvack.org>; Thu, 03 Dec 2026 00:50:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796287859; x=1796892659; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tOm1DROR7dehcmGQigHpam9p1j+DWX0YPGvFgFoMa1I=;
        b=R3BCRODs5NixUY5dZdr/G2z5pv52LidJCwLeZ/1l//CZPRXxrjYLcy05yaHE5pCoqZ
         s9LgCVKTPaUw62D6+KZg2nxWfKUvaWS6pb3o277aicITV+LWTi1bdjrhIGik1SPmZCIP
         ynOqgRJDaYY3M0YMrFLJ05x9THE/7UXZBnII2wmRqj6NuwhN80gbKGP0PzjjwDny2tbM
         0D74AmnQEVBph3Iubfui+1uV2FECG32UgRQ8AQHzL76Fnauta4kY3si3/jSBXhJ5RxOI
         NJMobyf/gvAbowyBuqIkz8lnIlsw5XHTn5CvKjqtABtnM2hASS3nbj92FDs9V8ve02Yp
         knDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796287859; x=1796892659;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tOm1DROR7dehcmGQigHpam9p1j+DWX0YPGvFgFoMa1I=;
        b=ipkwX7Xhh2mkVrVJLxic42hhds1zdYKQaVHdapGKeZXLHfZ3fhcEy6FqPZGkzS+pU1
         4FQmHQgOcwJw9dzNCiaRXMBOcuvfSCclxEgD5YQG8SbqM15fUtQ11m8oH7RWbjDPhhKs
         5Vj3iHTh6YLz0TCD8/svAELeCtXu73hpqg+ZSyypwfxFG8eQy9te1cwc38zmAOpdep5Y
         XrSMmA4i+DF7NAAIrveo+aCS82hS5TSNfQa+lIRZPJW0iiNV2qDbm5/pf1l6Y8vGe8bY
         XFLMMSqRIGpCwDf2/6iGmkWNaV6FVZpSSbii6HzDCYVjw16kd4HrZaoPFjljR+PANBGL
         JiaQ==
X-Forwarded-Encrypted: i=1; AL+hErEPzo8Lo8oKsd3BNI2lDEsxTN+UN4yh52EQb5gYw9uHf0MZyYu/MlGkaFQoroG+XgEiLToDoQm8Kw==@kvack.org
X-Gm-Message-State: APuU4Z/zZuCeHaGqFbOE3lMLiWKiaBa6HacoCIjSllpin82Dk4JbqRhH
	BoFKd8m9ymLjWSrqUnV8G9QdS2Wf2N9DcX+Wkh2nQO4Mqzu7aFU/4JG4Tw40DZ1c7mo=
X-Gm-Gg: AZFdTZePokzaDyqOqtyecn2fyVjUX1jEvjQaIQmFhN2Ng9cippfn3p1m/a4C9gFfK7R
	IuTdNAf+A191Sm2ndxvnxS13joflHNxTsspvWOEQooloK4bdxYJWLnczHhQgt/69HKj4hGozPJP
	MCaiVPSPDJvCSPZyNnJXu4RfJZcoENruAi2jWDAY4YlSkMQFgjNmHpl+kJ5TBdzxrhZN9eZLWmo
	N0OqEjPebAwo+xgphCy/rdCKLfvzJ1XdTUqK76b8C1uAEufTFbNSoDIBl8Td//Y9nqRB8ocfHVs
	TcuXZJ0es6psn1ZT1rEHBdbgV4IMy/GikPV9lFNUjKOsY1r+VUUanboFvM4BOJ46q5OLWvdnIob
	xw9J7PETBTxLPTZWajl1da4JiDUpXF4tXTtR4X7ZovAOZBDVxcALv980KUuty/gUEeEKrIsJtMi
	aLQ/isvbjaWOTf5cRuuZfjVm2di47PUXK4G3K+h2ZeZv4/a5/ZK7mr082GDLo5cJ5UfJoxtin7A
	09GPycEilnTOZXl2QXlcFJyqlwofOdHLxVm4lMZ+vum4K84SUeb1XynPH5AuzG/+KCxsa2fEK/N
	SkgcmTfHeWdrOFHwM5Qc3heiQnDxszHfr2yduECvygOc+yAaIGTkgnSrgSM40/UdmoSCNvmb92s
	Lxsd7GI1clDMWxNCVJmy2S+yLMr0OUSeeXkQ=
X-Received: by 2002:a05:600c:4f4c:b0:4bb:8503:69f4 with SMTP id 5b1f17b1804b1-4bb888097a2mr1014372845e9.5.1796287858654;
        Thu, 03 Dec 2026 00:50:58 -0800 (PST)
Received: from localhost (p200300f65f125a0827810b02e4c0a7c9.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:2781:b02:e4c0:a7c9])
        by smtp.gmail.com with UTF8SMTPSA id 5b1f17b1804b1-4bbe00792dasm58876095e9.5.2026.12.03.00.50.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 00:50:57 -0800 (PST)
Date: Thu, 3 Dec 2026 09:50:56 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Suseendran Bhaskaran <suseendranb@google.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Mike Rapoport <rppt@kernel.org>, Dan Williams <djbw@kernel.org>, 
	David Hildenbrand <david@kernel.org>, Alexander Graf <graf@amazon.com>, 
	Alison Schofield <alison.schofield@intel.com>, Andy Lutomirski <luto@kernel.org>, 
	Borislav Petkov <bp@alien8.de>, Catalin Marinas <catalin.marinas@arm.com>, 
	Changyuan Lyu <changyuanl@google.com>, Dave Hansen <dave.hansen@linux.intel.com>, 
	Dave Jiang <dave.jiang@intel.com>, David Rientjes <rientjes@google.com>, 
	Frank van der Linden <fvdl@google.com>, "H. Peter Anvin" <hpa@zytor.com>, Ingo Molnar <mingo@redhat.com>, 
	Ira Weiny <iweiny@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
	"Liam R. Howlett" <liam@infradead.org>, Mark Rutland <mark.rutland@arm.com>, 
	Michal Hocko <mhocko@suse.com>, Oscar Salvador <osalvador@suse.de>, 
	Pasha Tatashin <pasha.tatashin@soleen.com>, Peter Zijlstra <peterz@infradead.org>, 
	Pratyush Yadav <pratyush@kernel.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, Thomas Gleixner <tglx@kernel.org>, 
	Vishal Verma <vishal.l.verma@intel.com>, Vlastimil Babka <vbabka@kernel.org>, 
	Will Deacon <will@kernel.org>, kexec@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
	linux-cxl@vger.kernel.org, linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-mm@kvack.org, nvdimm@lists.linux.dev, x86@kernel.org
Subject: Re: [RFC PATCH 06/11] dax/hmem: bind extmem platform devices with
 per-region alignment
Message-ID: <axErzFs_riTWoR9a@monoceros>
References: <20261202001946.1226273-1-suseendranb@google.com>
 <20261202001946.1226273-7-suseendranb@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="h4uphukzctstqz4h"
Content-Disposition: inline
In-Reply-To: <20261202001946.1226273-7-suseendranb@google.com>
X-Rspam-User:
X-Rspamd-Queue-Id: 2F3541C0003
X-Rspamd-Server: rspam12
X-Stat-Signature: 9dcrcepm6j1xinrmkj8dzuqm116echta
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796287860-364490
X-HE-Meta: U2FsdGVkX19+xQZMk8uCWcCUtfQ3h6NSwilGwq2e4Cig0GfQ4dv77eCkRimokeWlUqPkAwXqfLPRdAPIIX4kwQxVQiDFksc0JpIxe3rdjf5mw8yPCTwmawZMJM1b+MlXtJ42lEa40r1oQjLWKGWuUrFF0o7mWPfFeQOW21N5dZtcswYPuSy03wi8KnoDcbrDP/T0cFlSsCMljeiEcp3lVFNRYqrFF/C30MkbYDoOepVpBghte5v93/YkbTcPbbj5omkH0Lnk9kldHKv9+cMuM+l6LfHzIgLBo94DH1b7TS5XKOjYk5I3PQ0Q9qzGsxnOM4NTrO03uTstksW81cZ+wdkzAc1H01AxM/GM9vYOYiKLNPKDOgOfQcZAqQmESYgS49sFMj4t2NG9mfeCucZEia9wOVQoGZv5KlAoA1LBtn9sIB61XZR3mcqfkpQ9WjHmDctGWNaEQMc0OIBBObgqlIdpj9oFuCyrcU3rrqB3D3n3l2LYczP5li72iCwZiiCl5hXOkSszkE+AQdyiMYpjNqVpQzaeNi2pPXBHC8jofPNLS5jK/Bic4O2WpKba6QAqYWwnk7WWtzO+dEI4wkemhEYGo7NA2eJxp5yEIpSXMM1QfOejlz+AAic4hJlTmnBmeyGxed7/z5KsczX86UMpUlFi91Zw74pL5D0KBK6Um0K5cKsN3l6Q1PnM0ErAtDe/x48j9RNNlJqW/iH+ysZODBqaG6D/nrl0oYf3QaIxH3UcnfdBcIet8bW/gxBFnr96TOjPM8aNwslmhIGKHBHh/eqOIuKx9eIpAL87GE3zEulsrz+XermpZOhiC/meJZ/hEISYIDcXor/HAn6Zf3ogS2D3/W159iFbdZjcPevfEvjBwqjKpvfutW1uuueadM5JnHRgpVKfacZ9yZ5XXHrk8VQK4dmfgEY7wj5RH6Xr6gLXXrHUepAzMdhw/W+QWkFtRCYPsyP12KFcaZO7Utu
 0403OsBJ
 NeWhMDcw/k0PUzyvQJOzezs+ijxO+lKXLShEB55qBfPZEeUaiE4mUW5be6et+vc340gOymzbmqo0F5zvJRuAF0TM7UbDPLZSzbEMjjL11TsA8cVJDeS6AUsyHZm5TltthgqbLHv9Gi4Xu9cpwZ0HGMv1ZsLsICZomxhFqCtOENQo822S04+mSlP9nS7nBz+9YrzymNKpWEGqOKWFR4W+TMALsLNksSYU2D6daITBX2ZbOFjSZRLBlaaC8bbMGoFQj2I+Zv5gQwmEUWWIWtcCYjVkW7XJiTJBzNzGSeoPatgDuVNXvc1RbUche0X9Uz2/rv8BCXtX3vkCh9TkpylwUJ9OMa/ETUfKMGjEa1fUVTtIGsjuRurfZDkxWHmNwBGPaBZqKCpFYi6prrU25f+yw5LvtsxVRpYib1Hvvr77DQuFhqjJ870nD46vJwyovc1wuijRTc1nI0q7YXKH444yOzNtXeaV9zGkCaHdBwbbw3fhLlyGe8FWhhFgI4g0Np583By2oZnVxB4S4FgPWuWQmofvyvrfwfZvUrHER0k+4mInIngoqSb849v5zlYTVlc+G5459hUkmAsV1J5EkUmRhhfHGxNu0nE41ElYafexUd4aKE+Nzm8IZR8SapyC+Gbuol9Fed/6RT1obIXzfVTBr1DPeJEBgAI/pj0KoBGW5Aolroq5KW4Y5WlP//8/IhF5HzBwgn1NE17qnK+G+dYE6t0+zm2ClewU+JQG5UdyYt84pf6VYyfDe2D8eymiuPABkNNM1eqj9z1Fo5yKa9lWruItdtA20bHye7Ymy6Yb3a1voFbwBYIvKLNmWFYA+4nw96Wy2J5bLvhm5KkBcIisFMQ486Afjj45y8mwBstjn6O3uHGA1t1kQFjupzw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--h4uphukzctstqz4h
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [RFC PATCH 06/11] dax/hmem: bind extmem platform devices with
 per-region alignment
MIME-Version: 1.0

Hello,

On Wed, Dec 02, 2026 at 12:19:41AM +0000, Suseendran Bhaskaran wrote:
> diff --git a/drivers/dax/Kconfig b/drivers/dax/Kconfig
> index 602f9a0839a9..834208398f4f 100644
> --- a/drivers/dax/Kconfig
> +++ b/drivers/dax/Kconfig
> @@ -29,7 +29,7 @@ config DEV_DAX_PMEM
> =20
>  config DEV_DAX_HMEM
>  	tristate "HMEM DAX: direct access to 'specific purpose' memory"
> -	depends on EFI_SOFT_RESERVE
> +	depends on EFI_SOFT_RESERVE || EXTMEM
>  	select NUMA_KEEP_MEMINFO if NUMA_MEMBLKS
>  	default DEV_DAX
>  	depends on CXL_ACPI || !CXL_ACPI
> diff --git a/drivers/dax/hmem/hmem.c b/drivers/dax/hmem/hmem.c
> index af21f66bf872..e82ffbadfe20 100644
> --- a/drivers/dax/hmem/hmem.c
> +++ b/drivers/dax/hmem/hmem.c
> @@ -1,7 +1,9 @@
>  // SPDX-License-Identifier: GPL-2.0
>  #include <linux/platform_device.h>
> +#include <linux/mod_devicetable.h>

Please don't add that header. I work on removing it and
<linux/platform_device.h> already gives you struct platform_device_id.

>  #include <linux/memregion.h>
>  #include <linux/module.h>
> +#include <linux/string.h>
>  #include <linux/dax.h>
>  #include "../../cxl/cxl.h"
>  #include "../bus.h"
> @@ -11,24 +13,25 @@ module_param_named(region_idle, region_idle, bool, 06=
44);
> =20
>  static int dax_hmem_probe(struct platform_device *pdev)
>  {
> -	unsigned long flags =3D IORESOURCE_DAX_KMEM;
>  	struct device *dev =3D &pdev->dev;
> +	struct memregion_info *mri =3D dev->platform_data;

IMHO this should be const, I think that needs another const for
alloc_dax_region() so that should probably go to a separate patch.

> +	bool is_hmem =3D strcmp(pdev->name, "hmem") =3D=3D 0;
>  	struct dax_region *dax_region;
> -	struct memregion_info *mri;
>  	struct dev_dax_data data;
> =20
> +	if ((!is_hmem && strcmp(pdev->name, "extmem") !=3D 0) || !mri)
> +		return -EINVAL;
> +
>  	/*
>  	 * @region_idle =3D=3D true indicates that an administrative agent
>  	 * wants to manipulate the range partitioning before the devices
>  	 * are created, so do not send them to the dax_kmem driver by
>  	 * default.
>  	 */
> -	if (region_idle)
> -		flags =3D 0;
> -
> -	mri =3D dev->platform_data;
>  	dax_region =3D alloc_dax_region(dev, pdev->id, &mri->range,
> -				      mri->target_node, PMD_SIZE, flags);
> +				      mri->target_node, mri->align ?: PMD_SIZE,
> +				      is_hmem && !region_idle ?
> +				      IORESOURCE_DAX_KMEM : 0);
>  	if (!dax_region)
>  		return -ENOMEM;
> =20
> @@ -42,8 +45,16 @@ static int dax_hmem_probe(struct platform_device *pdev)
>  	return PTR_ERR_OR_ZERO(devm_create_dev_dax(&data));
>  }
> =20
> +static const struct platform_device_id dax_hmem_ids[] =3D {
> +	{ "hmem" },
> +	{ "extmem" },

Please use named initializers here (i.e. `{ .name =3D "hmem" },`)

> +	{ }
> +};
> +MODULE_DEVICE_TABLE(platform, dax_hmem_ids);
> +

Best regards
Uwe

--h4uphukzctstqz4h
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsRLW0ACgkQj4D7WH0S
/k66MwgAmH9uEwNJU6DB/+qFYCKOXR8/MjdClsWmq2yAkw9xyWML9a+dxyxkyuUu
32jzceMDw9qOKu7gfosMx/8MyJEjak2Tiqa99G5DllAJwJuRQ/IUkKC4FiGj/doa
A/fIHcYI26Ycl/1WLYRltbEb70hliibFD/iwaD9DXmsbnO9ZjAC7uQOL2tRR2e0x
+daX9+740Bq+VRn8ArBo4NfZ8qcClBUO/BqGKRChCD/mchAi9JVEoM+xTkDMpNGJ
7elxGRtaMi58K3cgQ+PhHMv86p3KNiQrDV0ieTrHE5fYPgRCKJ3R3EYyksgCRgqW
xg5Yl7jyK3vqj59vqtNg6l6afZCZ1g==
=ZpX0
-----END PGP SIGNATURE-----

--h4uphukzctstqz4h--

