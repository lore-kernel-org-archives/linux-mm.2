Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B1B56606A31A
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 21:21:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=tpKYe1Wf
Received: by kanga.kvack.org (Postfix)
	id D81E96B05B0; Mon, 30 Nov 2026 16:21:14 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D59AC6B05B1; Mon, 30 Nov 2026 16:21:14 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C6F756B05B3; Mon, 30 Nov 2026 16:21:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id AE7F76B05B0
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 16:21:14 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 3B8F61A0B61
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 21:21:14 +0000 (UTC)
X-FDA: 85493056068.13.66E052C
Received: from mta1.migadu.com (out-206.mta1.migadu.com [95.215.58.206])
	by imf28.hostedemail.com (Postfix) with ESMTP id CF916C0009
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 21:21:11 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=tpKYe1Wf;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf28.hostedemail.com: domain of shakeel.butt@linux.dev designates 95.215.58.206 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796073672;
	b=rr/Iga3heeT2r9AT3hI6Avz68dvBXktsuYB+q2jO3cp+s4ubC/sypqebcrgKsL1AOFezOu
	1CoXo3aj93TGY2CNnEE7SUkvNxtcUsrzoi9mnCocEZ8V5wGy5oFasJAFmeLI/SLD+2ycns
	UqCIpAcBzbjOwC1q3ZCEzmo5Va+tPEQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796073672;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=zvX2XaqDj+OzqL/7VhVoeuON7ye9RW3RArnB5rmWagg=;
	b=N8rT72TG1UjeLlwDMn12ttitB+QWmnjTk8Gl/bzP9lfKgO/pMSpFLfC91s0a/zAuVSH372
	yQe0WrEbMihONfyAdirGC7d18LNhIcvT2s1sRWeCWg0r4/rT7l0Qo67AsyvXSEO1/dFeDC
	/GJFxGghz/Z6vPvpSGh7J2SjXIMfvE0=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=tpKYe1Wf;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf28.hostedemail.com: domain of shakeel.butt@linux.dev designates 95.215.58.206 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=Fe1EQ0ys6EfbBo6b4hJ/qucjYuDsiGele/zxQIny1kQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796073670; v=1; x=1796678470;
 b=tpKYe1WflZ9q2iYoAG9T6roCJenXV+ROqma5H3xUZHW5G2nYpK+kXKctC3Ni0KILzS6nxl9i
 UQ1FpwWyttHPBKeUVqWxRnGN0t2CvtphL5UfggscD8sv0sJOidO76p/6qvsqonAwdU4tzXsB4bg
 cHDLA7dFegZ8gaw3J4LI3jTs=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 8aa683d52de08d13;
	Mon, 30 Nov 2026 21:21:09 +0000
X-Mizu-Trace-ID: 8aa683d52de08d13
X-Migadu-Flow: FLOW_OUT
Date: Mon, 30 Nov 2026 13:21:04 -0800
From: Shakeel Butt <shakeel.butt@linux.dev>
To: sashiko-reviews@lists.linux.dev
Cc: Tejun Heo <tj@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Koutny <mkoutny@suse.com>, 
	Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Christian Brauner <brauner@kernel.org>, Oleg Nesterov <oleg@redhat.com>, 
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Suren Baghdasaryan <surenb@google.com>, 
	"T . J . Mercier" <tjmercier@google.com>, Usama Arif <usama.arif@linux.dev>, 
	Meta kernel team <kernel-team@meta.com>, linux-mm@kvack.org
Subject: Re: [PATCH 8/9] cgroup: don't hold cgroup_mutex for cgroup.kill
Message-ID: <aw3nKu6wCJqmNZiG@linux.dev>
References: <20261129183524.1052436-1-shakeel.butt@linux.dev>
 <20261129183524.1052436-9-shakeel.butt@linux.dev>
 <sashiko-outbox-241838@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-241838@kernel.org>
X-Stat-Signature: dre66xt4kghm7osdmwid6asnf7syp96s
X-Rspamd-Queue-Id: CF916C0009
X-Rspamd-Server: rspam02
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796073671-190845
X-HE-Meta: U2FsdGVkX1/CaBfB2V4TM6QtmewIv3Bihbxvu6QdYffBIfvxoDcdjgcWzea0pM9uIi7Y4zOYdY3yh+uxL2+Nx2en/eVgWFh6J8LJnmvCVD7d/M3R0ssfeAgLYTEJF3vuON7zqRcPKOkf8bIdPOIDgoOLg/grdM/m8y1NTQlIXKfcYpl9qWF1ZD4xeTjBiCsfD0PawGItPp8sm83WHuuNW0ypGyC+6jVpfnXSWD5CJWB6AZb3wyV19YWOgv9M8gvD2N6Cye+fOfF0DNwAg1kBA2s0aVJvHK4nHP6eKhUHFjm+Hso1l08bCcldZ4HXuID7kDWpyaPaJUcgY0w4QK4brAsoR3L0OefoRkcsWueE92J9EqmXdY80Jx5+loxjKSAcuXSXQWH1dz8KufwpxxmmGABnxS4FFbPV+R5m83zudWsotGH4A9E0UGsNIeNBl+2by86auxy/Ghzzj7c1Cn0Hb87N/6mBWm9P7vx9WHETUxDaKYMDRqdKLTNG5ah3gqnH9kuE+TNYxF+9WeGU1LCb6apB9uAWFK9/Z0GZqKBEeSFTTVmuFypBNDi2qrhzNPTQXPftmFb2vjmuJ7r5iCWM+8yGZS0gtO1iFiCtDUTfld5+MRNfAF2QAowo4b+MfNelmWm3DwEJJqVrw8iCOXzcJVJLYd9mRSKfqI/DFSmXgXkGDnq7mHuZWSP1bOdQ3bxQ4Is9rAVyaCXs2TkPWb5Rjrff+QFYXIEqp/3Hty7duz0hzJ5LvJd0SZ+BaEFmvnxotWewF7nvYJytggoNZCs7l64VYcTHaauBu8s1FGE8fi0HjT6J8UoK967XF9Ow9f5PfTfE4uFxDqJ/A/2Qo+EDlya/c1T7opP4n/g1Mh/YXES8o2anlv0T6QAlyVmdsl7BEREIQWr4mZQ5FfEviNlkP/YQY4YzOyi3Nk4SGuCRaLM4pJT5V3IAeQYHi1mt6RYM4m+KhQCsc7LK2Cai5tL
 635nw6Zl
 6rvJi4BXV5rCxYA1amIRsMNtBFiUjJXFb/HWypHdtCLulZvCJhbtENv1fUnB9rPo+XPEh+LKQj2/qOPmrMEOoLHaFyvaJ19jip4ZL9rzd5Ut1h4vN7e5LAm3nU3ecBrJepJKn/FQtxB785uyxUEq0DfX/WlUQtYfGysrCGYIpQpO6AOuHZzjPKKvHQcKBkTsw4TUNckrbuDeH/8FOsvpuRC55hDpUj8m2qKwo5uS0k1qXOVIr1CD0m8CGhJLN3jCQq8ZvCcytXoacPs6pLCEkmiNq+8mlVL8RXt1vLQlrRytxmFIUfIekH2ZFTdoU2HeTIkHKSW7AUQNjgNy2eXg0v+qODV3ftM5bwKDeJGks7wvcdBek+58whWGthuAJw+2APXLw2OS5zsTgU68e9li85RQZlp1DnbwZvCENmWlPOFBHr0auWkbuWrYWjXDcLTWnl0r5C7UwhCQG5Ju9/0nSJk14rWiAHlr15M+roSq/JQABwgDmSYzr18qD654BdTxySoRRntRlt3R33wLzy0ywaoKUmFB7mq5ucUpENEnjy+lc8DE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 06:36:20PM +0000, sashiko-bot@kernel.org wrote:
[...]
> Can a task in a subtree being killed escape SIGKILL if its migration
> fails before this commit point?
> 

Yes, Tejun reported the same issue. The bug is in css_task_iter and has
been there since commit 5ee01f1a7343 ("cgroup: fix race between task
migration and iteration"), so v2 fixes it in a separate patch.

[...]
> Does checking only cgrp->nr_subtree_kills miss kills running on an
> ancestor or a descendant of cgrp?
> 
> cgroup_kill() increments nr_subtree_kills only on the top cgroup of the
> kill.  If an ancestor of cgrp is being killed, cgrp->nr_subtree_kills is
> 0, so cgroup_enable_threaded(cgrp) succeeds instead of returning -EBUSY
> while the ancestor's kill walks cgrp.
> 

This case is fine. cgrp joins the domain of its parent, which is inside
the ancestor's tree, so any thread that can join cgrp belongs to a
process that is entirely inside the tree being killed. This needs the
ancestor to be a valid domain, which v2 makes sure of (see below).

> Conversely, in a hierarchy root -> A -> B -> C where B is a thread root
> (B->dom_cgrp == B, CGRP_THREADED clear) and C is threaded (C->dom_cgrp
> == B), a kill on B sets B->nr_subtree_kills = 1 while
> A->nr_subtree_kills is 0.  If A, B, and C are empty,
> cgroup_enable_threaded(A) passes this check and updates dsct->dom_cgrp
> for all threaded descendants of A, moving C->dom_cgrp from B to root.  A
> thread of a process in root can then join C via cgroup.threads and have
> its whole outside process killed by the ongoing kill of B.

Yes, this one is real and reproducable. v2 went out before this
review and still has it. In v3, a switch to threaded will fail with EBUSY
while the cgroup, or any cgroup below it, is being killed.

It also showed a related bug in mainline. After A switches, B is "domain
invalid", but C can still take threads of outside processes, and
cgroup.kill of B kills those processes. v3 will add a separate fix that
refuses cgroup.kill below a threaded cgroup.

I will wait for sashiko review for v2 before sending out the v3 (and maybe
couple of days). 


