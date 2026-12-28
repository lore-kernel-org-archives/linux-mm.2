Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B551F606A31F
	for <linux-mm@archiver.kernel.org>; Mon, 28 Dec 2026 15:30:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=I8H714R7
Received: by kanga.kvack.org (Postfix)
	id 15AD16B05B2; Mon, 28 Dec 2026 10:30:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 10C036B05B3; Mon, 28 Dec 2026 10:30:40 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id F3D056B05B4; Mon, 28 Dec 2026 10:30:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id CC4E86B05B2
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 10:30:39 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 4C9B6120695
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 15:30:39 +0000 (UTC)
X-FDA: 85593778998.06.335B459
Received: from mailout2.w1.samsung.com (mailout2.w1.samsung.com [210.118.77.12])
	by imf19.hostedemail.com (Postfix) with ESMTP id B51691A0022
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 15:30:36 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=samsung.com header.s=mail20170921 header.b=I8H714R7;
	dmarc=pass (policy=none) header.from=samsung.com;
	spf=pass (imf19.hostedemail.com: domain of m.wilczynski@samsung.com designates 210.118.77.12 as permitted sender) smtp.mailfrom=m.wilczynski@samsung.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798471837;
	b=nhZsMC5e98jPHh91KrRK2APacndm/C9Tif2kpgBy69Q7uNQ+10MnP9LD4I0/LbQccDTm9N
	QdQSupBRrJ4MR4FmU6CvXLan36UPLcUmk1yjjKEr9rYYNOotQyfLMz+R9+wiIuHPFn5Y6G
	85SK4XMWU0zQSgtGq0/otGXTyJ13l5E=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798471837;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=pIiVDxZ0Ky9sTiFvTNJOqvNiNsgTuOfTMy0lRKkizwM=;
	b=DMkomvE3qmhRb+3rbbmj3sRtQQZZgjLnsm2Tzas802fRE3z1qj0e4+rk1UtSPDmg1l+x1F
	48xb08vW5Nu1WydL3Ju0Royp4IJzTcHT4jy8tsoydDbTq9BSeZFvBsmHgzywium77kdhZy
	BHRNGGnjJYvRLXBzuGgaqi2hs8Sac0Y=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=samsung.com header.s=mail20170921 header.b=I8H714R7;
	dmarc=pass (policy=none) header.from=samsung.com;
	spf=pass (imf19.hostedemail.com: domain of m.wilczynski@samsung.com designates 210.118.77.12 as permitted sender) smtp.mailfrom=m.wilczynski@samsung.com
Received: from eucas1p2.samsung.com (unknown [182.198.249.207])
	by mailout2.w1.samsung.com (KnoxPortal) with ESMTP id 20261228153034euoutp020017fea392b04f297d89405bc6e6de79~1dJrNB4G61428814288euoutp02w;
	Mon, 28 Dec 2026 15:30:34 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout2.w1.samsung.com 20261228153034euoutp020017fea392b04f297d89405bc6e6de79~1dJrNB4G61428814288euoutp02w
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1798471834;
	bh=pIiVDxZ0Ky9sTiFvTNJOqvNiNsgTuOfTMy0lRKkizwM=;
	h=Date:Subject:To:Cc:From:In-Reply-To:References:From;
	b=I8H714R76Rd0NjLkjQ4nyrXZKiNy/ihDkEgQM/7lEijWA4+fKzMeb3DPYQev3W2vH
	 Ba0JL/cv4MsRmYwppJRdRS5KTtRvx3UHd2slB6NBNtglLWGUlkQwsJBkMG9rRDooqV
	 4U4XVsEIvn4jnvPL2/CB+xeEDYhozFVVfzTN6JFo=
Received: from eusmtip1.samsung.com (unknown [203.254.199.221]) by
	eucas1p1.samsung.com (KnoxPortal) with ESMTPA id
	20261228153033eucas1p1fb359db808c51480ad3a5ed07c8bc113~1dJqdFXBA2124921249eucas1p1Y;
	Mon, 28 Dec 2026 15:30:33 +0000 (GMT)
