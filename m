Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4739B606A32D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 21:43:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=DbHlQUPr
Received: by kanga.kvack.org (Postfix)
	id 985956B05B8; Tue,  8 Dec 2026 16:43:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 936296B05BA; Tue,  8 Dec 2026 16:43:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7FCD76B05BB; Tue,  8 Dec 2026 16:43:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 4E1766B05B8
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 16:43:35 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id C73F540214
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 21:43:34 +0000 (UTC)
X-FDA: 85522142748.11.4E35155
Received: from mta1.migadu.com (out-205.mta1.migadu.com [95.215.58.205])
	by imf17.hostedemail.com (Postfix) with ESMTP id C63DE4000B
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 21:43:32 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=DbHlQUPr;
	spf=pass (imf17.hostedemail.com: domain of shakeel.butt@linux.dev designates 95.215.58.205 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796766213;
	b=cA37bvg7OUt5gEYyOYGg8TJfClRs9GZvjJrp+sLWGCItBaUUWPJK/uGy7G9/ALqU+0nw+h
	62sIia3GHxCRllXiDTxq0w/a0BqYkf6xFPIZyzZWNqY4QwjPiCcabOiZFz2zAVLIcEojSR
	TMEZTiv85yIjC4bQHc8XkXbcPNxE+fA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796766213;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=30ee55VJLSNMfs1cZ8X6PRTFBHIdbPXsofAuOiycLOM=;
	b=xikKNBBCQgIn3ltZ0S5eurDkCXt9VIdwA2lxPC4ywKTqS8tU+UyXwsHuZoWQ9FBoWVwj9M
	IVb600/m3Cg4So4xSDOYbYwRR5r64nUMI3xsvsliadxnqSmvpm4lpvE5/Q6puDmyaTLgrl
	zymcmPkrIRexksNNcRGwYm8D/UjE+Bc=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=DbHlQUPr;
	spf=pass (imf17.hostedemail.com: domain of shakeel.butt@linux.dev designates 95.215.58.205 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=EWwZ/YrEg6DooP8R1za+SSYhv4xzzihiqWRNF574S14=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796766211; v=1; x=1797371011;
 b=DbHlQUPr2p+WesPqeunA4yV0/tf01PhGoaBSXpMn/+q54xpDiKfUpMT9h0j2uzT4QRCfbw6h
 WcqCdPfnmOvHBDZb0FZQ/sFOfbtWtGP4zD053U9AJs7UPaVE3o6PefDHEVYVpXmf0RKQe6QtUM2
 fJsFT1wN7TjWweuVm4SnAdG4=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 39c9c5e70c31326f;
	Tue, 08 Dec 2026 21:43:31 +0000
X-Mizu-Trace-ID: 39c9c5e70c31326f
X-Migadu-Flow: FLOW_OUT
Date: Tue, 8 Dec 2026 13:43:29 -0800
From: Shakeel Butt <shakeel.butt@linux.dev>
To: Tejun Heo <tj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Koutny <mkoutny@suse.com>, 
	Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Christian Brauner <brauner@kernel.org>, Oleg Nesterov <oleg@redhat.com>, 
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Suren Baghdasaryan <surenb@google.com>, 
	"T . J . Mercier" <tjmercier@google.com>, Usama Arif <usama.arif@linux.dev>, 
	Meta kernel team <kernel-team@meta.com>, cgroups@vger.kernel.org, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 11/12] cgroup: don't hold cgroup_mutex for cgroup.kill
Message-ID: <axh5roIsqZNBvXkO@linux.dev>
References: <20261204184041.1489976-1-shakeel.butt@linux.dev>
 <20261204184041.1489976-12-shakeel.butt@linux.dev>
 <9b1c11ee7065e9ad9d8b66fbad4019e9@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <9b1c11ee7065e9ad9d8b66fbad4019e9@kernel.org>
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: C63DE4000B
X-Rspam-User:
X-Stat-Signature: znk5o4dbem1a1g9pbupmk13s6jtjnyig
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796766212-253600
X-HE-Meta: U2FsdGVkX1/LiIfan2cajRv+M7dKiVL0EjQnH5bLTVjRx7GMQqkTsJwUI85nSzBX5WCIbB1NWbnR5h44dCDVqfwK3mtGijIMI9h2X9n/WLgAxFXSi8EuYEnoeTwf5HHglT+r96QP0un65ddJwR3UkJRrfYKDbrDbLSFfC5eNOTlZVpjj9UkqBM0QLjfQw5Lf2XQ+RW7ZKOySbcpOO07WhxzQvEn0XCprViR7R+rPM3p4pZnf0Y4umgyFhkDvYx35Xc3nlN0wiLPcm4AoEnTMhNmBhEM/csoll6xjjjOQ/LR30KE21lZ32ZRx7CyKPcfbnEaY8rRL6cQDnR+c8BmQLmOW9ClKu9FI3k+b8/Uv0GPQ13xBawMG0nD+j42ag981f8kTSynvUhtJkE49TMetGpRlqIM8Zoa89u+ZpIFmJzgPKhS8gZH4OLDDdshLd8DcPYzcHNc5L65t6EJ2b2mFojvbcRDiyPhT7Az7ygMx8IAGZ6NcFXWIMzEqpimtNnz3ZoYH7SBfn4K3apcNjbJ5n2sSQuoitZsxxk1BNlEJ+YtmtPUFgpDwCdHjWw6YaGnwVrX3bw+2AI0NkZx6OjOoORUtmdB51EtUGJbJkkpVyZkmar4wL1dGw19heuf4MiEoXFyJEcnJFJKow98E7HJQx/SMK/Bp1bm7oCxCIspFiyrGJYxbsLVGYd6J39/EVZoFvwQbH0NcKV4SmdfWC7YboJgU4p2asC2BWS75oRdC4N2s1SDBZtef02mByZYZx9XbY26gCPRt1NRm9n9tjbKnohPBhAU9GPtgdmoyOH/ThNWFIXPq3fH0fnT3JzVUC4qdIAhYszgVPZMwyeHb68g1MN4RxBHouqeDs2jzbNP4LDBQdXZZDc5hqWSFQ21CElDOxcD8wZWEZdjb0GED76Jminwr/TsOfShK2cHMeFp6lC/J4c5eXzrduO7Ucuy2B1AUV97YcmdIV2JnVI0MnQM
 w7qcLDeF
 T9MckiwslQptspzIYO2EoFrqqrIp+kfHgKr0dV8y5P+AlJRcMS/wVDqogkRnR1FCMMoFiQkQVdNghS/PFD8LN6j/ihQSq9J4VBfm2Dr9E7sUWg6gTYEzeyMr6PfvsHjMFg6a4MrALp1qud5YE4C46NRPjtk6HsAQ71z8VQAP5idGCA12+f/hpLusyLe9rIc6lbs6uoK1AxAC3InY9ia1CI/aWd6YGuChPb6nY9CZt9Nv/7Tu4U+AzoXtN6NZteHZPSDmyyoFEjjIpjz5W/xI7y9gYFD0DK9XKgZbx1K+Vt1hFlfKtDZytkfKKUHOCSf/UDSoBHgAvA3UmuXy7hmYkP5r94xu2x5OUrBFD5dyFUm6pySGwGxWBxiMIqR+vjQPran1UvjVyaFMVBWwSl+lNkecyXppAtMVONWaVZMxXugLzFgXBqldogyMvG1txhSUvzX+bPDfNYiu9HpN80NuwUmjirRnYV+mMrsGVf+ImZs2po4PPBwcW8tXqBQgyifGGYXV7DuJZmokbF7QhgO3BbgSJCQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


Thanks a lot Tejun for really awesome suggestions. One point below:

On Tue, Dec 08, 2026 at 08:14:03AM -1000, Tejun Heo wrote:
> Hello,
> 
> On Fri, Dec 04, 2026 at 10:40:40AM -0800, Shakeel Butt wrote:
> > cgroup_mutex kept the cgroup and its subtree stable, and blocked
> > migrations, CLONE_INTO_CGROUP forks and switches to threaded during the
> > kill. Replace it:
> 
> I don't think we need to replace most of these. They were extra semantics
> that we got out of holding cgroup_mutex. The only guarantee we need is that
> every task which is in the subtree at the time of the kill gets killed.
> When a task moving into or out of the subtree, whether through migration
> or CLONE_INTO_CGROUP, races a kill, the order between the two can't be
> strictly defined and either outcome is fine.
> 
> The same goes for a switch to threaded during a kill. A thread which joins
> the cgroup afterwards is a task moving into the subtree, and it's fine if
> its process gets killed. Refusing cgroup.kill on a cgroup which is already
> threaded or below one is enough.
> 
> So, the races that need covering are forks and migrations within the
> subtree. For migrations, can't we do something similar to what we do for
> forks: detect any migration within the subtree and walk again if there was
> one? Migration is a cold path after all. Something like:
> 
> 	/*
> 	 * In struct cgroup. Changes whenever a task moves between two
> 	 * css_sets which are both in the subtree.
> 	 */
> 	seqcount_spinlock_t subtree_migrate_seq;
> 
> 	/*
> 	 * In cgroup_migrate_execute() and, for CLONE_INTO_CGROUP,
> 	 * cgroup_post_fork(), under css_set_lock.
> 	 */
> 	for (i = 1; i <= min(src->level, dst->level); i++) {
> 		if (src->ancestors[i] != dst->ancestors[i])
> 			break;
> 		write_seqcount_invalidate(&src->ancestors[i]->subtree_migrate_seq);
> 	}
> 
> 	/* cgroup_kill() */
> 	do {
> 		seq = read_seqcount_begin(&cgrp->subtree_migrate_seq);
> 		/* walk the subtree */
> 	} while (read_seqcount_retry(&cgrp->subtree_migrate_seq, seq));
> 
> All the signals then come from the writer, so cgroup_kills, the writer pid
> and the forced SIGKILL decisions wouldn't be needed, and neither would the
> EBUSY on the switch to threaded and CGRP_THREADED.
> 
> For forks, kill_seq had a single writer because of cgroup_mutex. Maybe add
> a per-cgroup mutex which __cgroup_kill() holds while walking the cgroup's
> tasks? Then, kill_seq can be the seqcount from the 02/12 thread and
> nr_killing isn't needed.

I want to avoid any mutex in this code path as I plan to expose this to BPF
based oom-killer. I will see what I can do here.

> 
> AFAICS, cgroup_post_fork() then only needs to test the kill_seq of the
> parent's cgroup, for CLONE_INTO_CGROUP too. If the parent's cgroup was
> walked before the fork sampled kill_seq, the fork fails on the pending
> SIGKILL. If it's walked between the sample and the child being linked,
> kill_seq changes. If it's walked after that, the kill is still running and
> sees the link in subtree_migrate_seq. That would take out subtree_kill_seq
> and nr_subtree_kills too.
> 
> Thanks.
> 
> --
> tejun

