Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1A7E5606A327
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 07:31:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=F+XRrlFV
Received: by kanga.kvack.org (Postfix)
	id 001C26B00EF; Mon, 14 Dec 2026 02:31:14 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EF4C36B05B1; Mon, 14 Dec 2026 02:31:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DE38F6B05B2; Mon, 14 Dec 2026 02:31:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 9F35E6B00EF
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 02:31:13 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id C2C3A14028E
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 07:31:12 +0000 (UTC)
X-FDA: 85541767584.12.A06BA64
Received: from mta0.migadu.com (out-197.mta0.migadu.com [91.218.175.197])
	by imf01.hostedemail.com (Postfix) with ESMTP id 3904F40008
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 07:31:09 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=F+XRrlFV;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf01.hostedemail.com: domain of hao.ge@linux.dev designates 91.218.175.197 as permitted sender) smtp.mailfrom=hao.ge@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797233470;
	b=RZPFnlfx/IN0Ni0avLdGZIAPZaI1f81sqToh8o6337FgSKShn+vM92+TeVh0bgoC0T5nnx
	Tj1za2neaSxl2vtgfoGvcYa5bKG7mYVNxYjQoyOZsrMo29I8ClJDsJC/GU4zinDsDp+tgD
	KKScPlPvHlr6IaiHjAsCZJi9i/Uo6E0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797233470;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=YXLZlQORz/FcrPTK7j2qnDy0cke7NOypHt7l/0AUKFY=;
	b=B+GDNzbmH0cEGl7ghzf4ZCPbXD9tTXDDbR60KCXwm62dYFNSltJs8Guyv6WFCQgpclQoz/
	Nn8T2XU7+JURoZTnVE/vtuht6hYYhXjLn1PuliDcgvDErL7AzxbNiaIwGyklzsKD0vOAB4
	XorEM/pwjY7Qzu+5XFT8vNDF9RgKDZ8=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=F+XRrlFV;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf01.hostedemail.com: domain of hao.ge@linux.dev designates 91.218.175.197 as permitted sender) smtp.mailfrom=hao.ge@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=ae9ydRdxvUNT51Kz5a7X3xrw2R8d8V1zKFThk7nUpvk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797233468; v=1; x=1797838268;
 b=F+XRrlFVcXXKu4NFQ55BbO7hWkYtLEISvUngMu5udoRvJLPD8PRyC3DmrLyyrd80rRh3onDE
 rj0NzJuQ3/COwv5RyK3pv6/0Z5hk9/z6+eBAf/WqkO4shZikQ1PaQR3FDaqhQZVAGeuM9NzOuqb
 LWnGPLkUk1MjKWwRKdTmxnpA=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 311ba536f0df7f5c;
	Mon, 14 Dec 2026 07:31:08 +0000
X-Mizu-Trace-ID: 311ba536f0df7f5c
X-Migadu-Flow: FLOW_OUT
Message-ID: <bf10b3a3-b83f-4f22-ba5c-7620294a2ad6@linux.dev>
Date: Mon, 14 Dec 2026 15:30:58 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 3/3] mm/show_mem: avoid unsafe locking when reporting
 allocation profiling
To: Suren Baghdasaryan <surenb@google.com>
Cc: david@kernel.org, liam@infradead.org, vbabka@kernel.org,
 hannes@cmpxchg.org, brendan.jackman@linux.dev, ziy@nvidia.com,
 bigeasy@linutronix.de, clrkwllms@kernel.org, rostedt@goodmis.org,
 pasha.tatashin@soleen.com, pyyjason@gmail.com, usamaarif642@gmail.com,
 linux-mm@kvack.org, linux-rt-devel@lists.linux.dev, stable@vger.kernel.org,
 akpm@linux-foundation.org
References: <20261211030041.2301648-1-surenb@google.com>
 <20261211030041.2301648-4-surenb@google.com>
