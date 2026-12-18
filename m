Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C383E606A332
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 02:15:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=U2Hujt8S
Received: by kanga.kvack.org (Postfix)
	id B15986B0647; Thu, 17 Dec 2026 21:14:59 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AEC456B0649; Thu, 17 Dec 2026 21:14:59 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A04256B064A; Thu, 17 Dec 2026 21:14:59 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 76CD56B0647
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 21:14:59 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id EDDC1C054C
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 02:14:58 +0000 (UTC)
X-FDA: 85555485876.11.D351818
Received: from mta0.migadu.com (out-233.mta0.migadu.com [91.218.175.233])
	by imf09.hostedemail.com (Postfix) with ESMTP id A03A514000C
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 02:14:56 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=U2Hujt8S;
	spf=pass (imf09.hostedemail.com: domain of hao.ge@linux.dev designates 91.218.175.233 as permitted sender) smtp.mailfrom=hao.ge@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797560097;
	b=XZyxvk5+NrH3ltMICoJWXW319f1ErQucRZlCPDihCioBWFLaU/XiZI71aoGWiXR4nn7m2/
	XS12ZraVrcZpeSjHrAr3V6V5Jh6HGAg6iV8OFF9/Ggy7A6pZChZvz6TFQzBrF9DIbwYM1j
	+nJHb+d41b0tYHwiRaM+w1pyNQx00aE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797560097;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=gi/VK/7yNi/lICd9s+1smv1JdbCBk2l67jPTWdvn/To=;
	b=eEFRJpcHp62EXqUsjq+ayk52mVDp8QAyZlrXckxN2wqpVLazys4ksj8fue+vavwFWV47ER
	nZH3qpQNzXjsXqdGOjbV519gQxsozl3bDvpAvb1Xdo+pMOKgyZhfX1KFYxrFLWekTvc4hr
	1n1r90Qa04njlIICmX1vhuclSf7o0v4=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=U2Hujt8S;
	spf=pass (imf09.hostedemail.com: domain of hao.ge@linux.dev designates 91.218.175.233 as permitted sender) smtp.mailfrom=hao.ge@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=JiuernHadjPCEbqfoRzGRwZasEd1mvFFsZAY2WFz1IA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797560095; v=1; x=1798164895;
 b=U2Hujt8SzjxJRbIek2IJMeMFDIqiVS1SYmRViszx4n/nhPsJkLIgf240LPwa8zjKd5iksENw
 MQfA3mEghsu0XI4LYELAEuSOvPuYyUptcdyvYtmr46nsF7aChEauU3C1jEL0KrM+KQL89kCuNaw
 76nPtLjoydCnu3Qj25Dnsx74=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 2efe5315e1de4b0e;
	Fri, 18 Dec 2026 02:14:55 +0000
X-Mizu-Trace-ID: 2efe5315e1de4b0e
X-Migadu-Flow: FLOW_OUT
Message-ID: <8d401388-0640-4c36-ad55-52015b54ad03@linux.dev>
Date: Fri, 18 Dec 2026 10:14:44 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] mm/percpu: move need_pcpuobj_ext() and clean up
 obj_exts ifdefs
To: Suren Baghdasaryan <surenb@google.com>
Cc: david@kernel.org, dennis@kernel.org, abhishekbapat@google.com,
 souravpanda@google.com, tatashin@google.com, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, akpm@linux-foundation.org
References: <20261217164853.3671152-1-surenb@google.com>
 <20261217164853.3671152-2-surenb@google.com>
