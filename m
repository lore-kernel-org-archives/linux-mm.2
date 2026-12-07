Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A0B44606A31F
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 07:17:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VoCJPgMG
Received: by kanga.kvack.org (Postfix)
	id 790316B05B0; Mon,  7 Dec 2026 02:17:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 740DA6B05B1; Mon,  7 Dec 2026 02:17:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6091F6B05B2; Mon,  7 Dec 2026 02:17:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 326BF6B05B0
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 02:17:13 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 99B5FA08EB
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 07:17:12 +0000 (UTC)
X-FDA: 85516330704.02.01C0574
Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com [209.85.128.178])
	by imf23.hostedemail.com (Postfix) with ESMTP id A2FCB14000C
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 07:17:10 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=VoCJPgMG;
	spf=pass (imf23.hostedemail.com: domain of qkrwngud825@gmail.com designates 209.85.128.178 as permitted sender) smtp.mailfrom=qkrwngud825@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796627830;
	b=7QLKV2IuP80FatfdD6d1l1lWQRUELKUGFiYLYJl+sTcxOtg/ezV8L959+FI88ktCPACDuN
	+KMLGcPyJBXjrbdZM+6E8kCgFfav9TOVBGNAgzDMf406G7kaidf7dRDeMOQMP6en1zhTxf
	ge/g1XZrkcAka+AB7PeuiW4921Vr+o8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796627830;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=m3vOVFRMzS5QSYyfM+UaAUtkhY8dltU34liaLOf5yPA=;
	b=BBSYMitALriBFBkY2CDRV4W+W0bviBGio5sTMcqPD82wc7bpUdH2Vz7slieLxkIkEfcaVB
	6eI2e3gdY6ul/hmpFr/RFCjSCSjhzP1u7vXWV6s1RUuVWEDcCqejRb2aqmOLZg6Ck3q5lc
	be2obB3imiJLsmT44zLGA0iEK2nLwQk=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=VoCJPgMG;
	spf=pass (imf23.hostedemail.com: domain of qkrwngud825@gmail.com designates 209.85.128.178 as permitted sender) smtp.mailfrom=qkrwngud825@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-yw1-f178.google.com with SMTP id 00721157ae682-8b2d14968c9so25880717b3.0
        for <linux-mm@kvack.org>; Sun, 06 Dec 2026 23:17:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796627830; x=1797232630; darn=kvack.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m3vOVFRMzS5QSYyfM+UaAUtkhY8dltU34liaLOf5yPA=;
        b=VoCJPgMG9EvyJVtdAFQogjDypZ4+tpF9M3LoQ3QkbWgGyRpAZoEek7MobtuxXaHv6o
         E/m9tQs5Cyv9ZTt7OUB0O2b2X5kSx9iYNRVyu75gZ5iELoOUZ65b784mkLHzUThNYQ5F
         7cZiNky/P+/VvkTF3D03y2NJk8bqA1tTan15FvN5FCgum6JpePVToaijTgrmcBBjuiAa
         G828lp/lepJikAiG54iBd/Ty6i4mQuDpL4iyFfdbWq8gh7j/+L5k2JV0jmrtRBYfRg/Y
         Fjv6W03+3DQZUZUo/IULAV5sYqFwMr0wynffgVEI/WZeDSbWh0L5OcaZV9y19s+a3rbn
         XydA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796627830; x=1797232630;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m3vOVFRMzS5QSYyfM+UaAUtkhY8dltU34liaLOf5yPA=;
        b=WNVdzVjzLGpMTi9n8oe6xiMidMlR+nVnJppXDArevUG9j7b7+McwvOOgF4gQfJ7jUO
         PoB1fKm++qKX0/6IotF/idkSkhK5c8AULa1kdjyiD4imDF7LFP4yLf/dKcbSIT0taTiZ
         eTOK2yR2Wa08EIeZWetjoea4f8sIxzGGMV/r5ip0gcNaOa5qLHY3HdLzOcwqBCVtRrpH
         feBDC+x0b/KAGyxX+rGwuyMugAIa2Qq9TuLgt5anrtVqgrdRZwGXGi3kuvsTn/7n3yPu
         hfZdMnMel9qeSwDWx0AvNJ6JG6m58+XKeY8jA8K45L8nyMGqzfamkrRuXfbsBH657EYK
         7IFA==
X-Forwarded-Encrypted: i=1; AL+hErGcc+4WdFbNjfThppRz53LjFRC6G7WX66YYApTNdqaaa0Z5EqJC9L+nr2sEwjnHdJ95Pev1MRyCvw==@kvack.org
X-Gm-Message-State: AB4q+uG8Mzet5QUky0CFl3MTQRd2YjIDX04+2ukg3SexBDpAy8PPbhjo
	Ql2BhqxXCeTytm4OT5/U6jpmo9MPj7h9+12tqKEF/aGjPG7vdcT9Icz9
