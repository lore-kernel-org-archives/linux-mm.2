Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AEA10606A335
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 14:38:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=lMwYrQV8
Received: by kanga.kvack.org (Postfix)
	id ABB486B05C0; Thu,  3 Dec 2026 09:38:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A93216B05D9; Thu,  3 Dec 2026 09:38:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9A8E16B05DA; Thu,  3 Dec 2026 09:38:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 771076B05C0
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 09:38:09 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id D2589A7846
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 14:38:08 +0000 (UTC)
X-FDA: 85502926656.19.983A068
Received: from mta1.migadu.com (out-31.mta1.migadu.com [95.215.58.31])
	by imf01.hostedemail.com (Postfix) with ESMTP id E4BE940004
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 14:38:06 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=lMwYrQV8;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf01.hostedemail.com: domain of baoquan.he@linux.dev designates 95.215.58.31 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796308687;
	b=tQda7zk9ssQ1Jx4ZWet1WErQIeKXEq6q5kJ2ciDCIu6o/+IOVB7N85T2K1LCQL3B5nDdw7
	OMW4em+MNIGyh6s2U/EyLZMUZyNHy/xI1+G7EhYFyKPgW8+tGutnaqFR7ZsG+o54S8COc6
	M1TMCbhG4Nc9DUu3ynn+oMIV6VE1PeE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796308687;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=QDIEWsBToD2GpsIsKuzmOLj09XcVdR6wNbCNfgB9prY=;
	b=BL0SgxIs07nK56bKGxPhyGUT8K04qZ/EPLyRUU7G8Dc4NTwomf2+/S9LnQ9udwKProhnHK
	wZ/v0Xc6lP9LQoNg8UKblw/dr08PdGcDF4gZeV54OGEtdFD8eLW13rmvC4Kg8R1Ke+wHyU
	8pvF+HoUwHDEZVM8nXfBLtUVoGSy9/k=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=lMwYrQV8;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf01.hostedemail.com: domain of baoquan.he@linux.dev designates 95.215.58.31 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=R8aaK6AWLfc2KjwtpKq3NolAoVtPdG0ZzuYEfoShVWU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796308685; v=1; x=1796913485;
 b=lMwYrQV8aYmJk4P5mQrwlfnRQan7drprt0hGKUb3ViGmHvmZSDJDayeUXln3VJnYpyIU2jUM
 MejUF2oe/Mo5mzV40xRHPS55aNuOyGBZtsWDz7mEaZt5k0ldE2nTtCfI4+61u6nXyKapthHjuWD
 WE0vWD0JHZgOdSqtRjxToYeo=
X-Envelope-To: linux-mm@kvack.org
Received: by mta10.migadu.com with ESMTPS id 35264847a82603e7;
	Thu, 03 Dec 2026 14:38:05 +0000
X-Mizu-Trace-ID: 35264847a82603e7
X-Migadu-Flow: FLOW_OUT
Date: Thu, 3 Dec 2026 22:37:54 +0800
From: Baoquan He <baoquan.he@linux.dev>
To: hu.shengming@zte.com.cn
Cc: akpm@linux-foundation.org, urezki@gmail.com, linux-mm@kvack.org,
	zhang.run@zte.com.cn
Subject: Re: [PATCH] mm/vmalloc: skip clearing page array in vfree()
Message-ID: <axF-wkau6VGK81Qh@fedora>
References: <20261203165513646NPjqNhu4nc7m3b7zg9wRc@zte.com.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203165513646NPjqNhu4nc7m3b7zg9wRc@zte.com.cn>
X-Rspamd-Server: rspam07
X-Rspamd-Queue-Id: E4BE940004
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: y4xgun4kw3ur5qzxymi55tei4wuxmxp6
X-Rspam-User:
X-HE-Tag: 1796308686-682300
X-HE-Meta: U2FsdGVkX1/bD2L74CHBcw2njoWUa3O0dHGkOs6TBkDad5xKLg9UpkKoPA2CTWDA880PlcTInV1QTg5voj1Xjkij2Vm6lviZIDpqALrlN5A4TTWzjoO0poIvh+QxX7RG+Td4w7bcScd0Nd0jzINvNHiK4+l9DCTc8tAetwcjZyHcNeXZolpGwLBPw2Gx5EGOgahjpF4grCJ+YNgodEy40lvT+Jddk4KB/YxbrqMJhQmLKC2pvYsEdT+UyUi+am74dXoP1Hg3XGARBbL5Vl2OZOafD2Sj7amDGEppi3OSNfAwR+FtXB/lQuIjuWU8skAPKiPeM9CTT3XXLE10cifTBMgitiSgWLf8ti2IrPtUIMR11tAm6y5XRQ4pRMKb+eEzPegAEFyXvnHBTKrMc34CO0J6ONMZkiI4qLCKgb3SLeY2fuxaYng2oyCn+pQWsRb4y0rgIDa42dlmFxFHyqyjwjaWqAGRb3ghYTtrN2X6ZCdyQaax5Y4PNe4TdGjTrUjlaBU06eb/9IbXffT6VOTcQPxHs2DPm+Vxz06DJgLUCePUlA1QeawxSovPst7UjfxTUfQuPOYh4tz1tCZOAq8zTThwEu9K0QSfbdlD3NwwIrzm00bB5Wvxre+2N+RK0k+SiKSY9t0KcCvC3/YFlTk1dd95GUFijfb1YuuO0m1WfdD/Rs8zpAoh0BKSMRmBZXH3/P1WoW1uo1+dxJHM2mSawS/PIcS8VXSOqZFjIealvLZ7uXJHIMISRfFSJyW12rmaSJFpxo4E7xaUYoNn85ltxANEPf60SQwQSAEk4+xwFi8+JHf7TrCYrqYodBehfYavWTj/fX8XWqaT9T0mzV+SmrtcgZR3VckQlcJDgdTo+LRpLgd2Q5kFsGPM9nMHshSAF0Kfqrb+Yxn4obg74wHDjIIkFSKhnAB7JQ6l/wpvkY4OYUDlrDXsc8Oo4zIFKj4jGWudhdqPxAnMgvdzJxe
 kVdO9Lv3
 QlaVPTyenAyMO2C/Fm1MPmujISRo4bUPCdjrycCtXbu8IHHyPlnRrZ6IMbFT+jV92SeJGyBjr7/RVnCheRFsL9+37p5KU5nsx8DZ23tsrzkMjIwaDEsx3ekekSf20LVcTM0qm8z+thjIRl6DOlCfbqKi6KbrL0bciVWbtk6/LmO7fvNs59fu2KywHOssQ+KkiCrxk6vrOObsr+NVK1zNjjxFw31EXJtvKJXYHq496QKbCq2nLp73EgvSnq854frUzxNMpoD+QPsJwBj1pNWlPEVYmUd3wM5f5mIwO6dz6k2p1Co8N0apSJiP2OAYhtJcgwqVlLokryAFkGbJTRU0c+yCHqpYWSFl3FYjTLSiMTiPf6TP6EbEEhxkVGFcuk1DCWrWMhbNQoDLLZZk5jNlLdIBFKDG3JmqGzqBb/ptbKhrrt/LOBCRVRLbgOtLsml6OYwvR8GXxYIArgWrk+L8SbbSxYCw9Hw5ZRP/zl5oq4pGjrgsQlHsR1SKbooBGEx+RICmhXGX/ErEUObM6wNDZmdpxVqlsIdjc6QAX8gXhpUfJCz8nwhklVf8kai99a4drl+xu5RLfIUyhvxgVXexJ5KG45ui68P5ks5WA
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/03/26 at 04:55pm, hu.shengming@zte.com.cn wrote:
> From: Shengming Hu <hu.shengming@zte.com.cn>
> 
> vm_area_free_pages() clears freed entries in vm->pages[].
> This is needed by vrealloc() shrink, which retains the array,
> but not by vfree(), which immediately releases it with kvfree().
> 
> Add a clear_pages parameter to skip clearing when the page
> array will be freed. Pass false from vfree() and true
> from vrealloc() shrink.