Content-Language: en-US
From: Hao Ge <hao.ge@linux.dev>
In-Reply-To: <20261217164853.3671152-2-surenb@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Queue-Id: A03A514000C
X-Rspamd-Server: rspam03
X-Stat-Signature: q7u74dr1xttret5xhimc96p4k8iqjbz4
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1797560096-512681
X-HE-Meta: U2FsdGVkX1+YkRWvYJ12sZIArmm7Og+OJzJIOQDPUiisjqcMWCEgGvXTwnagparFOhXkSzj8VHfyQCavqB+8FOmwOx/96f+3nSnEPXOGphNj94btqb3m9URLLuBKzFqWsF2EMEz5btZUhf9cTqWprm1hxMTzVxW4wxRR6KfFYrLc90r9tRQP50Q2OZiw2gSaUpntAnzsucmmSsuhFxy/9Wavz1GJRvbG7cvrlZ5p21nXNlNfYAgpEOdF4+8MIXGjbghEjN7ZOoakTavWaA0ACegn1jtp7aDRlozravBxIOymkeOlvi8gadW/vIqcPZ/ow6h+PqBZVFdXt/VUDNPKVa/0p19bm3UNQHFxvmPO3ju50dYw2tcPRLy6SN39q0JDjjJ01on2rVWISorYTwv848mCZ1e1/5Y8XVzv59hfvZ93xuPl3yUN62OJLsfrAxxrVwbdk58wp0/SlG55Je3+/SV3rbZkvyCq0OmYiogtzy9U0qcj1gBWKBMcEHVIZywnTjOc1Q19IPq3+tdgF0KM0sLxhu1TQN/G5ebktkwpjuXLpgot0tr39f+TGUJIQickfa1Wxnoo3ovCkFhQ6feJ5+BQRj+/cGbgsf9pmeXaaP/tJpoy9LstNDRKTK7ftumRpILHQK/8fGht56SIgOEAnf7OG5OazAXeGw0ePjtx9+J8AWGQlq7c7Y9olPXxW+BmpmsHTBvCyTXK3LZ16O0Z+KIYhNvtid1lj9ZGGQ/pM5/aGYnoYXS4LXm//Q7Q+/2+fZEDJYVbV4D13hIdrpljAg1/i1ppeExG4Zp+62ZVi1PPR4Ixwx4Hq8d8qrGO+Wq50bHV1+6xuaQT2sY9s0eqe5BC4SCtA/St5us9Njki4ps2ammJoONnIgtFFefL7fowgII/srYRDzzIMw1yFozKe/7tKCQ55zHAg5+gbjv+JZG17BCCvO3NKJF2hkW9hc+7jJvw5cut0g5EX7yidw5
 jqOiwxEb
 PSevk0bGg6g6xLrh/YVdVLXvNDecwoEefP2+avDYRep8hRic8WRjtNJi3Nz0xgLLVcPtioU8dWC83/cvWUuK+0fJGFnhub8WknkpdE/vnHQc2qKDoxPIieCdoVi+XLsXAGjx79jJABEeZiurglvjmexPuqteaktaG9kkkjqoxzKe5bpzHdpS1INqY1tM6IqYSSUqu0rIReAB07+uUy7sdZu2+hSEqd5FpmyG6/bDh3ry6J4Axjb5T6K1766Gfl3+qfWRov48Ge7EKnYPyST7k21GdXi8nbUan3bL5eSXUzavwzAoHtDuTEBMlkiQ8eqjEzpuTT5JdoEzzNyzAscS0PVq09Fk4O6rMhqIyvmp4Fk8QGZW9ucuk1pUAeA8V9mnmBKf4uYZtnahNl90o4T5rYTgDrNtRmZykYnJ0MfAXnbHDMlO7prXfsLH+5QkguWX8JF0R5D926oBXrEbdbnCz7NRNtZc9FFWro6NWECEkFJ3HhYGlYuYYJ3Vxr9I6scVbcwQKFRzrlLP4E5keTBlNwWkeo7IrXGiZuo9PknmvHUvmyUb7bA9xOfIPdw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 2026/12/18 00:48, Suren Baghdasaryan wrote:
> need_pcpuobj_ext() has no users outside of mm/percpu.c, so move it
> there from mm/percpu-internal.h.
> 
> While at it, wrap obj_exts initialization, allocation and freeing into
> helpers with stubs for !NEED_PCPUOBJ_EXT, to remove the ifdefs from
> pcpu_alloc_first_chunk(), pcpu_alloc_chunk() and pcpu_free_chunk().
> 
> No functional change intended.
> 
> Signed-off-by: Suren Baghdasaryan <surenb@google.com>

Reviewed-by: Hao Ge <hao.ge@linux.dev>

