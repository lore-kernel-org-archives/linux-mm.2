Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D1B48606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 15:23:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=a2iSLQ2l
Received: by kanga.kvack.org (Postfix)
	id E44D16B05D4; Tue,  8 Dec 2026 10:23:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E1CE26B05D6; Tue,  8 Dec 2026 10:23:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D593E6B05D7; Tue,  8 Dec 2026 10:23:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id A9A226B05D4
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 10:23:48 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 6EC78160C4C
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 15:23:46 +0000 (UTC)
X-FDA: 85521185652.22.B19E655
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	by imf29.hostedemail.com (Postfix) with ESMTP id 3B14E120013
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 15:23:44 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=a2iSLQ2l;
	dmarc=pass (policy=none) header.from=infradead.org;
	spf=pass (imf29.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796743424;
	b=QNKjRn+5ZFbkXrL7wgybNXkURzgS/OCC0KGLY+3SF1hDkSpWyjIAjqpVCZx5raN8XJoxUL
	R7qm8S0Qub36x+1iUgiYB2ard7vjSwCustwMtDDOzQp68ZAia8qNqxQmYO31obgnBO9FZa
	hm74Gmy/kQ8KSSpS1gq3ALvw009RIgM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796743424;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=mjrdoAIm560+tY2gTLoKf71ulEiYbNIksN7W/og0VRQ=;
	b=G5Hp4u4owUK0igbLnVRRh4WH3fJoDOtl47DJl64n9P9vKNqMqPbjcZaPMrQkEfWl1tsd/y
	JbCUa2gzvBlT32RlrI7PK1IaXj+i+dOwNtH4+2ycV7aA++eEsjm5lwXECe4hpXGo2nVXz6
	I32VaFC4MXciRYVqEnGFNlFM4fYQZ8s=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=a2iSLQ2l;
	dmarc=pass (policy=none) header.from=infradead.org;
	spf=pass (imf29.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=mjrdoAIm560+tY2gTLoKf71ulEiYbNIksN7W/og0VRQ=; b=a2iSLQ2lKnOAPls4LKMKf7N+S9
	RdxGgEjbRTn8q8qwniQ1bFo0pSIw/hyeWGaE8QhyrMjAH5V/bCHKeG7GEHn9N74sKxW4OIW8y3kQB
	TYdfTj/EP7B1HHkjvgrzp9OUXKjNsW+CiNeDp501Os92P/rQssT9UAN5To0Pd8hq/JvaBXuDNLZZZ
	6jb+Eupih82fUfNNQYIPYsLDKYzptnUCM3Qtn8lkvVziBDegwQQzBTWYhAaehqMPyfmDFSmRS5hC3
	zJsygXEwb1bmG1Ntk975hT6IOKnTj/ONIoecqYzwe7ioaLoy9etc2l3S+cVh5Rsq5b3xi/8UYJyyP
	340lIXfg==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xax2T-00000009O4u-2q1W;
	Tue, 08 Dec 2026 15:23:34 +0000
Date: Tue, 8 Dec 2026 10:23:27 -0500
From: "Liam R. Howlett" <liam@infradead.org>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: David Hildenbrand <david@kernel.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Suren Baghdasaryan <surenb@google.com>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, Nathan Chancellor <nathan@kernel.org>, 
	Nick Desaulniers <ndesaulniers@google.com>, Bill Wendling <morbo@google.com>, 
	Justin Stitt <justinstitt@google.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Peter Xu <peterx@redhat.com>, linux-mm@kvack.org, linux-riscv@lists.infradead.org, 
	llvm@lists.linux.dev, Andrii Nakryiko <andrii.nakryiko@gmail.com>
Subject: Re: [PATCH 1/2] mm/vma: fix mk_vma_flags() failing to constant-fold
Message-ID: <he7trifq3caskew446gnypesfekenf7eykiaqdqap4srpblvpm@ylute5a7rpla>
References: <20261207-fix-gcc-vma-flags-folding-v1-0-fe21254695c2@kernel.org>
 <20261207-fix-gcc-vma-flags-folding-v1-1-fe21254695c2@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261207-fix-gcc-vma-flags-folding-v1-1-fe21254695c2@kernel.org>
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: acox7qa1urhita9ueizft84bqaxgyzca
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 3B14E120013
X-HE-Tag: 1796743424-947678
X-HE-Meta: U2FsdGVkX1+NO/CoErwWmmasX/RUGSkQgoVSe30fyMsvJQySQ0GOGhgJqaMEBJsvUR5TfBZb8wo6ClDLWs2eIZhXIEsq+p0O2nxGTvMyCgCK0N1E1Xrba0seFG6GtfzeI4kZS+5AVOEW2q+yIPTth4mhV3WnBhmdnukZDPi0gjlfb/0DRv/mxMrEVyiwiqimK14jVxZzCFZ82y8R8do/O4EasDO36uvkLx/MCC6LzJPyYezCdYTdL22ZtZaKpPvf49eW1we5GFDGLfBWR/BNekMnVah3Kf5pGlPxPMTlTobt4StL+3/49l4BGDBm0aaFjUgsXQbfrb+H9LbMYkdd1UmgntKakUUxlAcfCVGxBYSyaStFpF9XYcJSed6c+crZ6apif0btIWgL6JX1d1xh+gA0xPSdxvgS41NH4bWN/aM20/YoCfCMYxwDq2h5/6SdoDJ7s7W/2gaCV3QVBGBjh5iRPbF6aPdBG1xdqUC5v1yyQ9lS1xqF5UPAA3BQ9OctNBUNRQaksyQ93Vo5FivuOBfQAmbWMjYmF0KVQ3j69vRGsX8rMKYuirFnyhJzG3aKnmYzNMAukN0eKCxapCo5FTnSd1bKsCohWuQwfbqSt2hB9AkjAiY3Ab4kPahw+frqfllbkUt9m5D2fMkciTLk5ECFILwL7UZe8RSJc3vyw6Xlj1gyr/DsslbugB25rddfKB92kieJFgQ9939abf47fwN9nDUYU6u3IHsBRwkMl9M+v4ELaFjytLALLlQhIoEj/nY8wEPKDZRsS/cGkvbP8MVtHL0ol/FASOsFlULYU+k5vZ2aH2leaZODiVPjqj7kyfsGbFLptp0w4jM8xNowumXOzcFY3a/kNaI3OKN5LeauHfdMdQSuFpAnUZUqTKSkTiyJfMEqSgVosKOCPf9HQBOZpE1ouV14Y0KOVQGZ3HiXyPs4k0D3kXk43E1RUhA9UTgpzMDtBWFT8zpLwd4
 jVhyBHD+
 LuiMD4ScaxYOWQlcc/WFTXzWAh4++2PF7laAQ48Ki2SbiRhQPdtb/ciyT5yqqcX6a969VMEXPtr8HobLe40UODrzeAFKcSkClsHf0pgsNXnU46SBGGXx9qh1QMWsbuFiHvcqCeFdM+Nt1j08i48MLIXBWbsg69OtIyahDtEt33Lpj0dUhlvod4NRMy9o3jc90XxKGefBrX7w5Uc3pAPBCn5l+PAxu03ElGKdL8t1ffR/y+Ycd9kgQllUn/yWyipIVYyHdcsg0BGaYM4crDIdi55QM+KOVoqQf0J/VEXnVqz8acJtiVrwwQ6H9RWr3FOp5zXpzWs/vKfLLMED1G21xDJqUusQzvtg3QxpTaE8dIk2imoqP0sRmLiB1LE3sewG2U9K7R7pZE+xXFMGTvDA2A8ZL7wlnESvESlzjRfyinq0E4lelcB2dzbGCQ0b3eWStEa/Odx65LXs2ZNEOxkKGkYqV7/o3EvjnN414TUd6Pc6JVrGKnh5THlg0O3S/bQB3xingOkyd7EtcpDpfpoTK6Wn4Zfoas6O80W0/0eDrU92cNWC7KJ/j7BwV3wn8KjGesYECscPDxHD+4MDTF+HBYNOq/eX1/fABqs+MjmYKcnUAIXdibw/zEatwFhJlVLwz531TrfKCJnwIf1wAZ7rrvfQ8wQnyisekwrKn
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 26/12/07 08:13PM, Lorenzo Stoakes (ARM) wrote:
> The intent of the new VMA flags helpers is that they are equivalent to the
> legacy VMA flags interface, i.e. when establishing a constant flag mask,
> that the compiler generate a constant value in the assembly.
> 
> This, however, is unfortunately broken in some versions of GCC where
> arch___set_bit() does a memory clobber which can result in generated
> instructions.
> 
> Additionally, GCC does not reliably unroll the loop in __mk_vma_flags(),
> which prevents constant-folding regardless of architecture.
> 
> clang is also affected, though to a lesser degree, primarily when
> CONFIG_CC_OPTIMIZE_FOR_SIZE is set.
> 
> Force both the loop unrolling in __mk_vma_flags() and the use of the
> generic bit setting API in vma_flags_set_flag() to ensure GCC does the
> right thing under these circumstances.
> 
> After this patch:
> 
>             | Folds         | Full build  |      | Boot +
>             | -O2  -Os  DBG | def  allmod | Size | tests
> ============+===============+=============+======+========
> x86-64      |  Y    Y    Y  |  Y     Y    |  Y   |    Y
> arm64       |  Y    Y    Y  |  Y     a    |  Y   |    -
> riscv64     |  Y    Y    Y  |  -     -    |  -   |    -
> ppc64le     |  Y    Y    Y  |  -     -    |  -   |    -
> s390x       |  Y    Y    Y  |  -     -    |  -   |    -
> loongarch64 |  Y    Y    Y  |  -     -    |  -   |    -
> i386        |  Y    -    -  |  Y     -    |  -   |    -

We need more ASCII tables.

> 
> Y = mk_vma_flags()/append_vma_flags() of constant bits folds / builds
>     clean / tests pass with every compiler tested (GCC >= 11 and clang 23)
> - = not tested
> a = build error in myri10ge only (GCC 16.2, the only compiler tried),
>     the same build error occurs without this patch
> 
> bloat-o-meter on defconfig vmlinux:
> 
>   x86-64, GCC 11.5  -8254 bytes
>   x86-64, GCC 15.3  -4986 bytes
>   x86-64, GCC 16.2  -5106 bytes
>   x86-64, clang 23   -454 bytes
>   arm64, GCC 16.2    +104 bytes
>   arm64, clang 23     +29 bytes
> 
> Also update the userland VMA tests to reflect the change.
> 
> Suggested-by: Andrii Nakryiko <andrii.nakryiko@gmail.com>
> Reported-by: Andrii Nakryiko <andrii.nakryiko@gmail.com>
> Closes: https://lore.kernel.org/all/CAEf4BzaZCcCUi4Gb7euH=cB1Oqy06hiw7nF5L72VA0fh_HUjHQ@mail.gmail.com/
> Fixes: 1c628004e0de ("mm: add mk_vma_flags() bitmap flag macro helper")
> Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>

Reviewed-by: Liam R. Howlett (Google) <liam@infradead.org>

> ---
>  include/linux/mm.h                | 6 +++++-
>  tools/testing/vma/include/dup.h   | 5 ++++-
>  tools/testing/vma/include/stubs.h | 3 +++
>  3 files changed, 12 insertions(+), 2 deletions(-)
> 
> diff --git a/include/linux/mm.h b/include/linux/mm.h
> index 3826e51b1bc5..d0b304e69bc3 100644
> --- a/include/linux/mm.h
> +++ b/include/linux/mm.h
> @@ -39,6 +39,7 @@
>  #include <linux/iommu-debug-pagealloc.h>
>  #include <linux/kcsan-checks.h>
>  #include <linux/vmemmap-optimization.h>
> +#include <linux/unroll.h>
>  
>  struct mempolicy;
>  struct anon_vma;
> @@ -1034,7 +1035,8 @@ static __always_inline void vma_flags_set_flag(vma_flags_t *flags,
>  {
>  	unsigned long *bitmap = flags->__vma_flags;
>  
> -	__set_bit((__force int)bit, bitmap);
> +	/* x86 arch___set_bit() is inline asm, preventing constant-folding. */
> +	generic___set_bit((__force int)bit, bitmap);
>  }
>  
>  static __always_inline vma_flags_t __mk_vma_flags(vma_flags_t flags,
> @@ -1042,6 +1044,8 @@ static __always_inline vma_flags_t __mk_vma_flags(vma_flags_t flags,
>  {
>  	int i;
>  
> +	/* Unroll so the compiler can constant-fold. */
> +	unrolled_full
>  	for (i = 0; i < count; i++)
>  		vma_flags_set_flag(&flags, bits[i]);
>  	return flags;
> diff --git a/tools/testing/vma/include/dup.h b/tools/testing/vma/include/dup.h
> index dc4927d26296..6d850a79f03a 100644
> --- a/tools/testing/vma/include/dup.h
> +++ b/tools/testing/vma/include/dup.h
> @@ -875,7 +875,8 @@ static __always_inline void vma_flags_set_flag(vma_flags_t *flags,
>  {
>  	unsigned long *bitmap = ACCESS_PRIVATE(flags, __vma_flags);
>  
> -	__set_bit((__force int)bit, bitmap);
> +	/* x86 arch___set_bit() is inline asm, preventing constant-folding. */
> +	generic___set_bit((__force int)bit, bitmap);
>  }
>  
>  /* Use when VMA is not part of the VMA tree and needs no locking */
> @@ -917,6 +918,8 @@ static __always_inline vma_flags_t __mk_vma_flags(vma_flags_t flags,
>  {
>  	int i;
>  
> +	/* Unroll so the compiler can constant-fold. */
> +	unrolled_full
>  	for (i = 0; i < count; i++)
>  		vma_flags_set_flag(&flags, bits[i]);
>  	return flags;
> diff --git a/tools/testing/vma/include/stubs.h b/tools/testing/vma/include/stubs.h
> index ce5df2ede891..c56501e6e8e1 100644
> --- a/tools/testing/vma/include/stubs.h
> +++ b/tools/testing/vma/include/stubs.h
> @@ -31,6 +31,9 @@ struct unmap_desc;
>  
>  #define data_race(expr) expr
>  
> +#define unrolled_full
> +#define generic___set_bit ___set_bit
> +
>  #define ASSERT_EXCLUSIVE_WRITER(x)
>  
>  struct vm_userfaultfd_ctx {};
> 
> -- 
> 2.56.1
> 

