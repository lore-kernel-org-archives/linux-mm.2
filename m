Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 92266606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 12:00:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OyLnGYmy
Received: by kanga.kvack.org (Postfix)
	id B09DE6B05B4; Mon, 14 Dec 2026 07:00:52 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id ABBB96B05B5; Mon, 14 Dec 2026 07:00:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9CF6D6B05B6; Mon, 14 Dec 2026 07:00:52 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 7E0266B05B4
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 07:00:52 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id EC26B120346
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 12:00:51 +0000 (UTC)
X-FDA: 85542447102.04.816925B
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf02.hostedemail.com (Postfix) with ESMTP id 2071380016
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 12:00:49 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=OyLnGYmy;
	spf=pass (imf02.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797249650;
	b=Yf/Cc7UcC/JhUO+e01EcrgrQlXPMUKJy9QGXeKhm93iyN6vaB0ED34V3dcvkGFlleCsQsv
	fdqTFyi3xjPtgOXsP6+sjoywzYzC3IPYMGm5DM+Q75TMDw2jOMmaiDc++3oLH+ePLZLBZC
	KAbYAikIrO6uPE2sebhGOieytRWE8AQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797249650;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=9AO+L/LM7vmNGosJa5dkwGZixF4yZtwZrIQV7dGCGrY=;
	b=IVMEQVtYMmQynarn4G/rc84JMG4AhcRssOEKfrb3m3+C+Rb8LX3Qp02C0YH1oE+eh5fMNs
	H3RtUxCrAKbGDRaIG4/sdP7Eju/eyeyMbnaNxUUKiO56jhXZ9PmC+7HXdNlaO4EgQC/Bh8
	1ytbJ5J/jMGX2KpZIz/K3F3dx0caSl4=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=OyLnGYmy;
	spf=pass (imf02.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4BEEA43782;
	Mon, 14 Dec 2026 12:00:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 86C191F00936;
	Mon, 14 Dec 2026 12:00:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797249649;
	bh=9AO+L/LM7vmNGosJa5dkwGZixF4yZtwZrIQV7dGCGrY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=OyLnGYmyILzujeds03vBQDmF9des/Xz5BlwVVGNV0B5cxmly4lhElJYz9TKnV2hvQ
	 4CTioyaneq9veWQSg/sD13fOX4T1ZmF5JPMxnmle9BMZY8gjNmZ0oigV40Z/CvMuLu
	 EiGYYFTem8t6c8+t/Pb39E6CnajnAkHxifH3H+22rBuIWjl9jBsoWQc0FEV8djjrWK
	 tohIFkYIFEzMDIF4idXAlscwge2PaSv+NWBrPWMUMz42zK8/nQIo4eAhfPLoSxGGd9
	 uDUedRw5wcwCe6N2pvWspq53gMKUjSlnFBAb2cftp5ucmxHpK7TfXX8r9jEYkq2Vk8
	 dIjsvrYPEdEGw==
Date: Mon, 14 Dec 2026 12:00:45 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: kernel test robot <lkp@intel.com>, oe-kbuild-all@lists.linux.dev, 
	David Hildenbrand <david@kernel.org>, Linux Memory Management List <linux-mm@kvack.org>, 
	mm-commits@vger.kernel.org, "Liam R. Howlett (Google)" <liam@infradead.org>, 
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>
Subject: Re: [akpm-mm:mm-unstable 20/170] include/linux/mm.h:1047:2: error:
 too few arguments provided to function-like macro invocation
Message-ID: <ax_ZTYsurypxpHOv@gremlin>
References: <20261213001713.BWsSofH1-lkp@intel.com>
 <20261212160002.4473643405b8b7618ddac49e@linux-foundation.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261212160002.4473643405b8b7618ddac49e@linux-foundation.org>
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 2071380016
X-Rspam-User:
X-Stat-Signature: omwbneccszcjukgjumtrph6oyqcp4j5d
X-Spam-Status: No, score=-22.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797249649-324063
X-HE-Meta: U2FsdGVkX1/QWHHLnwQQ8tUEiQugzc5denHnQOHyo8Pc8Vik4WJZ5m3Nf+tdcflTsjFJ8Z0jITA3acuI9CwSYIAAXGjgmpleil4ZhMQwGTOLqtTdd465OfmGOneofvQNYWg/H763VdEMZFkMIm8W+/Om5j6LdOW8oHtsMSfx5ykCN8CQOryS3cQlAe/PpKjP3gbFvdLmA5/U5Wip9T8jYCgdEfF0ts4K41WnS+sdrn6450YLLO9QYZLqUBEXhuugBQDQUxN4+ahsjLNfiVs3zcFNdHon4/8wtvDEimjU/Lc6HDU86/4bsZlfjEtVevGBalOLmPWawx0tqkpaEFgEAzuNC0wr1jSYq+zZ+VQcJF/9L/j4RM88Jat3ZWdMwbk/6lwwos7/c1NBnkKCxcNQ62C/VShnqFhI/2n6xlASm54VnQeVSVjTow41EcR/9l7xKC/hcdUKmA5ABsn1x76IzI+voNf3zdYsd3xBNn5rPiv+YHZky0k/oix8gi4UYejABLbBNKD6hjK3mopDeOnLaF97rM/c1s+OCYPqZn/DgCESVMV0I+49pGUE347tZ18T0VwtqCsET6GNz8Sn7iY7KAauCPPWl85X0j9HtqldhvL60x1gLVeEyQCyTYBl0pSxOjPJGogGfuCjoDpUf7eBka0wX7ErPvjzwtltUIiTIFf3+HHUREIs/FJIYdEROgYK2adydHh44mY8M9mRKCq1FT3baXc/67kvdqFiYGqeP++Km510KNNhKLTtmNUti0y62MgbkdwZltCZwnO+1TWQDP2BbwKbCZ7ul8Zf6bCzAwLqzMsnQlGjNJTrK3go/7BvuIyJErk6xTJJbtiVFGLD0XUwXXStQXtp55edjYgoJZfLwDCnY8Q3dIFnTCVQ0GJkUS9VlA8La0OnBjp6XKxmY9kR6PXy4A7t7WRhi9LVw/KIOlM3hNEDWGBTGPIaSuw0DplZ/gGC+klWCTCGj6J
 AktwpAVO
 oqEcOEm7Rvhgj4xCa2B4QuuZixGjW6Co/bu2PBAofe4GfaYvkUOCRMfNgj44WzGYaDv52CGHcJopbbl2I/wIiE0rYlpzs3Jds8PIQOa2d2BFhVtuEJHulMhd7QL1PruF68SD+/EPA/e3NbhVKvJhQOz138/D/XtMn5l95WqsKKnO7RVviWkCvHrpgqhYFIm99PB0wLHTLg+/j6bB+yEhDAy5x7zb1nWOXEEQ6pPtMWhn+HUTE9TJ8CqCehiLS42T/Ff7RqV5bMVAxTWczEvkNpv4k0GHzvf+mCo7/Q3spRsTPFidiqSSzAebF+HMenaYGSUlGTd/uG9zdqUNKSVfCfVfp280YLGo2l5pEp7HC5BvfsS9GIWpaVzKEgS2S0xVsMYIaVDVi0Rd6Zar62LF7QsvQ1RtZEYMZYHf7UAJbzj1EzmtfLGlXzWSvsrldPt9P/RXs6aYPBTatAa6bGCb7X7iRGWIkszB795ZGjW2ls+f/4tpJLt2/VyvMAxnnpUjD2r+387XdrWGQb2Is14rwtfIYJbTtBw+jMC/LBxet2LSwE4SgNlTaR2VkTaUgLoS34vawPHvB8j9cQnkBa/OmlR9TfyLgJ1C+At56gkhI8ETzhqFLJr48fEGOUOEuUepACBTglhYvr/Q2RwMdeZZl2Wmlv6wsOkY/EldU6/iCiWnjqGWKmXk1ZMB+9yP02vuzyCjI0An7A+Sxlp8JOs7NjiGLCiG3mg/GPqs6l9ROfdeASOorflCiVUVJww==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 12, 2026 at 04:00:02PM -0800, Andrew Morton wrote:
> On Sun, 13 Dec 2026 00:21:32 +0100 kernel test robot <lkp@intel.com> wrote:
>
> > tree:   https://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm.git mm-unstable
> > head:   9598e09f9bf4e5985ec8d079b505fb1de7b47ef0
> > commit: 0337db80fce487a8bfc2bc5fec807995ba3efbda [20/170] mm/vma: fix mk_vma_flags() failing to constant-fold
> > config: mips-randconfig-r2309-20261212 (https://download.01.org/0day-ci/archive/20261213/20261213001713.BWsSofH1-lkp@intel.com/config)
> > compiler: clang version 17.0.6 (https://github.com/llvm/llvm-project 6009708b4367171ccdbf4b5905cb6a803753fe18)
> > sparse: v0.6.5-rc1-360-g56b9aef7
> > reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261213/20261213001713.BWsSofH1-lkp@intel.com/reproduce)
> >
> > If you fix the issue in a separate patch/commit (i.e. not just a new version of
> > the same patch/commit), kindly add following tags
> > | Reported-by: kernel test robot <lkp@intel.com>
> > | Closes: https://lore.kernel.org/oe-kbuild-all/20261213001713.BWsSofH1-lkp@intel.com/
> >
> > All errors (new ones prefixed by >>):
> >
> >    In file included from arch/mips/txx9/generic/setup.c:39:
> >    In file included from arch/mips/include/asm/txx9/pci.h:9:
> >    In file included from include/linux/pci.h:2308:
> >    In file included from arch/mips/include/asm/pci.h:9:
> > >> include/linux/mm.h:1047:2: error: too few arguments provided to function-like macro invocation
> >     1047 |         unrolled_full
> >          |         ^
>
> bah, mips already had an unroll[_full].

Ugh, damn!

>
> I'll slip this in immediately ahead of Lorenzo's collision-causing
> 2-patch series "mm/vma: ensure VMA flag operations are
> constant-folded".
>
>
> From: Andrew Morton <akpm@linux-foundation.org>
> Subject: mips: rename unroll() to avoid a Clang loop pragma collision
> Date: Sat, 12 Dec 2026 15:52:40 -0800
>
> The mm/vma constant-folding change uses unrolled_full in
> include/linux/mm.h.  With Clang this expands to a pragma containing "clang
> loop unroll(full)".  When a MIPS translation unit has included
> asm/unroll.h, Clang interprets unroll(full) as an invocation of the MIPS
> unroll(times, fn, ...) macro and rejects it for having too few arguments.
>
> Give the MIPS cache-operation helper a MIPS-specific name.  It has only
> one caller, in r4kcache.h.  This leaves the loop pragma in place and does
> not change the generated cache-operation sequence.
>
> Fixes: 0337db80fce4 ("mm/vma: fix mk_vma_flags() failing to constant-fold")
> Signed-off-by: Andrew Morton <akpm@linux-foundation.org>

Thanks, LGTM so:

Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>

> Reported-by: kernel test robot <lkp@intel.com>
> Closes: https://lore.kernel.org/oe-kbuild-all/20261213001713.BWsSofH1-lkp@intel.com/
> Cc: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> Cc: Liam R. Howlett (Google) <liam@infradead.org>
> Cc: Suren Baghdasaryan <surenb@google.com>
> Cc: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
>
>  arch/mips/include/asm/r4kcache.h |    2 +-
>  arch/mips/include/asm/unroll.h   |    2 +-
>  2 files changed, 2 insertions(+), 2 deletions(-)
>
> --- a/arch/mips/include/asm/r4kcache.h~mips-rename-unroll-to-avoid-clang-pragma-collision
> +++ a/arch/mips/include/asm/r4kcache.h
> @@ -194,7 +194,7 @@ static inline void invalidate_tcache_pag
>
>  #define cache_unroll(times, insn, op, addr, lsize) do {			\
>  	int i = 0;							\
> -	unroll(times, _cache_op, insn, op, (addr) + (i++ * (lsize)));	\
> +	mips_unroll(times, _cache_op, insn, op, (addr) + (i++ * (lsize)));	\
>  } while (0)
>
>  /* build blast_xxx, blast_xxx_page, blast_xxx_page_indexed */
> --- a/arch/mips/include/asm/unroll.h~mips-rename-unroll-to-avoid-clang-pragma-collision
> +++ a/arch/mips/include/asm/unroll.h
> @@ -13,7 +13,7 @@
>   * compiling our string functions. -funroll-all-loops leads to massive code
>   * bloat, even if only applied to the string functions.
>   */
> -#define unroll(times, fn, ...) do {				\
> +#define mips_unroll(times, fn, ...) do {			\
>  	extern void bad_unroll(void)				\
>  		__compiletime_error("Unsupported unroll");	\
>  								\
> _
>

--
Cheers, Lorenzo

