Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7B8CE606A327
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 21:14:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P05Ei2ca
Received: by kanga.kvack.org (Postfix)
	id 98B5D6B00EF; Fri, 11 Dec 2026 16:14:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 93C7B6B05B1; Fri, 11 Dec 2026 16:14:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 809F96B05B2; Fri, 11 Dec 2026 16:14:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 10C716B00EF
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 16:14:13 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 7400180BAB
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 21:14:12 +0000 (UTC)
X-FDA: 85532955144.17.1169B87
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf03.hostedemail.com (Postfix) with ESMTP id C7A232000E
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 21:14:10 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=P05Ei2ca;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf03.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797023650;
	b=Og+/mDwgvUlICzg9OV48oCRsBhu/HeaxxafqUlhO/Z3FGXcsskpRQge9jkHcJFF1pAwX45
	/V4DMuZL1P0TfbgRp4wDcdsPX+RbFSa8IL7j4iQya+2Q8I7aUbcAAtXa6IUBTaJCIm/ZfD
	45OaTNtTiCxoSCOL/wrqW53PpvEFcb0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797023650;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ZxQE6k01Hwjbp00RJ4T28p+mUXXIFm4OpghSF1NWC5A=;
	b=o2Jd1fbqBWfPaQ1q+1jBBRgodRfGCO1C81pm4N9pz0VzOtgA6lTmHDR8Sjep3T5sAlHeKj
	XqKWaYxw4My1rGPIkPmhG2H5xnQtTM/LMpezjZYUv4E03tDUArONcVN6owMVvMn3BhtVjT
	lNkBpavdMyxtNn86Nr2TF3AX3qProHc=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=P05Ei2ca;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf03.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 15EDD61D14;
	Fri, 11 Dec 2026 21:14:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F0F081F01563;
	Fri, 11 Dec 2026 21:14:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797023649;
	bh=ZxQE6k01Hwjbp00RJ4T28p+mUXXIFm4OpghSF1NWC5A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=P05Ei2cah3o7lIM29SgsfJxOlxXUl4Vbl2agLC7UGzvizrs6/IMD6Ev7ahSAXJYTD
	 5uzWpQkixeHWHB621apAdDwnPeVcA37uyEB1IcqVMuLWE4KrEhgP2qAW9T9mU7zyyj
	 NojA9lLlfw6Eyqmm0Mcyh4IQTpsiDh9fm+2WJL6bKb0La7C5e1COKiASSvby3e/DlN
	 Q7SoJ9sWiDhap7Jg3182IoRxl/Z4H0RLwtkOUh3G1Vx9jrTePw11qZpeBX+iMZuHrr
	 dy74ajFV4LdFAMw38lkrLRqeEpqFzYtW1bXEWQ7VwHyopk//t/DEXyIYnSreKAj3zT
	 3PzYhcWg0VebQ==
Message-ID: <sashiko-outbox-264603@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 06/18] lib/lz4: import upstream LZ4 sources verbatim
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
In-Reply-To: <20261210-lz4-vendor-upstream-v4-6-3e06db958eee@samsung.com>
References: <20261210-lz4-vendor-upstream-v4-0-3e06db958eee@samsung.com>
 <CGME20261210210447eucas1p1b58a2338567ba43262317ee604df6902@eucas1p1.samsung.com>
 <20261210-lz4-vendor-upstream-v4-6-3e06db958eee@samsung.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 21:14:07 +0000
