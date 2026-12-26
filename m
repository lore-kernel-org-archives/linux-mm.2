Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0BB6A606A31F
	for <linux-mm@archiver.kernel.org>; Sat, 26 Dec 2026 11:27:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SStLtYAb
Received: by kanga.kvack.org (Postfix)
	id F13476B00EF; Sat, 26 Dec 2026 06:27:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EC3806B05B0; Sat, 26 Dec 2026 06:27:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DB4BE6B05B2; Sat, 26 Dec 2026 06:27:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id AADD56B00EF
	for <linux-mm@kvack.org>; Sat, 26 Dec 2026 06:27:30 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 2FED5A0285
	for <linux-mm@kvack.org>; Sat, 26 Dec 2026 11:27:30 +0000 (UTC)
X-FDA: 85585908660.19.71D93B0
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	by imf23.hostedemail.com (Postfix) with ESMTP id 4CEF114000B
	for <linux-mm@kvack.org>; Sat, 26 Dec 2026 11:27:28 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=SStLtYAb;
	spf=pass (imf23.hostedemail.com: domain of vernon2gm@gmail.com designates 209.85.216.44 as permitted sender) smtp.mailfrom=vernon2gm@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798284448;
	b=z42pvb7ioUzg/jWEjjG7UKQZgFALoiW6rTGuPkhgCCmN6Vownor8YC3GfBtJUH7zyDTEWH
	niQHPPhGASWfct35QMbshwrZJF+Q8D1LZuWc3XiqCRZ8JTM6xt/6WDR9kDGSaluJuPZmXw
	6IKLn8wwwcNFfeOk1CEbgFaPRPTv4dQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798284448;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=OPwn2Y9aByef5PFUp2gkp1+MtUrnq3jnz82isudeXSo=;
	b=W6upg1j14fDKLanWQ8rM3PKln/XvTPrIrWqE4ZEDYTBlr8s9qbvey/GZBXAo+ITQWByKgy
	oqZ12yo0tqffeeSGujA8jER9PyVvJmYTHSXg9zcrVt790JNdLe1fmxi8d7SjO+SWS8N7D9
	ZBN81FIAphsjjMZmTTcBI2tRcXvjsaM=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=SStLtYAb;
	spf=pass (imf23.hostedemail.com: domain of vernon2gm@gmail.com designates 209.85.216.44 as permitted sender) smtp.mailfrom=vernon2gm@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3bbd5501dd9so1511599a91.0
        for <linux-mm@kvack.org>; Sat, 26 Dec 2026 03:27:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798284447; x=1798889247; darn=kvack.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OPwn2Y9aByef5PFUp2gkp1+MtUrnq3jnz82isudeXSo=;
        b=SStLtYAb8RdoAzlQu2Uur4Vh4H0MaUIbAQdpbL89cwxN3plkfy92QlB6MOQUA/JgOi
         ObvwNfWhT8jkXV1c8K1MnEdKuPMl3tUDc2hRnFOX3PaQxyPVj5bZsip68KwGVVxg5N2Z
         rb79LKoBMXIBfO5bXcNJLX5mCBoGATMmKQez5QE6WWsLP0f0zcoGx7li+6PpsTb//dUK
         bsFatYSpXYvXhbXhvL0PcxSIQS5wgZfbNAnAXdjLtZp4gAm2PVX4f/wOd6qcRmS+ucI9
         Ogu0S1EsG+mb/LQeUaNDCWciGcz3VDwtfLZ733xedpJbFvTqybhPOPoaq+ExafkdrgGR
         jhng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798284447; x=1798889247;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=OPwn2Y9aByef5PFUp2gkp1+MtUrnq3jnz82isudeXSo=;
        b=yflhz/I6OUFO837RMxYJfG5W1bs1xypwTSaBVJEFjCzO2UlSKnmTq3bMG1AXKeifJZ
         68n4GdM0GZUsUBpIUOdVTx9PmS9SMQd0k6d1omc1fNVAJizKiFNaAGK0qpq8Fg/LkXOK
         ppTmF1ypmgTHow6b5FdBCAc11A5a+B3uHcngxj6rhQOlxxk33+9mlG+mnRyVfZ+e1r6O
         P+Ju6wwl4OxtvSXC5KBovlyp8u69TjdXIM25fb/xZJzd63QfORsIhZQx4AdFLjr02iBp
         T2Xp7J4KXBp4hHuPsM7JuWbXrvzzikjP2ArF2L0gjAjYD9T+E8LNxcHc4r32F2NypX/N
         iPNg==
