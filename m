Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0A7F6606A329
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 13:46:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=C1lUAEHj
Received: by kanga.kvack.org (Postfix)
	id 28DCC6B0712; Fri, 11 Dec 2026 08:46:31 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 264026B0719; Fri, 11 Dec 2026 08:46:31 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 17A586B071B; Fri, 11 Dec 2026 08:46:31 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id DC6F76B0712
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 08:46:30 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 72CA21A0971
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 13:46:30 +0000 (UTC)
X-FDA: 85531826940.16.0DD39D5
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	by imf03.hostedemail.com (Postfix) with ESMTP id 7E50020015
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 13:46:28 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=C1lUAEHj;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf03.hostedemail.com: domain of glider@google.com designates 74.125.82.44 as permitted sender) smtp.mailfrom=glider@google.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796996788;
	b=F9maq8yxHO/s6K6It2dxx2Tb0NvlkhcrHfXAaz660dr+lmBoICKZ3PqQPKBnXp/ly0GJlA
	jhaAVyd7uc9WoRLnsGtJM31+UOcQJ1U4IH43UwfGQqxYPnFNlcT3o6dYDu/Z7SyfLApGZt
	ANlHE5sZyFou/DVDHvsT7HWi5SSoXZA=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796996788;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=yIBMPyGVGVGAh36kNOaj181NnvBdEYbVsevy5R/kI3I=;
	b=yV0NNuoWuOry9MlcomFDgwl6K/CLAL1Z10h34L3mnLLsv4sVviF3BFVZobPdaR689OPBTu
	6F3C6SjmTQpP4BKa7NRPdgPhKlkdRHolVJtcdwBG1yB9HdbgSgvypcf0DdMH70gF7BPnOH
	jZ+46CUUyRJcQL8wU6dDggbE9x/EXFU=
ARC-Authentication-Results: i=2;
	imf03.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=C1lUAEHj;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf03.hostedemail.com: domain of glider@google.com designates 74.125.82.44 as permitted sender) smtp.mailfrom=glider@google.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-15ea896ddc8so1256591c88.0
        for <linux-mm@kvack.org>; Fri, 11 Dec 2026 05:46:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796996787; cv=none;
        d=google.com; s=arc-20260327;
        b=BpzTwUJWzVu3KBL8PmrTjcz/ckFKsYcGKnVaX0l+oTA6K9b/hSbn4fDuveXfeVYKUA
         cqeqXzeYti4Qqy9DnXlVnw3HYj+3Yur3Q+BAlu27Dhw3T0B6lyjkSfyfcplzeb4PqIdM
         IF6tbRlCe0/6SOdv2etB6J5YilZJ4VzgC/KjyAGL61aIV2N9FuCOaI/JuZY45l6ky2J0
         2cee1XNHupkxFpsi1z8J2zezRtfV6eCAQa9SbDQ6XRUPs6rczKracZCWamjnmbSudIYo
         tBVE04N9uT/OiqOKKNGwt8uem0NuJaVspiiZjItaQ6EGq4SVKWNVPGl7nV8tLmszJO5q
         vMmQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=yIBMPyGVGVGAh36kNOaj181NnvBdEYbVsevy5R/kI3I=;
        fh=plm3Y6LL3xN242XBEsL+S1xEO0lGLXCiNaoAXP88Gq8=;
        b=gkHX7TLU90nyf6/Pri4ccRL6DgWcW/VgvCBI7aWQwex6oUPWLYTy3Kh+5Rt1jk9sTI
         6WTBccmvPVFM7ec6Ft11RDJKYPzN3c45i8j0eR/vfuhkJLybyLBbjd8OovYHCOc7MTrh
         caUSxo5gcI/KOlWH9OCueZrJ3FXOtp13AuBaRjtOJmDwYK5LSQiLQFgdJPF5ErhjKu/2
         jzeJw7WjCzfI0jOH47hchm/LZPDTiXtzGccpMDfHoMDPQqe6TpRV/EvE2CYKHbzZ2qHB
         bV/gex1+LjByr5AuqyM+0/lEQDQ8KDrLbXc9IkfG4H3n0NeDYapzdDGR6uSn1QkAUpPc
         ChWA==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796996787; x=1797601587; darn=kvack.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yIBMPyGVGVGAh36kNOaj181NnvBdEYbVsevy5R/kI3I=;
        b=C1lUAEHjMJATdWh47L1HUfr+aaw6CdykTYV+43ptj3iTa/KN2zMqVivTRqX0MMFmW5
         H0BT/sWsVYYLdVmaORr1NGG8vUwAW/jXHSfavVBXdLBZ5MswggRP8JuJ8QSY3vpLFH5z
         F7zLKO9kn9uFa/euXUCSZmpOUl94aYvqRPoQ8FagRnyVcLw7ufji3Hf6htN56zf1R5Fz
         mFHUDTwurTUq48g3ivkPwF7nuM6fmX2D5MURgpzSFeA7QaMOyiaXgjtuOW0V2n1rFe+I
         rbbisqOLvxuIWmbRYLyHanjpJMiJ6BOO20JCcDuzgoovs49wazZeTfQrK9zT2HbjCZLg
         9KwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796996787; x=1797601587;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=yIBMPyGVGVGAh36kNOaj181NnvBdEYbVsevy5R/kI3I=;
        b=rrhziKfjXQ0K8z9qRQ7DtpI2n7rgIOldRQYQiB1iBBSVFe8+3gYUWwFFls6g/M63wm
         lMD3ZepodAMdAGywar45OnvZqkzz+LQ16Bjm0qyR6bH9RAM0EibFYZo36mQEx852jJWz
         YqYZI08EKqVEGjEDtbirZ59LrdtOfZfnzC8oUhH9V9l4qLBNQ+E0l3EIrOOurctGuM2I
         i3WDW8Db6sAx+NlDWz5/Cer2fwrn9Isy+AJWrpYQ7mrXWcpwQ7UGTcwHUD4UxnJp0qZY
         FqXY9z6kLbEgBdj4j2eXJhQpqevqWxlbC+m/Tipx1fGvKBQxDsbhQs70vBG0esV9h2HC
         dl7Q==
