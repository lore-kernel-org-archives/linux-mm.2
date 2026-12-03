Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D254D606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 16:33:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=cR3j1Ulm
Received: by kanga.kvack.org (Postfix)
	id 000CE6B05B3; Thu,  3 Dec 2026 11:33:02 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EF3E06B05B5; Thu,  3 Dec 2026 11:33:01 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E310D6B05B6; Thu,  3 Dec 2026 11:33:01 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id BE3B06B05B3
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 11:33:01 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 581C5C0819
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 16:33:01 +0000 (UTC)
X-FDA: 85503216162.18.8797F1B
Received: from mta0.migadu.com (out-7.mta0.migadu.com [91.218.175.7])
	by imf15.hostedemail.com (Postfix) with ESMTP id F2563A001D
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 16:32:56 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=cR3j1Ulm;
	spf=pass (imf15.hostedemail.com: domain of baoquan.he@linux.dev designates 91.218.175.7 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796315578;
	b=k6NTyvgs7WVHwhCtQCgOOgrbie+iFhMJitcnc9D2/tocXv50XNgF0LJB0e3v8VDCMC+6df
	b17YfdU8W98bVbwT9Ecma0b7r8foK1EpMlCcipczJcjG3QV4SG+EnrLf6NdDtkNqDHZ/Cp
	l6ucMU8IH94UZ3O7MveEkJvngxRqdUA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796315578;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=tUUC3xbj7w5sMPFzv1G2mcJvbz8bwyrKR+TPy4sRknA=;
	b=bx1XyH3lSY4HUKAL+2/Mn7m3sYrQ0OieS2A9oWmd+p919CwphAdyEP1DwAW8lxYqZi3Ul4
	KA5xyIAwmd2hodyDlfXel0FbYqbsiE9/iSF/ypnaYMyUGw9W10vpso67zKqA42+3BNM0KA
	6YkAMyPYb86E0qx9kz9Yuf95DLY0vlE=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=cR3j1Ulm;
	spf=pass (imf15.hostedemail.com: domain of baoquan.he@linux.dev designates 91.218.175.7 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=19CcVcW2tcnUug1Rvbp6Mtmo9b0FuWGfZLZTGDErnkQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796315573; v=1; x=1796920373;
 b=cR3j1UlmsiHFiXgJyKvf2F408RqT2qheoy/EYfC+taLc2Q52AzUn4xOVz3Al0HvD971NKCx5
 QKMFvO4Ae7LN2aCecmggw8vXzg7p0y/Hz7m7fbbr5xcHJvFxUqx6sE+0ZslgiIzbbLfqBSxHlyC
 PK2TKsuLD4zeYYd2iusA3PeI=
X-Envelope-To: linux-mm@kvack.org
Received: by mta10.migadu.com with ESMTPS id ada92b88671ee05d;
	Thu, 03 Dec 2026 16:32:53 +0000
X-Mizu-Trace-ID: ada92b88671ee05d
X-Migadu-Flow: FLOW_OUT
Date: Fri, 4 Dec 2026 00:32:46 +0800
From: Baoquan He <baoquan.he@linux.dev>
To: hu.shengming@zte.com.cn
Cc: akpm@linux-foundation.org, urezki@gmail.com, linux-mm@kvack.org,
	zhang.run@zte.com.cn
Subject: Re: [PATCH] mm/vmalloc: skip clearing page array in vfree()
Message-ID: <axGZrprCKoZlXjGz@fedora>
References: <axF-wkau6VGK81Qh@fedora>
 <202612032337460577xHiN4sP0VLnsUJRU7NbC@zte.com.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <202612032337460577xHiN4sP0VLnsUJRU7NbC@zte.com.cn>
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: ynk691ku3jn1pw1kfisjrrtquemjgn3w
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: F2563A001D
X-Rspam-User:
X-HE-Tag: 1796315576-469645
X-HE-Meta: U2FsdGVkX19bZ3Lmmzs4TnzjmRPYeHCk0d+Ez/LsSa/ftHTvSxiuTXnLVxBOha7AjKZyLLwSUgwQ/SgS/hrcd1MuYuFP3c6/GzaSzOYvG7Tgbt4S/YgZ/wi3KMZt2pYxG8cKici8GEvoO/gXnk1UiXGhg3M3nsYXpNoeXDrU25rS+4KljPQ/1MINvrjUv8dFs8NIplI5WGv4mcIqrnQzCGFiLhYK53GOyjZeVWAzUDkHLNSMkDDTJEt8V02ivqVdGaeIIQQ9bpMM9Jm+k0BR08xRFeHFgw0Vc31lIy70QNyjjD1XRQCuUsYbcsXeHPa97Uy3GJuCk05QveZjtpBfHzQDT1ipQH91ujazw5ZVccsP2o3Iw7s0Zrs2kRQuBSdfpFeeA56so907ittqt00xzENU8aTjmiIwERTNEFSv70CnRqQaNrSLFGAhrGmDl8UXwoji6oRPDVUi7CVgScxDrU1uKRLs9J1g26ebxb0XjkKvtH/CH7eJY3JPjREByXO6Sx44xA4EbrbEq2JiKZecw5WKsXRLmqwI2b/8tWDx1C4vEXie9aVPiT7JyS/CKINIcyNNdGSFAZe97JWCEzEAUgPBJNavIHJGqJZ69jsl4SakfdNLMXe5hIaXn9rud2YjRZ54/RxtB6PXwgeAi3qJjbItai+EzABvylFLA7TFb9BdDN8FkrOuxYWQhiSScVEWc1ruMSUY79/7wnoq5h9uBhYdqmhERlUo4tbJcWNV+r6i2oB0cYT62jIT6sct/YuVnYi0lkaj0MpIO07APE03Gs2fHlQ2fwaluPUYKRYmAGhvg/HdEaE33Rr+p5iaXZ1fLlnbzxSSB6II5aOFeFjt6idjvW3ngauU/LLt4suWAOFn/bbDFAPXCAUIWGdAQ/rZmx4sWjVKKyHAQp5QWc2YsXPgAKqwVHQGVNZTqDr7aUlQN+/c3XhjkOJ7zFfjmnhw8dt39HQGj5aAwvzBicb
 AcfzSFmi
 MN8UgEpQS7W+2PmDpLPfQA/4ubRq9gNCe3Ikv6MGc98lqQ+Kou1/lhgXU2d8wddXivvf0BbD+QNKUSJwkgm/Wm/md/Jc1mFEgRF+6scHAsTKNI63VQYe/DwzYgs4174qCSXWDTLRchX3XX0CVudgPwWTtjsjtERw8vGK1cRkxZu+QcD4gPAReP4bSr8IWf27SVq4rnPt/xbG5dOyKXrUu94vbpt71YEOgjqX7SH2sFIOZjhX5Yo9yDq/+aN4uJCb8KgBA2nsCUAc09Njs93emhW+s5/daZP5h4ronxcceSIv9b+KZESzFhxfEWdlkfAJLOcjLLLEYXSCzoi1CEjT+VVqoUNJ67sJ4ePg0y8DSTQv3aX/sAkUH1ipjpp2zWZ3qQu/sj29fF9IwalYEg3NgBEjbady2wA72IkvEO6t/4aWTG8J0U26m1eL8PQJaq5jpuT+oYOodBRgO0c1MMOO8yTDfam7ZvsVAII7FnursAsR3SpJ22CI+p9u+NWwiqcD8R1cvE+AYzt50S+MV6RbtXYcSGVs9gzmpjv2SVIt8fWmJlZ5TOQ1+hhleO9njlU7k8mm5TeTcD3fegZkXsMrBj8rGBwv2w4CFelrw
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/03/26 at 11:37pm, hu.shengming@zte.com.cn wrote:
> > On 12/03/26 at 04:55pm, hu.shengming@zte.com.cn wrote:
> > > From: Shengming Hu <hu.shengming@zte.com.cn>
> > > 
> > > vm_area_free_pages() clears freed entries in vm->pages[].
> > > This is needed by vrealloc() shrink, which retains the array,
> > > but not by vfree(), which immediately releases it with kvfree().
> > > 
> > > Add a clear_pages parameter to skip clearing when the page
> > > array will be freed. Pass false from vfree() and true
> > > from vrealloc() shrink.
> 
> > That's interesting, how did you find it? It's a very tiny gap, I guess
> > it's reported by AI.
> 
> Yeah, we need more tokens! I spotted it while using AI
> to help trace the vfree() path.

Thanks for telling, I personally would not change it because the cost is
the function interface change even though it's an internal function, and
the gain is about 2% only for vfree(). Anyway, leave it to maintainer
Uladzislau to decide.

Thanks
Baoquan

> > > On a 64-bit system with 4 KiB pages, this avoids 2 MiB of
> > > unnecessary writes when freeing a 1 GiB vmalloc allocation.
> > > 
> > > Note that Baoquan He's ongoing VM_SPARSE series adds new
> > > callers of this helper. These callers should pass true
> > > to preserve the existing clearing behavior.
> > > 
> > > Link: https://lore-kernel.gnuweeb.org/linux-mm/20261129150755.191662-1-baoquan.he@linux.dev/
> > > 
> > > Signed-off-by: Shengming Hu <hu.shengming@zte.com.cn>
> > > ---
> > >  mm/vmalloc.c | 15 +++++++++------
> > >  1 file changed, 9 insertions(+), 6 deletions(-)
> > > 
> > > diff --git a/mm/vmalloc.c b/mm/vmalloc.c
> > > index 320e981188c9..fa402bd38879 100644
> > > --- a/mm/vmalloc.c
> > > +++ b/mm/vmalloc.c
> > > @@ -3541,14 +3541,15 @@ void vfree_atomic(const void *addr)
> > >   * @vm: the vm_struct containing the pages
> > >   * @start_idx: first page index to free (inclusive)
> > >   * @end_idx: last page index to free (exclusive)
> > > + * @clear_pages: whether to clear freed vm->pages[] entries
> > >   *
> > >   * Free pages [start_idx, end_idx) updating NR_VMALLOC stat accounting.
> > > - * Freed vm->pages[] entries are set to NULL.
> > > + * If @clear_pages is true, freed vm->pages[] entries are set to NULL.
> > >   * Caller is responsible for unmapping (vunmap_range) and KASAN
> > >   * poisoning before calling this.
> > >   */
> > >  static void vm_area_free_pages(struct vm_struct *vm, unsigned long start_idx,
> > > -                   unsigned long end_idx)
> > > +                   unsigned long end_idx, bool clear_pages)
> > >  {
> > >      unsigned long i;
> > > 
> > > @@ -3558,8 +3559,10 @@ static void vm_area_free_pages(struct vm_struct *vm, unsigned long start_idx,
> > >      }
> > >      free_pages_bulk(vm->pages + start_idx, end_idx - start_idx);
> > > 
> > > -    for (i = start_idx; i < end_idx; i++)
> > > -        vm->pages[i] = NULL;
> > > +    if (clear_pages) {
> > > +        for (i = start_idx; i < end_idx; i++)
> > > +            vm->pages[i] = NULL;
> > > +    }
> > >  }
> > > 
> > >  /**
> > > @@ -3605,7 +3608,7 @@ void vfree(const void *addr)
> > >      if (unlikely(vm->flags & VM_FLUSH_RESET_PERMS))
> > >          vm_reset_perms(vm);
> > > 
> > > -    vm_area_free_pages(vm, 0, vm->nr_pages);
> > > +    vm_area_free_pages(vm, 0, vm->nr_pages, false);
> > >      kvfree(vm->pages);
> > >      kfree(vm);
> > >  }
> > > @@ -4643,7 +4646,7 @@ void *vrealloc_node_align_noprof(const void *p, size_t size, unsigned long align
> > >              vunmap_range(addr + (new_nr_pages << PAGE_SHIFT),
> > >                       addr + (old_nr_pages << PAGE_SHIFT));
> > > 
> > > -            vm_area_free_pages(vm, new_nr_pages, old_nr_pages);
> > > +            vm_area_free_pages(vm, new_nr_pages, old_nr_pages, true);
> > >          }
> > >          vm->requested_size = size;
> > >          kasan_vrealloc(p, old_size, size);
> > > -- 
> > > 2.43.5

