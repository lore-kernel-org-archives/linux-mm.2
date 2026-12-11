Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BC97F606A31A
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 21:14:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zp5WVNpH
Received: by kanga.kvack.org (Postfix)
	id 304A86B05B3; Fri, 11 Dec 2026 16:14:19 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2D3B26B05B4; Fri, 11 Dec 2026 16:14:19 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1C2606B05B5; Fri, 11 Dec 2026 16:14:19 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 9AFD56B05B3
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 16:14:18 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 96CD3160B6D
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 21:14:16 +0000 (UTC)
X-FDA: 85532955312.24.9141767
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf27.hostedemail.com (Postfix) with ESMTP id EBC134000D
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 21:14:14 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Zp5WVNpH;
	spf=pass (imf27.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797023655;
	b=KFhJ32SDUfdVRG9gAPkPflWkF6B7X1vhByNlMExPj6u6sU+2dgRDAF3nA+JK8Bqz60qKj2
	66rg7Crey3Ykgi1au1+dihX8d7QMG9vhSBhq78YduT2Lg/2qcvBeC/llWcVHCK9ypMPriE
	vpne5y31Zjh/YBMEvpp0F3BgSFZFmG8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797023655;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=jOQ+rSyQpvrR6T4dA9MiEU1IL7TfR40En/MB2QNU3/g=;
	b=ZptQ6OKbJyU47ew7e2YQz4pGmPqIRjA+uKaTlhrxTRG2Ut3xrkd84oxncCj9Ftc4bmRe+B
	ezaRalE+5VA+NcgE4iLjB7hx136XDDcOtukKkSHnBERd8KOBe0/9h3BGIUBmXnYEIvSw+k
	NxXstrt4BOOr06o+zzNKNcyd0brrEGY=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Zp5WVNpH;
	spf=pass (imf27.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 8F9E162010;
	Fri, 11 Dec 2026 21:14:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7C3131F01563;
	Fri, 11 Dec 2026 21:14:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797023654;
	bh=jOQ+rSyQpvrR6T4dA9MiEU1IL7TfR40En/MB2QNU3/g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Zp5WVNpHuzXP466EMd1z69Q1kTerxBtiByd+XSHcHWPkMu0vcVhCqcKUOaZ6pFmS3
	 RxAkSM9IyHJ62ZkjzoRyu0fFQERobc2/8YDK5qREZa9yY8xmHowvI1BBESeD1Wj6jC
	 RwS6tx13sSzKCtbuuhk1MoEyaxlUPfzDXCAqwlzcLKAbzAmwvRqqkR3TwY+QyAaph4
	 qP40CESpNmmbgZU1IpCe3huayZREdHl5UCbDg2bkytYBYZYf81fu4mgHaiMmYZqn5n
	 DiKecZYV9ttjdtR9WYE6pnYo7sCbz88/NJPYRAGpzs2C+S+oAI95w4GxRAYHwxYMjP
	 gdBoHVtEZJ97A==
Message-ID: <sashiko-outbox-264614@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 17/18] lib/lz4: add KUnit tests for compression and
 decompression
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
In-Reply-To: <20261210-lz4-vendor-upstream-v4-17-3e06db958eee@samsung.com>
References: <20261210-lz4-vendor-upstream-v4-0-3e06db958eee@samsung.com>
 <CGME20261210210510eucas1p25945e903b1d580c908abc0f28163053b@eucas1p2.samsung.com>
 <20261210-lz4-vendor-upstream-v4-17-3e06db958eee@samsung.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 21:14:12 +0000
X-Stat-Signature: iaxus6i845rjakrcpsw9sontm9aa94ye
X-Rspam-User:
X-Rspamd-Queue-Id: EBC134000D
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797023654-322545
X-HE-Meta: U2FsdGVkX1+i6AfxQ6K9Ep+uPXqj1SCRMG6lpyu0UlHS+4fYnMriFdAlkJbql2eSwukN1//grpC/0oEGxczy8/o3BQt4iTB3sn17p06UkQwqfLaur4jRhqFUh77BV8eiH57TmZ4gUXw8lrkMsDSH5PvKFVAXyiwlNWJI12OCigZnV2ZLeykM4zfk41HvH/zaqgmkuyvjlwr0dZHnlnXlXObn47pAx+bS0ded5lvXxmXbaA8UOUUzK+cjsFCJkJiIfj/KnCz34LxpCmbPdoiz5WBD9f7qGhmyZC6+hWypqidfgDRYjJ02RBVxMCfgQg1RXw/XDJJvmglrDSvVAtgUSostBhYAiwx6/ynrdRhETDogDURsiYcrbIVpvdYXfEtbxRI6KRFNGtU/JVM5jkGR+s9Z5Yhhorm0qFUNF77XJFHJd7QHCeqwLMgeAstvGfVL6NOKhcmK/znpoK0qAMg+8/0tQx7tBqyLt4VP2G5I789/DWmJyJuJx2UHn76pnCn6RUUfnR1hvxBBF6K2V/RxH2ruRDaID42DQrXCuKX3K1VdN7h0ZIm98ZWYKyq4wCwVb4hWfCPoI+DEVLFuK4aLmaBCrFYoGqW1Pk6ALQPyb5e/BfuJaMb0/AqLpCl/cfUhES77CwiFrscEgXV0JXfcI3QjrlpO6jxHfIwEiu/PZT/51BVxITQBMZcum99jieyZcviVP0/iiQ+nJ0o9NVdxzDof6XtXEtgXlK7S6SIFjjoYAVbagmNTapH1GnCxe4AuRunoK6rNkL0i5Vitsjygdm4Yy9PUPKSuYWhCMen51qf9/z7v0LTHgsjIP9S5scwKB8ky4hsUBnRp8Dl5v7HTjzfxm2hyvM5T1UWze+I7D2hoOyY7cEeWem8H1cvgD6v71JKzbT0PFp8Tq2PO+lBmA1/t1deRu0faEywLCjvblzQ7VGU09ANc+KApj00VWX4KaKGcXAfiCCxF6Gu+lHR
 JXJ29Fms
 owZ8qfMN/J+pNTX+B7LR7P2u8W5Z0O1tF+VmwbmojJapjSwIHji4bN+oWAUCbviMzrV7octkZzAyO9P63xlmXDWTz+rhh6hGk5GEOcgqsDwkIxeWmkrNb8dDLh0t1w/VaV5RnJhl9alDliGCFOiZ9rchYadct8BUfot/y9ZFbecjF46aTmx3aVpeiVr9dc618hSZ/YSkL1NRfklWohKksy1NEPQIW9mdHggoK3/05G4E6ZTuLVJoQMu7KUehnfDyI1+KjfHTBgA9VoRf6a0OQbb478dkT11UG7h1uxqhqMLFHuDHP1jE2gJrD96qtsX8YxpcWzwJCJt6e6XrxqOLm9ZQc78+XDgQQtaLpIjOhboKZC8emi+P1W/CgDov3+1l+109m7N3E6tnMbcXb10dD+3V/bPkRZUIl9AZD6GFfEnNnekUCswXYb1l8SYQPMgHOxN5sjOCgoybTMLRkipIpPdvloiPO40ZutnRvvcSFywBo78BHGg7pg0Vvhn8t2iuZ5dBLN6B+xcjooP0kmDZdLadZ9qjbhaFNiJ0MEcRdm4JP0t/15AnBLQvGiPZ+vQ5vFOmckb9Wh+F8WtyedlhbRM0vtAYMPGomfuFt3ePfYS8WtTmmH7QXQURZgf5qjQGVLfOQlBrZq47oIgyfXS0PiDYWi35Hlc4O3e9c4Nvuy7Pcn5DSFQePTdm+rQM/pPvP2NKfZbYXZpv6Ka+r89utMlRdS6q4DNvH0SdQBQ2KL7B01BofmpYpY3FWP4xo2kksnSLvtCSjMh1E2SzaWG5YJRKkuDVeXW2PTEDzJJ1yakxGv+/rT+svITNBysuGutKtC4zGzcsMiEXjMZuw5c3B8cRWsw+bY7W/heAmSNTnRTi6HsyCXBw4rbD0MQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] lib/lz4: missing cond_resched() in long KUnit test loops