> ---
>  mm/percpu-internal.h |  9 ------
>  mm/percpu.c          | 68 +++++++++++++++++++++++++++++++++-----------
>  2 files changed, 51 insertions(+), 26 deletions(-)
> 
> diff --git a/mm/percpu-internal.h b/mm/percpu-internal.h
> index 8cbe039bf847..c9cb948f13f5 100644
> --- a/mm/percpu-internal.h
> +++ b/mm/percpu-internal.h
> @@ -87,15 +87,6 @@ struct pcpu_chunk {
>  	unsigned long		populated[];	/* populated bitmap */
>  };
>  
> -static inline bool need_pcpuobj_ext(void)
> -{
> -	if (IS_ENABLED(CONFIG_MEM_ALLOC_PROFILING))
> -		return true;
> -	if (!mem_cgroup_kmem_disabled())
> -		return true;
> -	return false;
> -}
> -
>  extern spinlock_t pcpu_lock;
>  
>  extern struct list_head *pcpu_chunk_lists;
> diff --git a/mm/percpu.c b/mm/percpu.c
> index 9cae47e985b6..3a42265a79bf 100644
> --- a/mm/percpu.c
> +++ b/mm/percpu.c
> @@ -1301,6 +1301,53 @@ static void pcpu_init_md_blocks(struct pcpu_chunk *chunk)
>  		pcpu_init_md_block(md_block, PCPU_BITMAP_BLOCK_BITS);
>  }
>  
> +#ifdef NEED_PCPUOBJ_EXT
> +static inline bool need_pcpuobj_ext(void)
> +{
> +	if (IS_ENABLED(CONFIG_MEM_ALLOC_PROFILING))
> +		return true;
> +	if (!mem_cgroup_kmem_disabled())
> +		return true;
> +	return false;
> +}
> +
> +static inline void init_pcpuobj_ext(struct pcpu_chunk *chunk)
> +{
> +	chunk->obj_exts = NULL;
> +}
> +
> +static inline bool alloc_pcpuobj_ext(struct pcpu_chunk *chunk, gfp_t gfp)
> +{
> +	chunk->obj_exts =
> +		pcpu_mem_zalloc(pcpu_chunk_map_bits(chunk) *
> +				sizeof(struct pcpuobj_ext), gfp);
> +
> +	return chunk->obj_exts;
> +}
> +
> +static inline void free_pcpuobj_ext(struct pcpu_chunk *chunk)
> +{
> +	pcpu_mem_free(chunk->obj_exts);
> +}
> +
> +#else /* NEED_PCPUOBJ_EXT */
> +
> +static inline bool need_pcpuobj_ext(void)
> +{
> +	return false;
> +}
> +
> +static inline void init_pcpuobj_ext(struct pcpu_chunk *chunk) {}
> +
> +static inline bool alloc_pcpuobj_ext(struct pcpu_chunk *chunk, gfp_t gfp)
> +{
> +	return false;
> +}
> +
> +static inline void free_pcpuobj_ext(struct pcpu_chunk *chunk) {}
> +
> +#endif /* NEED_PCPUOBJ_EXT */
> +
>  /**
>   * pcpu_alloc_first_chunk - creates chunks that serve the first chunk
>   * @tmp_addr: the start of the region served
> @@ -1351,10 +1398,8 @@ static struct pcpu_chunk * __init pcpu_alloc_first_chunk(unsigned long tmp_addr,
>  
>  	alloc_size = pcpu_chunk_nr_blocks(chunk) * sizeof(chunk->md_blocks[0]);
>  	chunk->md_blocks = memblock_alloc_or_panic(alloc_size, SMP_CACHE_BYTES);
> -#ifdef NEED_PCPUOBJ_EXT
>  	/* first chunk is free to use */
> -	chunk->obj_exts = NULL;
> -#endif
> +	init_pcpuobj_ext(chunk);
>  	pcpu_init_md_blocks(chunk);
>  
>  	/* manage populated page bitmap */
> @@ -1422,15 +1467,8 @@ static struct pcpu_chunk *pcpu_alloc_chunk(gfp_t gfp)
>  	if (!chunk->md_blocks)
>  		goto md_blocks_fail;
>  
> -#ifdef NEED_PCPUOBJ_EXT
> -	if (need_pcpuobj_ext()) {
> -		chunk->obj_exts =
> -			pcpu_mem_zalloc(pcpu_chunk_map_bits(chunk) *
> -					sizeof(struct pcpuobj_ext), gfp);
> -		if (!chunk->obj_exts)
> -			goto objcg_fail;
> -	}
> -#endif
> +	if (need_pcpuobj_ext() && !alloc_pcpuobj_ext(chunk, gfp))
> +		goto objcg_fail;
>  
>  	pcpu_init_md_blocks(chunk);
>  
> @@ -1439,10 +1477,8 @@ static struct pcpu_chunk *pcpu_alloc_chunk(gfp_t gfp)
>  
>  	return chunk;
>  
> -#ifdef NEED_PCPUOBJ_EXT
>  objcg_fail:
>  	pcpu_mem_free(chunk->md_blocks);
> -#endif
>  md_blocks_fail:
>  	pcpu_mem_free(chunk->bound_map);
>  bound_map_fail:
> @@ -1457,9 +1493,7 @@ static void pcpu_free_chunk(struct pcpu_chunk *chunk)
>  {
>  	if (!chunk)
>  		return;
> -#ifdef NEED_PCPUOBJ_EXT
> -	pcpu_mem_free(chunk->obj_exts);
> -#endif
> +	free_pcpuobj_ext(chunk);
>  	pcpu_mem_free(chunk->md_blocks);
>  	pcpu_mem_free(chunk->bound_map);
>  	pcpu_mem_free(chunk->alloc_map);