X-Forwarded-Encrypted: i=1; AL+hErHerw1FVev/b1ogNgaT+YT2JtULlpdnE19HrubmzhMwWASYEnaHf6Lk3PiH0TV63aIK6SbjNAtcKg==@kvack.org
X-Gm-Message-State: APuU4Z+/czkxJina+xf3ZZP9SSU9N1fzJnbPS/yRNrFq5I26VY6lHJTz
	25gH8JX5kbyVFVICWlcvrOmxvm3bidzlOQ+X8jhdcjiHhWkHJsDkje41fqCq1ps5ftpPQHJ8O/0
	TlMohCsbl66rjS35aavDpUptUeYgtYK27VO5UMHjPtQrjnW9m1Jk8ILOuIn4KKg==
X-Gm-Gg: AZFdTZfxcp63KJj5RioDad0BYUdU0yAc017JiZYQbeNaQG/l6Zh4p6fC1uoM/QKwCnn
	HSDlYC+oCLtNNRK6XHPO6gqkP6QbkgK04sWwj6RwXvCFplBtcqkf9WpLwa3dXeX6mpki9m/fomG
	6zYfbNG1AnpOYzV0m2BrhtTIVObImBRlZ1EPWTX1wSB6Lk/wPxGX4wJMPPXlFCde/gmf9dT1bIe
	/AWQNshTKQfCV1x09DCF7LPzPbi0laGDYEqsqgHPUrCpeHqzpncpBd/jeE/BOSQ+5FqFv7/P6TS
	FX1ISflCcxyWiA9505TRFrFRPVb7L5HtLUVhkymsnFVqezXifatOE6u7+7jcLbB3YJeVkEr9kwQ
	HMW9704nlKdrHFcYq5qGBDwBsm1ANY8YvqmjO56RxbZOcmEk89uK24MmPLHyBYKx72RFgpderaV
	ZJvpgWfhIHSdf0
X-Received: by 2002:a05:7022:5f07:b0:1b5:b9a4:803a with SMTP id
 a92af1059eb24-1b614de58b2mr2060042c88.26.1796996785958; Fri, 11 Dec 2026
 05:46:25 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261119065812.89959-1-songmuchun@bytedance.com> <20261119065812.89959-6-songmuchun@bytedance.com>