X-Stat-Signature: zae3fz5c9ky7eh3xkmk6q8opc1yurexq
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: C7A232000E
X-HE-Tag: 1797023650-542207
X-HE-Meta: U2FsdGVkX18RrMMYBJk2w3Bn6a3HNePmRxmKg+ETYO0hcUBIJuSTCU5vHY63h68hW3jxt9jtiOKrV8I/88LjucEu0F7UuIFFQHpQ14BaX6JCzYHOZMWoIG6iCPEsGV7VAJJzEarjLEDRkmNSZXcjMUKxlNi+leANZqqPMO9yBYtdV7Oj2HUSlYGFGJf3UxnDUx2eSOs0X0Jhrln6LeUIcUrXs4D9msPSBsjMjDzta1UNswOHCGGk6melvBPeHgtS9+rrn7CMVwM5Ssmro5CWtaybqfHjIJ0ZCeF0/4vw+QgxBK+URH/3AiaUQFiGjBZsjpQ6Cf3DSFFzIJaoz3pHjV2PMy9nRNukjd0qYx5Y6zm8Ua7nZKAnNG6vItFG6/xKqmAGPpk9SIDqit2S4iw8pkgu/VkKAsSA/rI/nGn3ulPnJL3S3NQdBNuxQQkx1PYlRg5zCMuB4/sjOXb2mSe2Htxf3hZyBDxA0J3f8vDoy6yXxtLvXpF788tTmKnrE6fMbo2lg8MFfNzQ/TS7yEaIY1Y5W4+ptpgHYrNJnc4DtTqckGd1IHSxRfA/GVXWpnrjE616fqOtqf+7PA2BTGBf74PJMJqwEMKWIUsPMYAGXBUjk27I+pYeKAxe0xGahHsqgVkz/l+e24Yn/IJW6a+NJ5Kc/q6f2czsfoYxKavPgMCoeHgW9cRGxp0fkFt2JJ0cohdrwQXqR52ERrRWTjQjaiHWY3zko7Nves8MXzpBiNsMHKKt9Rlb9HG+oo7//+GSW4Joes3weGZtkDIc4PE2cRKixuBZg0Lt1i7bx/pEt5u8LNMY6mnqEd6/UcYk+tsPyP1tCrQbPDVGSgo420du+HhocvI6jCDL2KFy4QOq+XNrC/2sZI2ot6y9ggmcqm2HKUaAh5vC+e4qSMYYmUnQUifgbxkL2HfJ9d9q0Lt5/rGiyGNiz0kKs9CIZSrDC2/yMZ1vXD4nYZOFG4mUNE7
 fmNJ0gH2
 EesW68x8FJowt20N/SL/0ZzG/Y+CO7YZOGpBSiR8V0X6W/pgrRaYWDrVt8B5m/7nxv1D0EjRqmVVq9BSt11TZ0U2+wWCfmoYzZ7bJhUH8qsIfvL8/Gr5T+JvjxA67qk53Dus71+GT3wjI+dgYieOpW3nUfQZGu72LnwMouCoiw8ZLIf1lbX36ZYqghl8VThjzHYoF80v5A7u9IpMbTZa7C6wBM8+XF0G3Q/VE5ToIB5yDOkpFFGFwuxbdecHbXBenbiMLkSBDeGOMLdUig/2sAUKlKOv81oXv6I2u7rQMENT71BhC5VzHKIIBmu3d9cQTKkVWPBacwgo7QU2CYtHNtOl/Tg552/xFKWorsH5dJUduJTgcnNowhYqAQS8S55yj0IdH9tItuScdPTDlZW+xWm4ligWP5DjInuMHqGl5fzgcXe23RJTyoYM1sZNX9Hy+OIaoOGOQ9YXSY+vBQdfReBGvTsINnVahy2BEi5/bc58ZJMyu/x3AaUUSEUr8Qavh5LzJzCTOaYjOawIgXPoEUOnlQPEql2ZKTEByTLYOjghA+jhAXrNMmS3NBcxq2bTRB9m3BbYO3YdkxO0dlXSwoLyD+uhmOv3PF/WhOGdUSoNoPaKtF3GdtW4ByHfXdhKPehXYBhGIk1RYFmTKxSGstKeC1FIZ1UYPTEf9atD1VNydQWdIZz+C5AWMzONCR+Q3CnyKXCzljN/mEwDL8b8Gbs+e6CvLmPzpOTUGHEOJwBhebm6eRVeIftuAzUIIU0S6aVacUTJb9NX9zyCpPcuYrxyCEUOAwO7aurdZPIRdSPiYkCP8Aj6pLbKNJqJvbUQKPhAT0zfUhOuKBuhyQsluYMIrg0xtvBjaxuUrpKiXwD9H1MapNX4unqgRFV3Ydjcep7QUNzEaWqO0MlDo2XkPT83gBOeqk0ZneGHkiExnO2qij20TvFVtgGLtHjKQziO1zlH30O+hFVEr/IA=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] lib/lz4: pointer overflow check precedes MINMATCH in
  LZ4_decompress_generic()
- [Low] lib/lz4: missing SPDX-License-Identifier headers in imported
  upstream files
--

