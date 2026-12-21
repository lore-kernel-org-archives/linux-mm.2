Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A17FA606A31A
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 14:01:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=J2rKfoM6;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=iLRH5fm1;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=J2rKfoM6;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=iLRH5fm1
Received: by kanga.kvack.org (Postfix)
	id B21856B05B2; Mon, 21 Dec 2026 09:01:04 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AF8DD6B05B3; Mon, 21 Dec 2026 09:01:04 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A0DF86B05B4; Mon, 21 Dec 2026 09:01:04 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 3BB8F6B05B2
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 09:01:04 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id B4892C15A6
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 14:01:03 +0000 (UTC)
X-FDA: 85568151606.30.325FFE6
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	by imf23.hostedemail.com (Postfix) with ESMTP id 0FDF6140021
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 14:01:00 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=J2rKfoM6;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=iLRH5fm1;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=J2rKfoM6;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=iLRH5fm1;
	spf=pass (imf23.hostedemail.com: domain of jack@suse.cz designates 195.135.223.131 as permitted sender) smtp.mailfrom=jack@suse.cz;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797861661;
	b=U5NKKBnYeEPczzSJ/cYd5MZ4+1RRjJDv6EHpjNJ0QIHbbGP30puX035U9/c5HlMunlqzTs
	1sudhfg4VS1kygKR2pQOMsc7D8x4J4+WizH0FM+nmZKXnxHLXm52HQvhwpUXCCR6ja3tj6
	RqTvjzmIu5gcjkZ6TczNBKZTr9yhnvo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797861661;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=7Y1WCgp63Ed675VxaD8qLmphDP9DyjvOHQ0WL2ju+2I=;
	b=2J7PFltsvbu1P0UP5PGEUQlcYLXs/KI7g9P1IgoXTkcT6EwKt1IjC2gfMTFogJXgsGYS3D
	MYP4y2MwQGqv95xKdBmPcBTwojdKZ9ygVGaqWhLCudp19dd+LiW8uPnCca7wtKOEyHhXPy
	OqLNIDSdWDA/iBeDTpf4QrsmgqrDDlI=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=J2rKfoM6;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=iLRH5fm1;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=J2rKfoM6;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=iLRH5fm1;
	spf=pass (imf23.hostedemail.com: domain of jack@suse.cz designates 195.135.223.131 as permitted sender) smtp.mailfrom=jack@suse.cz;
	dmarc=none
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 5A9661F843;
	Mon, 21 Dec 2026 14:00:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797861659; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=7Y1WCgp63Ed675VxaD8qLmphDP9DyjvOHQ0WL2ju+2I=;
	b=J2rKfoM6uSGtfVODk1+qAPLU59FKBuwp2dM+eeEuPGCIaAdzg6I2h+cds/EGExfsL0T1Dq
	7gvIaofF1kdYtwNdN/GuFHshr/PlEdOh70iiaKUgUD7o/yXtgGT/L7yjEch5Gr4+VnE1xf
	1oJmPrk6BiYxB9wofqnkma/RhW84ORU=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797861659;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=7Y1WCgp63Ed675VxaD8qLmphDP9DyjvOHQ0WL2ju+2I=;
	b=iLRH5fm1J3sdUyYadVR24OkpLQVj+SVuA+PEp7NM2M7u3SDWmRh0GVJHVgz/RHkwfQrKKS
	1YskmgeLVgNUNvAg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797861659; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=7Y1WCgp63Ed675VxaD8qLmphDP9DyjvOHQ0WL2ju+2I=;
	b=J2rKfoM6uSGtfVODk1+qAPLU59FKBuwp2dM+eeEuPGCIaAdzg6I2h+cds/EGExfsL0T1Dq
	7gvIaofF1kdYtwNdN/GuFHshr/PlEdOh70iiaKUgUD7o/yXtgGT/L7yjEch5Gr4+VnE1xf
	1oJmPrk6BiYxB9wofqnkma/RhW84ORU=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797861659;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=7Y1WCgp63Ed675VxaD8qLmphDP9DyjvOHQ0WL2ju+2I=;
	b=iLRH5fm1J3sdUyYadVR24OkpLQVj+SVuA+PEp7NM2M7u3SDWmRh0GVJHVgz/RHkwfQrKKS
	1YskmgeLVgNUNvAg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 453701339F;
	Mon, 21 Dec 2026 14:00:59 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id fLTNDBsxKWsmeQAAD6G6ig
	(envelope-from <jack@suse.cz>); Mon, 21 Dec 2026 14:00:59 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id BF88319260A; Mon, 21 Dec 2026 15:00:50 +0100 (CET)
