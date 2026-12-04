Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A1283606A322
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 02:48:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ehw1Aq0n
Received: by kanga.kvack.org (Postfix)
	id A691C6B05B6; Thu,  3 Dec 2026 21:48:41 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A1AC06B05B7; Thu,  3 Dec 2026 21:48:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9301F6B05B8; Thu,  3 Dec 2026 21:48:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 2BEB66B05B6
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 21:48:41 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 1859BA78BB
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 02:48:39 +0000 (UTC)
X-FDA: 85504767558.26.46CF33E
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	by imf25.hostedemail.com (Postfix) with ESMTP id 740BDA000B
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 02:48:37 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=ehw1Aq0n;
	spf=pass (imf25.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org;
	dmarc=pass (policy=none) header.from=infradead.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796352517;
	b=1lfU0WLeSmZ//MEaCevnDm6AgkMINm6xg/XHRwhgkaspDXqAWBG6JHcDZAF0NE4gb4MJG+
	YAPvNGtTjXAr+PKUpbaro5DDLaaGiY3S2M4yxGDD0p5CPHSMTkyTkgC1SA78+RQ+aMpZe4
	2q0XqEkqgISXo0YjwLia+HJYKKXOXQA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796352517;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=73VwyTUVz8mbga2XwLqQjWHN8w3Z7AGjeNzzYQiYQRY=;
	b=cKsC1EMt5kq9eCDkGF3szXiOFxi0paWWqUF/td7cFTSZR/M18F6KAMLhKtPEzIUFk3wijK
	3AQ4FE3PI/YxrCvxpj7vauFihY1r/wZEJoYSeFylK8gaA9nKa6/dB8e8NMp1dpJKykdelz
	Y1ctQ4wUqKRdg8oxkJnpUWsfDse6j4U=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=ehw1Aq0n;
	spf=pass (imf25.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org;
	dmarc=pass (policy=none) header.from=infradead.org
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=73VwyTUVz8mbga2XwLqQjWHN8w3Z7AGjeNzzYQiYQRY=; b=ehw1Aq0nmwnV0qLQxNXEke3oEj
	tm8ZrlU0KK/O+iOb5cABNMvX9RwqwnuvOBJvMq+NKhINrLZ5V/ZdUWQGI5zw3xagtYUhwWwkqo0+2
	cRqyaxR2ZL4h+6wR4DHCk0A8EqhUbcsSAfgb2Ui9ZdV1IkipKd7Z1yYJSZscJ5Zs/F8Ozwpk15qd7
	q4/wzw0dZ3NI4CJdzzH7yHGX4S/hmx6lKqQvX73OsaH1+BcOn2v2MfZcL2S+1RbDHJcOYGpYeCKSb
	iAAtvLPJv/Gr3dWlrtx0X9FYV7teGOxaE54GNVtKJ3C7QVRVUsncJaiswyn0Ot/UF7kNBs1xTjNZp
	kldo00aA==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZJLY-0000000GSUW-19I0;
	Fri, 04 Dec 2026 02:48:29 +0000
Date: Thu, 3 Dec 2026 21:48:25 -0500
From: "Liam R. Howlett" <liam@infradead.org>
To: Suren Baghdasaryan <surenb@google.com>
Cc: akpm@linux-foundation.org, david@kernel.org, hao.ge@linux.dev, 
	vbabka@kernel.org, hannes@cmpxchg.org, brendan.jackman@linux.dev, ziy@nvidia.com, 
	bigeasy@linutronix.de, clrkwllms@kernel.org, rostedt@goodmis.org, 
	pasha.tatashin@soleen.com, pyyjason@gmail.com, usamaarif642@gmail.com, linux-mm@kvack.org, 
	linux-rt-devel@lists.linux.dev
Subject: Re: [PATCH 3/3] mm/show_mem: avoid unsafe locking when reporting
 allocation profiling
Message-ID: <mvkhkf55gdfdd2bqml36h5meyoetwtizpheog7efpsdir2ye4w@3uq6hbydvfwe>
References: <20261204015630.4095988-1-surenb@google.com>
 <20261204015630.4095988-4-surenb@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261204015630.4095988-4-surenb@google.com>
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 740BDA000B
X-Stat-Signature: 31izfw765xf7r4toi1ciwmkcjp8qx9k8
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796352517-19758
X-HE-Meta: U2FsdGVkX18gvTdA8xUY2EPNWI1Jy45RNuIqAeiZLgkrs1g/fH7t6H6iy3qJ/PAPfEgzhkaYCrqBuzP0HGkGDN6qdDwNdX4RzgZTS0f9DtN9vVM0Pab25l2G8B8iPtWClyCay1KmVedyq9qkatKZ8Vkx2JaIFq/P8LqH4QIi9MLegkeA6YcNFR6w5QtW8aDwbEI2Pd/fyvvsW0bHYwF549pM2bz7E4W+5ZtfoJ3gNwEzoZipxytVH7PF9PlBWh1KcLuYdhVahpLsXRrXKr4PE4pm1sJZo0dHwBbOGTKOlvgArvc5pWgKKqPH4tFf5n/BCIL4IekD5XIUi3MED/W2PJkd8o3yn7Q0bQf+lM/Ix6sibC3iMQoE4FwL6ekYixQXYfh/lnAAO71HXGCCqTqPK7iHJBAjHYlhzTy0s4ch4x8BiJ5qXv6tIDkx+dzhFtOhUqOcYRDP6Wq3Z5Rf0tWqLQ4EZXqE0o1IuF62yzSz3+qmmWxuHw1EercuUFlyxYNG6vHQ6OV8enYEL0fSy2K90iYCMo+bQ1v6ptH5UGAqY9TC4m6IRO5Fir/a/PSfiy1TB6kcH0RYDTAA9ygsQoEjutmlyon2u6JBOJezmpkBIJ11rX2Q5z7RJrfwCODeh0E/5bEz9plKVDY90tn3NmtAEvaF4pHaySEQFKRPMrAFKwU2YmSOwl2QTivMxYrJkpDZs65RuYBL4tqEkjcKtqSg7YejhYGxjnJuLGP1/yxxismyqo2QrnLTa1crZqfv35SmuWA0pHVxcEWlD+59NPOekwtZHFsYTP1Ws5WobOuNopVyPfns1qXRYENWuxaMLejeJxqPAmYf5bEKJMImYd6xLtf8XUUWfndaFoMZU6eVuJ1s0Kxho2VCLTgtR6xNcWnCd9Z32n9R458A+U0lGF3Vf2FWRSElZYoEt6SlEGZk5h/BO7+lJdcMZrwOC5mNyT8wbHuc/y8gvb6gG4LUmD/
 8jDF6kJ2
 2iw81JZruyzzqHkJhN/m+yKGAy/JY4LH3nkKCqEECNUr9p0qje8btjbyIvgFj6bXMDWt8HTGlNKv3Wb+uDLGDByY7IQ4FN/Ij1nppYQQX80bPKIu3jgMhuXrqnQaD1OHrBMd7NpWqXNKfSEUjrEFsnrtt2QwXGoMyInkIatZ7AFVEChCdhf46JpsFG+n/SF62r9WRUEqAeP3+srjcArpF5RdfIQ2iCV6uvtBDN+kckUGWZPWsDoQwPtxFQWcQJdZ5WKSzjj+9hCKsdpWxbpMr9z6NUCpwB9xU0YOvtjVf1PQsteRA0Hpfs1twaXC/TCxLrPJHsf3g6MkOEB0ou+edIGtciVzPfMyusTeE9W0OtELNxBQ0dyUNp6ZEm1raL1EYOe1HvDZgT5NmpUiQhtYApHxQqDyU/yuQiJ1X74ot6gZlhin5Gqo8yaU8azFkXcMIgJXXubBD8zvOmeclJpah0/SQ2rIWPw34x11EWC32Vch9WLRRkSxtwjy32pCjwKiQChMq45ytsS48vlMBRcChftSgWIioEjn3Am8+JRbY0i3Hcvvw3jqgJ1dDVfN+W4GbQaiCHa1+QmWqksPqiMDnPFRHOeVt+I/HDF2Bd4DdsOO2g/EEtSStPIUgThaCVPSHWeqB
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 26/12/03 05:56PM, Suren Baghdasaryan wrote:
> With CONFIG_MEM_ALLOC_PROFILING=y, __show_mem() reports the top memory
> allocation tags. __show_mem() can be reached from any context, including
> hardirq, NMI and panic, and the locking used for the report is not safe
> in all of them:
> 
> 1. __show_mem() takes mem_alloc_profiling_spinlock with spin_trylock().
>    On PREEMPT_RT spinlock_t is based on rtmutex and must not be acquired,
>    even with a trylock, from hardirq or NMI context.
> 
> 2. alloc_tag_top_users() takes alloc_tag_cttype->mod_lock with
>    down_read_trylock() and drops it with up_read(). The trylock never
>    blocks, but if a writer (module load/unload) queues up in the
>    meantime, up_read() has to take the rwsem's wait_lock and wake the
>    writer, which takes scheduler locks. From NMI this can deadlock if
>    the NMI interrupted a holder of one of those locks, and during panic
>    such a holder might have been stopped on another CPU. On PREEMPT_RT,
>    __rwbase_read_unlock() additionally uses raw_spin_lock_irq() and
>    raw_spin_unlock_irq(), enabling interrupts for a caller which had
>    them disabled.
> 
> Replace mem_alloc_profiling_spinlock with an atomic flag, which is safe
> in every context.
> 
> Skip the report instead of trylocking the alloc_tag_cttype->mod_lock
> when dropping the lock would not be safe: in NMI, during panic, and on
> PREEMPT_RT in hardirq context or with interrupts disabled.
> 
> As a result the "Memory allocations" section is no longer printed by
> __show_mem() calls made from those contexts. Reports printed on OOM are
> not affected, including with panic_on_oom, since dump_header() runs
> before panic().
> 
> Fixes: 8147bc15b409 ("mm/show_mem: add trylock while printing alloc info")
> Fixes: 1438d349d16b ("lib: add memory allocations report in show_mem()")

This probably needs to be split, if not now then when it's applied to
6.12.

> Closes: https://sashiko.dev/#/bug/linux-852c758c-0935-4ef7-b76a-6a9c8cd55b2a
> Signed-off-by: Suren Baghdasaryan <surenb@google.com>
> ---
>  mm/alloc_tag.c | 30 +++++++++++++++++++++++++++++-
>  mm/show_mem.c  | 11 ++++++++---
>  2 files changed, 37 insertions(+), 4 deletions(-)
> 
> diff --git a/mm/alloc_tag.c b/mm/alloc_tag.c
> index 7c12053445fe..b04c987f15c4 100644
> --- a/mm/alloc_tag.c
> +++ b/mm/alloc_tag.c
> @@ -6,6 +6,8 @@
>  #include <linux/kallsyms.h>
>  #include <linux/module.h>
>  #include <linux/mutex.h>
> +#include <linux/panic.h>
> +#include <linux/preempt.h>
>  #include <linux/compat.h>
>  #include <linux/page_ext.h>
>  #include <linux/pgalloc_tag.h>
> @@ -610,6 +612,31 @@ void alloc_tag_trace_mem_free(const void *ptr, struct alloc_tag *tag,
>  }
>  EXPORT_SYMBOL(alloc_tag_trace_mem_free);
>  
> +/*
> + * Trylocking the module list never blocks, but unlocking it can: if a writer
> + * queued up after a successful trylock, up_read() has to take the rwsem's
> + * wait_lock to wake the writer.
> + */
> +static bool alloc_tag_can_trylock_module_list(void)
> +{
> +	/*
> +	 * Not safe from NMI (might have interrupted the lock holder).
> +	 * Not safe during panic (the lock holder might have been stopped
> +	 * on another CPU).
> +	 */
> +	if (in_nmi() || panic_in_progress())
> +		return false;
> +
> +	/*
> +	 * On PREEMPT_RT the unlock slow path uses raw_spin_lock_irq() and
> +	 * raw_spin_unlock_irq() which would enable interrupts unconditionally.
> +	 */
> +	if (IS_ENABLED(CONFIG_PREEMPT_RT) && (in_hardirq() || irqs_disabled()))
> +		return false;
> +
> +	return true;
> +}
> +
>  size_t alloc_tag_top_users(struct codetag_bytes *tags, size_t count, bool can_sleep)
>  {
>  	struct codetag_iterator iter;
> @@ -622,7 +649,8 @@ size_t alloc_tag_top_users(struct codetag_bytes *tags, size_t count, bool can_sl
>  
>  	if (can_sleep)
>  		codetag_lock_module_list(alloc_tag_cttype);
> -	else if (!codetag_trylock_module_list(alloc_tag_cttype))
> +	else if (!alloc_tag_can_trylock_module_list() ||
> +		 !codetag_trylock_module_list(alloc_tag_cttype))
>  		return 0;
>  
>  	iter = codetag_get_ct_iter(alloc_tag_cttype);
> diff --git a/mm/show_mem.c b/mm/show_mem.c
> index b938cbcd774a..1c369c539665 100644
> --- a/mm/show_mem.c
> +++ b/mm/show_mem.c
> @@ -433,9 +433,14 @@ void __show_mem(unsigned int filter, const nodemask_t *nodemask,
>  	printk("%ld pages hwpoisoned\n", atomic_long_read(&num_poisoned_pages));
>  #endif
>  #ifdef CONFIG_MEM_ALLOC_PROFILING
> -	static DEFINE_SPINLOCK(mem_alloc_profiling_spinlock);
> +	/*
> +	 * Prevents concurrent reports from interleaving. Use an atomic instead
> +	 * of a lock to keep it valid in any context, including hardirq, NMI,
> +	 * and on PREEMPT_RT.
> +	 */
> +	static atomic_t mem_alloc_profiling_busy;
>  
> -	if (spin_trylock(&mem_alloc_profiling_spinlock)) {
> +	if (!atomic_cmpxchg(&mem_alloc_profiling_busy, 0, 1)) {
>  		struct codetag_bytes tags[10];
>  		size_t i, nr;
>  
> @@ -462,7 +467,7 @@ void __show_mem(unsigned int filter, const nodemask_t *nodemask,
>  						  ct->lineno, ct->function);
>  			}
>  		}
> -		spin_unlock(&mem_alloc_profiling_spinlock);
> +		atomic_set(&mem_alloc_profiling_busy, 0);

atomic_set_release(), I think?

>  	}
>  #endif
>  }
> -- 
> 2.56.1.987.g2ec0ab4260-goog
> 