That's interesting, how did you find it? It's a very tiny gap, I guess
it's reported by AI.

> 
> On a 64-bit system with 4 KiB pages, this avoids 2 MiB of
> unnecessary writes when freeing a 1 GiB vmalloc allocation.
> 
> Note that Baoquan He's ongoing VM_SPARSE series adds new
> callers of this helper. These callers should pass true
> to preserve the existing clearing behavior.
> 
> Link: https://lore-kernel.gnuweeb.org/linux-mm/20261129150755.191662-1-baoquan.he@linux.dev/
> 
> Signed-off-by: Shengming Hu <hu.shengming@zte.com.cn>
> ---
>  mm/vmalloc.c | 15 +++++++++------
>  1 file changed, 9 insertions(+), 6 deletions(-)
> 
> diff --git a/mm/vmalloc.c b/mm/vmalloc.c
> index 320e981188c9..fa402bd38879 100644
> --- a/mm/vmalloc.c
> +++ b/mm/vmalloc.c
> @@ -3541,14 +3541,15 @@ void vfree_atomic(const void *addr)
>   * @vm: the vm_struct containing the pages
>   * @start_idx: first page index to free (inclusive)
>   * @end_idx: last page index to free (exclusive)
> + * @clear_pages: whether to clear freed vm->pages[] entries
>   *
>   * Free pages [start_idx, end_idx) updating NR_VMALLOC stat accounting.
> - * Freed vm->pages[] entries are set to NULL.
> + * If @clear_pages is true, freed vm->pages[] entries are set to NULL.
>   * Caller is responsible for unmapping (vunmap_range) and KASAN
>   * poisoning before calling this.
>   */
>  static void vm_area_free_pages(struct vm_struct *vm, unsigned long start_idx,
> -			       unsigned long end_idx)
> +			       unsigned long end_idx, bool clear_pages)
>  {
>  	unsigned long i;
> 
> @@ -3558,8 +3559,10 @@ static void vm_area_free_pages(struct vm_struct *vm, unsigned long start_idx,
>  	}
>  	free_pages_bulk(vm->pages + start_idx, end_idx - start_idx);
> 
> -	for (i = start_idx; i < end_idx; i++)
> -		vm->pages[i] = NULL;
> +	if (clear_pages) {
> +		for (i = start_idx; i < end_idx; i++)
> +			vm->pages[i] = NULL;
> +	}
>  }
> 
>  /**
> @@ -3605,7 +3608,7 @@ void vfree(const void *addr)
>  	if (unlikely(vm->flags & VM_FLUSH_RESET_PERMS))
>  		vm_reset_perms(vm);
> 
> -	vm_area_free_pages(vm, 0, vm->nr_pages);
> +	vm_area_free_pages(vm, 0, vm->nr_pages, false);
>  	kvfree(vm->pages);
>  	kfree(vm);
>  }
> @@ -4643,7 +4646,7 @@ void *vrealloc_node_align_noprof(const void *p, size_t size, unsigned long align
>  			vunmap_range(addr + (new_nr_pages << PAGE_SHIFT),
>  				     addr + (old_nr_pages << PAGE_SHIFT));
> 
> -			vm_area_free_pages(vm, new_nr_pages, old_nr_pages);
> +			vm_area_free_pages(vm, new_nr_pages, old_nr_pages, true);
>  		}
>  		vm->requested_size = size;
>  		kasan_vrealloc(p, old_size, size);
> -- 
> 2.43.5

