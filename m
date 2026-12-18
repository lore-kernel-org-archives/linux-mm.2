Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6A0C0606A32D
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 22:27:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=YjOz1CaB
Received: by kanga.kvack.org (Postfix)
	id 6A0DD6B0641; Fri, 18 Dec 2026 17:27:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 62A016B0642; Fri, 18 Dec 2026 17:27:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4F0666B0643; Fri, 18 Dec 2026 17:27:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 1579A6B0641
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 17:27:10 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 8DF761C425E
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 22:27:09 +0000 (UTC)
X-FDA: 85558540578.08.BF86DA0
Received: from mta1.migadu.com (out-243.mta1.migadu.com [95.215.58.243])
	by imf14.hostedemail.com (Postfix) with ESMTP id 67CA4100013
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 22:27:07 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=YjOz1CaB;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf14.hostedemail.com: domain of shakeel.butt@linux.dev designates 95.215.58.243 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797632827;
	b=xFJDGURXicvIFrB0eB+32mf2CjhTrsXiAyPlsdIEaYnyiJvMIuDipoEor/wSfFRIDyPcl5
	UzKCrlSzb+K8kTWBi09DS5HLAikzbspdKOpwtdUd8VXa+JgLi4kUHq606h0ThfWYAlDiNv
	K8qnmPICDrm6xQMQ9kFmxZgKOXMUidE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797632827;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=xm8W15OY1nthlHVVIkiqI3lsdl8XTYrxCaxy9WVGqcc=;
	b=O9CZpBqVBT2mQLK7r2WTzXUvUSts8YpKqYtYOSVYVW1e74DCaZtFYqGN88nZYDeRzqtqhl
	riHHD6KMRWQUvgR0AAQ1Fkoctzq3Tg1o6sW6UbjlREis0vOFMHzYYqmZXwoQcUcEnt21PU
	5/ZbuuQk4YHKTw6qTQVp8HqDvrOuHXI=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=YjOz1CaB;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf14.hostedemail.com: domain of shakeel.butt@linux.dev designates 95.215.58.243 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=iFiFjc+JiHbm/3Ml4jA0TklfYEQ6mrf7QwNXKgTJVYU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797632825; v=1; x=1798237625;
 b=YjOz1CaB259IZTSHVOzKgU/ezbHRl183M8WfjW3VaJj7+F4lk/r/ASjdoPjl4MhCL3bH+IjM
 h6LZ5rzGqa6FUIap+boyDlTT2xLgalr5wXIUpRkG7znGETSAR3N9rkS6S8UuIn2gKfnR4h8UxLU
 D1qmOAIdrav9CntzX6YwCk9A=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 19cd62033cc98699;
	Fri, 18 Dec 2026 22:27:05 +0000
X-Mizu-Trace-ID: 19cd62033cc98699
X-Migadu-Flow: FLOW_OUT
Date: Fri, 18 Dec 2026 14:27:00 -0800
From: Shakeel Butt <shakeel.butt@linux.dev>
To: Viacheslav Dubeyko <vdubeyko@coreweave.com>
Cc: cgroups@vger.kernel.org, linux-mm@kvack.org, 
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org, slava@dubeyko.com, 
	sdimitropoulos@coreweave.com, bly@coreweave.com, Johannes Weiner <hannes@cmpxchg.org>, 
	Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Muchun Song <muchun.song@linux.dev>, Andrew Morton <akpm@linux-foundation.org>, 
	"Matthew Wilcox (Oracle)" <willy@infradead.org>, Jan Kara <jack@suse.cz>, Kendall Clark <k@pentad.ai>
Subject: Re: [PATCH] mm/page-writeback: flush memcg stats before throttling
 on them
