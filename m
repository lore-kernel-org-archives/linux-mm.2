Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0A5DD606A31A
	for <linux-mm@archiver.kernel.org>; Sun, 27 Dec 2026 02:32:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T9f+0HLG
Received: by kanga.kvack.org (Postfix)
	id EAACF6B05B2; Sat, 26 Dec 2026 21:32:31 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E61186B05B3; Sat, 26 Dec 2026 21:32:31 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D71B86B05B4; Sat, 26 Dec 2026 21:32:31 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 9E85F6B05B2
	for <linux-mm@kvack.org>; Sat, 26 Dec 2026 21:32:31 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 09ABB1203BC
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 02:32:31 +0000 (UTC)
X-FDA: 85588189302.29.5060ED3
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf06.hostedemail.com (Postfix) with ESMTP id 572B0180006
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 02:32:29 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=T9f+0HLG;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf06.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798338749;
	b=fSsfuFPMFW46a9eUvt+zGW6lD5z5VA70EjS4fKChbmJlgp0C038Ubocx8y9U2Er6kwWs5H
	R+wLM394Ug70OJ1wFT2v4rEMDa9mQAsLaIlajv6zVgHuK8kdRm0kZmurEgn/HwpOeL/nEk
	pwbJsQRBI66exaA/ysxWVPkBZPt7Lhs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798338749;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=6C82xoNpBfGP90rw4oE0N2WCPOqKy0w7VIRZlC31n58=;
	b=zJPFY7mfvuaFqNZd3AteepmCAmvk41zkDfS2ahCIzyQawAZec9+SrAJagHdRRudWXEwUq6
	ZtsAFgN7pjxeiCRpd47Bxs9CJmm9vJmdX/9s5renAnYQiGM8naydKULT8vfVA7WJuxFdC3
	i6qAhZJorWGvpA1P3u4xMYtdddijMj0=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=T9f+0HLG;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf06.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 81D24600CF;
	Sun, 27 Dec 2026 02:32:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 653AE1F000D9;
	Sun, 27 Dec 2026 02:32:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798338748;
	bh=6C82xoNpBfGP90rw4oE0N2WCPOqKy0w7VIRZlC31n58=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=T9f+0HLGfLoM9aXq67yxzgHJN4C2iDKKxVvYoveaBi6TT9NBs3dJHZuknW1ajgppO
	 SZa2xoyOmPZczOyyENJQuqfO9QmFmIFhQfGszfO+dbKOa9IopR9egPvqjojBaP3lTe
	 Sl7V7oq+0Xgg9Eadlq4QG1eCViZzZ8oBtbcZFndZ6ixhsIZ8iFeCzQWJUe6ciEZISH
	 gHnQfZJvkvgvpt0qNrKeJUNYPMcqxGD4ZxVPJl5Xt38DeZaFj4cSdSdrOVpKVCUbgW
	 vXC4VkwsJdiXiVeTxYCVFlvQLCsgMkD5R4hQTJEged4Nm2UgowD2B9tuuzIb+tRsl2
	 1dDTAl5ZTwHDw==
Message-ID: <sashiko-outbox-289333@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH] fs: add RWF_WRITEBACK for early writeback without
 eviction
Reply-To: sashiko-reviews@lists.linux.dev
To: "Omer Oz" <farukozderim@gmail.com>, "Alexander Viro" <viro@zeniv.linux.org.uk>, "Christian
 Brauner" <brauner@kernel.org>, "Jan Kara" <jack@suse.cz>, =?utf-8?b?TWF0?=
 =?utf-8?b?dGhldyBXaWxjb3ggKE9yYWNsZSk=?= <willy@infradead.org>
Cc: OmerOz007 <44067394+OmerOz007@users.noreply.github.com>, "Jeff Layton" <jlayton@kernel.org>, "Andrew
 Morton" <akpm@linux-foundation.org>, "David Hildenbrand" <david@kernel.org>, "Liam
 R. Howlett" <liam@infradead.org>, "Vlastimil Babka" <vbabka@kernel.org>, "Mike
 Rapoport" <rppt@kernel.org>, "Michal Hocko" <mhocko@suse.com>, "Steven
 Rostedt" <rostedt@goodmis.org>, "Masami Hiramatsu" <mhiramat@kernel.org>, "Mathieu
 Desnoyers" <mathieu.desnoyers@efficios.com>, "Alejandro Colomar" <alx@kernel.org>, linux-mm@kvack.org, linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261226023008.542985-1-farukozderim@gmail.com>