X-Gm-Gg: AZFdTZcsZpRH/Zyhaa1hx8o7knHwN7fgpWKu44DBox55S1KPT8/dvbJbrE5TXzzc9nV
	cVlPzBWyl33fa4C9OkTftu35VM6LuavGQ8aQf0oXNkFAFWsRNox3BSYzv186x/FmNsplO7Ez2Ze
	hNKmFGq/IWzSO9u4oD+13gy6deUYQb0yjPvNFEmAoP2tbQLAlTQnp19fxjvYMgnyv2YHcW5KphI
	S92RyV+GC80Or4uwbZbhYDCxzIr/tHtGbuBBYyeaYO5BYpY1fTumACBNXLHlZlNxZ9bTbeJBDuu
	xHbai088+FF4ra3Ra0Wmx1GJjeUpFDiUHyDGZCeTPEWXMjT+3IsGcbLIjkeEQal7h6j5dxlelNH
	IyOZcvmUYTb8G1xA7qavOmKt+8GtnYYLLCDpZcdBpr65xaei8HkCzCZi/Psm1t2iC5OoEHrDPVK
	XT06S9m1vzgHtL5PkhCL4q9rd30bxjwPw5RQUlJuZrEGDmg3Dlr40syQoW/zCqWP5OD49vqOBYK
	jmJvieFl/7cIX/i4JRR+A8r/45F4f4w9VDuu5SI/QMr213jerquHmimMNLCwsYk89z47wHGfjSb
	PRtKuD32vz1D4Zc8MGxFd0poYUQt8nVtDi61ZDfYuSqka9WGwosxdPuVOXHbRZf2oMZ1Vfjjd6R
	3eZEJx3qm3fHxSy3XItFuo8gV6bQBtfB/pRXzdTHMWiUhrx9kIk0G9S5dcmA3i7XH8sAhRtuYS0
	3vGWoyaOwzmvomVZtkKw64SrCc1Xjm5EJ22Y6XXIp9kR67LYu27Ahp7uDVtwvIhAS4fg9FRGbSk
	qrPguHG0tUMvI+2
X-Received: by 2002:a05:690c:4006:b0:8b7:1da7:ad1f with SMTP id 00721157ae682-8b71da7ae27mr554727b3.13.1796627829477;
        Sun, 06 Dec 2026 23:17:09 -0800 (PST)
Received: from [192.168.0.23] ([141.223.145.26])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b6f6990b16sm26174817b3.35.2026.12.06.23.16.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 23:17:08 -0800 (PST)
Message-ID: <9bb70578-26aa-4c94-a3a4-c4d4cbfa2d1c@gmail.com>
Date: Mon, 7 Dec 2026 16:16:50 +0900
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [f2fs-dev] [PATCH v3 00/18] lib/lz4: stop forking upstream LZ4,
 vendor it instead
To: Michal Wilczynski <m.wilczynski@samsung.com>,
 Nathan Chancellor <nathan@kernel.org>,
 Nick Desaulniers <ndesaulniers@google.com>, Bill Wendling
 <morbo@google.com>, Justin Stitt <justinstitt@google.com>,
 Richard Henderson <richard.henderson@linaro.org>,
 Matt Turner <mattst88@gmail.com>, Magnus Lindholm <linmag7@gmail.com>,
 Russell King <linux@armlinux.org.uk>,
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
 Helge Deller <deller@gmx.de>, Heiko Carstens <hca@linux.ibm.com>,
 Vasily Gorbik <gor@linux.ibm.com>, Alexander Gordeev
 <agordeev@linux.ibm.com>, Christian Borntraeger <borntraeger@linux.ibm.com>,
 Sven Schnelle <svens@linux.ibm.com>, Thomas Gleixner <tglx@kernel.org>,
 Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>,
 Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org,
 "H. Peter Anvin" <hpa@zytor.com>, Minchan Kim <minchan@kernel.org>,
 Sergey Senozhatsky <senozhatsky@chromium.org>, Jens Axboe <axboe@kernel.dk>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: linux-doc@vger.kernel.org, llvm@lists.linux.dev,
 linux-kernel@vger.kernel.org, linux-mm@kvack.org,
 Sungguk <sungguk.na@samsung.com>, Marek Szyprowski
 <m.szyprowski@samsung.com>, linux-s390@vger.kernel.org,
 Herbert Xu <herbert@gondor.apana.org.au>, Jonathan Corbet <corbet@lwn.net>,
 David Laight <david.laight.linux@gmail.com>,
 Eric Biggers <ebiggers@kernel.org>, Yann Collet <yann.collet.73@gmail.com>,
 Gao Xiang <xiang@kernel.org>, "S. Biplab Raut" <Biplab.Raut@amd.com>,
 linux-block@vger.kernel.org, Jaegeuk Kim <jaegeuk@kernel.org>,
 linux-arm-kernel@lists.infradead.org, Nick Terrell <terrelln@meta.com>,
 linux-parisc@vger.kernel.org, linux-mips@vger.kernel.org,
 linux-f2fs-devel@lists.sourceforge.net, linux-crypto@vger.kernel.org,
 linux-alpha@vger.kernel.org, linux-erofs@lists.ozlabs.org
