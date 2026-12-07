Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4D0C3606A31D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 08:49:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d7gbQgqP
Received: by kanga.kvack.org (Postfix)
	id 3F2C66B05B1; Mon,  7 Dec 2026 03:49:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3C9096B05B2; Mon,  7 Dec 2026 03:49:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2DF136B05B5; Mon,  7 Dec 2026 03:49:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id EFF2D6B05B1
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 03:49:41 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 6DE39A090C
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 08:49:41 +0000 (UTC)
X-FDA: 85516563762.18.00663B3
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf26.hostedemail.com (Postfix) with ESMTP id BA7C3140007
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 08:49:39 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=d7gbQgqP;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf26.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796633379;
	b=SCPo35QF4lqP8GpnMcaa+l2G7pik9tIVMCOS23nC5VHXen6f1AWHrpb9uFTDdPBe59bKxu
	lMsn3u407+oaEsRwlvYkzTBlp3HZV1VuHmQDyr6YBFMUgWaCv0YvVkOSNHqEFQv+lN7n1B
	aFDCcs3ggPVpSVXeX9OpJXQPzo1u1B4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796633379;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Kvw4mCSiuZIkD4vdA69EsAS/DhI8+T6/KJvggU4mvj0=;
	b=M9hzuLfknbTkQsPWLLju7GO/rWDfpa2ss+OJBwYXqtuMV4q+FkYfi7D4Tz8EToMQigcBrz
	IMDqRWQEXNfPgHIoFqwzWxN0CGgE0/v3zcV6J0WDb9aYQDtMpuEPS9eeHBCukCSPAENGkG
	2rBUgaShenwepLMbOVbkjVw2hI7vNaA=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=d7gbQgqP;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf26.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B704F41927;
	Mon,  7 Dec 2026 08:49:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2B46A1F0093B;
	Mon,  7 Dec 2026 08:49:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796633378;
	bh=Kvw4mCSiuZIkD4vdA69EsAS/DhI8+T6/KJvggU4mvj0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=d7gbQgqP2tcA1GTyWpw21xgCLn5YQyVOj/xUlJbFLKoKUQw/db4jdfyHTjDRww2nD
	 P9cAlmezxCGDiFy4JS7zg7HrrUghq+Ufr7rN4hxdWPACkHinjDm/toM3zBnGqOqTr2
	 owrIH5H2gW6F0ZAuec01g3K/WP9deQuDc5h7I+3Awt0D5wLJJV/4oz2pRLX1zf4+wQ
	 1BPi9uGwBqA6MMzdjufsgOt3+5M4WVFzpRg3IRlow9r95HI4QX73/nZPKlfGm0mV7/
	 cUuTUbyE3PdvFO5UkSmtyxWGnt/Plf6/E3U1Ki54aD91lerK0s0CH99ZaXGrZMTdxr
	 /cizRqAMqehCQ==
Message-ID: <sashiko-outbox-253625@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v2 3/5] zsmalloc: add deferred threshold compaction
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sergey Senozhatsky" <senozhatsky@chromium.org>, "Andrew Morton" <akpm@linux-foundation.org>, "Yosry
 Ahmed" <yosry@kernel.org>, "Nhat Pham" <nphamcs@gmail.com>, "Barry Song" <baohua@kernel.org>
Cc: "Brian Geffon" <bgeffon@google.com>, "Minchan Kim" <minchan@kernel.org>, "Richard
 Chang" <richardycc@google.com>, "Johannes Weiner" <hannes@cmpxchg.org>, "Chengming
 Zhou" <chengming.zhou@linux.dev>, "Xueyuan Chen" <xueyuan.chen21@gmail.com>, "Xueyuan
 Chen" <xueyuan.chen@vivo.com>, "Nanzhe Zhao" <nzzhao@126.com>, linux-mm@kvack.org