References: <20261226023008.542985-1-farukozderim@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 27 Dec 2026 02:32:26 +0000
X-Rspamd-Queue-Id: 572B0180006
X-Stat-Signature: us945t76eu9q46y8hzhq1o4m4y5c4im3
X-Rspam-User:
X-Spam-Status: No, score=-17.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1798338749-168117
X-HE-Meta: U2FsdGVkX195xSxg/E+5UrI6VTF1iOovGqD9oE8k2AjMuwmzz3Iol5eIxcSwPf30gnh/17KrUk/6mZsb0aHgQSj2qv+7Mf3Ek1EbC4Ei/w18A4q8GwedJQbBHmYrIv41v9L+uG1j9KJFcuzgBk4B5SEAUqOgXhR0IByIVl8avD/z/kW8xESZJ5D52VFjJCpojAuQBFO675rNX3NcY2uG5cRuPbgAZ5Mva4rvUBZ/IGkNeiQa2yiGEoMnDHMQ7jDDF6BvoFs9wLCT8ScuxZNOCtsDe41fZTnGj0SpXoWRXdTSUQmUX7lDDrjp7exNjYeVRx554S5dURvG7wwvZWojtK1nknmWEftwr96RO/QlSJXrz/Y2LAhfBoc0/fP+U6QGjBkQT/ijqUwT2g2R146EIr5GqZhFwx9XzrHg95nPycY6tWu04GjTqAXIrAtjvyHOEyXVMObMlIaI4XNLmAc9Jy9xPXqjJn6z3pFbgmYtV0YSdoZHJHigqpfWvoia/SIFMFxwS5E/RqiTZkX+5v0GCeWtO1iA9BlZLkYy/CVSqUDggLUrDozBaFOTIMuo1s58dZRv0JlhzZlf/bHJ3BMkk1SrDG0xGF/L/Hct7M2oEou0SWHBbW+un3/E/XDCo1ptzgcXvmZj71kN546Cj7cNxl9z9aLiNx/WFgPYuqY9TAUv6ZifHEfV8Xsz8YZxyIfr4f+KUSD4k/XQggFlE00f8YB+1xxvsGowF9kslHatAnN0GlPykCAdyYElYhNj0e/a0AnDT0VZPq9jZdQVbMlouBInbQNsFVjHwxzC9ebE4gQiWp8bBMLCUGytb827Rvz0JgbwkYfJ+/PysSo5GOUweiM1oyQvkvPZ8X66BbIRhZM87QunwIEPHt9u5fZLmGXFmg0Gsmf0izx357P74dszQI9vjCGui/aQtqmaYOdkeFbeAdaq7LeEmY20Lz8AA5po53AAlXwhmEVanphpeH4
 4X/2uoC+
 ykgVDru2wiZCC8l/cwDXzG97gATelblA4dF95AUEw2FhIghRfk5Ci3LPnSojUZRRPOXVaQi/p4komR5M2dcrsUUer+rhW4q+bWMj5132XMvwgF4K4l3cU6nFHLWS8+6Cen7rgVG74CkfwYyV3Wsv3FFcEzBiqLhyzFgfHr8hO0ndOZdNZCwlCM4FW6NquurprldUaYzppRpJmh4CuhkXT3C45bO+SpUm3iYGUj9ZcRDWoGQllwb+rIM1gMmJtXyWSlwVPfaWtR+57xz733SVAF9sb/wIOjm5qzvrWqUxwnrk3M6jRfeUJFeHzw4e6rp+lJltmYWYyiWJDzbjcQFFHbCY4AloMhR/cgBFb74QNJy2cSXvkzV3qnPMdgYwN8dHrJVi+pvTLoWNdyTSElSMEZAP0rQfwNLgR/uZoq3gzCNfKesuI9mClZVOuC4oHFNNgr+2pT11G8dLyvExbPGE03qHkdyVT71zopoe2cfpdHMuLEsjfENFso5H+Sjt++S2uf5wuSYmMLo2w+MKwG+tGYnjP2lwoDqtoe+MqnIgNR8vdxWxRDXSyo1lx4S8/mOeBy+Sd2aTzN0Yitflad2JNwThora+rncmpNpDLO4PekqZmxGTgkQ/ZPPsEsnpvqJIsqMJUxlQOMnH/6eKMRKSxk/fA6Z9Mi3AF6Qxhv1yE4zFMCbDrTimuUv6N4KJKrubpECbTSw10SSPaYSI3Y1Xjm+HlGY+Cb6UT5trD8yCtSnwz5H69Fboyj/utqD2p8m9tpP6hGLN+yuiO6Q69wb8pwPr49KDrAee0m1T5NZrUdlyIp5odIoMvs4YFmCzTXoVWnGqLfwQ8xFjizTiLhicmgNnXAoivy/8CkiV/c0n1Q4lQZXbgZvQNbUKHNkn+2iVQ7rSACXn5KsZOGhUav4+kazNfsMXld6Txpu5n4ExcZXd/3m7Qc8TExPpKi5Ixc2EDznKJ2cm6pygRGzJbFN9ZK84Pe7L4
 X2fnBRgb
 5zBjyC7StaGHAItVqCmJFaBcZOCnLFCQLT4Q+zVKdwoepG+LwydJxF3SNUVLiIsKfYN7wouQ0vWJJR/NE3xThA5JEWbFmDxMknXpEGfqMWE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] fs: missing Signed-off-by trailer in commit message