Received: from [192.168.1.44] (unknown [106.210.136.40]) by
	eusmtip1.samsung.com (KnoxPortal) with ESMTPA id
	20261228153031eusmtip17721d89d6f7ffe33bef8b6e5adacc00c~1dJogy9bl2546225462eusmtip1x;
	Mon, 28 Dec 2026 15:30:31 +0000 (GMT)
Message-ID: <6cb8cee1-ab47-4b11-ab32-40cbfaa8756b@samsung.com>
Date: Mon, 28 Dec 2026 16:30:31 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 00/18] lib/lz4: stop forking upstream LZ4, vendor it
 instead
To: Nathan Chancellor <nathan@kernel.org>, Nick Desaulniers
	<ndesaulniers@google.com>, Bill Wendling <morbo@google.com>, Justin Stitt
	<justinstitt@google.com>, Richard Henderson <richard.henderson@linaro.org>,
	Matt Turner <mattst88@gmail.com>, Magnus Lindholm <linmag7@gmail.com>,
	Russell King <linux@armlinux.org.uk>, Thomas Bogendoerfer
	<tsbogend@alpha.franken.de>, "James E.J. Bottomley"
	<James.Bottomley@HansenPartnership.com>, Helge Deller <deller@gmx.de>, Heiko
	Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>, Alexander
	Gordeev <agordeev@linux.ibm.com>, Christian Borntraeger
	<borntraeger@linux.ibm.com>, Sven Schnelle <svens@linux.ibm.com>, Thomas
	Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov
	<bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>, Minchan Kim <minchan@kernel.org>, Sergey
	Senozhatsky <senozhatsky@chromium.org>, Jens Axboe <axboe@kernel.dk>, Andrew
	Morton <akpm@linux-foundation.org>
Cc: linux-kernel@vger.kernel.org, llvm@lists.linux.dev,
	linux-alpha@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-mips@vger.kernel.org, linux-parisc@vger.kernel.org,
	linux-s390@vger.kernel.org, linux-block@vger.kernel.org, Yann Collet
	<yann.collet.73@gmail.com>, Nick Terrell <terrelln@meta.com>, Gao Xiang
	<xiang@kernel.org>, Juhyung Park <qkrwngud825@gmail.com>, Chao Yu
	<chao@kernel.org>, Jaegeuk Kim <jaegeuk@kernel.org>, Eric Biggers
	<ebiggers@kernel.org>, Herbert Xu <herbert@gondor.apana.org.au>, David
	Laight <david.laight.linux@gmail.com>, Sungguk <sungguk.na@samsung.com>,
	Jaehoon Chung <jh80.chung@samsung.com>, Marek Szyprowski
	<m.szyprowski@samsung.com>, linux-erofs@lists.ozlabs.org,
	linux-f2fs-devel@lists.sourceforge.net, linux-crypto@vger.kernel.org,
	linux-mm@kvack.org, linux-doc@vger.kernel.org, Jonathan Corbet
	<corbet@lwn.net>, "S. Biplab Raut" <Biplab.Raut@amd.com>