In-Reply-To: <20261206084905.2849666-4-senozhatsky@chromium.org>
References: <20261206084905.2849666-1-senozhatsky@chromium.org>
 <20261206084905.2849666-4-senozhatsky@chromium.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 08:49:37 +0000
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: 9tmjwz3sgzbo6n7juw85qfqbopq7agzz
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: BA7C3140007
X-HE-Tag: 1796633379-19585
X-HE-Meta: U2FsdGVkX181vJ62u0eX4NwiAGgMxMX3/dxkpJqf1mki/X4AMmqdFaxAgnKLzjIE4sVlVvKtPyNMt7z1/XVacszIf1vGNWJ789sr2PUAxh4xN8Xo+DUyDd1RmacNwjFMELRI8R23l6LQT8xFy+8oKUlsXg4K16Dl5vCZuIP88DSLzcEAPlZgsSnmblqrcJA8AaWUWxZQ82Ko0SFzxFuoZPjqqHh8YxzszmOU73fplj+lU6KdVcuM+OWHCKvQpWAHTAKx/Qyl2FB5sHI6qPywGqFHXzfEwb1cJhaOzNsO+F+UNazOJxqaKNJityKZTRawoMxH0HSqCl46on8DmF29FRdq2EblvphESfpDymaOuKPAWDUVv989kdnlHozdMc2ugLGguXAja2POlbQSKoUaorc0SiJmreLG4CsYkdG1YqGOIT2iiiy1KtXQF4qyIOG4KvOkGigxEZSNhOJxm2dNX4v70uID7Ewbl0oNN+jjPYUQikXpPccXEYRRFb65rV7CSsdUrVps03FZC1SvWegTDwmEgHF7Csm0epTr4Vh9Ck4Nm5yuGIvK0zzvq67Ls6lfVBXyQYkbU1oZXrgc48BTEf0BlSweQXbozohgtnvErczl6xdYmKBOODHX+EApNAuCuNVPmwpdy0MfDe7Z/em+arRxK13mwU4x/wmMRZxSud8UmoM1JEUdlpnm1BaDrBXyS9L9gu1cLMLuMgEA0njSKfrLfXqRfhUlVWrrIIQXS8QM3FYRiRGkOJ7wsG5+0x4s1vbtqrqWJ2rdBfe01vRPUoyAVtIQJkEPeCXLF0HhLe73oWeFfpBMvU4Xxc36I0IWSSyBeTDsvyfUNJpNkhN4x4IKJ5+rIY+/PyDGzNRw0hHLtYfT8kCIYZVH7kY1z0q7/XMLMZ37I/ew9EWtGUSuY4GLDxaimDq9OcGLfL/LoF6mmw9LwNfUk3beGbj+Pdh97sltyudwTyggCMHoQLH
 rOtsJUj9
 51ywfYYIg2DUt/ZwNJ8M3p2k0SOKgEkroYL0iwPl+DHtvnIWuIuStgkfHaMSsVak2N7CHyPhmExe7OBNbZwbmiNfFi04RI5zwcfEccqZe6vFnSLaY6GzsZlrYGvkbFUKHRboXdOGPb/2OSrjy3eUx8RWfpFmw3VCYqUQhRVuy1vPyuFTIyPvKrdjTnblRSt/1oeDNKwCtLGu3ro5NB8YoDSqs3j55Vw/K8IjRwULfSxbZ8LWMHrdBYK1hPvC3rOp3K+QoU6LxQIo6KG6EqZ/SHdX4arnrLd/Y9dyPDOY5iEgS9cFWfU3zh8DEQSSYF3yWdWkKItKVHpzyoxogqpjFqJ1iFTJwsnJseMWimargR0t6FlAJk11izqTI11aQet0k7PnGRBhcsjlEu1mK6HdBgiVd3f0MHlEOe57BQn8Cd3BjbJGEYKlWk8QGPijkHebCqdwi/p7vYWKAyyGgF98tryAIWGJfBYotjJwZhTMK0ozJGwFfRbNm87m1xtIMgCQjUAQ+r9yavLnvzPcVjur7QZVqP2gMyCzZo81TrBahaG38ER+NZiBHnoYTTDBOe64AKRBIfO8QmbzoErt01tXOhqveh0IQdxWlblAOrORKSKmoTH01eFOx0ij/PxBxrz6qKmgDy6lXURGfSe7IV/TLRB3+HirJDbp3GaB0wH1D05mB9cFjnAk6QA8g7i8l6vjUlh+OmD+TLaDyfE1afFmpzS8GgOCyip1vOVVTPKS3XuSeB5UbpDxk+zxyrBUu7M0NIWqTPCqt/x21f27mHflj44CWb3y5LnImxa9VdndFb+lUcg4yPqB4UpVtQ1JdifLuaAWnDEz0bzE+5pD9J/ZPY7c7yAEQvp6zBuQc7k351TG94EFxe1DsVdS54cj7fCQM5dqUZ9ZkHmRKfj3evp0ZZhjV3z9LNEiMFu3b0PrCeCk7A8q5tCQU4WWKOA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] zram: zram_meta_free() leaves deferred compaction enabled
  during teardown