In-Reply-To: <20261119065812.89959-6-songmuchun@bytedance.com>
From: Alexander Potapenko <glider@google.com>
Date: Fri, 11 Dec 2026 14:45:48 +0100
X-Gm-Features: Aa3M54ps5wK_ZCXcahpJFlbo3pbRkjC_CyNthRpN7C7HVWc2HnQMeIEgm1HCyHE
Message-ID: <CAG_fn=XB=yx4R_Jj5b+MCWjpZUCizRddGKKo9wa2wGj9g58W7Q@mail.gmail.com>
Subject: Re: [PATCH v3 5/7] mm/page_ext: allocate page extensions early for SPARSEMEM
To: Muchun Song <songmuchun@bytedance.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Marco Elver <elver@google.com>, 
	Dmitry Vyukov <dvyukov@google.com>, Chris Down <chris@chrisdown.name>, 
	David Hildenbrand <david@kernel.org>, "Liam R . Howlett" <liam@infradead.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
	Muchun Song <muchun.song@linux.dev>, Joerg Roedel <joerg.roedel@amd.com>, 
	Lu Baolu <baolu.lu@linux.intel.com>, Pranjal Shrivastava <praan@google.com>, 
	Ketan <ketan.kishore@oss.qualcomm.com>, Mostafa Saleh <smostafa@google.com>, 
	Sang-Heon Jeon <ekffu200098@gmail.com>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Sashiko <sashiko-bot@kernel.org>, kasan-dev@googlegroups.com, 
	workflows@vger.kernel.org, linux-doc@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-18.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: qmfkkirocuyu85ry8togqkm793nd5irs
X-Rspamd-Queue-Id: 7E50020015
X-HE-Tag: 1796996788-786450
X-HE-Meta: U2FsdGVkX1/WKE+FRyrvpS0oNUaBayD83/zB+kU0AsN0G7tXixu/noQF1ruKyw20Ap+KEWOvhJ1iLJtdwRsKuKKKeThb+vjbgzx0CmRmaU9sVUsk+M8S2KdEpJFOHf9IKVvFGl5PSm7/lUTOB/R3X/h9O9MWR8eoy5snqnH5VXMZVqY143+d1ijlZ3calN2KUmLwF35+4l7bo3xdnpCTTvXugYN4uG0eGzg44EySuV9+5Gi/jkCyqh906qzrWxgqYSQByZQdRzWyRRezSEcTvsjWrOAR5IM197tD0Zt63137owIs8MhLEOpwOWMtgs/8Jf4sOTb7ffZD+WM7lcXRghToFxMF3BPthPWmsp+zSCSl+GEwwe0pJlGXTUPvETq1/YwUyiXbd0S63FfLi8EStzBvznK4KJBzpo+ql1nMp4lSBZPU9OkZQh97pcr3nQ5EmjegJrNrywYlFDHouC98hQ4cY2vhzjj1G0V92hxzsLelQJJJrymNWngjOo+Hv7kRfgEY1mhMnMyqKp8hK4tJxhcRDB2ZWKqfY8ExTNNujpzhM7vh0AjFieXIaD5325FksQUztJs+eeophlVSQGfbiJDEmvJluofp8cdBZAM/udR2x2Z3I5Rw/sPY4cFu+vZ10/oJCQ2pnFa8CFQdZQVFSgYD0YL7krbcrisME3wmw5bHKdGBB0bU7UWhOFUkd84yJIogBCxaAZ+hI7nX97+GP8AC3N2FTbhFUoGZTCqj+NRABKlOUWXUmpb+3tfQ7le7eJBUo+oCBVqOxGFTMkG825ItLkahZxWLwc0VTvaUejD9MN03MebFVhk2TUBFf2HvqYTiX6qkHzmHXmLRn7G5PC/VkCtv6/o0dx+6T7hhustvDV7s1zhItyODUVsTqHCgtkFGB0+pyZVKt5wel2+Y55OdXuJxuP2GJPCATdFXD53CA//VmP+RsJ7XnQdnSgbzgmxv5npfV+20ac/T5xp
 AAEo4wUY
 S3RoYFldlD+hG3MqIWrv+7XFDA7K1Li944zZr5yNWrNJkSCR1vDoeZ0RKPQUW8GO+E4a4VHRfXF9bzZ9EQfz2Gx/bP7y63rai4b0hghxTk0vXj1h5hswiLniNWeva98o5niNVsDxSxeLyTSaMCQdCA3Hth96Y6oC27sdCi+P371vLkfcCDPK2hG0im7EG/5D0fB4NheaWeGTS58z7uesgWVNdYI9lj9XDQ6PxbLO+9DU7EX0geLDDvwH8qpKiuycVGrdLfl/0ctZ3E1LNIg3A2fPl1PrqYFGvQzyuVTXGEDw27fK9W1fWZhHw2mPhqMixdYeH/cgeLyaiXjWc7Cwi35moE3yLUS4fpwX+LqYjIp64eEvFK180bE9JwfQn+NtY59haZuGMs2nXBR4Skild7UvY3Uu0lROJl7PNkwCqvUHRXeO+KwDTpSPN97/6omjJlIGf5UoLm8R68wEqeQDOo2O4bTakfUEWLGAHfaLMJDXkZtLY5fRO3Dfu6mhzu8AJOMrXgVcRd0SILFEqXDIRfVA+r6zcd6P7VNI42aBZDRLx1cxzERzZgMZMM53RDj7MGNme
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> --- a/mm/mm_init.c
> +++ b/mm/mm_init.c
> @@ -2705,10 +2705,6 @@ void __init mm_core_init(void)
>         build_all_zonelists(NULL);
>         page_alloc_init_cpuhp();
>         alloc_tag_sec_init();
> -       /*
> -        * page_ext requires contiguous pages,
> -        * bigger than MAX_PAGE_ORDER unless SPARSEMEM.
> -        */
We probably need a comment here noting that page_ext_alloc() must run
before kmsan_init_shadow() and memblock_free_all()
Otherwise KMSAN will silently lose per-page metadata if someone
reorders this later.