- [Medium] writeback: per-wb writeback_hint_bytes misestimates
  RWF_WRITEBACK budget
- [Medium] writeback: removed test_bit fast path in
  filemap_kick_early_writeback()
- [Medium] writeback: atomic64_t writeback_hint_bytes causes wb
  cacheline contention
- [Medium] writeback: renaming WB_REASON_DONTCACHE breaks tracepoint ABI
- [Medium] fs: kiocb_set_rw_flags() wrongly gates RWF_WRITEBACK on
  FOP_DONTCACHE
--

commit 84481331132d113c099b00542b7e19d8079a17d2
Author: OmerOz007 <44067394+OmerOz007@users.noreply.github.com>

> fs: add RWF_WRITEBACK for early writeback without eviction
>
> RWF_DONTCACHE couples early writeback with dropbehind. When readers
> follow closely behind a writer, dropping newly cached folios can force
> them to reread data from disk. The alternative, sync_file_range(),
> requires a separate syscall and submits I/O in the writer's context.
>
> Add RWF_WRITEBACK to reuse the RWF_DONTCACHE flusher wakeup at buffered
> write completion without marking folios for eviction. The hint neither
> targets a specific range nor changes durability guarantees.
>
> These writes do not contribute to WB_DONTCACHE_DIRTY, so estimate their
> share of the per-wb writeback budget from the number of bytes written.
> Cap the combined budget at WB_RECLAIMABLE when adding this estimate.
>
> Link: https://lwn.net/ml/all/20260511-dontcache-v7-3-2848ddce8090@kernel.=
org/

[Severity: High]
This commit is missing a Signed-off-by trailer, which is required by the
Developer's Certificate of Origin before the patch can be applied.