X-Forwarded-Encrypted: i=1; AL+hErEJgdfCzqx6Shj9n4OaX7Y7LGir6+DEXWA2xFPAVX4Zdbxn7bxAqlwbgbNwH5VW3cAuCx9UxJTVtA==@kvack.org
X-Gm-Message-State: AB4q+uHGFg3jU0HxviHW1z0e2H+jlSuYIIKv0qQM5LAzfG/iUPmvw3LP
	WILHOWwc9JQ34Yk+8Op60ySLE3GC62hIAet3sQuHmAkKqj1Ii8UkZ7is
X-Gm-Gg: AZFdTZffmc/vvqEiSKeNyyJM/fmC3pzkOU0y6Palyas0bBPemPh/p9ZuCQJ/S0c5tK5
	FHkZ0To6IQTnI32z0g7kqhWpSMYmB63yBlBM/IXz5aOOgbaHtlM8dEcfYabqaO4sRUOcRs/vlEI
	Qn+M8cWAO9C/MD0OoBhTvc9HGin9ruS9LRco+T7daMeHsV3PBF2HJTIMnN5Mz6EdOq9MHOrC4sM
	SoNrUolvZpX04VS0Z9n1rnm+ANpGwxGUVSFUPT5bYvPM8OoVgOLz5G7JWAOLFG8MP2Ci1cTaVj1
	UzpIEIK1ywKXCkYUAz0ByL2pW7Zn+fpxc0i/HLf7xthOO1NwzQb4E6xoLuEj2JvKNJv4bga1gzM
	2mPoQDYRguYJPNCvE2wr0SpeTDlFNvZHISdnqqAA1q83VS7MCnZZehIjuHTe5VkYwDKCn22IJzA
	OL62xBQJmSKkbhSUBZ7MwkUyR0bI2bwDXga5bKn4/I5nfA9rVIAWPEGwhHmqO4SirzJNc3IF+og
	Q1HGwcQg0GifNZiHIh1oYolbNZN+FNMs5rOTy0lGspg1sR7mpz9mPuV2sA8bjYdAMW55K9UOqi6
	GHtZeLvLLAiyzCWnY5McymgFLaH0yapTWLOlvmUSun9H2QNczOyE39mKhuUCwzS9MA==
X-Received: by 2002:a17:90b:2f45:b0:3b0:e2a9:3466 with SMTP id 98e67ed59e1d1-3bbbb486bd3mr11117723a91.16.1798284446971;
        Sat, 26 Dec 2026 03:27:26 -0800 (PST)
Received: from localhost.localdomain ([240e:b8f:1df9:a600:c693:b19f:ada0:748])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbe7c50692sm18042457a91.7.2026.12.26.03.27.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 03:27:26 -0800 (PST)
Date: Sat, 26 Dec 2026 19:27:18 +0800
From: Vernon Yang <vernon2gm@gmail.com>
To: Barry Song <baohua@kernel.org>
Cc: sashiko-reviews@lists.linux.dev, akpm@linux-foundation.org, 
	kasong@tencent.com, hannes@cmpxchg.org, mhocko@kernel.org, qi.zheng@linux.dev, 
	shakeel.butt@linux.dev, axelrasmussen@google.com, baoquan.he@linux.dev, 
	yuzhao@google.com, heftig@archlinux.org, steven@liquorix.net, suleiman@google.com, 
	oleksandr@natalenko.name, linux-mm@kvack.org, Vernon Yang <yanglincheng@kylinos.cn>
Subject: Re: [PATCH] mm/mglru: update vma->vm_mm's memcg Bloom filter in
 lru_gen_look_around
