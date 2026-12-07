Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4CAE0606A31D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 17:10:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Osqyy0oF
Received: by kanga.kvack.org (Postfix)
	id 301B46B05FC; Mon,  7 Dec 2026 12:10:29 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2B25C6B05FD; Mon,  7 Dec 2026 12:10:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 17BDA6B05FE; Mon,  7 Dec 2026 12:10:29 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id D70ED6B05FC
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 12:10:28 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id D249940AA7
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 17:10:27 +0000 (UTC)
X-FDA: 85517825694.06.0E6DC24
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	by imf13.hostedemail.com (Postfix) with ESMTP id F21C720004
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 17:10:25 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Osqyy0oF;
	spf=pass (imf13.hostedemail.com: domain of ryncsn@gmail.com designates 209.85.210.170 as permitted sender) smtp.mailfrom=ryncsn@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796663426;
	b=d/Uz7K3lkv0oyqebOnpEVqb/PAGvof/G/K+QX02neNZD5kX6PhgGQAiO5BcpyLxoxIhSzM
	d7Piv9oUwu9VU+0f5It6nieZy250EqV+CxU2mqODKHgaACJqmcjtU0mLpk0VuSK2oE3rVs
	cKJdZUlVG0un1Am8t8wj9+h/lCPIti8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796663426;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=9l+IMN8qi7mJcJMLbJn+JPI9+2sb5lo7+BZStcHgN+A=;
	b=JHou5PdJvwVQLwb5nJrOS42H53kk5oFjn5gNIL6rbZo2Bo3NJuargDHYsEZ6oRCgzgyLUu
	Nw6LyQov/cBcxEUiaKZysf1z7dNytVM473y29GALF1X5bolihFXwEgyNcPK5BADsPWPqEt
	iQMlkywjiNySUvjycHaL+C9ydhtSZ3I=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Osqyy0oF;
	spf=pass (imf13.hostedemail.com: domain of ryncsn@gmail.com designates 209.85.210.170 as permitted sender) smtp.mailfrom=ryncsn@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8dff56e9033so1050650b3a.0
        for <linux-mm@kvack.org>; Mon, 07 Dec 2026 09:10:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796663425; x=1797268225; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9l+IMN8qi7mJcJMLbJn+JPI9+2sb5lo7+BZStcHgN+A=;
        b=Osqyy0oFHY8pOgDfhePXYt+bmKAPsQ+IlEHR6kwfNsK4gM6K4J+xqKA9z8/IWvjUkT
         pG4gApkC/nTVD8KfR7FgvswpYnQAyMnG27VI7gGkcokR1ZPUpvrdwxhZW3oYOlyVMdvO
         KYdiYGDV8rStsqvx23fZghnrAJX/v/2/W/MmxJUARJo3GdsLNfe886NeL0sJyWKuft8o
         m7fLcexwPwu/O1bJpzhjZjreyTo2a2zn12KyXrSuKOyge3+m5IIkdJ0HTPcvZm3ATY0g
         K6uRHfsbXz6EqiDLiDzYgHVsOTZbFwLa7uEUiWbIU+bQ9CrIagodt86xce8Gb8anbNxy
         UN+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796663425; x=1797268225;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9l+IMN8qi7mJcJMLbJn+JPI9+2sb5lo7+BZStcHgN+A=;
        b=IDvqaXyC1e0CVtbCO9AAdqAKGBhN95XiCCiC8+b2TZqriDLyrP6F7NqUmSoOJOkaLE
         +ZjT4W0B+lXkXOA4+YVpUhbw6J3s5zEOZuDF1evayx6KGUp7QWStyxSiX6qzFcePTN+h
         RZL9e4yAYWXGBJ0mkOawwyT5h2REqyId1lpr7Jz0npEBBgFd8S92yqTA8oXQmoYR8fRe
         oP4Ayo++HsUBCFp9+r1gt6resKxA6BVLbjlOWHfDLkZP+DZ6OcpdVsX4pzk85G2y8U0Q
         RI5ZLScQyWiuPxet2tMMVWvvL7/Sp0gwrL/b2mFKllV+jm20hC8t+UHoDksV3XAzFpM2
         H2FQ==
