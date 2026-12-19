Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 33F34606A32F
	for <linux-mm@archiver.kernel.org>; Sat, 19 Dec 2026 16:52:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CUDhL1S2
Received: by kanga.kvack.org (Postfix)
	id EA4D96B05B9; Sat, 19 Dec 2026 11:52:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E565F6B05BA; Sat, 19 Dec 2026 11:52:40 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D6BCC6B05BC; Sat, 19 Dec 2026 11:52:40 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 5DEFC6B05B9
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 11:52:40 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id CAD5580DD8
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 16:52:39 +0000 (UTC)
X-FDA: 85561326438.09.FF83451
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf03.hostedemail.com (Postfix) with ESMTP id 28A2C2000E
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 16:52:37 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=CUDhL1S2;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf03.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797699158;
	b=XkXZRqFUfLo1ab3m6wYBNBY4JBYH69WOULQSj2T+1rKl5P6Ib26+OC3HtI0h4019QXq6qn
	pIVGk4mVthdh8MUEEZwptL4SfEXQMl9ybQQYqu5Qp/lbSO6JE2WAdUNXE3QqA5BVJUBh78
	sRBJnze3LeZ7IQndyDlxOE6njoWz67E=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797699158;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=6Of32U8M+EI7MxXg+Y26TOlsKCYZPmrAPgtlZ5ITcPw=;
	b=uPILg9YOu0w3GsT+K5VU7WTAMarVhfeNEE3MJHuC9e8YmzkQzSk0zzxtdXqeMwU8KrEZXJ
	ak/lzMJFf+4d3d0ZNvEf4VkYetj5JK8XNvs2/o2aWFWilE1AyXU0n1cxCGikFqT6ObvRtg
	cVWn/0kFuRT6K6XiQ9wLJnuZtEqb/aY=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=CUDhL1S2;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf03.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D37B2601EB;
	Sat, 19 Dec 2026 16:52:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AFF841F000D9;
	Sat, 19 Dec 2026 16:52:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797699156;
	bh=6Of32U8M+EI7MxXg+Y26TOlsKCYZPmrAPgtlZ5ITcPw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CUDhL1S2TKlvc1/TiJJwBcxVj7G+rpE4VQHzegGHTK9f6CcLkM5qZzV0tQEQPbZJR
	 6uQ1Eh1P7FlpewV0TtVxkHGeAdF0iSrH4XeU31ZvK9LOkfKblm67QcQC3tAJDKtEQD
	 6xyG07ij2B3ANBBdJemWxQNNfAppIFwhSar98OXwTaZ0K/JbExshLTIrt3B/Lc3xty
	 QDIqX4S6zghO7fmSEmU7ZUOPLMh36OOmsFxwcIMvWz2NDlh7xfULSAr+6DccGOhjNO
	 lnRKcRwF4Mcf1DSYES9gorJ+sfn6vlkgDCnBSaiPTQ/uSOGHiGj8YHp7cZBmv6Wm9L
	 MA8z4MxjPWwQw==
From: SJ Park <sj@kernel.org>
To: Arijit Desai via B4 Relay <devnull+arijit.desai.crusoe.ai@kernel.org>
Cc: SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Qi Zheng <qi.zheng@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Baoquan He <baoquan.he@linux.dev>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Pedro Falcato <pfalcato@suse.de>,
	Aveline Noir <jm5905938@gmail.com>,
	Kairui Song <kasong@tencent.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Yu Zhao <yuzhao@google.com>,
	Yuanchu Xie <yuanchu@google.com>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Barry Song <baohua@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Arijit Desai <arijit.desai@crusoe.ai>