Message-ID: <ayWy1VwicI2CWpl_@linux.dev>
References: <20261218220842.97513-1-vdubeyko@coreweave.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261218220842.97513-1-vdubeyko@coreweave.com>
X-Stat-Signature: 91apxrxyns7i4rpscq3w9p6p6y4qaion
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 67CA4100013
X-HE-Tag: 1797632827-639173
X-HE-Meta: U2FsdGVkX19zpLXBqGdV2CK81IMh3FSyvEDeYTKtPv3ukDWDbLKeO91M0HsMSrb9rq1bJ68MSgKJoWBxx/ra/Oeqz/pT7WN5xaZPZgMEs8JUCtN4qh67e7yJXCRKBX0qfNt4WWeSJg6C4yv/9HGUt/2Zbwxbd1ldhtEMzCZvkVUPqObNT6Yyj1lIfnhwGvF1l0P8Vh5u1Fr+Thlzvm2jKwWHdP3znW5enRJFJJilFHA5lEw24WtCOtqCwJwQzkHafjzKVCpuAanhqE1LLU0riBcR88gMguxw0k+V2gxdu08AQoHCtXUSE6qOipcmjgX+ilEGFb02WGnApEPFphLu76x2ZlQ+6QWHU2aSQs//ExlGAvAac3XxG/QqguuMJydeP+wpW7uDSysyxTdVUYTkPtoKtlUq+htr8N2zzfcAp+1F05xFRzIF5aO/PFUF2GV/xYaiqOvvVsFiFI69C+wTQDmLrdslKNIDenk1UL4PLTq2+spBIl0tYyfw5EBOcTIEJif/W7adJRv2VQC3tFiGCYXRtxsFZ58QwqmbmjDlSKrf5APkQCWDY1xKf8AaFc02rtc5UgLuiD1P2mv3epxQuN8kboXurO34gt8HyaF73TOqiFz3y6JJMR9swGECoD6e34c+SjEiGd8TrpdGNGqp7j8SQFIQUjTETqVuvm8VC8JPnGHUAfGp5iBskXbQ966XM+GEKpyFHp2Lny1itEtPv9l3qS2A2JA3IZWhhvw1+aHEHqeBfj0ZrTyHmRtzWDz++97uJOcMfOrOBSNfXjRbXjK4j39SRDyfaR9JeJiRcC2CN0Rd/kfxqLFXDm+QVfWl1Yx94+1hVGs8JbR9tQxD5Eacu/q0ZIkLlhaiEDyvCZ8tl2h7im+jjUjnGVvZwXaY9u1rZjtpSLGMx29iRVVZM4HT9uwzuzYpV/gwZuJbJdktek1JpKG91T/ftwpLiOy/dfjLSJzboXpvmFPMUEz
 x/DNc+V0
 /XtT+yiWdB9uEsJs3wHV7X+LDlF7h0XrEM91qtODUyQmZAV3+NYmtJxBM/cT7q/ESkUBdls7LY3N7xMN14U8ZgQ7Ke5x9kmqP/bZfWpdmAkY4gTj2rNXMwnJs7EzW07U3juIoPNwh3C2ENNZGRx6Fcdsu9XS90RhoiY+WEBQRSYr/q3Ko7unTfZv32vBeDduepN0Zklgcqy/Totx/L8WN3BrQS7tD+GUBiJ8lDRc2zpHmPf0vTZzdIEhWxRzP6kxbsYjhPZG5sb5NG34X3pMNjQ+a1Pqhv+XsYmtdqNRAWZxwGN8rViQGlu6uUUdZ5fosUe9QYzRRWyJ35t9G4uifcZSV7yK61Opn29czuSsjOyIqpNNbGdH9eeMJLX1uM1Zhfa+14kZx3GNh0sbXCx1yyap80KPemJnC4iIj2PGtzGqAaXhPC6a/yh3ug2npuz8WP2NmxFj5ePiV1u2Z4sh3QAIjODENuuNZhsCQTQCNOox0MeYLd5JeyGvyTwhJ1SXwVUv0pH+NsmQ2CkX7+ObMpqSSfsezMpF1lMB1DkbUxed6rdHSCry+XhTeW/dvMYEUo6SDNysu+hMqxYaXmv7MAjQN3t55Xv6bmO9RQOVE2ONKolVIdSaNKHc7dCcDSn6kaAhGGO46pYsvXqoOoj/AduNVC/rArndK/WjFdSH6hQ66dI51gHxzaPQLXDBXZANm3RDK+QsKKoKAlSsGD1j8RlGqk5kZFYLiRRoOYhwFuffCDJxhHI6lDAKvzrrhnxA27Tr/GcBJGjp3KizEBKcQQt7KFTXWOHpY56aHbHq19fi1GKY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

+Kendall

On Fri, Dec 18, 2026 at 02:08:42PM -0800, Viacheslav Dubeyko wrote:
> Since commit d9b3ce8769e3 ("mm: writeback: ratelimit stat flush from
> mem_cgroup_wb_stats"), balance_dirty_pages() sees a memcg's dirty and
> writeback counts as of the last periodic rstat flush:
> mem_cgroup_flush_stats_ratelimited() flushes only when the flusher,
> which runs every two seconds, is a full period late. That commit
> accepted that "the dirty throttling might be decided on stale memcg
> stats".
> 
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

This makes more sense then to always flush.

> 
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

Kendall, can you please test this patch.

The patch looks good to me.

Acked-by: Shakeel Butt <shakeel.butt@linux.dev>

