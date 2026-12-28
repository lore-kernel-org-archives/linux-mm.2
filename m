Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2EAC3606A31F
	for <linux-mm@archiver.kernel.org>; Mon, 28 Dec 2026 01:59:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=YF/a+35J
Received: by kanga.kvack.org (Postfix)
	id 00E136B05B2; Sun, 27 Dec 2026 20:59:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EDA3D6B05B3; Sun, 27 Dec 2026 20:59:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D7D2B6B05B4; Sun, 27 Dec 2026 20:59:29 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id A7BD96B05B2
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 20:59:29 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 6489B8053A
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 01:59:27 +0000 (UTC)
X-FDA: 85591734774.09.32CFC1B
Received: from out-250.mta0.migadu.com (out-250.mta0.migadu.com [91.218.175.250])
	by imf17.hostedemail.com (Postfix) with ESMTP id 2F64940002
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 01:59:24 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b="YF/a+35J";
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf17.hostedemail.com: domain of hao.ge@linux.dev designates 91.218.175.250 as permitted sender) smtp.mailfrom=hao.ge@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798423165;
	b=EY9UVHM8lx+rG12FQHJrDRAbcNXjJd544Cb/SNYW3e1V45uSMOJ8yoXOdny/PsmrqbGqSz
	jmKKmJO933k/mIVWoSJUhFW8Ld/Fub4OpVlAa5njVQBCeW2rCZt85BwAD7zuRVxLbd6H7N
	hM9OJ35dVQsm3S/ssoWs43x7dy6BvYw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798423165;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=JQUZpJd2vkCej+gKW0owC//Xg1y8Jo+vywofrL54TKI=;
	b=zT6g2vLZbjJrt5d01UgD/lzF3vY26U/QbzOqN3f+grVaeEN7HR91n5mVbr3ejNyExMQxAF
	axW591q2M1QyMQh17GkxkuaF1eJVKCWL4xRg6/gu6iLVlf8BZk0qHiIhKSmJ/kAydPUONn
	pst+tFhTuOYx4Gt8v2n+dpEaEMotgXs=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b="YF/a+35J";
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf17.hostedemail.com: domain of hao.ge@linux.dev designates 91.218.175.250 as permitted sender) smtp.mailfrom=hao.ge@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=P3or11Pvjq2bkC+LxHjOU/OPabcCoCOg/amrZ4RXhAk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798423161; v=1; x=1799027961;
 b=YF/a+35J4e7/exs+IOWYe1D1fvN1fItV+y3NuNIEd3DTIN94g3W4Kj5ELXBaOMAWQVQfDKNk
 re3h9Rvto8RaRjCLmGZifVkh3LRJuqz67B8sSKepHUpVaNtFjOntO9YX2QZ11qLoZGm95p22lBk
 Wvl79qiFreZhc5Tjz9RUGruw=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id fca3972fbe8e8509;
	Mon, 28 Dec 2026 01:59:21 +0000
X-Mizu-Trace-ID: fca3972fbe8e8509
X-Migadu-Flow: FLOW_OUT
Message-ID: <1cf2c421-5d8b-4287-be18-32657330428e@linux.dev>
Date: Mon, 28 Dec 2026 09:59:07 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 3/3] mm/percpu: shrink obj_exts when profiling or
 kmemcg is disabled
To: Suren Baghdasaryan <surenb@google.com>
Cc: david@kernel.org, vbabka@kernel.org, dennis@kernel.org,
 abhishekbapat@google.com, souravpanda@google.com, tatashin@google.com,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, akpm@linux-foundation.org
References: <20261227192409.3379080-1-surenb@google.com>
 <20261227192409.3379080-4-surenb@google.com>