Date: Mon, 21 Dec 2026 15:00:50 +0100
From: Jan Kara <jack@suse.cz>
To: Viacheslav Dubeyko <vdubeyko@coreweave.com>
Cc: cgroups@vger.kernel.org, linux-mm@kvack.org, 
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org, slava@dubeyko.com, 
	sdimitropoulos@coreweave.com, bly@coreweave.com, Johannes Weiner <hannes@cmpxchg.org>, 
	Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Muchun Song <muchun.song@linux.dev>, 
	Andrew Morton <akpm@linux-foundation.org>, "Matthew Wilcox (Oracle)" <willy@infradead.org>, 
	Jan Kara <jack@suse.cz>, Joanne Koong <joannelkoong@gmail.com>, 
	Yosry Ahmed <yosry@kernel.org>
Subject: Re: [PATCH] mm/page-writeback: flush memcg stats before throttling
 on them
Message-ID: <3w2uqbzr7dcepgo4zztqwtrsmssgsdbmq3lhz3o734njiqr3pp@ufzfgznanigu>
References: <20261218220842.97513-1-vdubeyko@coreweave.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261218220842.97513-1-vdubeyko@coreweave.com>
X-Spam-Score: -12.80
X-Spam-Level: 
X-Rspam-User:
X-Rspamd-Queue-Id: 0FDF6140021
X-Rspamd-Server: rspam03
X-Stat-Signature: x7bjsmmzhyso4ij45umkwcjcyp6uoxaj
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797861660-5897
X-HE-Meta: U2FsdGVkX1/8wM8QXT/jp2DHeMAXPhFrpUWMcohiA3xs7Hi18omORnqC3pxKPW41z84j4jJkEtlABY4PwlGD45TcPSbLa/HPcEy5lnEVpV5XVy+gHmzv/JrX4BGEivA0VNnEzVR2nfPSQbU71yUxcGbUihsho45eYu4udSAC5g5LTyW6AEVnuWuPEGWkTE0BYQJz+Sa9B/BAO5H8qxx15Pw2LzqUHHfX2INzBaGlkUmGNRjaUnAgP0UPTLbumSSGjk+iuHoPk8wFhfgcsSwleCXDIKZaNdHTUg8PduJmqAhnRz8jb+gTxV7wMuR7mL5Edn78FBuPkweJvcTCfpYVKXPcPK5ypB2O8/9+pal7nLor1Q48MRI+h5AKjA8+OHKlOuuU5t+XSViuPZ6X9r9oUvvHAuTKmtS8P9tTkbwHiTWkPv1fFPvTOtz5OUL399Q/sqT9neA6SWUvwQKzjopN7gbyoV1GSG9KsddTGWb8ZUZO8VfVvP1F8TP2Ppt649ukFDVyTCXfwtyXldeQXIRhBHp4OLuJyIbJGoxDhhES9dwA+MOpX+ReiDe2+nDDcscZG0zWPnWYFAtFk43tQi5loyyjThtl8dTxY+0suHHtat0/LOVtv7sQzjRoUToGIyMwIaZVHGrk1uxeMntIjzG8fWWfWqylb501GwjfV4G2jVk0P/nHuOD8llbFKjIeR5+hu7tEy7NPF9EZIWMP+ft33hsyrNW/yu5e0qi4gF3A76ae44G2GGQ76YfUo2Ib0Npzn4G/F5KuRfIaTZwurE5kcFxrRDeB6lAegJoJx051TFgWfwhiFWVMEfA+JmRthuG2/PebnVnR8cKCEUF7FA4z9g2ajj7p+pug1ufVMe/MywigCdsUNPedH6c7TKMueRkxG4Ndu8CPNGzigL/glgAFvIqviQa+JLnDr+2VniTl3eNRTYCIN7SkqHsQjXexnIAp2WKU6Ldcz6P58vJ2a4m
 Ec/gmU9i
 cn6Sr6vzGlKstD8Zp67TcEIxUnCNnqTZ3poT8yZEl2rMCW8MmU14z9wBh4JNRZ6U4o4BLfJe+L50Vpxapkzs8IUe4+X1keuSeFd8a5sFKoERGXjcTxbmHMpOnW/YridjDJ835mmEGuW+Nztw6bjk6Rng/Y94ZmJEgNWkqepBIK0iBHI1YkX3putCxn5i+dePvjCf7m+YHuhdKyk8oWbkbfE6/HUg38zwTQzn7gxSpKqN38MV7Gi3YVdQmeSrDXDFycSKc1n9cGMDsPtYqzUSxlHj6fLebOj/qlUuYikYqe/diA8FoX4eV3wYf28z3Zwgfqjy0foIiSFnlXPc0MkpPGxkbLeEUFX1v+tKnLL+IDiktzTOB+wDZt9Y9OzmjG4s1s154LU9XqBe6q1eZNbdj1fOVr1WBexxofSM0v/he6t91oH+ImDKKVtCv46if7+TvSOF1E5/4i25a8o11P2lRCkNexktOENiZ87sehOZnJ7MQwcGdQPbHPH5TqdpV3AlQp2q6YQz2qGrEPdfC+vi80o+dqkU675gfSabUWO2ifytA0OEOTYOecB+4jxMWGEkHdYm8/S4IKwAHBYaOH3g2QdvX0mGNs9EA/ZFiHlwsFVg/MozbagEIhxeEuNO0rcYjLeO6aD5KGzv/ANtsqGzFjEWhuZv5JQx9IX1fX97opIcaHSvDbq6OQNTlUZIPTDcuM4wZJSkpxRp8ouAeDM3Mx7Q719sBem8MayQFn5eHbwnCbCQogDIfBXEFdlHcQX18WaHSTEu/dAaCTGY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