commit 582ca94a1f9125089e85dc8ec46ad0f96165c3a9
Author: Michal Wilczynski <m.wilczynski@samsung.com>

lib/lz4: import upstream LZ4 sources verbatim

This commit adds four unmodified upstream LZ4 v1.11.1 source and header
files under lib/lz4/upstream/ without wiring them into the build yet.

> diff --git a/lib/lz4/upstream/lz4.c b/lib/lz4/upstream/lz4.c
> new file mode 100644
> index 0000000000000..2ab4a114f1414
> --- /dev/null
> +++ b/lib/lz4/upstream/lz4.c
> @@ -0,0 +1,2955 @@
> +/*
> +   LZ4 - Fast LZ compression algorithm
> +   Copyright (c) Yann Collet. All rights reserved.
> +
> +   BSD 2-Clause License (http://www.opensource.org/licenses/bsd-license.=
php)

[Severity: Low]
All four imported files (lz4.c, lz4.h, lz4hc.c, and lz4hc.h) omit the
SPDX-License-Identifier tag required by
Documentation/process/license-rules.rst, and scripts/spdxexclude does
not exclude lib/lz4/upstream/.

This triggers SPDX_LICENSE_TAG warnings from scripts/checkpatch.pl and
failures in scripts/spdxcheck.py.

[ ... ]

> +            if (ml =3D=3D ML_MASK) {
> +                /* after match length extension bytes, at least 1 token =
+ LASTLITERALS literals must remain */
> +                size_t const addl =3D read_variable_length(&ip, iend - (=
1 + LASTLITERALS));
> +                if (addl =3D=3D rvl_error) {
> +                    DEBUGLOG(5, "error reading long match length");
> +                    goto _output_error;
> +                }
> +                ml +=3D addl;
> +                DEBUGLOG(7, "  long match length =3D=3D %u", (unsigned)m=
l + MINMATCH);
> +                if (unlikely((uptrval)(op)+ml<(uptrval)op)) { goto _outp=
ut_error; } /* overflow detection */
> +            }
> +            ml +=3D MINMATCH;
> +
> +            if (op + ml >=3D oend - FASTLOOP_SAFE_DISTANCE) {

[ ... ]

> +            if (ml =3D=3D ML_MASK) {
> +                /* after match length extension bytes, at least 1 token =
+ LASTLITERALS literals must remain */
> +                size_t const addl =3D read_variable_length(&ip, iend - (=
1 + LASTLITERALS));
> +                if (addl =3D=3D rvl_error) { goto _output_error; }
> +                ml +=3D addl;
> +                if (unlikely((uptrval)(op)+ml<(uptrval)op)) goto _output=
_error;   /* overflow detection */
> +            }
> +            ml +=3D MINMATCH;
> +
> +#if LZ4_FAST_DEC_LOOP
> +        safe_match_copy:
> +#endif
> +            /* literals copied, match fully decoded (ml includes MINMATC=
H), offset not validated yet */
> +            if ((checkOffset) && (unlikely(match + dictSize < lowPrefix)=
)) goto _offset_error;   /* Error : offset outside buffers */
> +
> +            /* end of block : the last LASTLITERALS bytes must be litera=
ls */
> +            assert(op <=3D oend);
> +            if (unlikely(op+ml > oend-LASTLITERALS)) {

[Severity: Medium]
Can op + ml wrap around after adding MINMATCH and bypass the output
bounds checks in LZ4_decompress_generic()?

Both the fast and safe decode loops check (uptrval)op + ml < (uptrval)op
before adding MINMATCH.  When dst sits near UINTPTR_MAX (such as a
vmalloc buffer on a 32-bit kernel), crafted 0xFF match-length bytes can
leave op + ml in [UINTPTR_MAX - 3, UINTPTR_MAX], wrapping it to 0..3.

The checks against oend - FASTLOOP_SAFE_DISTANCE, oend - LASTLITERALS,
and oend - MATCH_SAFEGUARD_DISTANCE then evaluate to false.  In
usingExtDict mode, LZ4_copyExtDictMatch() overflows dst with the huge
ml; in noDict mode, op wraps to 0..3 and triggers a NULL-page write.

Adding MINMATCH before the overflow check, or comparing ml directly
against (size_t)(oend - op), avoids the wraparound.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-lz4-vendor=
-upstream-v4-0-3e06db958eee@samsung.com?part=3D6