Content-Language: en-US
From: Hao Ge <hao.ge@linux.dev>
In-Reply-To: <20261227192409.3379080-4-surenb@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: 5ekpncz9w69p4sn4bbhfegjgthd3fe4z
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 2F64940002
X-Rspamd-Server: rspam07
X-HE-Tag: 1798423164-70353
X-HE-Meta: U2FsdGVkX1/z23onpKkJGtJS8W4uYIlai+6KfpbSLAwVP2yhF542FdVHvUjCZlY3DL+T831pQYFXNTQgWlnwWRI1VS+goT4sUHKYKsbgAy3MfY7ynGVmy66EZ9IMlUfj8SL5hZ8/iWyFN9vboXkfjPttplJDawnN8c2CCMYuzOt6BruXDJoA1llSDitqsRMiX6EzAdcfs7iZxsvks2sp+g4p1ZlHwaDcDXgTUEkm8EZBR8V1OqYqCCVOuznVkGZO/mrtLSXM92Mr0Nq8swfIoBbT+l57cmPp3GdUN9GQOAdpSddA2C+A9qGbnMYR7defiNZ/JD8N4UM4AnFKNtb44bPTPn2rmBXKxg6s3aizW6u1ukvyWSGi1aHex/HBxxGPc+nuHsR3+Vmzp/uXevthd8/CTgvmwkiy1pIYZc4fUt5Q4Yqwm6HhkG+HQGepflr9LxjvUmyPJgD30r6fRvwkxAr3ZfBQ+m5ZvVyz6C7nMTz2QDwRtqGoQN+GvttfFHFr9Q/8UI1zeeBSzUOjY73tHQmTGQJVfbhEqYCt0hKTM2Dxx8Z6z1aTFOn+VbNtt2AM27qQr7aicNJ4eZSOu5fAxmUHiyfBZttJea3Ryt79AVq6FnQwAkaTqDyJhLD3rFPIg56MV0P6duvseeNV3x/LgLjVOAs1M7sXODJobKXuYyIFjsyX06r9WciXpScYsT6KY2t06fxc/LqCobHH2KyjcnvEP+Yzb9MUhcyhsRWItPskrds/rivQpnCAz+DfgRdTMDU3sAcsM/0lwgClGttz0LtHZaagq3uVp+bSFRLMbq8n+ia/AnawJAETK9LVt8zt9COYtn+AWXHpKzv04JFGJ0A458A99heyz0VbWD0YxBDaXCqlgKczV4lN2px6cqqL4vZG8iTvhXKJTFfbheQh3OBI8wPwsrDc0x88whrZM6lArEHs0KRaaXjaMr4EO+8wR7eE4064j90pGcpRtre
 ShTV+6Wv
 0Dl2LaFlI0ajUubFD1eN9y9bpDNTk+Z1jCQpF78qyTvO0ThJ08YSaIssmtvyHcezuJoXukVskyH4CSo0ZyS8NkOS0PyAqN6VV41eRp0MZXiWiQV58cqkzZpXN9pRR6WB6bLZkUcm5QLNWYKPzPrAHw6X8ltAKxEVagTxcCj40ENzvOkduazk5/jX9hUB75f2MRS1FNmIyjgXaBxzAIoG5smp1IITu7HiCsPXwyU47p02wpkpXGsaert6qPYCOzsESL94gQJGsTxPDfqQX6vGumV6b3bQJpqVlh4iGLsZnmwN/q9k9oBQShM16yLoNPVFl2Dm9Gf9NvtSF+WOFKPV61EVtzCX8inNB1Xi1pyKkCfPviRtkk2JxOPKbcJZN675rJxiGFvUI8uyBiThc7iMOgdW0SpQ//SNKPkrxWI7mLx+bAVKyFsdXvvQZVkyYVsO52zJv+whrUPwsSsjNOoBjc1MxEuX7gn86uu9KEl8zP/ZyC59gNKLFjhlzoA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Suren

On 2026/12/28 03:24, Suren Baghdasaryan wrote:
> When both CONFIG_MEMCG and CONFIG_MEM_ALLOC_PROFILING are enabled,
> struct pcpuobj_ext contains both a struct obj_cgroup pointer and a
> union codetag_ref. If memory allocation profiling is permanently
> disabled (at boot or after a runtime shutdown) while kmem accounting
> remains enabled, or if cgroup.memory=nokmem is set while profiling is
> supported, every dynamic chunk still allocates the full struct, wasting
> half of its obj_exts vector.
> 
> Mirror struct slabobj_ext by turning struct pcpuobj_ext into a union of
> the two pointer-sized fields and allocating one or two entries per map
> bit depending on which features are active. Wrap the definition in
> NEED_PCPUOBJ_EXT so builds with both configs disabled do not declare an
> empty union.
> 
> When both configs are enabled, record the active entries per chunk in a
> u8 obj_exts_flags bitmask in the existing 2-byte padding hole between
> isolated and start_offset (so struct pcpu_chunk does not grow on
> architectures with 4-byte-aligned int, leaving 1 byte of padding).
> Storing the layout on each chunk avoids changing the stride for chunks
> allocated before a runtime profiling shutdown, while allowing chunks
> allocated afterwards to omit the tag slots as well. The bitmask is set
> once before the chunk is published under pcpu_lock. In builds with
> only one of the configs enabled, the helpers fold to compile-time
> constants with no extra fields or runtime checks.
> 
> Fold the availability check into alloc_pcpuobj_ext() (removing
> need_pcpuobj_ext()) and return true when neither field is needed, so
> a concurrent shutdown cannot produce a spurious allocation failure.
> 
> Signed-off-by: Suren Baghdasaryan <surenb@google.com>
> Suggested-by: Hao Ge <hao.ge@linux.dev>
> ---
>  mm/percpu-internal.h |  27 +++++++---
>  mm/percpu.c          | 120 ++++++++++++++++++++++++++++++++++---------
>  2 files changed, 117 insertions(+), 30 deletions(-)
> 
> diff --git a/mm/percpu-internal.h b/mm/percpu-internal.h
> index c9cb948f13f5..d55d7bb530f5 100644
> --- a/mm/percpu-internal.h
> +++ b/mm/percpu-internal.h
> @@ -32,17 +32,29 @@ struct pcpu_block_md {
>  	int			nr_bits;	/* total bits responsible for */
>  };
>  
> +#if defined(CONFIG_MEMCG) || defined(CONFIG_MEM_ALLOC_PROFILING)
> +
> +#define NEED_PCPUOBJ_EXT
> +
> +/* Flags are needed only if both configs are enabled */
> +#if defined(CONFIG_MEMCG) && defined(CONFIG_MEM_ALLOC_PROFILING)
> +#define NEED_PCPUOBJ_EXT_FLAGS
> +#endif
> +
>  struct pcpuobj_ext {
> +	/*
> +	 * All elements of the union should be pointer-sized to avoid memory
> +	 * waste.
> +	 */
> +	union {
>  #ifdef CONFIG_MEMCG
> -	struct obj_cgroup	*cgroup;
> +		struct obj_cgroup	*cgroup;
>  #endif
>  #ifdef CONFIG_MEM_ALLOC_PROFILING
> -	union codetag_ref	tag;
> +		union codetag_ref	tag;
>  #endif
> +	};
>  };
> -
> -#if defined(CONFIG_MEMCG) || defined(CONFIG_MEM_ALLOC_PROFILING)
> -#define NEED_PCPUOBJ_EXT
>  #endif
>  
>  struct pcpu_chunk {
> @@ -71,6 +83,9 @@ struct pcpu_chunk {
>  	bool			immutable;	/* no [de]population allowed */
>  	bool			isolated;	/* isolated from active chunk
>  						   slots */
> +#ifdef NEED_PCPUOBJ_EXT_FLAGS
> +	u8			obj_exts_flags;	/* PCPUOBJ_EXT_* flags */

Thanks for your work. Perhaps we can simplify this a bit.
Rather than the u8 obj_exts_flags, we could record the layout
in the low bits of the obj_exts pointer itself, the way folio->mapping
does with FOLIO_MAPPING_*:

#define PCPUOBJ_EXT_CGROUP   BIT(0)
#define PCPUOBJ_EXT_TAG      BIT(1)
#define PCPUOBJ_EXT_FLAGS    (PCPUOBJ_EXT_CGROUP | PCPUOBJ_EXT_TAG)

static inline u8 pcpu_obj_ext_flags(struct pcpu_chunk *chunk)
{
	return (unsigned long)chunk->obj_exts & PCPUOBJ_EXT_FLAGS;
}

static inline struct pcpuobj_ext *pcpu_obj_exts(struct pcpu_chunk *chunk)
{
	return (struct pcpuobj_ext *)((unsigned long)chunk->obj_exts &
				      ~PCPUOBJ_EXT_FLAGS);
}

static inline void free_pcpuobj_ext(struct pcpu_chunk *chunk)
{
	pcpu_mem_free(pcpu_obj_exts(chunk));
}

and in alloc_pcpuobj_ext(), after a successful zalloc:

	chunk->obj_exts =
		(struct pcpuobj_ext *)((unsigned long)obj_exts | flags);

The vector comes from pcpu_mem_zalloc() (kzalloc/ __vmalloc), so it is
at least pointer-aligned and the two low bits are free.

This way, we may be able to drop the NEED_PCPUOBJ_EXT_FLAGS branch entirely.

Thanks
Best Regards
Hao

> +#endif
>  	int			start_offset;	/* the overlap with the previous
>  						   region to have a page aligned
>  						   base_addr */
> @@ -81,7 +96,7 @@ struct pcpu_chunk {
>  	int			nr_populated;	/* # of populated pages */
>  	int                     nr_empty_pop_pages; /* # of empty populated pages */
>  #ifdef NEED_PCPUOBJ_EXT
> -	struct pcpuobj_ext	*obj_exts;	/* vector of object cgroups */
> +	struct pcpuobj_ext	*obj_exts;	/* vector of object extensions */
>  #endif
>  
>  	unsigned long		populated[];	/* populated bitmap */
> diff --git a/mm/percpu.c b/mm/percpu.c
> index 60439d34040a..fe5a277aa802 100644
> --- a/mm/percpu.c
> +++ b/mm/percpu.c
> @@ -1303,27 +1303,82 @@ static void pcpu_init_md_blocks(struct pcpu_chunk *chunk)
>  }
>  
>  #ifdef NEED_PCPUOBJ_EXT
> -static inline bool need_pcpuobj_ext(void)
> +#define PCPUOBJ_EXT_CGROUP	BIT(0)
> +#define PCPUOBJ_EXT_TAG		BIT(1)
> +
> +#ifdef NEED_PCPUOBJ_EXT_FLAGS
> +static inline u8 pcpu_obj_ext_flags(struct pcpu_chunk *chunk)
>  {
> -	if (!mem_alloc_profiling_permanently_disabled())
> -		return true;
> -	if (!mem_cgroup_kmem_disabled())
> -		return true;
> -	return false;
> +	return chunk->obj_exts_flags;
> +}
> +
> +static inline void pcpu_obj_ext_set_flags(struct pcpu_chunk *chunk, u8 flags)
> +{
> +	chunk->obj_exts_flags = flags;
> +}
> +#else /* NEED_PCPUOBJ_EXT_FLAGS */
> +static inline u8 pcpu_obj_ext_flags(struct pcpu_chunk *chunk)
> +{
> +	return IS_ENABLED(CONFIG_MEMCG) ? PCPUOBJ_EXT_CGROUP : PCPUOBJ_EXT_TAG;
> +}
> +
> +static inline void pcpu_obj_ext_set_flags(struct pcpu_chunk *chunk, u8 flags)
> +{
> +}
> +#endif /* NEED_PCPUOBJ_EXT_FLAGS */
> +
> +static inline bool pcpu_obj_ext_has_cgroup(struct pcpu_chunk *chunk)
> +{
> +	return pcpu_obj_ext_flags(chunk) & PCPUOBJ_EXT_CGROUP;
> +}
> +
> +static inline bool pcpu_obj_ext_has_tag(struct pcpu_chunk *chunk)
> +{
> +	return pcpu_obj_ext_flags(chunk) & PCPUOBJ_EXT_TAG;
> +}
> +
> +static inline size_t pcpu_obj_ext_stride(u8 flags)
> +{
> +	return !!(flags & PCPUOBJ_EXT_CGROUP) + !!(flags & PCPUOBJ_EXT_TAG);
> +}
> +
> +static inline struct pcpuobj_ext *pcpu_obj_ext(struct pcpu_chunk *chunk,
> +					       int off)
> +{
> +	size_t stride = pcpu_obj_ext_stride(pcpu_obj_ext_flags(chunk));
> +	size_t idx = off >> PCPU_MIN_ALLOC_SHIFT;
> +
> +	return &chunk->obj_exts[idx * stride];
>  }
>  
>  static inline void init_pcpuobj_ext(struct pcpu_chunk *chunk)
>  {
>  	chunk->obj_exts = NULL;
> +	pcpu_obj_ext_set_flags(chunk, 0);
>  }
>  
> +/* Returns false only on allocation failure. */
>  static inline bool alloc_pcpuobj_ext(struct pcpu_chunk *chunk, gfp_t gfp)
>  {
> +	u8 flags = 0;
> +
> +	if (!mem_cgroup_kmem_disabled())
> +		flags |= PCPUOBJ_EXT_CGROUP;
> +	if (!mem_alloc_profiling_permanently_disabled())
> +		flags |= PCPUOBJ_EXT_TAG;
> +	if (!flags)
> +		return true;
> +
>  	chunk->obj_exts =
>  		pcpu_mem_zalloc(pcpu_chunk_map_bits(chunk) *
> +				pcpu_obj_ext_stride(flags) *
>  				sizeof(struct pcpuobj_ext), gfp);
> +	if (!chunk->obj_exts)
> +		return false;
> +
> +	pcpu_obj_ext_set_flags(chunk, flags);
>  
> -	return chunk->obj_exts;
> +	return true;
>  }
>  
>  static inline void free_pcpuobj_ext(struct pcpu_chunk *chunk)
> @@ -1333,16 +1388,11 @@ static inline void free_pcpuobj_ext(struct pcpu_chunk *chunk)
>  
>  #else /* NEED_PCPUOBJ_EXT */
>  
> -static inline bool need_pcpuobj_ext(void)
> -{
> -	return false;
> -}
> -
>  static inline void init_pcpuobj_ext(struct pcpu_chunk *chunk) {}
>  
>  static inline bool alloc_pcpuobj_ext(struct pcpu_chunk *chunk, gfp_t gfp)
>  {
> -	return false;
> +	return true;
>  }
>  
>  static inline void free_pcpuobj_ext(struct pcpu_chunk *chunk) {}
> @@ -1468,7 +1518,7 @@ static struct pcpu_chunk *pcpu_alloc_chunk(gfp_t gfp)
>  	if (!chunk->md_blocks)
>  		goto md_blocks_fail;
>  
> -	if (need_pcpuobj_ext() && !alloc_pcpuobj_ext(chunk, gfp))
> +	if (!alloc_pcpuobj_ext(chunk, gfp))
>  		goto objcg_fail;
>  
>  	pcpu_init_md_blocks(chunk);
> @@ -1614,6 +1664,13 @@ static struct pcpu_chunk *pcpu_chunk_addr_search(void *addr)
>  }
>  
>  #ifdef CONFIG_MEMCG
> +static inline struct obj_cgroup **pcpu_obj_ext_cgroup(struct pcpu_chunk *chunk,
> +						      int off)
> +{
> +	/* If cgroup is present, it comes first. */
> +	return &pcpu_obj_ext(chunk, off)->cgroup;
> +}
> +
>  static bool pcpu_memcg_pre_alloc_hook(size_t full_size, gfp_t gfp,
>  				      struct obj_cgroup **objcgp)
>  {
> @@ -1640,9 +1697,10 @@ static void pcpu_memcg_post_alloc_hook(struct obj_cgroup *objcg,
>  	if (!objcg)
>  		return;
>  
> -	if (likely(chunk && chunk->obj_exts)) {
> +	if (likely(chunk && chunk->obj_exts &&
> +		   pcpu_obj_ext_has_cgroup(chunk))) {
>  		obj_cgroup_get(objcg);
> -		chunk->obj_exts[off >> PCPU_MIN_ALLOC_SHIFT].cgroup = objcg;
> +		*pcpu_obj_ext_cgroup(chunk, off) = objcg;
>  
>  		rcu_read_lock();
>  		mod_memcg_state(obj_cgroup_memcg(objcg), MEMCG_PERCPU_B,
> @@ -1656,15 +1714,16 @@ static void pcpu_memcg_post_alloc_hook(struct obj_cgroup *objcg,
>  static void pcpu_memcg_free_hook(struct pcpu_chunk *chunk, int off,
>  				 size_t full_size)
>  {
> -	struct obj_cgroup *objcg;
> +	struct obj_cgroup **objcgp, *objcg;
>  
> -	if (unlikely(!chunk->obj_exts))
> +	if (unlikely(!chunk->obj_exts || !pcpu_obj_ext_has_cgroup(chunk)))
>  		return;
>  
> -	objcg = chunk->obj_exts[off >> PCPU_MIN_ALLOC_SHIFT].cgroup;
> +	objcgp = pcpu_obj_ext_cgroup(chunk, off);
> +	objcg = *objcgp;
>  	if (!objcg)
>  		return;
> -	chunk->obj_exts[off >> PCPU_MIN_ALLOC_SHIFT].cgroup = NULL;
> +	*objcgp = NULL;
>  
>  	obj_cgroup_uncharge(objcg, full_size);
>  
> @@ -1695,11 +1754,23 @@ static void pcpu_memcg_free_hook(struct pcpu_chunk *chunk, int off,
>  #endif /* CONFIG_MEMCG */
>  
>  #ifdef CONFIG_MEM_ALLOC_PROFILING
> +static inline union codetag_ref *pcpu_obj_ext_tag(struct pcpu_chunk *chunk,
> +						  int off)
> +{
> +	struct pcpuobj_ext *ext = pcpu_obj_ext(chunk, off);
> +
> +	if (pcpu_obj_ext_has_cgroup(chunk))
> +		ext++;
> +
> +	return &ext->tag;
> +}
> +
>  static void pcpu_alloc_tag_alloc_hook(struct pcpu_chunk *chunk, int off,
>  				      size_t full_size)
>  {
> -	if (mem_alloc_profiling_enabled() && likely(chunk->obj_exts)) {
> -		union codetag_ref *ref = &chunk->obj_exts[off >> PCPU_MIN_ALLOC_SHIFT].tag;
> +	if (mem_alloc_profiling_enabled() &&
> +	    likely(chunk->obj_exts && pcpu_obj_ext_has_tag(chunk))) {
> +		union codetag_ref *ref = pcpu_obj_ext_tag(chunk, off);
>  
>  		alloc_tag_add(ref, current->alloc_tag, full_size, ref);
>  	}
> @@ -1708,8 +1779,9 @@ static void pcpu_alloc_tag_alloc_hook(struct pcpu_chunk *chunk, int off,
>  static void pcpu_alloc_tag_free_hook(struct pcpu_chunk *chunk, int off,
>  				     size_t full_size)
>  {
> -	if (mem_alloc_profiling_enabled() && likely(chunk->obj_exts)) {
> -		union codetag_ref *ref = &chunk->obj_exts[off >> PCPU_MIN_ALLOC_SHIFT].tag;
> +	if (mem_alloc_profiling_enabled() &&
> +	    likely(chunk->obj_exts && pcpu_obj_ext_has_tag(chunk))) {
> +		union codetag_ref *ref = pcpu_obj_ext_tag(chunk, off);
>  
>  		alloc_tag_sub(ref, full_size, ref);
>  	}