Content-Language: en-US
From: Michal Wilczynski <m.wilczynski@samsung.com>
In-Reply-To: <20261210-lz4-vendor-upstream-v4-0-3e06db958eee@samsung.com>
Content-Transfer-Encoding: 7bit
X-CMS-MailID: 20261228153033eucas1p1fb359db808c51480ad3a5ed07c8bc113
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261210210434eucas1p1e165b4d5f8128a98ec8fdf044fc54af3
X-EPHeader: CA
X-CMS-RootMailID: 20261210210434eucas1p1e165b4d5f8128a98ec8fdf044fc54af3
References: <CGME20261210210434eucas1p1e165b4d5f8128a98ec8fdf044fc54af3@eucas1p1.samsung.com>
	<20261210-lz4-vendor-upstream-v4-0-3e06db958eee@samsung.com>
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: B51691A0022
X-Stat-Signature: sn57y8g771c9z9pmg3ifrtp16cuccic3
X-Spam-Status: No, score=-13.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798471836-628393
X-HE-Meta: U2FsdGVkX1+iy4p4oYMBqmKVP6jJint3L6PAofV977gFGRGSvRir6rKZPZZkKFn3JLQwQ7omZRryeJjfiL33waJwIc9OxYSp8WwJ/4bLFnxzO1G9wKZdviLox2f/CDPCXL4vhOGNxhndNyepOPIKMDlVqYYa6wAmLq43g2IKTC07wwNN+sZ9TfzfqQ8iWeXbSC06a3yTT0M56xN0P7nVZIHqhJXSwOKBYFYCCh1GJ5I2xxvANAudnBQUs8oUoUPRGeMkDOl20/PS7oPgz8bVM+ZHbZjkZ+2JGw8POj0Lo+6jCBBWzhhs7jlguKjuZ5z4nkfHXJOlNzciBM+3DIr/4hKihZGRm2HXpBXK4/oFz2uq4pWb8qXfRzd4MarPPpyxdELmhDQZaBCd5bHKOuTn7e5ZUKdxzz/cvVN4hsWutTHre5c/ZpZ59H4fxI5Z/GgvTXzHQpY/0I1QNvY2KphdmHdoj45UGlAIdJqOfrFbVNKGRD60ee+yMpYqysjEkJ3oP0DGQCWL8fse1NJBBQ4yNu9yuiBEAdtQcthxlPG81XeOdKXHHLNIzVK497rAfjFcknI2RlR12iVPcDZncPpMwkA5oDy740P7tCsXrXZ3PW4A/rBDInetOKsA+4PSL0BsZ83DaVlpEb69g0/ppnL21xU77PQ4Q8Ehj/hTEltk+B2QI9u8ZZymsYAJ/4vFH50m9oXIGAVACuPV604oKmS2B5VYAtC7BICxjMqViCe12N4c86hfuhWkzL3rmI96HubVrXri0kcDwv/gfNZc+FsY8xYaNmbZJPpuJBSZjZUWX3VMZa1XHGrzB6rc/LK2RKV1Gaw4xc5pwHEkr/4q5il6pSLRCp3OluMAxHkwkUq+CXw/8OBAepkrYh0Iu4/DdVcE2vnuBS7emnCcSyq14yJEHxLuXKjgbN+Hg8C9xmCjx3A6KXeoALAyxr7hYKcOzZtyGRpGH0rgQX6lThvypVa
 V9lFOC0X
 tvgthsHXJTqi3cH957PMmLdtdELP6jFhE33+EebIXhp4wv1mKIbek3hk+dyHxxFVbk8T9XouXVf5/CeEwy5WnsTNeginTNiE4f6VAYOREZlKrEXwUvNVTLDs+zSZyLrIwNY9xTuIklIGTASOzg+Z88Ex6NfbIVsTVF4iK39FqZe3GgNjpGxbnAsTKiyObw/qaOJ01rTrytd3Q5MlPJaYFfF2jGxp4s35ObAobI6PIcjfUF4uXIIJrJDkwA3FQPaUk+TkrYPlcUGea1OHX8rEdBTnfcUCyhh/v7PtEbH/noVrhp22xpsh+o0g1o/DnnmxiUP8rOZ9xcxBriLYZ9umn4riOp119LZdvHLopUzJ5G1WqNzo=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/10/26 22:04, Michal Wilczynski wrote:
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
>   upstream/lz4.c, upstream/lz4.h    verbatim upstream sources
>   upstream/lz4hc.c, upstream/lz4hc.h
>   lz4_deps.h                        the build environment
>   lz4_kernel_api.h                  hands the LZ4 names back
>   freestanding/                     ISO C headers -nostdinc drops
>   lz4_compress.c                    the kernel's entry points
>   lz4_decompress.c
>   lz4hc_compress.c
> 
> 
> ---
> Michal Wilczynski (17):
>       lib/decompress_unlz4: use LZ4_decompress_safe() before boot
>       lib/lz4: remove LZ4_decompress_fast() and its variants
>       lib/lz4: add lz4hc_mem_compress()
>       zram: lz4/lz4hc: size the streams by the library's constants
>       f2fs: size the lz4hc context by the compression level
>       lib/lz4: import upstream LZ4 sources verbatim
>       lib/lz4: take upstream's larger in-place decompression margin
>       lib/lz4: take upstream's rename of the local variable current
>       lib/lz4: take upstream's lz4hc pattern analysis rework
>       lib/lz4: take upstream's lz4hc hash chain search without a dictionary
>       lib/lz4: add the build environment for the vendored sources
>       arch: boot: put the LZ4 freestanding headers on the decompressor path
>       lib/lz4: switch the compressor to the vendored sources
>       lib/lz4: switch the HC compressor to the vendored sources
>       lib/lz4: switch the decompressor to the vendored sources
>       lib/lz4: replace lz4_kernel_api.h's prototypes with <linux/lz4.h>
>       MAINTAINERS: add an entry for the LZ4 compression library
> 
> S. Biplab Raut (1):
>       lib/lz4: add KUnit tests for compression and decompression
> 
>  Documentation/filesystems/f2fs.rst   |    2 +
>  MAINTAINERS                          |   10 +
>  arch/alpha/boot/compressed/Makefile  |    3 +
>  arch/arm/boot/compressed/Makefile    |    3 +
>  arch/mips/boot/compressed/Makefile   |    4 +
>  arch/parisc/boot/compressed/Makefile |    3 +
>  arch/s390/boot/Makefile              |    3 +
>  arch/x86/boot/compressed/Makefile    |    3 +
>  drivers/block/zram/backend_lz4.c     |    6 +-
>  drivers/block/zram/backend_lz4hc.c   |   13 +-
>  fs/f2fs/compress.c                   |    2 +-
>  include/linux/lz4.h                  |  261 +--
>  lib/Kconfig                          |   15 +
>  lib/decompress_unlz4.c               |   22 +-
>  lib/lz4/.kunitconfig                 |    5 +
>  lib/lz4/Makefile                     |   17 +-
>  lib/lz4/freestanding/limits.h        |   14 +
>  lib/lz4/freestanding/stddef.h        |   15 +
>  lib/lz4/freestanding/stdint.h        |   14 +
>  lib/lz4/freestanding/string.h        |   14 +
>  lib/lz4/lz4_compress.c               |  946 +----------
>  lib/lz4/lz4_decompress.c             |  724 +--------
>  lib/lz4/lz4_deps.h                   |  119 ++
>  lib/lz4/lz4_kernel_api.h             |   34 +
>  lib/lz4/lz4defs.h                    |  247 ---
>  lib/lz4/lz4hc_compress.c             |  799 +--------
>  lib/lz4/tests/Makefile               |    2 +
>  lib/lz4/tests/lz4_kunit.c            |  912 +++++++++++
>  lib/lz4/upstream/lz4.c               | 2955 ++++++++++++++++++++++++++++++++++
>  lib/lz4/upstream/lz4.h               |  873 ++++++++++
>  lib/lz4/upstream/lz4hc.c             | 2348 +++++++++++++++++++++++++++
>  lib/lz4/upstream/lz4hc.h             |  402 +++++
>  32 files changed, 8038 insertions(+), 2752 deletions(-)
> ---
> base-commit: d138596e9f822033490b2e577ec2ea64f2aa246c
> change-id: 20260904-lz4-vendor-upstream-4bc2202d0ffc
> 
> Best regards,

Hi,

Upstream LZ4 has released v1.12.0, which contains the four upstream
commits patches 7-10 carry. When I'm back on 7 January I'll send v5,
rebased on v7.5-rc1 and importing v1.12.0 directly, so those four
patches go away.

Best regards,
-- 
Michal Wilczynski <m.wilczynski@samsung.com>