X-Forwarded-Encrypted: i=1; AL+hErHn0fVqF7GwKJU/0hSJKuiJ4BduhBmjtPOs5pqckZL2e3R271aUZmhIT5YYYLB6dLBFvPZ+Ed8IlQ==@kvack.org
X-Gm-Message-State: AB4q+uGGJZ0GOupEIvAH7YOACvDV2EqDHE7eGT70OMawnXNq2TXMtLoQ
	ZavLqaZcCC5jY6DjVE2FoM6mY1KDtMz4ZJb1rqEGXyoDTbujgAmWN3BA
X-Gm-Gg: AZFdTZde9uHBH+3bBr7Bv+dzSSUeXpbFr5ke0GkR8Efcn4cvMN9IRyv23nvAYmDGztj
	2/haQi1cDpkbKKvKXYuaaGMyESqLcAmAnZgIK6GRW4IJ7zCP74LxVHxuWfnJG3rSo+0MXXPfXiz
	HOuPie4htMjmhL0FyadlXFSPp/58KfYUk/+D5ZTIggl8R8yQfvaQYINK9cWZQaz8PIPC+xCWnzY
	DJzX/MjIMwypL/ZIf6ziVMlvz66N6h6djDLjaBS8Uh8mYnh/c8UAlCsK3mNZlBUrwqxVC0YuEmG
	vkmOnH6YME+N/2HVA9guvIy2Uf4hkzYE8i+xaoqEcpS4puMMr8Ud/tEtc8UEKi7NWxHwmCCqitO
	ut14JkWG3+BIadNxxH/TWrd5rkfqWi2KS2xeoj6KPT2e/bPHq7+1w5lPiyugqPruDMf4TlkePnQ
	xHFYqPVIgfGBeIWsALlHvh9Vw5j0s/xKCTT7JQh9QyYsce7TV2EUy6zd8tEDNbUBsMDx7ib152d
	g9lKt+4FsEeRsecO8MzMUqBaQmHyqbgsvzMpGL1kFGZTl2k3xtmMeya1ReaSvQdf4Py5DQ4jY+A
	hMPcx0YdgEXc0GV8R/jG6bwM2w9zVYYG55Z+7ul6qHyCGdocVZ3+M2I76vChDF7X9c0SfFId+wn
	m8VhJSanPkyIdbA==
X-Received: by 2002:a17:90b:2e49:b0:3b4:f260:72c7 with SMTP id 98e67ed59e1d1-3b5e06a0bd4mr9463724a91.31.1796663424462;
        Mon, 07 Dec 2026 09:10:24 -0800 (PST)
Received: from KASONG-MC4 ([101.32.222.185])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bdf185bsm106483a91.16.2026.12.07.09.10.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 09:10:23 -0800 (PST)
Date: Tue, 8 Dec 2026 01:10:09 +0800
From: Kairui Song <ryncsn@gmail.com>
To: "Harry Yoo (Meta)" <harry@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, David Hildenbrand <david@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Muchun Song <muchun.song@linux.dev>, kernel-team@meta.com, linux-mm@kvack.org, 
	cgroups@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH mm-hotfixes] mm: memcg: move nr_pages on reparenting even
 when MGLRU is turned off