- [Low] lib/lz4: heavy KUnit cases not marked KUNIT_CASE_SLOW
- [Low] lib/lz4: KUnit decompression tests reuse populated destination
  buffers
- [Low] lib/lz4: KUnit HC dictionary test does not match zram lz4hc path
--

commit 273b70795e3f675527e4d1c4ae634bebbfebf097
Author: S. Biplab Raut <Biplab.Raut@amd.com>

lib/lz4: add KUnit tests for compression and decompression

This commit adds KUnit test suites covering LZ4 decompression, compression,
in-place decompression margins, dictionary paths, and LZ4HC levels.

> diff --git a/lib/lz4/tests/lz4_kunit.c b/lib/lz4/tests/lz4_kunit.c
> new file mode 100644
> index 0000000000000..627c7b33497df
> --- /dev/null
> +++ b/lib/lz4/tests/lz4_kunit.c

[ ... ]

> +		poison(dst, size);
> +		r =3D lz4_dec(c, dst, csize, size);
> +		if (r !=3D size || memcmp(dst, src, size) || !guard_ok(dst, size))
> +			fails++;
> +
> +		poison(dst, size + 37);
> +		r =3D lz4_dec(c, dst, csize, size + 37);
> +		if (r !=3D size || memcmp(dst, src, size) ||
> +		    !guard_ok(dst, size + 37))
> +			fails++;
> +
> +		k =3D 1 + prng(&s) % size;
> +		poison(dst, k);
> +		r =3D lz4_dec_partial(c, dst, csize, k, k);
> +		if (r !=3D k || memcmp(dst, src, k) || !guard_ok(dst, k))
> +			fails++;
> +
> +		poison(dst, size);
> +		r =3D lz4_dec_partial(c, dst, csize, k, size);
> +		if (r < k || r > size || memcmp(dst, src, r) ||
> +		    !guard_ok(dst, size))
> +			fails++;

[Severity: Low]
Could the later decompression checks in lz4_decompress_test_roundtrip()
silently pass if a decoder omits writing output bytes?

The first lz4_dec() writes src into dst, and poison() only fills the guard
bytes past the capacity, so dst already holds the expected plaintext before
the oversized and partial calls run.

The same happens in lz4_compress_test_dict_stream(), where
LZ4_decompress_safe_usingDict() reuses out right after decode_with_dict()
filled it with page.  Clearing the destination buffer before each decode
would avoid false passes.

[ ... ]

> +	for (it =3D 0; it < LZ4_KUNIT_INPLACE_ITERS; it++) {
> +		int size =3D 64 + prng(&s) % (max - 64);
> +		int csize;
> +
> +		gen(src, size, &s, 10 + prng(&s) % 85);
> +		csize =3D lz4_comp(src, comp, size, cbound, wrk);
> +		if (csize <=3D 0 || !decodes_to(comp, csize, src, size, ref))
> +			continue;
> +		if (!inplace_ok(comp, csize, ref, size, buf, bufcap))
> +			fails++;
> +	}

[Severity: Medium]
Can this loop trigger soft lockup or RCU CPU stall warnings on kernels with
CONFIG_PREEMPT_NONE or CONFIG_PREEMPT_VOLUNTARY?

lz4_decompress_test_inplace() runs 30,000 iterations of data generation,
compression, and two decompressions without calling cond_resched(), which
can monopolize a CPU for seconds under KASAN or slower emulation.

The same applies to the long loops in lz4hc_compress_test_levels(),
lz4_decompress_test_inplace_worst_case(), lz4_decompress_test_roundtrip(),
and lz4_decompress_test_malformed().  Calling cond_resched() periodically
in these loops, as lib/tests/memcpy_kunit.c does, would avoid stalls.

[ ... ]

> +/* zram's lz4hc backend: reset once, reload the dict before every page */
> +static void lz4hc_compress_test_dict_stream(struct kunit *test)