References: <CGME20261202173344eucas1p2391f624bfb2029b6da47212f5be17c65@eucas1p2.samsung.com>
 <20261202-lz4-vendor-upstream-v3-0-a53bffa82fbb@samsung.com>
Content-Language: en-US
From: Juhyung Park <qkrwngud825@gmail.com>
In-Reply-To: <20261202-lz4-vendor-upstream-v3-0-a53bffa82fbb@samsung.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: A2FCB14000C
X-Rspam-User:
X-Stat-Signature: tojuhawomfn58zghgk3pi9cp3dsf4ir6
X-Spam-Status: No, score=-13.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HK_RANDOM_FROM,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796627830-824430
X-HE-Meta: U2FsdGVkX19GS+OSRPjTibnwh/Y4dMbDN9P3oELGOe2k+/fdoh5yk/6xf07PYM3Dt27IvnhZvDNlAYrpacx3BIozfs2nim3eQByMr+qPJsgepY9KE5HTv3sC3/Cyoma6rIYaIWX5M51a9kVfyJdjms0cgsj/fKVe5CRbE1UwkwICmOQINvG25cxg2w7lu+4LhX9LVvPlffrG3AAbEITOf7KLzb40v3nXfUDrlfb/4jtygZhhFQdkXcUdaULmS3yRhWlM+nSw4L1gwOTGr3mg8rbD/HcVcQBJGPOJzLeWae6iISihhydL5PGhtYIcdtbxbU9UPQsEWtBwiml9BOHSRi+UU6HL/xti2W5OO3fIcIKZ1niurp61dHkftvsI8w8J3VKy1IHQ/o4v4HQubtmqa252WYptZoy9BVoDU/flewiTqBK4f0OiSN5pGHpYQcELigpeZufbGxCerqWQ2w6/dDzSVzqM+imTRs6vsSDK8Ey8e1xyWvsZIHwgatgX3rysBCgdMKbs8OlBpkeKfZA+ZbwaNv2Tow9mFbBljVYRAuhwguYK+VYKyOqR28Ekj3RN+BsjZ8VedEEOmHMbwE9gUgjse1MtbhI3nW13KrtvWNCy0H1CGBdeXmjtpJMCc5RqTP9eGeItgl+CAgVIOPOKMYFQSePQebmHn8eTK2PYXBdcvfDZTflc9MZsabQ9uo0OgM/G36F39sVAeeElso6mIenQEoZEjz5IsZZZ398gg/9ODPw2y1+b5VGp45eWUIqpuy3mUGN36qC4HU2p/GVOjwiR0fX+QYJCnWBkPl2Dw+zfkyTAKim9EYjAkPnjyXk0jdeHgZWO3vttREGmdHC9i/s5kGVPWpp7XQIYzDhploZmP98f0a0AiGzRV+MKlFcfsLpwwg+HRcyJ21hTCo9hTm2ewMvS3MO74DHatT7bf8gYTolXL0xvd6Is65WWcAK6NWu3k2vtsDeKj38TeRp
 kS6hGkeW
 86awzrGCGG4xgpXatmYhmD75ImJIDbqRHfGktPVDVmYs0TJ7jO8uacGi2DJQxW25WVHsCASMabkfquNdcoiQUKPvED3SDI5Jt0bFcJLatK3vz1YVcxAdM33o8IsRdANrn7+bEbl6DDc/b83ehqubEiydqqRR1nYMyXZbsVV6pNmoR70+YAEU1zx+mK9258Uz0AxNy18dg3r/OcjyXHxwIZdmg/jJdApE43XueMR6iI0dDTNYcUXndqkrG6peErmGXiG2xUvu47G4Jt51IGi4KuEceKwNmP7u2zftRf14ZoZtjL883oNosUtyNBMWcGFUItc6DJd3W5QhpLh0Vi0RRV0rNVNdsDZp9G4QKghbvg2Qg9VrxVZ+zwHzMDDnZnaRpT/otj/7PmfHKpwADjCV8eqiRjbFDmJN86Nsotv907KOXUnBVJsaOpgQ8dSlxAIJN/LVspialTfZE/Hjy9WjhuP4hJFxSxeK9nQkTc3lUPakp+xoHtYGuzs+rgIrSETR5+8zbUVFs7XXzFRKPVqXcHv8ttWJHYHhvhk3jKa1W6HoSbjaFsG56GFYeF+Sfv35GezQJfW1Y4Apakt57sUmqEOCk9qJyr2ALyg1YZZElGcNXBEJsz16u4WjwyB8deFVZFl4LuR/F8S90Gjc9EPMTsj20+TVngj4yFOturqbnKilJDm32hhUbPConxnRI5MByBwMGVUXOMXlLGLq2an69BqzB7VvuNSxHak2Q7FoHJ39gVnyWRAyyCMDBtTFxITQqZ98QSQ+KT/3QybNb068NshGbUzRbvQRj9xzNTvsBW4pRjB7MVU8k1tzq4R0qBz22IVgv5XnRhoi0/kXOBWCUfQ5lE2cNGAJ07CHnnOpUDsBUq7A0t1NQI0Hu5JBTfUJDVGw3OQh+2JlhYn7aHZ+aTHil5g==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