- [Medium] zsmalloc: false sharing between pages_allocated and compact
  fields in zs_pool
--

commit de318006a24f3db909561ede9a42b5792590dfd5
Author: Sergey Senozhatsky <senozhatsky@chromium.org>

zsmalloc: add deferred threshold compaction

This commit adds per-pool deferred compaction scheduled via a delayed work
item on partial zs_free() calls when reclaimable pages reach a configurable
percentage threshold (defaulting to 5%).

Link: https://lore.kernel.org/linux-kernel/CAGsJ_4yoogQHpxGigawTfMPEKL_A6Ok=
fEfsmJHzDHLPS3FCUQg@mail.gmail.com [1]

> diff --git a/mm/zsmalloc.c b/mm/zsmalloc.c
> index c0bad8214853f..3de59cbfa7628 100644
> --- a/mm/zsmalloc.c
> +++ b/mm/zsmalloc.c

[ ... ]

> @@ -279,6 +281,8 @@ struct zs_pool {
>  #ifdef CONFIG_COMPACTION
>  	struct work_struct free_work;
>  #endif
> +	unsigned int compact_threshold;
> +	struct delayed_work compact_work;
>  	/* protect zspage migration/compaction */
>  	rwlock_t lock;
>  	atomic_t compaction_in_progress;

[Severity: Medium]
Can compact_threshold and compact_work share a cacheline with
pages_allocated on some configurations?

Every partial zs_free() now calls maybe_schedule_compact(), which reads
pool->compact_threshold (even when disabled at 0) and
pool->compact_work.work.data.  Meanwhile, concurrent zs_store() zspage
allocations and full-zspage frees atomically dirty pool->pages_allocated.

On 64-bit ppc64le 64K kernels (128-byte cachelines, even with
CONFIG_COMPACTION=3Dy) or 64-bit 8K/16K/64K builds with CONFIG_COMPACTION=
=3Dn,
pages_allocated shares a cacheline with compact_threshold and
compact_work.work.data, causing cacheline bouncing across CPUs.

Separating compact_threshold from pages_allocated with
____cacheline_aligned_in_smp avoids this false sharing while keeping
struct zs_pool within the same kmalloc-4k slab.

[ ... ]

> +static void init_deferred_compact(struct zs_pool *pool)
> +{
> +	INIT_DELAYED_WORK(&pool->compact_work, async_compact_pool);
> +	pool->compact_threshold =3D ZS_DEFAULT_COMPACT_THRESHOLD;
> +}

[Severity: Medium]
Does enabling deferred compaction by default cause compaction to run during
zram teardown in zram_meta_free()?

zram_meta_free() frees every slot via slot_free() -> zs_free() before
calling zs_destroy_pool().  If recent writes or discards (such as
unmounting a filesystem) left pool->compact_work armed, the bulk frees
punch holes across size classes and push reclaimable pages past 5%.

When compact_work fires mid-teardown, async_compact_pool() runs
zs_compact(), migrating objects that are being freed and contending with
zs_free() on class->lock.

On 64-bit builds, zs_free() does not take pool->lock, so
rwlock_is_contended(&pool->lock) in __zs_compact() never yields
class->lock.  zs_destroy_pool() then blocks in
cancel_delayed_work_sync(&pool->compact_work) until compaction finishes.

Calling zs_set_compact_threshold(zram->mem_pool, 0) at the start of
zram_meta_free() before the slot_free() loop avoids compacting a pool
that is being destroyed.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206084905.2849=
666-1-senozhatsky@chromium.org?part=3D3