[ ... ]

> +	cstrm =3D lz4_kunit_alloc(test, LZ4HC_MEM_COMPRESS);
> +	dstrm =3D lz4_kunit_alloc(test, LZ4_MEM_DECOMPRESS);
> +
> +	gen(dict, LZ4_KUNIT_DICT_SIZE, &s, 50);
> +	LZ4_resetStreamHC(cstrm, 9);
> +
> +	for (it =3D 0; it < LZ4_KUNIT_HC_DICT_ITERS; it++) {
> +		int c, r;
> +
> +		fill_from_dict(page, dict, &s);
> +		if (LZ4_loadDictHC(cstrm, (const char *)dict,
> +				   LZ4_KUNIT_DICT_SIZE) !=3D LZ4_KUNIT_DICT_SIZE) {
> +			fails++;
> +			continue;
> +		}
> +		c =3D LZ4_compress_HC_continue(cstrm, (const char *)page,
> +					     (char *)comp, LZ4_KUNIT_PAGE,
> +					     cbound);
> +		r =3D c > 0 ? decode_with_dict(dstrm, dict, comp, c, out) : -1;

[Severity: Low]
Does lz4hc_compress_test_dict_stream() actually exercise zram's lz4hc
dictionary path?

In drivers/block/zram/backend_lz4hc.c, lz4hc_setup_params() primes one
stream and lz4hc_compress() copies LZ4HC_MEM_COMPRESS bytes from it via
memcpy() before each LZ4_compress_HC_continue() across levels 1..16, while
lz4hc_decompress() calls LZ4_decompress_safe_usingDict().

This test instead reloads the dictionary on every page at level 9 and
decodes via decode_with_dict(), leaving zram's primed-stream memcpy() path
(including optimal-parser levels 10..16) and HC
LZ4_decompress_safe_usingDict() uncovered.

[ ... ]

> +static struct kunit_case lz4_decompress_test_cases[] =3D {
> +	KUNIT_CASE(lz4_decompress_test_roundtrip),
> +	KUNIT_CASE(lz4_decompress_test_malformed),
> +	KUNIT_CASE(lz4_decompress_test_offset0),
> +	KUNIT_CASE(lz4_decompress_test_overlong),
> +	KUNIT_CASE_SLOW(lz4_decompress_test_length_wrap),
> +	KUNIT_CASE(lz4_decompress_test_inplace),
> +	KUNIT_CASE_SLOW(lz4_decompress_test_inplace_worst_case),
> +	{}
> +};

[ ... ]

> +static struct kunit_case lz4_compress_test_cases[] =3D {
> +	KUNIT_CASE(lz4_compress_test_bound),
> +	KUNIT_CASE(lz4_compress_test_limited),
> +	KUNIT_CASE(lz4_compress_test_accel),
> +	KUNIT_CASE(lz4_compress_test_destsize),
> +	KUNIT_CASE(lz4_compress_test_dict_stream),
> +#if IS_REACHABLE(CONFIG_LZ4HC_COMPRESS)
> +	KUNIT_CASE(lz4hc_compress_test_levels),
> +	KUNIT_CASE(lz4hc_compress_test_dict_stream),
> +#endif
> +	{}
> +};

[Severity: Low]
Should lz4_decompress_test_inplace and lz4hc_compress_test_levels be marked
KUNIT_CASE_SLOW?

lz4_decompress_test_inplace() runs 30,000 iterations (over 10x the work of
lz4_decompress_test_inplace_worst_case()) and lz4hc_compress_test_levels()
runs 1,440 HC compressions.  Without KUNIT_CASE_SLOW, KUnit warns once a
case takes 2 seconds or more and speed!=3Dslow runs cannot skip them.

In lz4hc_compress_test_levels(), calling lz4_kunit_alloc() inside the level
loop also retains 12 work buffers (~3.44 MiB) until the test finishes, and
levels 12..16 all clamp to level 12 and repeat 60 full optimal-parser
iterations each.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-lz4-vendor=
-upstream-v4-0-3e06db958eee@samsung.com?part=3D17