This patch also obsoletes some comments:
https://elixir.bootlin.com/linux/v7.3.4/source/mm/page_ext.c#L55
(boot-time SPARSEMEM page_ext is now allocated early, before
memblock_free_all())
https://elixir.bootlin.com/linux/v7.3.4/source/include/linux/page_ext.h#L14
(@offset is now computed in page_ext_alloc())
https://elixir.bootlin.com/linux/v7.3.4/source/mm/mm_init.c#L2683
(page_ext_init() no longer allocates tables via vmalloc)


>
> -static void *__meminit alloc_page_ext(size_t size, int nid)
> +static __ref void *alloc_page_ext(size_t size, int nid)
>  {
>         void *addr;
>
> +       if (!slab_is_available()) {
> +               addr = memblock_alloc_try_nid(size, PAGE_SIZE, __pa(MAX_DMA_ADDRESS),
> +                                             MEMBLOCK_ALLOC_ACCESSIBLE, nid);

This now runs before kmemleak_init(), so MEMBLOCK_ALLOC_ACCESSIBLE
calls kmemleak_alloc_phys() for every 128 MiB section and takes an
entry from kmemleak's static mem_pool (default 16000 entries).

On a machine with ~2 TiB of RAM, that is enough to exhaust the pool
and disable kmemleak permanently.
I think we should use MEMBLOCK_ALLOC_NOLEAKTRACE here (matching
memmap_alloc() in mm/mm_init.c) and drop kmemleak_free_part_phys() in
free_page_ext().


> +               if (addr)
> +                       memmap_boot_pages_add(DIV_ROUND_UP(size, PAGE_SIZE));
> +               return addr;
> +       }
> +
>         addr = vzalloc_node(size, nid);
>         if (addr)
>                 memmap_pages_add(DIV_ROUND_UP(size, PAGE_SIZE));
> @@ -309,7 +305,7 @@ static int __meminit init_section_page_ext(unsigned long pfn, int nid)
>         if (section->page_ext)
>                 return 0;
>
> -       table_size = page_ext_size * PAGES_PER_SECTION;
> +       table_size = PAGE_ALIGN(page_ext_size * PAGES_PER_SECTION);
>         base = alloc_page_ext(table_size, nid);

We are unconditionally calling kmemleak_not_leak(base) right below.
If we go with MEMBLOCK_ALLOC_NOLEAKTRACE above, we won't need it for
`base` allocated in alloc_page_ext() on the memblock_alloc_try_nid()
path - only on the vzalloc_node() path.

