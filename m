Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BB403606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 18:14:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J9UNvg46
Received: by kanga.kvack.org (Postfix)
	id 90E9B6B05BA; Tue,  8 Dec 2026 13:14:07 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8BF856B05BB; Tue,  8 Dec 2026 13:14:07 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7FD306B05BC; Tue,  8 Dec 2026 13:14:07 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 63CEA6B05BA
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 13:14:07 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 07C1412019F
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 18:14:07 +0000 (UTC)
X-FDA: 85521614934.06.B52EFA3
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf11.hostedemail.com (Postfix) with ESMTP id 55EE440009
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 18:14:05 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=J9UNvg46;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf11.hostedemail.com: domain of tj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=tj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796753645;
	b=teU8V5GH6ottX9Zk0G7TVB1+4xXgerdY249hEcCZQ68lpRWKaJHp8mZ5uggbtHuv+TbH7E
	tXiyEDE1E0d0tDnKB9jqL8gp2l36O4LqZufNqu/wX870J7WlGACLwAqxaCG+xwhfeT5UeJ
	TkXY09+Sf/Sak32Ve7raxXuKo4SQFsE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796753645;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=uDDPoSwWpTaZqNn24gH2ckJNjdb+BjWF6hzjQVry7iY=;
	b=SqxHpKAqZCbMRGz+t3xgMk8XL+KDF4kZ90cwwncpzrp7+tY+kMk1qkuK8pMylrExbFJSMd
	ymOX0ub/s01Oqa0lhOVS6QD6uZP74A3bJSPl+koShLmF5T2XVe88Eo0ITFSHmx2z1L2FVK
	ARImm5MqgcS1OT3olPCnY1l9hv0tZtU=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=J9UNvg46;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf11.hostedemail.com: domain of tj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=tj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D828E609E8;
	Tue,  8 Dec 2026 18:14:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 66E181F0092B;
	Tue,  8 Dec 2026 18:14:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796753644;
	bh=uDDPoSwWpTaZqNn24gH2ckJNjdb+BjWF6hzjQVry7iY=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=J9UNvg46gKFHEDxPL+874j8ufSnlQv00pepeqHQs5w6fSMiQSFxiHd5zyI8D8p2tn
	 Liw1JXL5skZnnhhnSRBFGXZmsiC3DN0W0aY6hUWGLJKvn+ppgCv6M9rV0ijGa1vFeI
	 vTmV+zVzeXA4mH+mw52mDC/l4UjexZlgTcTIo/JghtSNMMmIYKeJ5IVyuooUB1DEhN
	 MbfJlUGloXnPHdpi2zHTOJoGjMb7cGVv51yK5t8jVQi0wPJ/lJpezBHM4dO4trEgxA
	 g9xYecj2lVxnDabAHlAaua5BB6PfypHRsaKfoaSeCjiNYxDP98wWzTB6EdMRj+woc0
	 KVk8xQV8UsmGg==
Date: Tue, 08 Dec 2026 08:14:03 -1000
Message-ID: <9b1c11ee7065e9ad9d8b66fbad4019e9@kernel.org>
From: Tejun Heo <tj@kernel.org>
To: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>, Johannes Weiner <hannes@cmpxchg.org>, Michal Koutny <mkoutny@suse.com>, Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, Christian Brauner <brauner@kernel.org>, Oleg Nesterov <oleg@redhat.com>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Suren Baghdasaryan <surenb@google.com>, "T . J . Mercier" <tjmercier@google.com>, Usama Arif <usama.arif@linux.dev>, Meta kernel team <kernel-team@meta.com>, cgroups@vger.kernel.org, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 11/12] cgroup: don't hold cgroup_mutex for cgroup.kill
In-Reply-To: <20261204184041.1489976-12-shakeel.butt@linux.dev>
References: <20261204184041.1489976-1-shakeel.butt@linux.dev> <20261204184041.1489976-12-shakeel.butt@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
X-Rspamd-Queue-Id: 55EE440009
X-Stat-Signature: d8t8mgp1j7f8qi7yek9ie7f8oiyc7w4u
X-Rspam-User:
X-Spam-Status: No, score=-6.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796753645-600445
X-HE-Meta: U2FsdGVkX1/vnV7mBm/N8QWjkV9N6J/72ZtBSJyunbcDpkULnJrjDJc7j9rQ3ldgghVeUo5dWlipyCvmfHZTxo14+oxxuTCXCrCQDItxbfV4wjWprTsnlLoJUXqEhkYzLFc8ssHY9h+CZlN5csYdEqv4qj0w6FsNdrlsjrbZPibViYXmaWMOpoxyvo2xIwtij3j5hRqZ0l8fOf13lAI+fdU4bXHgjmcFjFkS6EoJ5RVg+46SjBcPFXW56wEJcXO8Z1ZxHV8V9xiDN1qtBr1/GPi+rzlp3y32ksdsluUhDYStagS0Sz0hMEBGgZiWEWZP8I980Dw/gYgDciGFiSZN7dODCRhxR9rw0rYoiUfU/yA0G0GSDAdv+6dfVdIgyF3NZHEK9Sjvv/GOI0YcG9h8XGv30Ja5jh7YwmZ949t7RyTOtnwPZgzUqxdG8iWMHijd5JOWiNbK3SBqucLAWgJz5bJV0mMo3IIC39b+DeIflcTSq0yTjfbAif8rg7Srrw+BbuJxIzlKZzGKvPGgYpQvp2fVo6nJxo7HWMlHGuasCHCzeDpDvCgexntW8jNWbwWvvGh1CzwTIFNnPLS5Ve6MxkQctJVHYDmOXDYubdhqXOn6Cb/+7OhuY/0dJ3AYePyiAXvBaiy6KES0jRGBZ7/UaMp/J+DqqGCny4vYxImB5A7v6NbKQGUnCoDNURUFRkQLy91ePoW4XT+QPKnWFNwwsEricq5Li4rzSXrj5zuao8KaPNObVUcdOrwtNH/7Q+Vz92MLD5rhyxXqQSKXfWe+eFUDCVZKrDyGsPpGIIW/3mP2YYjh51MIF5o8xXbqHs/EO0pT+fE4E2+tsLClSLCElUlYgRWg2G/WzkfvdujWQ7QC9ENqv8t9F62NAlGZTt6coHdqm16Baoa1PUuTYatIMBQsbCYkLwMI/gKzEAFY030D4lMGlN5WeJ/YIIEQWHC5263LfWwhEZ15tgCKDsv
 5S29kg3m
 fJlGKkfa+RA6KeMkGSAh2Rs1Fdk90WTPUwv74mewHwl+5gKlFoCtNtxEG2pd9Vdgn32oanRQk0LuhRAvqpEh3mvPlPst7J0DoWNIzi6RQPECMhGKHHcMcaq8Qs9ErunA1m2mkvEXjZ0du3QR96BynRSufkFLFEO+rOQV6zi0e/z9wN0HxXXEocAAEj8s2ExInThugYOFBsoQH6Tbfn9yatzJvB29PcXnJ3jHadboxYgOfsQOyrz46WaZ9S8s6TY4lhLqs4qs4DalX1UsPM9U0jD+p4alzmrwQJEeaFsD9MjxfQyA7AXztO1oAIe5RrstJ5b8O+F1gPoZ1Br4C56ZW2FmOUsATBI/dvc/fFzxitgxhVr/lewUgA7BiXrbAiDnhHWEMVjY9BJJlmSL5hkU1c0LuHFUs1oBHPJlg/UZAuYCMY1mv5n3544Y7byd0NHhGPncTGfPHZgYeGR3C4bYCCMgwH1wVUwP6lFRKsx9ZuH5vZa76Hijn29gnDlRYs5KlKnh2jV5HqE1pc1QmlBZVR5gzpw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

On Fri, Dec 04, 2026 at 10:40:40AM -0800, Shakeel Butt wrote:
> cgroup_mutex kept the cgroup and its subtree stable, and blocked
> migrations, CLONE_INTO_CGROUP forks and switches to threaded during the
> kill. Replace it:

I don't think we need to replace most of these. They were extra semantics
that we got out of holding cgroup_mutex. The only guarantee we need is that
every task which is in the subtree at the time of the kill gets killed.
When a task moving into or out of the subtree, whether through migration
or CLONE_INTO_CGROUP, races a kill, the order between the two can't be
strictly defined and either outcome is fine.

The same goes for a switch to threaded during a kill. A thread which joins
the cgroup afterwards is a task moving into the subtree, and it's fine if
its process gets killed. Refusing cgroup.kill on a cgroup which is already
threaded or below one is enough.

So, the races that need covering are forks and migrations within the
subtree. For migrations, can't we do something similar to what we do for
forks: detect any migration within the subtree and walk again if there was
one? Migration is a cold path after all. Something like:

	/*
	 * In struct cgroup. Changes whenever a task moves between two
	 * css_sets which are both in the subtree.
	 */
	seqcount_spinlock_t subtree_migrate_seq;

	/*
	 * In cgroup_migrate_execute() and, for CLONE_INTO_CGROUP,
	 * cgroup_post_fork(), under css_set_lock.
	 */
	for (i = 1; i <= min(src->level, dst->level); i++) {
		if (src->ancestors[i] != dst->ancestors[i])
			break;
		write_seqcount_invalidate(&src->ancestors[i]->subtree_migrate_seq);
	}

	/* cgroup_kill() */
	do {
		seq = read_seqcount_begin(&cgrp->subtree_migrate_seq);
		/* walk the subtree */
	} while (read_seqcount_retry(&cgrp->subtree_migrate_seq, seq));

All the signals then come from the writer, so cgroup_kills, the writer pid
and the forced SIGKILL decisions wouldn't be needed, and neither would the
EBUSY on the switch to threaded and CGRP_THREADED.

For forks, kill_seq had a single writer because of cgroup_mutex. Maybe add
a per-cgroup mutex which __cgroup_kill() holds while walking the cgroup's
tasks? Then, kill_seq can be the seqcount from the 02/12 thread and
nr_killing isn't needed.

AFAICS, cgroup_post_fork() then only needs to test the kill_seq of the
parent's cgroup, for CLONE_INTO_CGROUP too. If the parent's cgroup was
walked before the fork sampled kill_seq, the fork fails on the pending
SIGKILL. If it's walked between the sample and the child being linked,
kill_seq changes. If it's walked after that, the kill is still running and
sees the link in subtree_migrate_seq. That would take out subtree_kill_seq
and nr_subtree_kills too.

Thanks.

--
tejun