Content-Language: en-US
From: Hao Ge <hao.ge@linux.dev>
In-Reply-To: <20261211030041.2301648-4-surenb@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: 58b3knn8bha7bguexpcbuidextqueiud
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspamd-Queue-Id: 3904F40008
X-HE-Tag: 1797233469-319727
X-HE-Meta: U2FsdGVkX1/9j4KEYh/Nb+ZhBcYCNKrE0vQW+/LgTLBCgrNzqSqHPxI4X63/vNg4au9kDfAI//sIq8AXCsYoDv1A+KbS0t3FnhisxPVijH/oDH/WNRvyBA2GZ+Y+CMubyfiOEwOUXfEcrMD4IKvDDdFba+f4bR/CAVrhvn+tXf9W/v5IMixhybWwJ88XSVCSyvQ2Y0Mnx8qstg/IhbfTY0JGUQRd372Ls2QxddubyJwnK9nb+5zEf56wBNLGJdh9XGKCv4ZJYDpbAAsEq1s+2qLetICOiA7m7aN/Ux8wrsfhTmUfCxuRTz6h0RdB+aygO69zlHqRuhKfamSfrnR3cvspZQUQlovhuF6Q45vF+OOFWFAIkjtbd0pAYlY1h30tRufV0ArfWlY/wJrov+U+cCw0okJkSf6CeQNV8xgIv/G53peeV3XIEu5skbub89+56eucuxOR104S3J0huFQksseEuJOgxs5fHDBdWLXcD75d56PI4VxL77Yy6hz2P4M1uOyzhW7RB9aIiBTY0+ARhlCnOiDfoXTnmvPSBSiNTNvrWG2bo62ImLQ2iQjCubKhyniB9LOtNZS9i10hEsoA80kYA26ZzWbL1nbDc87OmUjlT+czEnA/lkWRAPP8hstUKgrvJS1AB/EomEDvURxgdI5x5YaYxTOkgRkAtighSzq0pxxlohrRkzOpo4NhC4aGlBkvGOjmNDXQWk9GI1wNBMIWbtgbAgTSzPvmVPaYWoOMLDGetPQarwM7XnNSVdsPk83Bks2qdJeb0vPs7m3GxoWAGIsHIkC4Q3oa/mL/I5vDvqpQMSS15pqWp7pGrOKtae4+oTgITQCTOZ1qaO5zJPIu+kgrAPFJEVQv7GwycM6jMaG0IudnIJfO+xchAMToK1WUPyvpWxIKImKBNuKYVSgoyAtC/UsMgm5jvtM034X7j246IrBk+3j3nh+ye1nPDRZAIR1sDsBPOfxYdOB
 vDpecJSy
 rlyaZy1+0CXk/nwwPVHzuoDkBOUNBy+2SoJMECkHAkLYCFKcW8L5aoTOyHH4Dl5EFP+HvXg+97U+9CfGXZzVTNC4iPaWvwPGqSthtr22+Np0ZYQ+IGY6VBldP5jiveT9jeoMPdW0DR+bQkbbJIlELFhpZJl3meg4jDcA3u+Cm4Aj5s2l/TUJJSo0MAgDY4jwBijyF8rcpAEpuP2YD1LAthaJMHo7OTKSnAvToVdNwyfjQzSb1/VMUPA8LkBIR2zPyTVE3jyVj3pbCUCEVQTX/PKljXb7v2/dVLSEz0oc2AGf3tU/nObB2jUbaeIZpypRi+AtMTEC3A78IfmpLIxAV3yCh0HdOIEqbNK1VQBZGU2uVV8C+mugBzOGZ0jgrxgI+aWPBsvP2+mX7rMTDWBzFD3rDesiePvEzKVKrF6DFA+AFcdtP5fogrrqJfFmAPzt2jc3hImu8cpjOXKGCzCq0dCJvXZ33q3QaSAmZgWGOjGolSB2tQApj3b4hkmXcyXVuCebPFnHJVwqwpoTCfPNFX2DkR4Kmol5G+V5scYCR6yYonj8jv9//JHzEPaCTTSkaLZLkZLNs7afG5TziE68LhrgiFRdDHPSVajKAzxI+KFazBqivqQIy+dWsU5LvImIoMmczP10zPQzjScA=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Suren

On 2026/12/11 11:00, Suren Baghdasaryan wrote:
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
> 3. alloc_tag_top_users() drops alloc_tag_cttype->mod_lock before
>    returning raw struct codetag pointers to __show_mem(). Once the lock
>    is dropped, a concurrent module unload can free and NULL tag->counters
>    (and reuse the vm_module_tags slot) before __show_mem() calls
>    alloc_tag_read().
> 
> Replace alloc_tag_top_users() and the printing loop in __show_mem() with
> alloc_tag_show_top_users(), keeping alloc_tag_cttype->mod_lock held
> across both tag collection and printing. This prevents concurrent
> module unloads until reporting completes.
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
> Closes: https://sashiko.dev/#/bug/linux-852c758c-0935-4ef7-b76a-6a9c8cd55b2a
> Signed-off-by: Suren Baghdasaryan <surenb@google.com>
> ---
>  include/linux/alloc_tag.h |  8 +---
>  mm/alloc_tag.c            | 98 ++++++++++++++++++++++++++++++++++-----
>  mm/show_mem.c             | 35 +-------------
>  3 files changed, 91 insertions(+), 50 deletions(-)
> 
> diff --git a/include/linux/alloc_tag.h b/include/linux/alloc_tag.h
> index a13104ece95e..16a9c15b9196 100644
> --- a/include/linux/alloc_tag.h
> +++ b/include/linux/alloc_tag.h
> @@ -77,12 +77,7 @@ static inline void set_codetag_empty(union codetag_ref *ref)
>  
>  #ifdef CONFIG_MEM_ALLOC_PROFILING
>  
> -struct codetag_bytes {
> -	struct codetag *ct;
> -	s64 bytes;
> -};
> -
> -size_t alloc_tag_top_users(struct codetag_bytes *tags, size_t count, bool can_sleep);
> +void alloc_tag_show_top_users(void);
>  
>  static inline struct alloc_tag *ct_to_alloc_tag(struct codetag *ct)
>  {
> @@ -289,6 +284,7 @@ static inline void alloc_tag_sub(union codetag_ref *ref, size_t bytes, const voi
>  #else /* CONFIG_MEM_ALLOC_PROFILING */
>  
>  #define DEFINE_ALLOC_TAG(_alloc_tag)
> +static inline void alloc_tag_show_top_users(void) {}
>  static inline bool mem_alloc_profiling_enabled(void) { return false; }
>  static inline bool mem_alloc_profiling_permanently_disabled(void) { return true; }
>  static inline void alloc_tag_add(union codetag_ref *ref, struct alloc_tag *tag,
> diff --git a/mm/alloc_tag.c b/mm/alloc_tag.c
> index 7c12053445fe..5483b7439cf9 100644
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
> @@ -14,6 +16,7 @@
>  #include <linux/seq_buf.h>
>  #include <linux/seq_file.h>
>  #include <linux/string_choices.h>
> +#include <linux/string_helpers.h>
>  #include <linux/vmalloc.h>
>  #include <linux/kmemleak.h>
>  #include <uapi/linux/alloc_tag.h>
> @@ -610,27 +613,51 @@ void alloc_tag_trace_mem_free(const void *ptr, struct alloc_tag *tag,
>  }
>  EXPORT_SYMBOL(alloc_tag_trace_mem_free);
>  
> -size_t alloc_tag_top_users(struct codetag_bytes *tags, size_t count, bool can_sleep)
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
> +struct codetag_bytes {
> +	struct codetag *ct;
> +	s64 bytes;
> +	u64 calls;
> +};
> +
> +static size_t alloc_tag_top_users(struct codetag_bytes *tags, size_t count)
>  {
>  	struct codetag_iterator iter;
>  	struct codetag *ct;
>  	struct codetag_bytes n;
>  	unsigned int i, nr = 0;
>  
> -	if (IS_ERR_OR_NULL(alloc_tag_cttype))
> -		return 0;
> -
> -	if (can_sleep)
> -		codetag_lock_module_list(alloc_tag_cttype);
> -	else if (!codetag_trylock_module_list(alloc_tag_cttype))
> -		return 0;
> -
>  	iter = codetag_get_ct_iter(alloc_tag_cttype);
>  	while ((ct = codetag_next_ct(&iter))) {
>  		struct alloc_tag_counters counter = alloc_tag_read(ct_to_alloc_tag(ct));
>  
>  		n.ct	= ct;
>  		n.bytes = counter.bytes;
> +		n.calls = counter.calls;
>  
>  		for (i = 0; i < nr; i++)
>  			if (n.bytes > tags[i].bytes)
> @@ -646,11 +673,60 @@ size_t alloc_tag_top_users(struct codetag_bytes *tags, size_t count, bool can_sl
>  		}
>  	}
>  
> -	codetag_unlock_module_list(alloc_tag_cttype);
> -
>  	return nr;
>  }
>  
> +void alloc_tag_show_top_users(void)
> +{
> +	/*
> +	 * Prevents concurrent reports from interleaving. Use an atomic instead
> +	 * of a lock to keep it valid in any context, including hardirq, NMI,
> +	 * and on PREEMPT_RT.
> +	 */
> +	static atomic_t mem_alloc_profiling_busy;
> +	struct codetag_bytes tags[10];
> +	size_t i, nr;
> +
> +	if (IS_ERR_OR_NULL(alloc_tag_cttype))
> +		return;
> +
> +	if (!alloc_tag_can_trylock_module_list())
> +		return;
> +
> +	if (atomic_cmpxchg(&mem_alloc_profiling_busy, 0, 1))
> +		return;
> +
> +	if (!codetag_trylock_module_list(alloc_tag_cttype))
> +		goto out;
> +
> +	nr = alloc_tag_top_users(tags, ARRAY_SIZE(tags));
> +	if (nr) {
> +		pr_notice("Memory allocations (profiling is currently turned %s):\n",
> +			  mem_alloc_profiling_enabled() ? "on" : "off");
> +		for (i = 0; i < nr; i++) {
> +			struct codetag *ct = tags[i].ct;
> +			char bytes[10];
> +
> +			string_get_size(tags[i].bytes, 1, STRING_UNITS_2,
> +					bytes, sizeof(bytes));
> +
> +			/* Same as alloc_tag_to_text() but w/o intermediate buffer */
> +			if (ct->modname)
> +				pr_notice("%12s %8llu %s:%u [%s] func:%s\n",
> +					  bytes, tags[i].calls, ct->filename,
> +					  ct->lineno, ct->modname, ct->function);
> +			else
> +				pr_notice("%12s %8llu %s:%u func:%s\n",
> +					  bytes, tags[i].calls, ct->filename,
> +					  ct->lineno, ct->function);
> +		}
> +	}
> +
> +	codetag_unlock_module_list(alloc_tag_cttype);
> +out:
> +	atomic_set_release(&mem_alloc_profiling_busy, 0);
> +}
> +
>  void pgalloc_tag_split(struct folio *folio, int old_order, int new_order)
>  {
>  	int i;
> diff --git a/mm/show_mem.c b/mm/show_mem.c
> index b938cbcd774a..ae85ff955b41 100644
> --- a/mm/show_mem.c
> +++ b/mm/show_mem.c
> @@ -5,6 +5,7 @@
>   * Copyright (C) 2008 Johannes Weiner <hannes@saeurebad.de>
>   */
>  
> +#include <linux/alloc_tag.h>
>  #include <linux/blkdev.h>
>  #include <linux/cma.h>
>  #include <linux/cpuset.h>
> @@ -432,37 +433,5 @@ void __show_mem(unsigned int filter, const nodemask_t *nodemask,
>  #ifdef CONFIG_MEMORY_FAILURE
>  	printk("%ld pages hwpoisoned\n", atomic_long_read(&num_poisoned_pages));
>  #endif
> -#ifdef CONFIG_MEM_ALLOC_PROFILING
> -	static DEFINE_SPINLOCK(mem_alloc_profiling_spinlock);
> -
> -	if (spin_trylock(&mem_alloc_profiling_spinlock)) {
> -		struct codetag_bytes tags[10];
> -		size_t i, nr;
> -
> -		nr = alloc_tag_top_users(tags, ARRAY_SIZE(tags), false);
> -		if (nr) {
> -			pr_notice("Memory allocations (profiling is currently turned %s):\n",
> -				mem_alloc_profiling_enabled() ? "on" : "off");
> -			for (i = 0; i < nr; i++) {
> -				struct codetag *ct = tags[i].ct;
> -				struct alloc_tag *tag = ct_to_alloc_tag(ct);
> -				struct alloc_tag_counters counter = alloc_tag_read(tag);
> -				char bytes[10];
> -
> -				string_get_size(counter.bytes, 1, STRING_UNITS_2, bytes, sizeof(bytes));
> -
> -				/* Same as alloc_tag_to_text() but w/o intermediate buffer */
> -				if (ct->modname)
> -					pr_notice("%12s %8llu %s:%u [%s] func:%s\n",
> -						  bytes, counter.calls, ct->filename,
> -						  ct->lineno, ct->modname, ct->function);
> -				else
> -					pr_notice("%12s %8llu %s:%u func:%s\n",
> -						  bytes, counter.calls, ct->filename,
> -						  ct->lineno, ct->function);
> -			}
> -		}
> -		spin_unlock(&mem_alloc_profiling_spinlock);
> -	}
> -#endif
> +	alloc_tag_show_top_users();
>  }

Moving this into the alloc_tag path as alloc_tag_show_top_users() is                                                                                                                                                                                                            
really nice，this is the right place for it. 

Reviewed-by: Hao Ge <hao.ge@linux.dev>

Thanks
Best Regards
Hao


