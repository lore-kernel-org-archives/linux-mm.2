Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A9C97606A325
	for <linux-mm@archiver.kernel.org>; Sun, 13 Dec 2026 00:00:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=PXx4YTPD
Received: by kanga.kvack.org (Postfix)
	id BE9ED6B00EF; Sat, 12 Dec 2026 19:00:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B73F26B05B1; Sat, 12 Dec 2026 19:00:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A3C896B05B2; Sat, 12 Dec 2026 19:00:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 310FC6B00EF
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 19:00:09 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 99D65409EF
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 00:00:06 +0000 (UTC)
X-FDA: 85537002012.18.AD8FAD1
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf15.hostedemail.com (Postfix) with ESMTP id BE5F1A0020
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 00:00:04 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=PXx4YTPD;
	spf=pass (imf15.hostedemail.com: domain of akpm@linux-foundation.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797120005;
	b=loeRgCnI6WNlKS9kG88QPFu74bFVs7mZng4U/T+cMNEQwaU4+VcP1TVVhHoqNGw8wAtDit
	GpsWORVnIjiB9FVXMSm1WKwe6lHxSZVzLZvpt5RVWqfll9APaDOMwOi3J0xKsFWraQuszp
	IzVsPl1ma/kACGF/vM5cWo+9fDiUbJM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797120005;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=sZsrmRY+uil1I4eY9ulpIaxgFAGhanGOKKhXIvNHwNQ=;
	b=X0BiJ5kTM52d34DGkA8NhTy1gOg+T98r/yRg00h1g0FA656bPxIYWO7MxhNQGsut9hp/Q6
	ADhzbqamjd0AI2btQTKtiW2YXtWG5YweUQIYnynyRsQc+4MwsO/IbZ3lilESl4CU2ZkST4
	bOYLsqI890wv5SlhfYpyXH/Zj2z6ET4=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=PXx4YTPD;
	spf=pass (imf15.hostedemail.com: domain of akpm@linux-foundation.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org;
	dmarc=none
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id ADD0A6025B;
	Sun, 13 Dec 2026 00:00:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 16CCB1F01562;
	Sun, 13 Dec 2026 00:00:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797120003;
	bh=sZsrmRY+uil1I4eY9ulpIaxgFAGhanGOKKhXIvNHwNQ=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=PXx4YTPDVu4tgzKxc1KYUJW8z4KlUQqqGErbXMen1/mhpuq9wMm3NUB4JlKn/x0EQ
	 gHKH6CajSmAmZX1htk6WbrgTPj2HEKir/8opnOV+gqqMmG2cJJTV0hsrnPiq3i41U7
	 qQ6rF4MO0TqQLCG4bMS5v9anP+fyfkU/NKutSw3A=
Date: Sat, 12 Dec 2026 16:00:02 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: kernel test robot <lkp@intel.com>
Cc: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>, oe-kbuild-all@lists.linux.dev,
 David Hildenbrand <david@kernel.org>, Linux Memory Management List
 <linux-mm@kvack.org>, mm-commits@vger.kernel.org,
 "Liam R. Howlett (Google)" <liam@infradead.org>, Thomas Bogendoerfer
 <tsbogend@alpha.franken.de>
Subject: Re: [akpm-mm:mm-unstable 20/170] include/linux/mm.h:1047:2: error:
 too few arguments provided to function-like macro invocation
Message-Id: <20261212160002.4473643405b8b7618ddac49e@linux-foundation.org>
In-Reply-To: <20261213001713.BWsSofH1-lkp@intel.com>
References: <20261213001713.BWsSofH1-lkp@intel.com>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: BE5F1A0020
X-Rspam-User:
X-Stat-Signature: bg7kp1m3aoikkshrmw81rkgib6bahbun
X-Spam-Status: No, score=-22.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,NICE_REPLY_A,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797120004-387138
X-HE-Meta: U2FsdGVkX19OtbkiymcUoGJA1bd6AiY5crcEYE6G37zHdQIbV6OOTtOWR2MTG4ELJvB8ZI2q6M9xyPmDqM0NZW209BkDHQ02VyPifrGisO6upoec5EGu5fVi7vVNpCn+2av43hfrpk/ydAVNXmPjMOmwoSLov2v+9Qzw1vxLlLBzwm5MlN+4b8Db55v+J4Ng389gIzQcZfu+RRohW6iPfqsUm7xjmGdhOGs/l5UUZP+6DPX1c9eAO66U4+4aPujrJqvGPpY2cnXc8xurBoU2Q27TmsVX0n9A3oN9eceuwwescB0kxLzg/T+h2FmD4EJCUnLG5OzAEI64dVp5rJXBRD5BV5tkVAcNn4GjvpmiCO7Dz/LTLjjNfCQAA/ujpaVz1raU04xvi+Z7iuy32ureQVoJXMihVGwxjB93KtrvdOmiB1Wxe3/sIYhDSZdNMYINAtzVJ8/pmrKJ/BhAs52g8FmDqrr5yBTXpNZwuya9PSsSOEESoiZ+WBVY9aEWFJDEdrj1r47gxGknfFDIWs+7kruE9sPfsow6+1EquOXOATjKFNhAh15hUrVceIbwSwgGbf/Zp+hAoTEDWzWhqF/BD8fGIXiIqAH2FbpuaxvF43MfnWWJz7TPc8YJPhk6B79IH79QbBTcFFa7faDVa+GxEU/4oGkhYLiuPSL3CKhhiL+SZLXMrrFt6GkwWar6aG0ejbifRdIU45U4UoEfLlywKO1oQKZbYL8oRbBoCBKbFERIcMRaAMn0Ag/qiUSYFoMPXo9pUYrUgQOQpbpsKFIINAKJIODx2QOdJEMGAc49LeMbEI1z1YEVm3dmO7r+xxumlLCzZjG2hiA8SWV/71QsW9kJ4sQHc/W6vKNJyx9/iEvxCUyAXaD0x5S1DhQBwIEorHx119rzUteuLKcA/aqkB14UxWbzfbkG5u98BoLSpv+WtM5+FTaM7awepw+DMwerrLs3z9c1mM9Ovd6I01Z
 kXV2PzxE
 Nj5X1nCbcSsn+0A48shjCZegJWzqmo5J6y2WNH5zWG+baUy3Y6o5xP0Fh7kjgqATGsmJmZ94OB+tPXNdj05pgqPzAGt5Q6GxUIqnq4PLu56qCDRKHZ2m5QYuF7yitg3iE2dGs6hzJO9XXp6Yqr0+GSqgo/qoVUeygTWc1ugbvsovTnRyWj0NT666cFnYijZ3u603xM//OcqfnrqStVT9+bjXYQIVKcSelEniIsZGcvq6CzndFl2gYS6lDoG73Xc/B6ywzr/SdYQpMBzVtZnMCZ3nDyfxYCUr1CTHjK2eyPKKQyMPgud82HXNkqHFdGYHKWd+m5sjLAjw2Vo/w8weU1sFkVCm6AtM5XbUu/22lnLVjXCGO/Giio/+1LCwxevn5nfFbMX5eQr9JKa21Ud0OxXVWlD1Yqtt2SPb5DXf7bD5gBF1BlUPdMlbIQhzlgrt0RveuZwB66NVgh4o1BYuBCdMYDlBs9ngP+kFS31vgWjPFzaAV8UgqnlQa9kfzyzwsYcf7o9nSHVWLco/3zxEU6JyIWEP6nA5jzf1ZEFKswKbqZD+HVOuklCuIYW3Em3aIhqNpWAekXtxCXAIonqL10/1uARE750oylDdWkR8I9MHOibjPRVcHk11eX8v1eMfp5lQJARCwAf2NVbbrUut5H/5rjEVT4ZIoFVzVWd3LgtPcXg0nGPAe7HNf97tfJ92ybv79
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 13 Dec 2026 00:21:32 +0100 kernel test robot <lkp@intel.com> wrote:

> tree:   https://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm.git mm-unstable
> head:   9598e09f9bf4e5985ec8d079b505fb1de7b47ef0
> commit: 0337db80fce487a8bfc2bc5fec807995ba3efbda [20/170] mm/vma: fix mk_vma_flags() failing to constant-fold
> config: mips-randconfig-r2309-20261212 (https://download.01.org/0day-ci/archive/20261213/20261213001713.BWsSofH1-lkp@intel.com/config)
> compiler: clang version 17.0.6 (https://github.com/llvm/llvm-project 6009708b4367171ccdbf4b5905cb6a803753fe18)
> sparse: v0.6.5-rc1-360-g56b9aef7
> reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261213/20261213001713.BWsSofH1-lkp@intel.com/reproduce)
> 
> If you fix the issue in a separate patch/commit (i.e. not just a new version of
> the same patch/commit), kindly add following tags
> | Reported-by: kernel test robot <lkp@intel.com>
> | Closes: https://lore.kernel.org/oe-kbuild-all/20261213001713.BWsSofH1-lkp@intel.com/
> 
> All errors (new ones prefixed by >>):
> 
>    In file included from arch/mips/txx9/generic/setup.c:39:
>    In file included from arch/mips/include/asm/txx9/pci.h:9:
>    In file included from include/linux/pci.h:2308:
>    In file included from arch/mips/include/asm/pci.h:9:
> >> include/linux/mm.h:1047:2: error: too few arguments provided to function-like macro invocation
>     1047 |         unrolled_full
>          |         ^

bah, mips already had an unroll[_full].

I'll slip this in immediately ahead of Lorenzo's collision-causing
2-patch series "mm/vma: ensure VMA flag operations are
constant-folded".


From: Andrew Morton <akpm@linux-foundation.org>
Subject: mips: rename unroll() to avoid a Clang loop pragma collision
Date: Sat, 12 Dec 2026 15:52:40 -0800

The mm/vma constant-folding change uses unrolled_full in
include/linux/mm.h.  With Clang this expands to a pragma containing "clang
loop unroll(full)".  When a MIPS translation unit has included
asm/unroll.h, Clang interprets unroll(full) as an invocation of the MIPS
unroll(times, fn, ...) macro and rejects it for having too few arguments.

Give the MIPS cache-operation helper a MIPS-specific name.  It has only
one caller, in r4kcache.h.  This leaves the loop pragma in place and does
not change the generated cache-operation sequence.

Fixes: 0337db80fce4 ("mm/vma: fix mk_vma_flags() failing to constant-fold")
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reported-by: kernel test robot <lkp@intel.com>
Closes: https://lore.kernel.org/oe-kbuild-all/20261213001713.BWsSofH1-lkp@intel.com/
Cc: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Cc: Liam R. Howlett (Google) <liam@infradead.org>
Cc: Suren Baghdasaryan <surenb@google.com>
Cc: Thomas Bogendoerfer <tsbogend@alpha.franken.de>

 arch/mips/include/asm/r4kcache.h |    2 +-
 arch/mips/include/asm/unroll.h   |    2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

--- a/arch/mips/include/asm/r4kcache.h~mips-rename-unroll-to-avoid-clang-pragma-collision
+++ a/arch/mips/include/asm/r4kcache.h
@@ -194,7 +194,7 @@ static inline void invalidate_tcache_pag
 
 #define cache_unroll(times, insn, op, addr, lsize) do {			\
 	int i = 0;							\
-	unroll(times, _cache_op, insn, op, (addr) + (i++ * (lsize)));	\
+	mips_unroll(times, _cache_op, insn, op, (addr) + (i++ * (lsize)));	\
 } while (0)
 
 /* build blast_xxx, blast_xxx_page, blast_xxx_page_indexed */
--- a/arch/mips/include/asm/unroll.h~mips-rename-unroll-to-avoid-clang-pragma-collision
+++ a/arch/mips/include/asm/unroll.h
@@ -13,7 +13,7 @@
  * compiling our string functions. -funroll-all-loops leads to massive code
  * bloat, even if only applied to the string functions.
  */
-#define unroll(times, fn, ...) do {				\
+#define mips_unroll(times, fn, ...) do {			\
 	extern void bad_unroll(void)				\
 		__compiletime_error("Unsupported unroll");	\
 								\
_