Message-ID: <46ee7152-38b1-450d-a727-d248d3c71135@gmail.com>
References: <20261224063133.2723749-1-vernon2gm@gmail.com>
 <sashiko-outbox-287951@kernel.org>
 <CAGsJ_4zuzOLzhm4tW8NVOAWX5A8i9+54PfVtWZKuTFSS-mRUmg@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAGsJ_4zuzOLzhm4tW8NVOAWX5A8i9+54PfVtWZKuTFSS-mRUmg@mail.gmail.com>
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 4CEF114000B
X-Rspam-User:
X-Stat-Signature: m7qdpq95o4qh8k7fu4oxaixwq5n94eda
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1798284448-123068
X-HE-Meta: U2FsdGVkX19HZ933SGaBgo3SiRKGZIEqiHuHII7o8VgFM+b/okSO9uAAgsDrhgZd+ZU+KC1i1hFHJ3/kNpwksz+s6pw3QI99wpVU+Im014EtT07ifyma87IlPe8GjVHFfF/iEigQKZ+ibLaTxMBkfQahYoPtF42AZ7HzJ/bxiavb7AYHuvIMRg0BihYzmG263HHeROmxt+rema2tXBI6bV2zT2X0wIRVHaoLiPHAxDk5W4J59HNBC+wAcK0fSwk/Fa14ciwtdflAZ4i4jvKQQEnu60TcfkMsnXHJ0XFwsoGKyeLZ2fuWiULIDlC46Je4IO6cMRKltBtYGjJJuko6KkSIhIDiR+zHu2XLN9UZgipgcfmFGIPbLA9NhdN12Lqcf3oEVWw82ALU1+jPFhO9gnEbdZF0NN7VyC1u/M7AwoKMXsuQhLfCoqx3ll3BIcEEBrDPD1I69VFwfuOrfMH0OGLIHeSyWqb95kl27sMxyvb6opycZkKBjLjiX5ARSiGD16SHtC16LLPPnc+y979ADxLlSEzQRrPBX9JoBCGdbDl5D/5kUTdSIg9nN52fSgiBNzUJGdjfZRo8dmD4wjvzgTgv8I8b4UedAm5Hcgpgx4VMQGrcgyiksEy2YxTCZeRYGuZ9HLnPy3CzH3VqG0voz2AWl1JmGNq4etQYNN6zpB8s07oPky8RQ0uDrh8IKqUtwjMQ9HBM0qxDSrpcAOBjWuqxVrOvr2D3EsBvbjIZw7QOix70KIWBhIqMKAGZ+yghqymqcWVvFdqVkg2nRzw60Ybjluv3YIaE/qS55o+C3KFzWaM3WlrWdP/oNSbzbK1n6QhStKu+L2bSw+a7ErRBmaN/b939WCr6kBrZJb9zTS4+nPMCaYaySDcR0pOk1akHLaZKAk3vizPw9I0WJp1ebsz0vMKP16x+IDN7SLDHG3Yl8suPJl103xNEqYC9sna7+MbnXc10Ej7wELzERZ/
 jYI7yhmy
 6bufnbHnaT1kkA3HDlbrjEbRYaESqwzmH0aFE4ty7FOZzIIC6SmIiTJ1iAU4RNd4ELL2n2Ykfz0L1i0rdi3FPUv8yD2HUQo0Vc4Z9k6eRzs2IzO2KhfKwDLvvtoQKeYqvnZsMxkxvG5q+NBEURzdBwbfDJGjG/bLoSaQFJHDpuUYyBGJ163d+CpLnioNptOE7N2MOZOWE31MaZLtVQoVy5Q04fkcIl3vgoEzBJf6C5jWpwFnucb84dSx8mFX26n7/pmX6AgJW8o1omczVexp01G+M0ke1z7ltVQII0e1hALbN4ht7VlwcHcbG2rcg9qhviIVkN7TWWGZjhXSt5kxxS7GPpypbGH0IgtSJvU+hVdiqUldnRRNdKi7AX1SijXxlzS+cV7iZKToDCd2ShnQL0X2kbeT8GstUiVEoqoA3fJhnL0R6fu9+2RLA0EzECzHhZM7GgpcR4QgrmESLP1Nr/3Cla/ND7sX9p/WUCdcFxyX73VascyhDoSECwoYsgxW/4y0fVeiy2CzL+mzN7rEIvNSqXX7oMXcdBf0Yve1u0Gijptll333iaL8iLQF+2QVvYJxkMFX5E29dSlrHU4y3EyeOm4BYTqxVmP00c/O+cjX5f0qdF9Ot55UPnafVse6V9oiKU55WKDJK/Jcv7mSMd/vTzUUYISK2b1y2YTWv/N/3ra/ru6NrSzW+4YbDvi6crB/AW+HjN35jAWqV2IivONLkG1Zxdb3JCeUoHT+WglCL0BcEiEci3HHsQ7hAfXYiSK5ulf6E4ke6bKFdsJG9/8Etk7h2/mQuACyQltX8oQO/EzA=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 25, 2026 at 07:00:30PM +0800, Barry Song wrote:
> On Fri, Dec 25, 2026 at 2:32 PM <sashiko-bot@kernel.org> wrote:
> >
> > Thank you for your contribution! Sashiko AI review found 1 potential
> > issue to consider:
> > - [Medium] mm/mglru: update_mm_bloom_filter() feeds folio memcg density
> >   to mm memcg
> > --
> >
> > commit 0d7c66530014084b85b66c64bddf78fa0f9735a8
> > Author: Vernon Yang <yanglincheng@kylinos.cn>
> >
> > mm/mglru: update vma->vm_mm's memcg Bloom filter in lru_gen_look_around
> >
> > This commit adds update_mm_bloom_filter() so lru_gen_look_around() records
> > pvmw->pmd in the Bloom filter of vma->vm_mm's owning memcg instead of the
> > triggering folio's memcg.
> >
> > > diff --git a/mm/vmscan.c b/mm/vmscan.c
> > > index ca2b39ccb1f35..d8e2930420fce 100644
> > > --- a/mm/vmscan.c
> > > +++ b/mm/vmscan.c
> >
> > [ ... ]
> >
> > > @@ -4693,9 +4725,8 @@ bool lru_gen_look_around(struct page_vma_mapped_walk *pvmw, unsigned int nr)
> > >       lazy_mmu_mode_disable();
> > >
> > >       /* feedback from rmap walkers to page table walkers */
> > > -     if (mm_state && suitable_to_scan(i, young))
> > > -             update_bloom_filter(mm_state, READ_ONCE(lruvec->lrugen.max_seq),
> > > -                                 pvmw->pmd);
> > > +     if (suitable_to_scan(i, young))
> > > +             update_mm_bloom_filter(vma->vm_mm, pgdat, pvmw->pmd);
> >
> > [Severity: Medium]
> > Can this pollute vma->vm_mm's Bloom filter with PMDs that its page table
> > walker cannot promote?
> >
> > In lru_gen_look_around(), get_pfn_folio() filters adjacent PTEs against
> > the folio's memcg, so suitable_to_scan(i, young) only reflects that
> > memcg's density.  On a cross-memcg VMA such as a shared file mapping,
> > update_mm_bloom_filter() still inserts pvmw->pmd into mm->owner's filter.
> >
> > When mm->owner's memcg later runs walk_pmd_range(), test_bloom_filter()
> > hits on that PMD and enters walk_pte_range().  There, get_pfn_folio()
> > filters against mm->owner's memcg and discards every folio that triggered
> > suitable_to_scan(), wasting PTE scans and page table lock contention.
> >
> > Until walk_pte_range() and lru_gen_look_around() support cross-memcg
> > aging, skipping the Bloom filter update when mm->owner's memcg differs
> > from the folio's memcg would avoid polluting either filter.
>
> This seems like a valid concern to me. I think we could either add a

Yes, this is a valid concern to me too.

> check to ensure that the folio's memcg matches the VMA's mm memcg:
>
>      if (mm_state && folio_memcg == vma_memcg && suitable_to_scan(i, young))
>             update_bloom_filter(mm_state, READ_ONCE(lruvec->lrugen.max_seq),
>
> or incorporate this patch into the cross-memcg aging series, where
> both the page table walker and lru_gen_look_around() will be able to
> handle folios belonging to other memcgs.
>

Yes, I suggest integrating the this patch into the cross-memcg aging
series.

If we also want to fix the pre-existing pollution the folio's memcg (on
a cross-memcg VMA such as a shared file mapping) in v6.1~v7.5, we can
simply send the following fix, so that it will also be easy to backport
this fix patch to v6.1~v7.5, and then just remove it in the cross-memcg
aging series. Do we want this?

diff --git a/mm/vmscan.c b/mm/vmscan.c
index ca2b39ccb1f3..6a89fa7975ea 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -4693,9 +4693,11 @@ bool lru_gen_look_around(struct page_vma_mapped_walk *pvmw, unsigned int nr)
 	lazy_mmu_mode_disable();

 	/* feedback from rmap walkers to page table walkers */
-	if (mm_state && suitable_to_scan(i, young))
+	if (mm_state && mm_match_cgroup(vma->vm_mm, memcg) &&
+	    suitable_to_scan(i, young)) {
 		update_bloom_filter(mm_state, READ_ONCE(lruvec->lrugen.max_seq),
 				    pvmw->pmd);
+	}

 	mem_cgroup_put(memcg);

--
Cheers,
Vernon