FYI,

1. The 'current' macro rename is merged upstream: 
https://github.com/lz4/lz4/pull/2112

2. Latest LZ4 tag causes EROFS decompression corruption.
I've been personally running latest LZ4 and encountered this recently 
while working on Android.

This was fixed upstream via https://github.com/lz4/lz4/pull/2102
but not released as a tag yet.

Once other merge concerns are resolved, might wanna ask Yann to drop a 
stable release. I'm sure he'll cooperate if it's for kernel merge.

Thanks,

On 12/3/26 2:32 AM, Michal Wilczynski wrote:
> The in-kernel LZ4 is a fork. The decompressor was last synced with
> upstream v1.8.3 in 2018 and the compressor with v1.7.3 in 2017, both by
> hand. Upstream has made over 600 commits against lib/ since, and the gap
> is maintained one cherry-pick at a time.
> 
> That has left real bugs in place: for example, the forked
> LZ4_decompress_fast() has no bounds checks on its input, so corrupted
> input reads past its end and before the output buffer.
> 
> This series vendors the upstream sources unmodified and adapts them at
> build time, so a re-sync becomes a directory copy:
> 
>    upstream/lz4.c, upstream/lz4.h    verbatim upstream sources
>    upstream/lz4hc.c, upstream/lz4hc.h
>    lz4_deps.h                        the build environment
>    lz4_kernel_api.h                  hands the LZ4 names back
>    freestanding/                     ISO C headers -nostdinc drops
>    lz4_compress.c                    the kernel's entry points
>    lz4_decompress.c
>    lz4hc_compress.c
> 
> Patches 1-5 prepare the fork: the pre-boot decompressor moves off
> LZ4_decompress_fast(), which then goes, and zram and f2fs size their
> streams by the library's constants and the new lz4hc_mem_compress()
> rather than sizeof(). Patches 6-12 import the sources and switch the
> compressor, HC compressor and decompressor over one at a time; patch 11
> also widens the in-place margin erofs relies on. Patch 13 has zram
> compress lz4hc levels above 9 as level 9, patch 14 (S. Biplab Raut)
> adds KUnit tests, and patch 15 gives lib/lz4 its first MAINTAINERS
> entry.
> 
> Patches 16 and 17 take two lz4hc changes I have filed upstream as lz4
> pull requests #2216 and #2217, not merged yet, and patch 18 has
> lib/lz4 use the second to leave out lz4hc pattern analysis. With them,
> lz4hc in zram is faster than today at levels 6 and 9 on program
> memory; level 3 stays 0.5-2% slower. They come last so they can be
> taken or left on their own: patches 1-15 do not depend on them, and
> they go away at the next re-sync to a release that has them.
> 
> This is meant to go through Andrew's tree and is based on linux-next,
> which carries the zram rework the lz4 backends saw this cycle; patch 8
> needs acks from the boot maintainers, and patch 5 from f2fs.
> 
> The exported API changes in four ways.
> 
> The three stream types become incomplete. <linux/lz4.h> spelled out
> their layout for the fork's benefit, upstream headers define the same
> types and lib/decompress_unlz4.c ends up with both in one translation
> unit. Callers allocate LZ4_MEM_COMPRESS, lz4hc_mem_compress(level) or
> LZ4_MEM_DECOMPRESS bytes instead of sizeof(), as every caller but zram
> already did. Each conversion patch makes its own type incomplete so no
> step leaves the tree broken.
> 
> Sixteen macros go with them: the hash geometry (LZ4_HASHLOG,
> LZ4_HASHTABLESIZE, LZ4_HASH_SIZE_U32, LZ4HC_DICTIONARY_LOGSIZE,
> LZ4HC_MAXD, LZ4HC_MAXD_MASK, LZ4HC_HASH_LOG, LZ4HC_HASHTABLESIZE,
> LZ4HC_HASH_MASK) and the sizes derived from it (LZ4_MEMORY_USAGE,
> LZ4_STREAMSIZE{,_U64}, LZ4_STREAMHCSIZE{,_SIZET},
> LZ4_STREAMDECODESIZE{,_U64}). They existed to lay out structures the
> fork defined here; none has an in-tree user outside lib/lz4.
> LZ4_compressBound() goes too: a static inline whose only caller was
> lib/decompress_unlz4.c, now using the LZ4_COMPRESSBOUND() macro.
> 
> LZ4_MEM_DECOMPRESS, LZ4HC_MEM_COMPRESS_OPT, LZ4HC_OPT_MIN_CLEVEL and
> lz4hc_mem_compress() are new.
> 
> LZ4_decompress_fast(), LZ4_decompress_fast_continue() and
> LZ4_decompress_fast_usingDict() go. Upstream has deprecated them since
> v1.9, and their last in-tree user, the pre-boot decompressor, now uses
> LZ4_decompress_safe().
> 
> Three behaviour changes come from upstream. I have kept them rather
> than patch the vendored sources, which is the divergence this series
> removes.
> 
>   - LZ4HC levels 10 to 12 select upstream's optimal parser, and levels
>     above 12 compress as 12. The fork had no optimal parser - level only
>     scaled search depth - and its levels 10-16 compressed within 0.2% of
>     its level 9, 0.05% on 4K pages. The parser's ~64K workspace follows
>     the state (LZ4_STREAMHC_EXTSIZE), so callers allocate
>     lz4hc_mem_compress(level) bytes: 64K more than LZ4HC_MEM_COMPRESS
>     from level 10 up, nothing more below. A caller that still allocates
>     LZ4HC_MEM_COMPRESS and asks for level 10 or more now writes past its
>     state; the in-tree ones allocate by lz4hc_mem_compress() or, like
>     crypto's lz4hc, compress at level 9, and patch 14's tests catch it
>     under KASAN. The parser suits data compressed once and read many
>     times. Level 12 against the fork's level 16, in independent blocks,
>     library level with the kernel's code generation flags:
> 
>                         binary            kernel source
>         block      size     speed      size     speed
>            4K    -0.07%     -80%     -0.29%     -54%
>           16K    -0.10%     -80%     -0.45%     -44%
>           64K    -0.14%     -79%     -0.63%     -33%
>          256K    -0.18%     -78%     -0.73%     -21%
> 
>     Level 10 is seldom worth it: on the binary from 64K up it is 1%
>     larger than level 9, in upstream's own lz4 tool too. f2fs, which
>     compresses clusters of 16K and more, gets these levels as upstream
>     has them. zram compresses single pages, so patch 13 has it compress
>     levels above 9 as level 9 and log it, recompression included, so
>     existing zram settings do not drop to a quarter or half of their
>     speed.
> 
>   - LZ4_decompress_safe_partial() with a zero-length target returns 0
>     rather than -1, matching upstream since 725cb0aafdf7. No in-tree
>     caller depends on it.
> 
>   - The compressors require wrkmem aligned to 8 bytes. Upstream checks
>     this and LZ4_initStream() returns NULL, which upstream's own callers
>     then dereference or ignore. The entry points check the alignment
>     themselves, warn once and fail the call. Every in-tree caller uses
>     kmalloc() or vmalloc() and is already aligned; <linux/lz4.h> now
>     documents the requirement.
> 
> The layout follows lib/zstd, except that LZ4 has no upstream import
> tool or deps header, so the glue lives outside the vendored files.
> 
> The import is the v1.11.1 release tag, unmodified. v1.11.0 contains the
> three upstream commits v2 backported on top of v1.10.0, and v1.11.1
> fixes LZ4_resetStreamHC() on uninitialised memory and turns on the fast
> decode loop on ppc64.
> 
> checkpatch reports about 3400 errors against patch 6, and a few against
> patches 16 and 17: upstream's coding style, and no SPDX tags, in files
> kept verbatim.
> 
> Measured in the kernel: three kernels differing only in lib/lz4, booted
> one core under KVM, each reading 1.3GB of kernel source from an LZ4
> erofs image with the page cache dropped before every pass, median of
> 140 passes on an idle machine. The middle column is upstream v1.11.1
> with LZ4_FAST_DEC_LOOP=0, to separate the version bump from the decode
> loop upstream added in v1.9.0.
> 
>                          erofs read, MB/s
>    erofs cluster    today   v1.11.1   + fast loop    net
>               4K     2131      2155          2356   +11%
>              64K     2602      2627          2869   +10%
> 
> The same three decoders at the library level, each block decoded on
> its own as zram does a page: x86_64, the kernel's code generation flags
> (no SSE), median of 21 interleaved runs, on upstream's datagen with a
> fixed seed (byte-identical anywhere) and on a tar of kernel sources:
> 
>                                   decompression, MB/s
>    corpus           block  ratio    today   v1.11.1  + fast loop   net
>    datagen -s0 -P60   4K  1.09x     4451      4446         5660   +27%
>                      16K  1.34x     3835      3825         5022   +31%
>                      64K  1.90x     4620      4651         5617   +22%
>                     256K  1.92x     6665      6767         8160   +22%
>    kernel source tar  4K  2.31x     3616      3527         4136   +14%
>                      16K  2.60x     3641      3569         4176   +15%
>                      64K  2.85x     3640      3570         4097   +13%
>                     256K  2.98x     4022      4078         4741   +18%
> 
> Compression is slower in places without patches 16-18. Measured
> in zram under KVM on the anonymous memory of four programs (setup in
> the section at the end), write speed and compressed size against
> today's kernel, with patches 1-15:
> 
>                       lz4            lz4hc:3   lz4hc:9   lz4hc:9
>                   speed    size                          16K dict
>    Firefox        +0.5%   -1.47%      -6.0%     -1.0%    -32.2%
>    Chrome         +1.6%   -0.43%      -6.1%     +2.5%    -31.4%
>    gcc (cc1)      +1.1%   -0.43%      -6.1%     -2.5%    -33.8%
>    Python         +0.1%   -0.44%      -5.0%     -5.8%    -40.4%
> 
> lz4 is within 2% of today and compresses up to 1.5% smaller; on
> synthetic data it is within 3%. lz4hc is slower at most levels, up to
> 40% at zram's default level 9 with a dictionary, and compresses up to
> 0.3% smaller. That is upstream's own behaviour; the section at the end
> explains it. With all 18 patches, the same test gives:
> 
>                       lz4            lz4hc:3   lz4hc:9   lz4hc:9
>                   speed    size                          16K dict
>    Firefox        -0.1%   -1.47%      -1.3%    +10.9%    +10.4%
>    Chrome         +1.1%   -0.43%      -0.7%    +10.8%     +8.2%
>    gcc (cc1)      +1.8%   -0.43%      -1.1%    +14.4%    +12.5%
>    Python         +0.2%   -0.44%      -0.5%    +12.1%     +9.0%
> 
> lz4hc's size is then within 0.05% of today's. Level 3 stays 0.5-1.3%
> slower, and on the binary and synthetic inputs of the section at the
> end levels 3 to 9 stay up to 5% slower. Patches 9 and 10 have
> library-level numbers.
> 
> The cost is size: lib/lz4 grows from 45K to 89K of text on x86_64,
> the compressors most (lz4 21K to 40K, lz4hc 12K to 36K). That is
> upstream code the fork never had.
> 
> ========================================================================
> Background: lz4hc on small blocks, and the upstream changes
> ========================================================================
> 
> This explains the lz4hc numbers above and patches 16-18. The table
> below is an earlier run, with lz4hc.c from earlier revisions of the
> pull requests; its v1.11.1 rows differ from the tables above by up to
> 3%, run-to-run spread on another day.
> 
> The time goes to LZ4HC_InsertAndGetWiderMatch(), which every lz4hc
> level runs. Since the fork it has gained a separate maximum match
> length (upstream 502b02b44630), an external dictionary branch and the
> level 9+ pattern analysis, and it now keeps more values live than
> x86_64 has registers; perf shows no extra cache or branch misses. I
> have filed two pull requests against upstream's dev branch:
> 
>   1. https://github.com/lz4/lz4/pull/2216
>      Check the maximum match length on pointers the search already
>      holds, and build the hash chain search a second time without the
>      external dictionary branch, for input without a dictionary. Same
>      output, no opt-in.
>   2. https://github.com/lz4/lz4/pull/2217
>      LZ4HC_PATTERN_ANALYSIS=0 leaves pattern analysis out. The default
>      builds the same code as today.
> 
> zram write speed against today's kernel: one core under KVM, 20 passes
> in each of 5 boots per kernel, kernels interleaved, median of the
> per-boot ratios. The data is the anonymous memory of four programs
> started fresh (Firefox and Chrome headless on local pages, cc1
> compiling kernel/sched/core.c, Python running scripts/kernel-doc),
> same-filled pages dropped, 27-32MB each, plus four synthetic inputs.
> "1" and "1+2" are v1.11.1 with those changes:
> 
>                             no dictionary        16K dictionary
>                          lz4hc:3  :6     :9    lz4hc:3  :6     :9
>    Firefox     v1.11.1      -8%   -6%    -4%      -8%   -6%   -34%
>                1            -2%   -2%     0%      -8%   -6%   -33%
>                1+2          -3%   +1%   +10%      -2%    0%   +10%
>    Chrome      v1.11.1      -7%   -4%     0%      -7%   -4%   -34%
>                1            -1%   +1%    +4%      -7%   -4%   -33%
>                1+2          -1%   +2%   +10%      -1%    0%    +8%
>    cc1         v1.11.1      -7%   -4%    -5%      -7%   -4%   -36%
>                1            -2%   -1%    -3%      -7%   -5%   -35%
>                1+2          -2%   +2%   +13%      -2%   +1%   +12%
>    Python      v1.11.1      -7%   -4%    -8%      -7%   -5%   -42%
>                1            -2%    0%    -6%      -7%   -5%   -41%
>                1+2          -2%   +3%   +11%      -1%   +2%    +9%
>    binary      v1.11.1      -9%   -7%   -14%      -8%   -7%   -26%
>                1            -2%   -1%    -9%      -9%   -7%   -25%
>                1+2          -3%   -1%    -1%      -3%   -3%    -1%
>    kernel src  v1.11.1      -7%   -5%    -1%      -7%   -4%    -8%
>                1            -1%   +1%    +4%      -7%   -4%    -8%
>                1+2          -3%   +1%    +5%      -1%   +1%    +8%
>    datagen     v1.11.1     -14%  -15%   -15%     -12%  -12%   -11%
>                1            +3%   +3%    +3%     -12%  -11%   -11%
>                1+2          -5%   -5%    -5%      -4%   -4%    -4%
>    byte runs   v1.11.1      -3%   -2%  +184%      -2%    0%  +254%
>                1            -2%   -2%  +188%      -1%    0%  +258%
>                1+2          -2%    0%   +39%      -1%   +2%   +41%
> 
> Upstream dev unchanged measures as v1.11.1 within 1% on the synthetic
> inputs. 1 does not touch the dictionary path. Without pattern analysis,
> byte runs at level 9 drop from +184% to +39%, and level 9 output on the
> program memory grows by up to 0.3%; zram never compresses pages of a
> single value. Patch 18 sets the macro in lz4_deps.h, so a re-sync to a
> release with the changes keeps it, and lz4hc stays at 36K. In upstream's
> own -O3 build, 1 adds 13-21K to lz4hc.o and 2 removes 11-16K; the pull
> requests have upstream's benchmark numbers.
> 
> ---
> Changes in v3:
> - Rebase on linux-next (next-20261201), which carries this cycle's
>    rework of zram's lz4 backends (Sergey)
> - Patch 8 also covers alpha's new pre-boot decompressor stub
> - Import upstream v1.11.1 instead of v1.10.0; the three backports are
>    in the release, so patches 5-7 of v2 go
> - Drop v2's patch 3: linux-next's zram resets the lz4hc dictionary
>    stream once in setup_params (Sergey)
> - New patch 4 has zram size its streams by LZ4_MEM_COMPRESS and
>    lz4hc_mem_compress(), so the lib/lz4 patches no longer touch
>    drivers/block/zram (Sergey)
> - Keep LZ4HC levels 10-12 as upstream has them rather than clamping
>    them to 9: new patch 3 adds lz4hc_mem_compress(), patches 4 and new 5
>    have zram and f2fs size their lz4hc states by it
> - New patch 13: zram compresses lz4hc levels above 9 as level 9, since
>    on a page the optimal parser takes 2-5 times as long for under 0.3%
>    smaller output
> - New patch 14: KUnit tests for lib/lz4 (S. Biplab Raut), with the HC
>    level test sizing its work memory by lz4hc_mem_compress()
> - Fold the in-place margin into the decompressor switch (Gao Xiang),
>    and widen it to upstream dev's (compressedSize >> 8) + 65 (lz4 PR
>    #2104) for v1.11's 64-byte match copies; +65 is upstream's bound,
>    where an earlier reply in the v2 thread said +68
> - Patch 1 decodes with LZ4_decompress_safe() rather than the partial
>    variant, and rejects an image that ends before its stated size
> - Restore the current macro after the vendored sources: fixes the arc
>    allmodconfig build (kernel test robot)
> - Predefine LZ4_FORCE_NOINLINE, new in v1.11, which the kernel's
>    noinline macro otherwise expands inside
> - Remeasure everything with v1.11.1
> - Measure compression in zram; explain the lz4hc slowdown on small
>    blocks and the upstream changes that would fix it, in a separate
>    section at the end
> - New patches 16-18, optional and last: take the two lz4hc changes
>    filed upstream as lz4 pull requests #2216 and #2217, and leave out
>    pattern analysis, so lz4hc in zram is faster than today at levels 6
>    and 9 on program memory instead of slower
> - Link to v2: https://lore.kernel.org/r/20261106-lz4-vendor-upstream-v2-0-ee04c3f0d7dc@samsung.com
> 
> Changes in v2:
> - Drop the RFC prefix
> - New patches 1-2: move the pre-boot decompressor to
>    LZ4_decompress_safe_partial() and remove LZ4_decompress_fast() and its
>    variants from the fork, ahead of the import (Sergey)
> - New patch 3: zram's lz4hc backend resets its stream once, not per page
> - New patches 6-7: backport upstream's arm64 fast decode loop (Sergey)
>    and its match length limit fix
> - New patch 12: widen LZ4_DECOMPRESS_INPLACE_MARGIN for the fast decode
>    loop
> - Compressor entry points check wrkmem alignment, warn and fail (Sergey)
> - Patch 13 names the upstream counterpart of each retired local patch
>    (Sergey)
> - MAINTAINERS: also cover lib/decompress_unlz4.c and
>    include/linux/decompress/unlz4.h (Eric)
> - Remeasure erofs reads with more runs on an idle machine
> - Link to v1: https://lore.kernel.org/r/20260925-lz4-vendor-upstream-v1-0-1c7ffbe21c4b@samsung.com
> 
> ---
> Michal Wilczynski (17):
>        lib/decompress_unlz4: use LZ4_decompress_safe() before boot
>        lib/lz4: remove LZ4_decompress_fast() and its variants
>        lib/lz4: add lz4hc_mem_compress()
>        zram: lz4/lz4hc: size the streams by the library's constants
>        f2fs: size the lz4hc context by the compression level
>        lib/lz4: import upstream LZ4 sources verbatim
>        lib/lz4: add the build environment for the vendored sources
>        arch: boot: put the LZ4 freestanding headers on the decompressor path
>        lib/lz4: switch the compressor to the vendored sources
>        lib/lz4: switch the HC compressor to the vendored sources
>        lib/lz4: switch the decompressor to the vendored sources
>        lib/lz4: replace lz4_kernel_api.h's prototypes with <linux/lz4.h>
>        zram: lz4hc: compress levels above 9 as level 9
>        MAINTAINERS: add an entry for the LZ4 compression library
>        lib/lz4: take lz4 PR #2216's lz4hc hash chain search speedup
>        lib/lz4: take lz4 PR #2217's LZ4HC_PATTERN_ANALYSIS build macro
>        lib/lz4: leave out lz4hc pattern analysis
> 
> S. Biplab Raut (1):
>        lib/lz4: add KUnit tests for compression and decompression
> 
>   Documentation/admin-guide/blockdev/zram.rst |    4 +
>   Documentation/filesystems/f2fs.rst          |    2 +
>   MAINTAINERS                                 |   10 +
>   arch/alpha/boot/compressed/Makefile         |    3 +
>   arch/arm/boot/compressed/Makefile           |    3 +
>   arch/mips/boot/compressed/Makefile          |    4 +
>   arch/parisc/boot/compressed/Makefile        |    3 +
>   arch/s390/boot/Makefile                     |    3 +
>   arch/x86/boot/compressed/Makefile           |    3 +
>   drivers/block/zram/backend_lz4.c            |    6 +-
>   drivers/block/zram/backend_lz4hc.c          |   23 +-
>   fs/f2fs/compress.c                          |    2 +-
>   include/linux/lz4.h                         |  265 +--
>   lib/Kconfig                                 |   15 +
>   lib/decompress_unlz4.c                      |   22 +-
>   lib/lz4/.kunitconfig                        |    5 +
>   lib/lz4/Makefile                            |   17 +-
>   lib/lz4/freestanding/limits.h               |   14 +
>   lib/lz4/freestanding/stddef.h               |   15 +
>   lib/lz4/freestanding/stdint.h               |   14 +
>   lib/lz4/freestanding/string.h               |   14 +
>   lib/lz4/lz4_compress.c                      |  946 +--------
>   lib/lz4/lz4_decompress.c                    |  724 +------
>   lib/lz4/lz4_deps.h                          |  133 ++
>   lib/lz4/lz4_kernel_api.h                    |   36 +
>   lib/lz4/lz4defs.h                           |  247 ---
>   lib/lz4/lz4hc_compress.c                    |  799 +-------
>   lib/lz4/tests/Makefile                      |    2 +
>   lib/lz4/tests/lz4_kunit.c                   |  912 +++++++++
>   lib/lz4/upstream/lz4.c                      | 2955 +++++++++++++++++++++++++++
>   lib/lz4/upstream/lz4.h                      |  871 ++++++++
>   lib/lz4/upstream/lz4hc.c                    | 2356 +++++++++++++++++++++
>   lib/lz4/upstream/lz4hc.h                    |  402 ++++
>   33 files changed, 8078 insertions(+), 2752 deletions(-)
> ---
> base-commit: d138596e9f822033490b2e577ec2ea64f2aa246c
> change-id: 20260904-lz4-vendor-upstream-4bc2202d0ffc
> 
> Best regards,