Message-ID: <axbnSAfA_11t55jx@KASONG-MC4>
References: <20261207-mglru-reparent-fix-v1-1-b089a00a960b@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261207-mglru-reparent-fix-v1-1-b089a00a960b@kernel.org>
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: F21C720004
X-Rspam-User:
X-Stat-Signature: ix6za4s3hw7baj81n3y9rzbjdsc64zrm
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796663425-281829
X-HE-Meta: U2FsdGVkX1+6HH9X3IRHTWWMPBjlMQrqnSxix3QvXDwAaQPY9vS2Pm2T/5xSnagp91IWdu9NjBNstYA+4hTDRYXo7iHoWGHGIRc4QZ/o9XrvsaxDHIhOiXVkTuZwcRJ1FrQQ57UQJrtDptLuj2BYSjDwCOmbRO6Uy+5Fjlsf/Qm9+nJIkMS3npAEEJ1aJCn+qgmmz6MCvDCIqPA8PtXMzlPLw3lsU8XZ+em3fW7Nl9K8ln6WksbR3PLZZwJBlVsXLL+ACRyhrvSw4ITVPasXyjMjWdqfKaiQROG6eRByq95YebJszd12xaLR06s4J2FvvJSc0f7XvMXn6Khn+KBDpFDeHe9R9/83oFI57p0xx8ge2IbcYSI09qbEEDcx4HeayBOP/b0jhhfFHVrx7bfx2LRCacydpdsd64BV97pJ+xfDJCmb6Ne6boMyHK1xYYevy6RCZNuqJaiLbKVi/o+NwRQvTfrrJniVXDdQN/x//Z/YjJVLqLJQC0PLQ/lhYhzDgzuNvdYLi/WWArO9ncZSbZZaDR0D6DB7Qzlxw9DqJrON9x3oX1e23A0QruT/V8h+Dn1TYDtNZHK+tbJe8S7F60kpMICwb9iMtep9rhG/DHA9dqdotOeqOIzMNG5PPbV+s9ds+ji2x4J59jVDNIyfA5xrdBpXjBV4z8D7bY6M89f2ie7FnHmNm4jSCR6BY3aF51hKgLKZPJgfCGWOjwfQLPOmd13KUVgjmHafz9233O9csww4EM8/wwe09XguIznG9cT1kV61m6DW1vgbJ7SclUSin9go99MokMVUlnmY/bDTCUFiZinDetXuJhLTkRnvoxY9/vLJKSi0wt0GSIRIhkZzAQ75aj11jvVfIG5GJT6agakffsdf71sxz+enssFxEvFdzUTJc7j9vOoZeisiLr9LR7Hy1b8mFJSCxG3U4IZWcHoNwS2QHYxEEN/s53b9rCmaZ85U8yvrDenPzf0
 2qYNGeIt
 BTJEAsgmMsJsIa+/AqlWDcmz+DV4iArY0nk0Blk0WLYHPwQ/sPkvZfw3p2GV7Djsz8L2GFp2mN4l/Ish/30aUIOQtTrtwZWTnmI3/toh7+A8+pwr1w9p7Yww+Tcid+thfNS75yNoPCkyQBAPoJoT1i9i0JDtArMCyx8wcU3YocBmL8YNxTZnMdYPrzA/1y2B/u799GAOMpCwG5kPJO1kNM0pYXeRymKA82E7DRErpGUmieW+tkP9sZ+BayYen/xYqHfhL55VI8ZudLI9OTMBp/hum50AGVN7MeUuna/qmq5DUF/tVmI520oYapNVEfKK6VbIx8gB28K/Q/ZRweKh8YFbgy2SiyEzVl29JcO57gkw0mtEJE4QPdkI3ZV56ZSzwN72NQ/M2dEDGLyDGVPKWLMCDez9XUlr9LT9eRIm85Y0FqYRSpk1XA2vtJYeCpaRylGhXHB8baM8B8ucA4vmCghuiDQqjYEnE7fnSZ9OAUNoFLoOQruFJqQcqe0Uvar8nS3aXLZ2RftT1QSjXnEs6H9v1/zHzmGPCi9CtS6D/6LRVY5hmCTt3yZTU83ikA/jlB0OKIG/fKfTwqZdb0D33SldQBuPSQqqx6F61E63vjgyX4p6ddaU9s/aPDLMI+WnQGAJW4MnJrRgo6JJ6x8+pdo6C+ohCuiIIHUA/l2P0V4JcW9RdvcnUj04oYWIBnsIUvWNgLRKLI0GqnlL+kGu211ctN3jvLrtECU0CXgzxaHhd4qFfXnhqtAjrLg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 07, 2026 at 02:15:45AM +0800, Harry Yoo (Meta) wrote:
> When a memcg is dying, commit de4660898b7a ("mm: mglru: fix stale batch
> updates after memcg reparenting") made the MGLRU page table walker apply
> its deltas to the first non-dying memcg to make sure they are not lost
> on a child memcg whose memory might have been reparented already.
> 
> This implies that the parent of a dying memcg may have inconsistent
> lrugen->nr_pages[] until the child is reparented. The deltas are applied
> to the parent first, and then the child's folios and nr_pages[] are
> moved to the parent at memcg offlining, so the stats become consistent
> again.
> 
> However, if MGLRU is turned off after the deltas are applied to the
> parent and before offlining the child memcg, nr_pages[] stay
> inconsistent and will never recover. This also leads to inconsistent
> Active/Inactive LRU statistics.
> 
> This shows up as a warning in lru_gen_exit_memcg() when freeing the
> child (it triggers even when MGLRU is off) due to a non-zero value
> in lrugen->nr_pages[]:
> 
>   WARNING: mm/vmscan.c:6223 at lru_gen_exit_memcg+0x2e3/0x3c0, CPU#2: kworker/2:0/32
>   Workqueue: cgroup_free css_free_rwork_fn
>   RIP: 0010:lru_gen_exit_memcg+0x2e3/0x3c0
>   Call Trace:
>    <TASK>
>    mem_cgroup_css_free+0xc0/0x190
>    css_free_rwork_fn+0x121/0xfa0
>    process_one_work+0x98b/0x18b0
>    worker_thread+0x4e6/0xdb0
>    kthread+0x314/0x3f0
>    ret_from_fork+0x5dc/0x770
> 
> Split __lru_gen_reparent_memcg() into __lru_gen_reparent_folios() and
> __lru_gen_reparent_size(), and add lru_gen_reparent_size() to move only
> the sizes. Call it during reparenting even when MGLRU is turned off at
> runtime.
> 
> Fixes: de4660898b7a ("mm: mglru: fix stale batch updates after memcg reparenting")
> Cc: stable@vger.kernel.org
> Signed-off-by: Harry Yoo (Meta) <harry@kernel.org>
> ---
> This was found while testing Kairui's MGLRU-FG v8 series. The series did
> not introduce the problem but patch 7 made it much easier to reproduce
> the problem as it exposes a new path (folio_mark_accessed()) to the race.

Thanks! I also found that recently, the switching part of MGLRU is
actually not behaving good in many ways (ruined hotness, malformed
shadows, long lock contention, premature OOM, etc..). I hope we just
get rid of that in the future.

And thing look worse when combined with re-parenting :P

> ---
>  include/linux/mmzone.h |  6 +++++
>  mm/memcontrol.c        |  1 +
>  mm/vmscan.c            | 68 +++++++++++++++++++++++++++++++++++---------------
>  3 files changed, 55 insertions(+), 20 deletions(-)
> 
> diff --git a/include/linux/mmzone.h b/include/linux/mmzone.h
> index 72ffb2959c4f..81d751ce2466 100644
> --- a/include/linux/mmzone.h
> +++ b/include/linux/mmzone.h
> @@ -680,6 +680,7 @@ void lru_gen_release_memcg(struct mem_cgroup *memcg);
>  void max_lru_gen_memcg(struct mem_cgroup *memcg, int nid);
>  bool recheck_lru_gen_max_memcg(struct mem_cgroup *memcg, int nid);
>  void lru_gen_reparent_memcg(struct mem_cgroup *memcg, struct mem_cgroup *parent, int nid);
> +void lru_gen_reparent_size(struct mem_cgroup *memcg, struct mem_cgroup *parent, int nid);
>  
>  #else /* !CONFIG_LRU_GEN */
>  
> @@ -731,6 +732,11 @@ void lru_gen_reparent_memcg(struct mem_cgroup *memcg, struct mem_cgroup *parent,
>  {
>  }
>  
> +static inline
> +void lru_gen_reparent_size(struct mem_cgroup *memcg, struct mem_cgroup *parent, int nid)
> +{
> +}
> +
>  #endif /* CONFIG_LRU_GEN */
>  
>  struct lru_cost {
> diff --git a/mm/memcontrol.c b/mm/memcontrol.c
> index ec5acc3f8303..37cfb0620849 100644
> --- a/mm/memcontrol.c
> +++ b/mm/memcontrol.c
> @@ -313,6 +313,7 @@ static void memcg_reparent_objcgs(struct mem_cgroup *memcg)
>  			lru_gen_reparent_memcg(memcg, parent, nid);
>  		} else {
>  			lru_reparent_memcg(memcg, parent, nid);
> +			lru_gen_reparent_size(memcg, parent, nid);
>  		}
>  
>  		objcg = __memcg_reparent_objcgs(memcg, parent, nid);
> diff --git a/mm/vmscan.c b/mm/vmscan.c
> index a44cdbb30569..63bdf6900aff 100644
> --- a/mm/vmscan.c
> +++ b/mm/vmscan.c
> @@ -4725,6 +4725,32 @@ void max_lru_gen_memcg(struct mem_cgroup *memcg, int nid)
>  	}
>  }
>  
> +static void __lru_gen_reparent_size(struct lruvec *child_lruvec, struct lruvec *parent_lruvec,
> +				    int zone, int type)
> +{
> +	struct lru_gen_folio *child_lrugen, *parent_lrugen;
> +	enum lru_list lru = type * LRU_INACTIVE_FILE;
> +	int gen;
> +
> +	child_lrugen = &child_lruvec->lrugen;
> +	parent_lrugen = &parent_lruvec->lrugen;
> +
> +	for (gen = 0; gen < MAX_NR_GENS; gen++) {
> +		long nr_pages = child_lrugen->nr_pages[gen][type][zone];
> +		int child_lru_active = lru_gen_is_active(child_lruvec, gen) ? LRU_ACTIVE : 0;
> +		int parent_lru_active = lru_gen_is_active(parent_lruvec, gen) ? LRU_ACTIVE : 0;
> +
> +		WRITE_ONCE(child_lrugen->nr_pages[gen][type][zone], 0);
> +		WRITE_ONCE(parent_lrugen->nr_pages[gen][type][zone],
> +			   parent_lrugen->nr_pages[gen][type][zone] + nr_pages);
> +
> +		if (lru_gen_is_active(child_lruvec, gen) != lru_gen_is_active(parent_lruvec, gen)) {
> +			__update_lru_size(child_lruvec, lru + child_lru_active, zone, -nr_pages);
> +			__update_lru_size(parent_lruvec, lru + parent_lru_active, zone, nr_pages);
> +		}
> +	}
> +}
> +
>  /*
>   * Compared to traditional LRU, MGLRU faces the following challenges:
>   *
> @@ -4760,34 +4786,33 @@ void max_lru_gen_memcg(struct mem_cgroup *memcg, int nid)
>   * were skipped, the folio would stay behind on a memcg that is about to be
>   * freed. The parent has MAX_NR_GENS gens here, so every index is valid in it.
>   */
> -static void __lru_gen_reparent_memcg(struct lruvec *child_lruvec, struct lruvec *parent_lruvec,
> -				     int zone, int type)
> +static void __lru_gen_reparent_folios(struct lruvec *child_lruvec, struct lruvec *parent_lruvec,
> +				      int zone, int type)
>  {
>  	struct lru_gen_folio *child_lrugen, *parent_lrugen;
> -	enum lru_list lru = type * LRU_INACTIVE_FILE;
>  	int gen;
>  
>  	child_lrugen = &child_lruvec->lrugen;
>  	parent_lrugen = &parent_lruvec->lrugen;
>  
> -	for (gen = 0; gen < MAX_NR_GENS; gen++) {
> -		long nr_pages = child_lrugen->nr_pages[gen][type][zone];
> -		int child_lru_active = lru_gen_is_active(child_lruvec, gen) ? LRU_ACTIVE : 0;
> -		int parent_lru_active = lru_gen_is_active(parent_lruvec, gen) ? LRU_ACTIVE : 0;
> -
> -		/* Assuming that child pages are colder than parent pages */
> +	/* Assuming that child pages are colder than parent pages */
> +	for (gen = 0; gen < MAX_NR_GENS; gen++)
>  		list_splice_tail_init(&child_lrugen->folios[gen][type][zone],
>  				      &parent_lrugen->folios[gen][type][zone]);
> +}
>  
> -		WRITE_ONCE(child_lrugen->nr_pages[gen][type][zone], 0);
> -		WRITE_ONCE(parent_lrugen->nr_pages[gen][type][zone],
> -			   parent_lrugen->nr_pages[gen][type][zone] + nr_pages);
> +void lru_gen_reparent_size(struct mem_cgroup *memcg, struct mem_cgroup *parent, int nid)
> +{
> +	struct lruvec *child_lruvec, *parent_lruvec;
> +	int type, zid;
> +	struct zone *zone;
>  
> -		if (lru_gen_is_active(child_lruvec, gen) != lru_gen_is_active(parent_lruvec, gen)) {
> -			__update_lru_size(child_lruvec, lru + child_lru_active, zone, -nr_pages);
> -			__update_lru_size(parent_lruvec, lru + parent_lru_active, zone, nr_pages);
> -		}
> -	}
> +	child_lruvec = mem_cgroup_lruvec(memcg, NODE_DATA(nid));
> +	parent_lruvec = mem_cgroup_lruvec(parent, NODE_DATA(nid));
> +
> +	for_each_managed_zone_pgdat(zone, NODE_DATA(nid), zid, MAX_NR_ZONES - 1)
> +		for (type = 0; type < ANON_AND_FILE; type++)
> +			__lru_gen_reparent_size(child_lruvec, parent_lruvec, zid, type);
>  }
>  
>  void lru_gen_reparent_memcg(struct mem_cgroup *memcg, struct mem_cgroup *parent, int nid)
> @@ -4800,9 +4825,12 @@ void lru_gen_reparent_memcg(struct mem_cgroup *memcg, struct mem_cgroup *parent,
>  	child_lruvec = get_lruvec(memcg, nid);
>  	parent_lruvec = get_lruvec(parent, nid);
>  
> -	for_each_managed_zone_pgdat(zone, NODE_DATA(nid), zid, MAX_NR_ZONES - 1)
> -		for (type = 0; type < ANON_AND_FILE; type++)
> -			__lru_gen_reparent_memcg(child_lruvec, parent_lruvec, zid, type);
> +	for_each_managed_zone_pgdat(zone, NODE_DATA(nid), zid, MAX_NR_ZONES - 1) {
> +		for (type = 0; type < ANON_AND_FILE; type++) {
> +			__lru_gen_reparent_folios(child_lruvec, parent_lruvec, zid, type);
> +			__lru_gen_reparent_size(child_lruvec, parent_lruvec, zid, type);
> +		}
> +	}
>  
>  	for_each_lru(lru) {
>  		for_each_managed_zone_pgdat(zone, NODE_DATA(nid), zid, MAX_NR_ZONES - 1) {

Looks good to me with the few nits from other replies fixed. Thanks!

Acked-by: Kairui Song <kasong@tencent.com>