[Adding Joanne and Yosry to CC since they looked into this problem in the
past]

On Fri 18-12-26 14:08:42, Viacheslav Dubeyko wrote:
> Since commit d9b3ce8769e3 ("mm: writeback: ratelimit stat flush from
> mem_cgroup_wb_stats"), balance_dirty_pages() sees a memcg's dirty and
> writeback counts as of the last periodic rstat flush:
> mem_cgroup_flush_stats_ratelimited() flushes only when the flusher,
> which runs every two seconds, is a full period late. That commit
> accepted that "the dirty throttling might be decided on stale memcg
> stats".

Yeah, this is a know problem, we were just struggling with acceptable
solution that would not induce too big overhead.

> The stale stats can stall a writer for up to two seconds. A task
> dirtying pages quickly in a memcg overshoots the memcg domain's limit,
> because it runs free on the old counts. If the periodic flush lands at
> that peak, the domain reads above its hard limit until the next flush,
> even after writeback has cleaned the pages. task_ratelimit is then zero,
> and the task sleeps max_pause at a time, making almost no progress.
> 
> Reproducer: an 8-CPU, 16 GiB VM, XFS on a brd RAM disk, and a 512 MiB
> memcg (cgroup writeback in effect):
> 
>   systemd-run --wait -p MemoryMax=512M -p MemorySwapMax=0 \
>     fio --name=w --filename=/mnt/xfs/f --size=2g --rw=write --bs=1m \
>         --ioengine=psync --end_fsync=1
> 
> 1 run in 20 drops from about 11 GB/s to 0.94 GB/s. During the stall the
> balance_dirty_pages tracepoint shows the memcg domain (cgroup_ino set,
> limit=25544 pages) with dirty frozen at 117956 pages for two seconds,
> while wb_dirty is 0 to 37 pages. The task pauses about 230 times, with
> task_ratelimit=0 and pause=4.
> 
> Before the first sleep on the memcg domain in a balance_dirty_pages()
> call, flush the memcg's stats and evaluate the limits again. The free
> run and the short-pause paths, which are what that commit made cheap,
> keep the ratelimited read. mem_cgroup_flush_stats() also skips the
> flush unless enough updates are pending, so a task that really is over
> its memcg's limit pays at most one cheap flush per call before sleeping.
> 
> Results with the reproducer above. In 20 single-writer runs, before
> the fix one run stalled for two seconds (0.94 GB/s); the others ran at
> 8.2-11.9 GB/s. After it, no run stalls. Three still pause once for
> 200 ms (5.1-5.5 GB/s), where the freshly flushed stats show the memcg
> really over its limit; the others ran at 9.5-13.5 GB/s.
> 
> Eight writers doing 4 KiB random writes to the same 2 GiB file for 15
> seconds (fio --rw=randwrite --bs=4k --numjobs=8 --end_fsync=1), 5 runs,
> median [min-max]:
> 
>   before  237K [214K-284K] IOPS
>   after   363K [350K-390K] IOPS
> 
> Flushing whenever the memcg domain was over its free run ceiling, before
> deciding whether to sleep, also removed the stalls. But it cost about 4%
> in the single-writer case, so the flush is limited to the sleeping path.

Yeah, this is a bit ad hoc solution but if it's making things significantly
better without big overhead then I guess we can live with it.

> Fixes: d9b3ce8769e3 ("mm: writeback: ratelimit stat flush from mem_cgroup_wb_stats")
> Signed-off-by: Viacheslav Dubeyko <vdubeyko@coreweave.com>
> Cc: Johannes Weiner <hannes@cmpxchg.org>
> Cc: Michal Hocko <mhocko@kernel.org>
> Cc: Roman Gushchin <roman.gushchin@linux.dev>
> Cc: Shakeel Butt <shakeel.butt@linux.dev>
> Cc: Muchun Song <muchun.song@linux.dev>
> Cc: Andrew Morton <akpm@linux-foundation.org>
> Cc: "Matthew Wilcox (Oracle)" <willy@infradead.org>
> Cc: Jan Kara <jack@suse.cz>
> Cc: cgroups@vger.kernel.org
> Cc: linux-mm@kvack.org
> Cc: linux-fsdevel@vger.kernel.org

The patch looks good to me. Feel free to add:

Reviewed-by: Jan Kara <jack@suse.cz>

								Honza

> ---
>  include/linux/memcontrol.h |  5 +++++
>  mm/memcontrol.c            | 13 +++++++++++++
>  mm/page-writeback.c        | 15 +++++++++++++++
>  3 files changed, 33 insertions(+)
> 
> diff --git a/include/linux/memcontrol.h b/include/linux/memcontrol.h
> index 69e1bcc67c58..6dc5177bfeba 100644
> --- a/include/linux/memcontrol.h
> +++ b/include/linux/memcontrol.h
> @@ -1620,6 +1620,7 @@ struct wb_domain *mem_cgroup_wb_domain(struct bdi_writeback *wb);
>  void mem_cgroup_wb_stats(struct bdi_writeback *wb, unsigned long *pfilepages,
>  			 unsigned long *pheadroom, unsigned long *pdirty,
>  			 unsigned long *pwriteback);
> +void mem_cgroup_wb_flush_stats(struct bdi_writeback *wb);
>  
>  void mem_cgroup_track_foreign_dirty_slowpath(struct folio *folio,
>  					     struct bdi_writeback *wb);
> @@ -1659,6 +1660,10 @@ static inline void mem_cgroup_wb_stats(struct bdi_writeback *wb,
>  {
>  }
>  
> +static inline void mem_cgroup_wb_flush_stats(struct bdi_writeback *wb)
> +{
> +}
> +
>  static inline void mem_cgroup_track_foreign_dirty(struct folio *folio,
>  						  struct bdi_writeback *wb)
>  {
> diff --git a/mm/memcontrol.c b/mm/memcontrol.c
> index ec5acc3f8303..b91ac32fafc9 100644
> --- a/mm/memcontrol.c
> +++ b/mm/memcontrol.c
> @@ -3917,6 +3917,19 @@ void mem_cgroup_wb_stats(struct bdi_writeback *wb, unsigned long *pfilepages,
>  	}
>  }
>  
> +/**
> + * mem_cgroup_wb_flush_stats - bring @wb's memcg stats up to date
> + * @wb: bdi_writeback in question
> + *
> + * mem_cgroup_wb_stats() reads stats that only the periodic flusher keeps
> + * fresh, so they may lag by up to two flush periods. Flush them before a
> + * decision that should not rest on stale numbers.
> + */
> +void mem_cgroup_wb_flush_stats(struct bdi_writeback *wb)
> +{
> +	mem_cgroup_flush_stats(mem_cgroup_from_css(wb->memcg_css));
> +}
> +
>  /*
>   * Foreign dirty flushing
>   *
> diff --git a/mm/page-writeback.c b/mm/page-writeback.c
> index 0694ec4098f6..0b9fa2ed911c 100644
> --- a/mm/page-writeback.c
> +++ b/mm/page-writeback.c
> @@ -1809,6 +1809,7 @@ static int balance_dirty_pages(struct bdi_writeback *wb,
>  	unsigned long dirty_ratelimit;
>  	struct backing_dev_info *bdi = wb->bdi;
>  	bool strictlimit = bdi->capabilities & BDI_CAP_STRICTLIMIT;
> +	bool memcg_flushed = false;
>  	unsigned long start_time = jiffies;
>  	int ret = 0;
>  
> @@ -1948,6 +1949,20 @@ static int balance_dirty_pages(struct bdi_writeback *wb,
>  		}
>  
>  pause:
> +		/*
> +		 * The memcg stats come from a ratelimited flush and can be
> +		 * two flush periods old. Pages that writeback cleaned long
> +		 * ago may still count as dirty and pause the task at a zero
> +		 * ratelimit until the next periodic flush. Before the first
> +		 * sleep on the memcg domain, flush and look again; the task is
> +		 * about to sleep anyway.
> +		 */
> +		if (sdtc == mdtc && !memcg_flushed) {
> +			mem_cgroup_wb_flush_stats(wb);
> +			memcg_flushed = true;
> +			continue;
> +		}
> +
>  		trace_balance_dirty_pages(wb,
>  					  sdtc,
>  					  dirty_ratelimit,
> -- 
> 2.55.0
> 
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR

