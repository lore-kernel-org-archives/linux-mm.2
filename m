Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8131A606A31A
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 21:14:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q9hgMylD
Received: by kanga.kvack.org (Postfix)
	id A76526B05B1; Fri, 11 Dec 2026 16:14:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9FF686B05B2; Fri, 11 Dec 2026 16:14:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8C7BF6B05B3; Fri, 11 Dec 2026 16:14:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 68EB16B05B1
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 16:14:16 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 581B640BA0
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 21:14:14 +0000 (UTC)
X-FDA: 85532955228.09.197195A
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf26.hostedemail.com (Postfix) with ESMTP id BD196140003
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 21:14:12 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Q9hgMylD;
	spf=pass (imf26.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797023652;
	b=K5B98i6FlR+3HbYjwqajKmcdOXx7V4YjqGroB08yhxk2iqMmUPN0SRgYm+Nn7KZEdcsevu
	qeeETI6usPMBShz58BZluZlZ93HhlGgZKfrZ1DKwhWbCoY49MlA1Ywen4pH2fOuETJPe4q
	tpGLfc4b/idgMliOWu6P9fgw9rLmjDc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797023652;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=5478jxQSnUe3ns8YbKw2oYnw+3sCaGpWauSd7hSrRP4=;
	b=WhG1OydqGjSIeFmS+sVTV4dV3py6l/WKfs89q1ifrKwIEwXL4p03uexd2SD0joNNhHIX54
	XWKadX1fh3hHZuN2NFZ+K7zRqpszmM8vBdIOwwj2BFTOkecKWc6BtJN/e02vL8Yls+DqXe
	lY3LuWdXo50LXUtaObAvVcHZ/uq+6KA=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Q9hgMylD;
	spf=pass (imf26.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 55B8061EDC;
	Fri, 11 Dec 2026 21:14:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E3EF1F01562;
	Fri, 11 Dec 2026 21:14:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797023652;
	bh=5478jxQSnUe3ns8YbKw2oYnw+3sCaGpWauSd7hSrRP4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Q9hgMylDvJqqfgWXD+TBJZ2uDgAaxHxvcloVQG0xCynXCd1HM9nWzaHvko+WOfI2+
	 LqJyr4XKgfRjS+7ect2MWmCnc0nBLxZQg6jyMODfpW0uK5WA93rr0GOxgSgfT146T5
	 6Bv58ceycNI1ihZqocC1h33Ujtg3ykGSh6kmZD2FBw58CxWzV8TI24cPZEUuL5WPpO
	 30JledYsw80WpyNoeDrecBEqSponTOOhF22AOsh9GJHcVjBWq3MqB7a1Iy41MQa8SD
	 iUA9eLKsTOGhF9u7h068R0nT8JPI0sKTh+krp+cyPs3u5ISs/a557RSjYhyWkPJkVG
	 QH8Z8Sqg/HaVg==
Message-ID: <sashiko-outbox-264610@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 13/18] lib/lz4: switch the compressor to the vendored
 sources
Reply-To: sashiko-reviews@lists.linux.dev
To: "Michal Wilczynski" <m.wilczynski@samsung.com>, "Nathan Chancellor" <nathan@kernel.org>, "Nick
 Desaulniers" <ndesaulniers@google.com>, "Bill Wendling" <morbo@google.com>, "Justin
 Stitt" <justinstitt@google.com>, "Richard Henderson" <richard.henderson@linaro.org>, "Matt
 Turner" <mattst88@gmail.com>, "Magnus Lindholm" <linmag7@gmail.com>, "Russell
 King" <linux@armlinux.org.uk>, "Thomas Bogendoerfer" <tsbogend@alpha.franken.de>, "James
 E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, "Helge Deller" <deller@gmx.de>, "Heiko
 Carstens" <hca@linux.ibm.com>, "Vasily Gorbik" <gor@linux.ibm.com>, "Alexander
 Gordeev" <agordeev@linux.ibm.com>, "Christian Borntraeger" <borntraeger@linux.ibm.com>, "Sven
 Schnelle" <svens@linux.ibm.com>, "Thomas Gleixner" <tglx@kernel.org>, "Ingo
 Molnar" <mingo@redhat.com>, "Borislav Petkov" <bp@alien8.de>, "Dave Hansen" <dave.hansen@linux.intel.com>, x86@kernel.org, "H.
 Peter Anvin" <hpa@zytor.com>, "Minchan Kim" <minchan@kernel.org>, "Sergey
 Senozhatsky" <senozhatsky@chromium.org>, "Jens Axboe" <axboe@kernel.dk>, "Andrew
 Morton" <akpm@linux-foundation.org>
Cc: linux-s390@vger.kernel.org, "Yann Collet" <yann.collet.73@gmail.com>, "Nick
 Terrell" <terrelln@meta.com>, "Gao Xiang" <xiang@kernel.org>, "Juhyung Park" <qkrwngud825@gmail.com>, "Chao
 Yu" <chao@kernel.org>, "Jaegeuk Kim" <jaegeuk@kernel.org>, "Eric Biggers" <ebiggers@kernel.org>, "Herbert
 Xu" <herbert@gondor.apana.org.au>, "David Laight" <david.laight.linux@gmail.com>, Sungguk <sungguk.na@samsung.com>, "Jaehoon
 Chung" <jh80.chung@samsung.com>, "Marek Szyprowski" <m.szyprowski@samsung.com>, linux-crypto@vger.kernel.org, linux-mm@kvack.org, "Jonathan
 Corbet" <corbet@lwn.net>, "S. Biplab Raut" <Biplab.Raut@amd.com>
In-Reply-To: <20261210-lz4-vendor-upstream-v4-13-3e06db958eee@samsung.com>
References: <20261210-lz4-vendor-upstream-v4-0-3e06db958eee@samsung.com>
 <CGME20261210210501eucas1p1eb4b4849b1b56e382abbf6d28bfbef2e@eucas1p1.samsung.com>
 <20261210-lz4-vendor-upstream-v4-13-3e06db958eee@samsung.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 21:14:09 +0000
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: BD196140003
X-Stat-Signature: dg6mygpwudr577cop6fcb5u73crt8cmd
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797023652-466142
X-HE-Meta: U2FsdGVkX1+ioGLaRZjvlHEV++Tr/A36tShlEjSXsqK+jgv3/ge1TdMxh0xGiCJNkciaYqTFHK6KI2PrtHH5seWoGLr/TgHPG3KLc4rmi/uT3ctQua4aP7ivnlqegKVLNCMGxNzO0Ud2irnrvaYkFdHZ3XzG+IGBiFBUK8I7mK4RHBMujsVzU6ufqe+fuN2O31Z1MOvFMWIWp+Q9UfqTVhHtdb1lpC0cRvwpCKxLlU8wRj5iFXwWMmWjUa6ZJfQydR3h6/7yf9OkPO+ZtR+UOmqPo0p2ptbls77Ecb+wmQaL3LTMoDHbwnfZAlujW2bGKHA4i3Zb1ZQewciWbelCxkE5K7Rf3SFxES4AyVrucp70CJThv2OPSnhAZn9iLrFI9xf2vjp4/gh5UJuVEhEYavNdg/Au4xLptfnuadgJzlUtT/V4JsGGhGa+HDSEA7W0fVScGUXLFh1rF+Qa8hd9jeZMLnnXASZHqzJ7vFimQQmdB6S9OaB0MaWuUa+wMs0O8Uvs2X0MpbtOtFLIllI8QsMeOkgBhZmaqF0eYOy0EW3PJFGyKOLfjSZY5jJDWDYCTUX9dTiMVeb5LfeXD6wZS7177ElcT3XB/xAk17eRnoboOfsvItZ7vov0vjdTLFVT9P3bxwbnWBxWJaHP21VQISEZlKs4U5cdLV6D/TjpeS069JZ0q+294fzjj3atB1N3MOzJ/dvDhlVBJdZDMlc3/xzVFhOaNP9XxmkIHHgztlBnsqkVqOwJgTohCKQnTYq+R+w4cpUHnAa3nzImHVPiLjFLSRpjJk1+/2OGvrrd5XXneQPb+rsYLADRa6AqsYunX3yXj1P7/gzew0eW9aB74PiRvHRAPbE/5ux0793qSf312mepmAi1a3Fy/J0BY/cFldsiRMuK+Vf4V53jTjX4WBfR89ooCNwbwCzbrnqHGVHh5N3FdtW0dEtorlzNZU+qjofQibcFUr0ktjTQwLU
 FbZtPW6P
 KJCRLDhV5qj1a2TMzayHYJ21r5BioUTGfj6abc4xh/BfG2YFRFBVD61aqrqGkp4C2awchMb5zViw9ljYNxDtyKYr98iGOVxGH4wnoAOkUnfi4ZcaFup8BjmCBGs5ci/9otrCvoJT1L3lgvfrLjoPz3lJG9Gw4FQdwqFGud3zxMKGfglWwp1SCMM7DZ91ibeAX2aVlNyZT6jXbJY/UaQMteEAhd6yDVYxtBBSWqSL9VeSI+PuD9jzG0x4GEQd9/7GAcHPjBoS+hX8xPH5M+M6R5oqA2N6cSGLkoWxEySPD/woRrpjQ3kLsiQzxjjVppwzMR9I7YwFc1kRhiQOfIXMLDNDRWf/1lDzD8e8pLZvFXSqVtWZq+p5ZG6z7uuxp9ll7Mz+BE9I3BgRn8jbknYP2sy1fXW4+ZnuvcXB615An2IM7+RR1jt0wL91F+L8gidfgbJGjyuuO0SvJa+Eu6MwO3mnd1Oy96GBOQoMRD8jNyVpmYn4XrzJeeobLhya5FegXO12XjEE0lxoeuCqGnLDVSyLM9wgPj6BH4N+hVOCM5c2E3+4S7qY0x92txbNu4NizOoE7JmOxjQ0qjDYUw4tNiabz6yDXuWGqlUSQB8JDT/HBOwGJum4pA4hDYQIbmfeZPjxGrxfXhUiuNnXFWPo9gIwil/1OflM2CrUob5yg8iUn2UDq5gd0tBZvWpA2EGq/ZlA4aJAzuLLPyHWiFQwmCciS297+BeXnLXq2KJmzOk0AZr6FIEThvvFFQayXNVP7Xe82lmp4RTC8DwIAWoPmKx/MXOYq7Xdp+1SSnVai24D+KK5B2WH2Z8CNjthV9KQLzQLDUHNb28JCxX+FuL31+4XqZw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] lib/lz4: out-of-line bitcount calls in LZ4_NbCommonBytes()
  hot loop
--

commit 5e875a0923dff76cdf96f6b07d8d6153df50aa21
Author: Michal Wilczynski <m.wilczynski@samsung.com>

lib/lz4: switch the compressor to the vendored sources

This commit replaces the forked LZ4 compressor in lib/lz4/lz4_compress.c
with thin wrappers around the vendored upstream/lz4.c, makes LZ4_stream_t
an incomplete type in include/linux/lz4.h, and adds wrkmem alignment checks.

> diff --git a/lib/lz4/lz4_compress.c b/lib/lz4/lz4_compress.c
> index 2a397bb2c661d..941e32a19ac97 100644
> --- a/lib/lz4/lz4_compress.c
> +++ b/lib/lz4/lz4_compress.c
> @@ -1,937 +1,101 @@
[ ... ]
> +#include "lz4_deps.h"
> +#include "upstream/lz4.c"

[Severity: Medium]
Does switching to upstream/lz4.c without defining LZ4_FORCE_SW_BITCOUNT
turn LZ4_NbCommonBytes() into an out-of-line function call on targets
without compile-time hardware bit-scan instructions?

Previously, lib/lz4/lz4defs.h implemented LZ4_NbCommonBytes() using inline
__ffs() or __fls().  On RISC-V with CONFIG_RISCV_ISA_ZBB=3Dy that used an
inline runtime-patched Zbb ctz alternative, and on
CONFIG_CPU_NO_EFFICIENT_FFS targets it stayed inline via generic___ffs().

Without LZ4_FORCE_SW_BITCOUNT in lib/lz4/lz4_deps.h, LZ4_NbCommonBytes()
in upstream/lz4.c uses __builtin_ctz*() / __builtin_clz*().  On RISC-V
(where KBUILD_BASE_ISA omits _zbb) and CONFIG_CPU_NO_EFFICIENT_FFS
targets, these lower to out-of-line __ctz*/__clz* calls in lib/clz_ctz.c.

Since LZ4_compress_generic_validated() -> LZ4_count() calls
LZ4_NbCommonBytes() on every match, this puts a function call and
caller-saved register spills in the innermost compression loop (and a
cross-module call when CONFIG_LZ4_COMPRESS=3Dm).

Defining LZ4_FORCE_SW_BITCOUNT in lib/lz4/lz4_deps.h for these targets
would keep the bit-scan inline via upstream's branchless fallback.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-lz4-vendor=
-upstream-v4-0-3e06db958eee@samsung.com?part=3D13