> diff --git a/fs/fs-writeback.c b/fs/fs-writeback.c
> index e94a4f8943435..25a6289a412b1 100644
> --- a/fs/fs-writeback.c
> +++ b/fs/fs-writeback.c
> @@ -2545,20 +2545,30 @@ static long wb_check_start_all(struct bdi_writeba=
ck *wb)
>  	return nr_pages;
>  }
> =20
> -static long wb_check_start_dontcache(struct bdi_writeback *wb)
> +static long wb_check_early_writeback(struct bdi_writeback *wb)
>  {
>  	long nr_pages;
> +	u64 bytes;
> =20
> -	if (!test_and_clear_bit(WB_start_dontcache, &wb->state))
> +	if (!test_and_clear_bit(WB_start_early_writeback, &wb->state))
>  		return 0;
> =20
>  	nr_pages =3D wb_stat_sum(wb, WB_DONTCACHE_DIRTY);
> +	/*
> +	 * WB_DONTCACHE_DIRTY counts pages in dirty folios marked for
> +	 * eviction. RWF_WRITEBACK doesn't set that mark, so estimate
> +	 * how many pages to write back from the bytes written instead.
> +	 */
> +	bytes =3D atomic64_xchg(&wb->writeback_hint_bytes, 0);
> +	if (bytes)
> +		nr_pages =3D min_t(u64, nr_pages + DIV_ROUND_UP_ULL(bytes, PAGE_SIZE),
> +				 wb_stat_sum(wb, WB_RECLAIMABLE));

[Severity: Medium]
Can accumulating raw bytes in wb->writeback_hint_bytes misestimate the
writeback budget and over-flush unrelated inodes?

Unlike WB_DONTCACHE_DIRTY, which tracks clean-to-dirty folio transitions
in folio_account_dirtied(), filemap_kick_early_writeback() adds
cached_bytes on every RWF_WRITEBACK write and never decrements it.

Repeated overwrites of an already-dirty range inflate nr_pages up to all
WB_RECLAIMABLE pages on the wb.  Because wb_writeback() walks wb->b_dirty
in oldest-dirty order, this flushes unrelated buffered inodes sharing the
wb and breaks dirty coalescing.

Conversely, scattered sub-page writes under-count dirty pages because
DIV_ROUND_UP_ULL(bytes, PAGE_SIZE) divides the summed bytes.  Stale hint
bytes also remain if the pages are flushed or truncated first, which
seems fragile behind a permanent RWF_WRITEBACK UAPI flag.

[ ... ]

> @@ -2689,11 +2702,14 @@ void filemap_dontcache_kick_writeback(struct addr=
ess_space *mapping)
> =20
>  	/* An inode which was never dirtied has no wb and nothing to flush. */
>  	wb =3D unlocked_inode_to_wb_begin(inode, &cookie);
> -	if (wb && wb_has_dirty_io(wb) &&
> -	    !test_bit(WB_start_dontcache, &wb->state) &&
> -	    !test_and_set_bit(WB_start_dontcache, &wb->state)) {
> -		wb_get(wb);
> -		need_wakeup =3D true;
> +	if (wb && wb_has_dirty_io(wb)) {
> +		if (cached_bytes)
> +			atomic64_add(cached_bytes, &wb->writeback_hint_bytes);
> +
> +		if (!test_and_set_bit(WB_start_early_writeback, &wb->state)) {
> +			wb_get(wb);
> +			need_wakeup =3D true;
> +		}
>  	}
>  	unlocked_inode_to_wb_end(inode, &cookie);

[Severity: Medium]
Does removing the test_bit() fast path before test_and_set_bit() regress
multi-writer RWF_DONTCACHE and RWF_WRITEBACK scalability?

When WB_start_early_writeback is already set, every write completion in
generic_write_sync() now executes an unconditional atomic RMW on
wb->state instead of a read-only cacheline hit.  Under concurrent writers
sharing a wb, this bounces wb->state across CPUs along with wb->b_dirty
and other fields in the same cacheline.

Restoring the !test_bit() guard (with smp_mb__after_atomic() before it
only when cached_bytes is non-zero to order against writeback_hint_bytes)
would preserve the existing fast path.

> diff --git a/include/linux/backing-dev-defs.h b/include/linux/backing-dev=
-defs.h
> index 7713fd60c985d..1f308b3ba31b8 100644
> --- a/include/linux/backing-dev-defs.h
> +++ b/include/linux/backing-dev-defs.h

[ ... ]

> @@ -121,6 +121,7 @@ struct bdi_writeback {
>  	spinlock_t list_lock;		/* protects the b_* lists */
> =20
>  	atomic_t writeback_inodes;	/* number of inodes under writeback */
> +	atomic64_t writeback_hint_bytes;	/* RWF_WRITEBACK bytes since last kick=
 */
>  	struct percpu_counter stat[NR_WB_STAT_ITEMS];
> =20
>  	unsigned long bw_time_stamp;	/* last time write bw is updated */

[Severity: Medium]
Can placing a shared atomic64_t writeback_hint_bytes next to list_lock
cause cacheline contention under concurrent RWF_WRITEBACK writers?

filemap_kick_early_writeback() calls atomic64_add() on every RWF_WRITEBACK
write, dirtying the same 64-byte cacheline as wb->list_lock,
wb->writeback_inodes, and wb->stat[WB_RECLAIMABLE].  Under concurrent
writers this causes false sharing with __mark_inode_dirty() and flushers.

Tracking this with per-CPU accumulation, like wb->stat[], would avoid
per-write shared-cacheline bouncing.

> diff --git a/include/linux/fs.h b/include/linux/fs.h
> index 5fe20b3779317..bab1feccfe922 100644
> --- a/include/linux/fs.h
> +++ b/include/linux/fs.h

[ ... ]

> @@ -3592,7 +3596,13 @@ static inline int kiocb_set_rw_flags(struct kiocb =
*ki, rwf_t flags,
>  		if (!(ki->ki_filp->f_mode & FMODE_CAN_ATOMIC_WRITE))
>  			return -EOPNOTSUPP;
>  	}
> -	if (flags & RWF_DONTCACHE) {
> +	if (flags & RWF_WRITEBACK) {
> +		if (flags & RWF_DONTCACHE)
> +			return -EINVAL;
> +		if (rw_type !=3D WRITE || (ki->ki_flags & IOCB_DIRECT))
> +			return -EOPNOTSUPP;
> +	}
> +	if (flags & (RWF_DONTCACHE | RWF_WRITEBACK)) {
>  		/* file system must support it */
>  		if (!(ki->ki_filp->f_op->fop_flags & FOP_DONTCACHE))
>  			return -EOPNOTSUPP;

[Severity: Medium]
Should RWF_WRITEBACK be gated on FOP_DONTCACHE?

FOP_DONTCACHE advertises dropbehind I/O support and is only set on ext4,
xfs, nfs, and block devices.  Because IOCB_WRITEBACK is handled solely in
generic_write_sync(), this rejects RWF_WRITEBACK with -EOPNOTSUPP on
btrfs, f2fs, and other generic_file_write_iter() filesystems.

The commit message also leaves these new UAPI error conditions (-EINVAL
when combined with RWF_DONTCACHE, and -EOPNOTSUPP for reads, O_DIRECT,
DAX, or filesystems lacking FOP_DONTCACHE) undocumented.

> diff --git a/include/trace/events/writeback.h b/include/trace/events/writ=
eback.h
> index b7dfc9f7bb619..a2b93b3eb4f4e 100644
> --- a/include/trace/events/writeback.h
> +++ b/include/trace/events/writeback.h
> @@ -45,7 +45,7 @@
>  	EM( WB_REASON_FS_FREE_SPACE,		"fs_free_space")	\
>  	EM( WB_REASON_FORKER_THREAD,		"forker_thread")	\
>  	EM( WB_REASON_FOREIGN_FLUSH,		"foreign_flush")	\
> -	EMe(WB_REASON_DONTCACHE,		"dontcache")
> +	EMe(WB_REASON_EARLY_WRITEBACK,		"early_writeback")

[Severity: Medium]
Does renaming WB_REASON_DONTCACHE and its "dontcache" tracepoint string
break userspace tracepoint ABI?

Commit e1bf79628453 ("mm: kick writeback flusher for IOCB_DONTCACHE with
targeted dirty tracking") exported WB_REASON_DONTCACHE and "dontcache"
through TRACE_DEFINE_ENUM and WB_WORK_REASON, and the comment in enum
wb_reason notes these names are userland-visible.

Replacing it in place breaks tracing scripts and filters matching
"dontcache", prevents distinguishing RWF_DONTCACHE from RWF_WRITEBACK
flushes, and is not mentioned in the commit message.  Keeping
WB_REASON_DONTCACHE and appending a new reason value would preserve ABI.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226023008.5429=
85-1-farukozderim@gmail.com?part=3D1