Subject: Re: [PATCH RFC 1/2] mm/damon/paddr: keep the workingset classification on pageout
Date: Sat, 19 Dec 2026 08:52:28 -0800
Message-ID: <20261219165229.104046-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261219-psi6-2p-v1-1-4b87777e7d23@crusoe.ai>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: yqzteccnnbc73x669q994efhj4sbqwo1
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 28A2C2000E
X-Rspamd-Server: rspam07
X-HE-Tag: 1797699157-189563
X-HE-Meta: U2FsdGVkX1/9Gl/SDDm6AfEq57VnyKMtoZDcPbMmsvRuZae3LiWsQZeelMteDA/Dk78KyqrZN4X+Yj0fpaY6tLqYXrQBDO5fD94CpymHNyY4uyfAOWenDKQqbq64ceaWOqgm+NoyPo+cnpphomPtwR0VFsT2+rVF/uyiwbZYvxTgoBKTNrhQ2Gipq9s9w9ma1qtWN1WLg8jdevinEKauptQjeO1lKZkym9WkaJN6oITcuMIHl5wc3NRXA0QALrwkwI1nmOm5ML8q7I1lxKV+HqXBcCJzPu9aUSsXc3s9DvPq3hMcD4GKUzztmGvJTmR8VxMnJl0B7lFoTOny90qCh1MzVsiw9FW++rhIjS9ynaE7RBgD1isuD9K+5H3MszV8LIL9y0HuQFT6hdHHweDL8ks8A8UDDvUzdoMzlxpc65SyK6pMA2GiJleN9a9BCHdxQ1eSzHx35mecPUKWHZiDD/JGNQEwyBvYdLXfXUuNo3LbGCpyuaNedCu/FkrAC2SwtA2As91/a3iwHLVBOaZ5z2JG8sb80yQO+sQieJCgJhA93vEGqIjhL5x+2l43d9pHX9oAK4IdsYpF3e0+qfdRgZ98+mrsPulYQBWyJoF8DQESHKfoAuRtZOdKZMqKty+DfNzxjkRC60Me8OuhRW1RgNl1fq4//gByCHm+VQhax9DtIoDF27c89BYYjjBh+l81U/HSuR0L4Lre8We8gUUsunLTpgbUtwGzHwbADsfC6iuxKwxTtzgzs+t29G5FX/qITbcHxek3x08zBSt17yV6kQbkmk/Iz9TDqrMqTDUhHwDoa/TFsPkEggyH/V+OGUHxhHINxKuzV3EsrCEsHjSWi0pmHtL5XzKLaq/c3uA139WL1yDpo1nS8zFz3mydO5VYNoiQaHtcZsTb4qRuul46BU93WoK02fxzEc0PeWUqiGggeHtU32oELyftFv1luOYsz2qFEoZhNGt+3xafNZP
 BGsphLgj
 6+NgTlawlUJXokHySfHFNQv6z11vZq5Vb35C0I6UokfzpHjpYvyUUVgzpCebB/uCD/xs7aDIgLHWrp/zIruMV/Lg4gNfQ5DAO4hjJkXVcA4ks5qXwFJjimEx9dIE423JIRiS4sJ9l/spUlynyLE1DDsp/9PSqmghsLV6QWscT4uPhQPS9yAeqQQqSTV7tYyS/z9icZcr3ehu1CBi9WKjhheaDh1fe/kk2D+pC8rN9lUvIJDv8VoPIXlZMaAw8n1hC3zb15xrIWUzmdeLpCKM//GLswWRJJzXVwbM5D95WQt0kloEpGqzZjD9OrR1fWew5/9cvMZBPO78NVnWMREaJpBVhy87yNaN/aCnwFIoDS7TUrc0e+3QmNpz8DjNmoM6m6eFbGL+mVrXT+oSb1ufUFFQXYieiLYSXOCi3od67WzkJavyCWVTy9PcvOlxMUw5CC1h1VYI/sxngG2T59H6dgl/JQAamGsHqt+WZkl6b9MIFT7xBv2hAXJ4cjKaMEtA1B+bLBLqxYbPzJc2XslVNaiaqLnEeo+iQNmdjVDVR3ONirUrGkOnUxf6co6VVnBQgFmRjslSFMmcWYxd5Onv1Wy3m/w==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello Arijit,

On Sat, 19 Dec 2026 04:21:40 +0000 Arijit Desai via B4 Relay <devnull+arijit.desai.crusoe.ai@kernel.org> wrote:

> From: Arijit Desai <arijit.desai@crusoe.ai>
> 
> damon_pa_pageout() clears all LRU refs before isolating a folio.
> Under MGLRU this also drops the workingset classification, which
> MADV_PAGEOUT keeps on purpose so that the folio's next swap-in is
> counted in memory PSI.

Nice fincing, thank you for sharing this.

> 
> Move the madvise refs cap into a shared helper,
> folio_pageout_cap_refs(), and use it on both paths.  The classic LRU
> is unchanged.

Seems the code is quite simple.  I feel like it might not deserve a helper for
only two use cases.  How about open-coding it instead?  It could reduce the
size of the change, and also isolate the change into DAMON.

Also, it seems the patch 2 of this series is not really dependent to this
patch.  Could you please separate this patch from the series?  It would also be
helpful for cleaner patches routing.


Thanks,
SJ

[...]

