Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B7D1E606A31A
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 10:41:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F52YVO0m
Received: by kanga.kvack.org (Postfix)
	id C7C556B05B1; Mon, 21 Dec 2026 05:41:31 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C2D3D6B05B4; Mon, 21 Dec 2026 05:41:31 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B43B16B05B5; Mon, 21 Dec 2026 05:41:31 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 90B2E6B05B1
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 05:41:31 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 13F491C4EFF
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 10:41:31 +0000 (UTC)
X-FDA: 85567648782.15.6F6BD5D
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf23.hostedemail.com (Postfix) with ESMTP id 5B3C2140010
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 10:41:29 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=F52YVO0m;
	spf=pass (imf23.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797849689;
	b=VF4KVXGq5dehN0eJk4CSsk9zy78c64BREUrr/8QYhsLZu6KCPYfO16pnxAIxOwfi5qmtwS
	31GOrf9nyEezv79DIiCBtmMklcmcxQIs4UzSKagw5zK7FztZ2TImtMUkB86iZrkD4X2sXa
	ioHrY6hLAZdMD+uMazGpsooeQUTD3aY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797849689;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=mfpHa4J1K+ECv2hR4OatJ5G1rMvlT69kvawn6AqYIPI=;
	b=kjcs/B0l7sanStAxzkKnBakdikjgAJz1NusnQEnfaNitTt5o+tLWJPDrmY8WCnaUHJ2cAo
	PWxVpvJ+iET3ye4ejhEgRK60U17bsH7zNODO7ftDxCEbb+s17iGMFmHkUDmiCf5kjtkvXW
	ZvYDbz51I4AMlP1zxXoB8lSdetEcSDw=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=F52YVO0m;
	spf=pass (imf23.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9057042EAC;
	Mon, 21 Dec 2026 10:41:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5D6371F000D9;
	Mon, 21 Dec 2026 10:41:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797849688;
	bh=mfpHa4J1K+ECv2hR4OatJ5G1rMvlT69kvawn6AqYIPI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=F52YVO0m9dU99nwA/nlzk4IuzfB+pZ5XRikbJUPmwl2jdsa0AoL6uP4JYuUFzs5eP
	 rOb1Bjim7TSU4XEv2mSCbPDbt3M4QuShHIf1xoDWyC9JuDr58b/WOI1yRsVzhrYul5
	 XzPMqnD80jKgAp5Lv0PfmYTVy6nabO6zw2JNRAiVNs92ZacfagFlrwv4Qx76ySDhLU
	 8I4SWIJA2/8p9XVgprLOWPk2JkhWQnbbszb3ZnTcrO90IP5Wq5ueb4Hb6/v7qsEuwH
	 muUM+FcWcIoVY8b8qGavUkbs4VE1G3++NPC1za0J7XTvMG6w2i7WbWy0760fPDY4e8
	 rXJL6uoln8fPA==
Message-ID: <sashiko-outbox-281496@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] sched_ext: Enable __scx_tid_to_task_enabled outside
 scx_fork_rwsem
Reply-To: sashiko-reviews@lists.linux.dev
To: "Pavee Zheng" <pavee.zheng@gmail.com>, "Tejun Heo" <tj@kernel.org>, "David
 Vernet" <void@manifault.com>, "Andrea Righi" <arighi@nvidia.com>, "Changwoo
 Min" <changwoo@igalia.com>, "Ingo Molnar" <mingo@redhat.com>, "Peter
 Zijlstra" <peterz@infradead.org>
Cc: "Juri Lelli" <juri.lelli@redhat.com>, "Vincent Guittot" <vincent.guittot@linaro.org>, "Dietmar
 Eggemann" <dietmar.eggemann@arm.com>, "Steven Rostedt" <rostedt@goodmis.org>, "Ben
 Segall" <bsegall@google.com>, "Mel Gorman" <mgorman@suse.de>, "Valentin
 Schneider" <vschneid@redhat.com>, "K Prateek Nayak" <kprateek.nayak@amd.com>, "Cheng-Yang
 Chou" <yphbchou0911@gmail.com>, "Andrew Morton" <akpm@linux-foundation.org>, "David
 Hildenbrand" <david@kernel.org>, "Lorenzo Stoakes" <ljs@kernel.org>, "Liam
 R. Howlett" <liam@infradead.org>, "Vlastimil Babka" <vbabka@kernel.org>, "Mike
 Rapoport" <rppt@kernel.org>, "Suren Baghdasaryan" <surenb@google.com>, "Michal
 Hocko" <mhocko@suse.com>, "Kees Cook" <kees@kernel.org>, sched-ext@lists.linux.dev, bpf@vger.kernel.org, linux-mm@kvack.org
In-Reply-To: <20261221-patch-fix-kern4-scx-fork-hotplug-deadlock-v1-1-69cfb2ec7e8f@gmail.com>
References: <20261221-patch-fix-kern4-scx-fork-hotplug-deadlock-v1-0-69cfb2ec7e8f@gmail.com>
 <20261221-patch-fix-kern4-scx-fork-hotplug-deadlock-v1-1-69cfb2ec7e8f@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 10:41:26 +0000
X-Stat-Signature: 55haanrjthoiwgg6rokg183xtib3axks
X-Rspam-User:
X-Rspamd-Queue-Id: 5B3C2140010
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797849689-651893
X-HE-Meta: U2FsdGVkX1/tpt1g+FJQWR+J9H6IhLLv2lWPQKPTNOITohB+UY4ZCzls4Y3RWK+fnI5UddOq655/ZDP1VGfxUQYWAJQT/HSn6/tk/pzB5srUDGRC7DsYMw0JRIRAb+QCwK+nLLvHEgfwWKFJi4fg808MNyNY0w7deVAZTUow0Lnh1fjCbWQEHb7GUrBQ+yZKPOXNTIjQvMG43dRHYbO+WchWNoknmCgpQPOYgqEuABlTe8MtMxh1wkkkuQVrgxDtZGxVyOLhTuxjMrqbq8c2Krrwd+a4QTsdQvn7DYmNmP5f0ekFZjdxmJBOFnK7//2qQt2tFmZjj/zBwDU22dTuw3NWwxqb4E6O+c57GJ6E2/fzIjC4//E1Jyu3Db7d3DgxmM+hHqo2W4S4/EVdGh0HefXR0XqUsX20fFw3Ozq9VZi4ad6jI6h8LN8F3B7OU/aqk7ylu+xPu9cg7bQPNvdk3REYLuW7jII/m5YxlJ+5nCxz+t2who+c1oODHlWcCl9ntyNr7OliGoGSZdfod7eiRYwahUlsKFogGi2QEBcYjNIHrM/r7gIRkT8vubtwYJ/GIwBcXrIKvmCo/F59lHiNOYa1aOLdbvM3wLOIhvlXtPSDnFmxMqgAKo4UklGSXuj58yVVdf+sT/qKBoi2IIaXYWYYM8A/spZ56ofNuFEff/mMs+N6p6Qx7/ck/FqHnYvTLewEYIXIY5j3yyKrogy+cwPFpP4Pp9W4O0AEdjKdklaBuVY4nnympbD8cGTZK8M1Eh0GYvxQJJ335gBxX+5m8ycwTulxL9bWyc+r89I0eq6chIDp4IMxiAThlRTJ5Gf6keKNi8yydLWgk0UVjwEQx/9TryAv+6UnINIEoAHHanVFZowu3C0lqgy7hFN79ld821AJGMvCBZ2mRRroljoOh9uzzGrh2sy7eTQsQC9QfAMVW9hiqa1czPeAPEHRB0UXJrG6w43J1GSGnQ0vxSI
 DNEqeiUG
 E+b1yScyHDwhwDS6TDrpf6JH1LbIYQwCZGM/xNC+ouWGWtxxeLwoo6xpQ7tTLCI2DMv8uldeJqER/QZY6KQgat4oagK3J61CEu5f4evMlmrGdQqYwhqrwY9nDPMjhJdjfoyZxERj1wCGY0yiVERlQcG9BQqGCa+tvVNcuwABU72KUG3sZZDc/Rzj+qnwSPEtRKP/oHeF1hS6v/+dBfJ/9oCJCDskPHpI+M9z33ovUIg54UbA99NGOKqz3AWol8VRPEo5qRomaaQWj2AXFFD7WuUVVn9NA2teSf5qpxjm/UE2Yeiu58XtFeqEQ+8j1U5pUgkKYl3VdlEUuSGWEXeHbcicfcIXjKen2HeGPd6IAsh+thtNAqmfwipKE6wAM7PnKbh+Z7ekwGl7AOZxLKmOKZ036ZAbiAXzm4pSFfCZGBAhgQfK2nvuHDRZAI//JWDdb2hO+xQ6UIiXhP0FxqzpG6A6VNUYByReEXOAFM7gQ9de5u1jzHoIWU592s/8K92yhhpoXkQjhymRztQiG0OLlAPaPYCYs2peuv/WuHso77wu5+9gWLNVYLM27d4SPtWdCNkldcpLG4C0CSZm3ZPlFQPCMk9ZgpgaUGqWsKNxLFhqIn89Wif9pZp1Jf4ooInY9rLgJD2p8g/wO3IrmndDVIWgoIt1dKin+qVJ2s+KMTFfmx4VOJ66eiPcTsQvacMilAPyGZE+i5sLfzOnBj9ljDdeFdXdAWVF/zOm5yS1HWgfnCm9Xulp39w+8HUfUvTLQRA+s+KP4M/Dvmm9tT17I79yQZT5/dHnLMAKF/SJ+4N3WwAG/blwfSXKWGdUcMCsl7D1xEM/65Aa7cGcFk3P/s7iOgouEzS8/4kBbtdBCc/w11O3y88DV5SOZ3BPVTjud6oBS1UXqswibfa0=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] sched_ext: UAF in scx_tid_hash from unguarded
  static_branch_enable()
--

commit 4c79bf3e402158958b35b5b2163cb25463b26294
Author: Pavee Zheng <pavee.zheng@gmail.com>

sched_ext: Enable __scx_tid_to_task_enabled outside scx_fork_rwsem

This commit moves static_branch_enable(&__scx_tid_to_task_enabled) before
percpu_down_write(&scx_fork_rwsem) in scx_root_enable_workfn() to avoid a
deadlock with CPU hotplug, and teaches scx_tid_hash_insert() to tolerate
-EEXIST during the initial task walk.

> diff --git a/kernel/sched/ext/ext.c b/kernel/sched/ext/ext.c
> index 6e1ce86813525..49a4ef6ab6b22 100644
> --- a/kernel/sched/ext/ext.c
> +++ b/kernel/sched/ext/ext.c

[ ... ]

> @@ -8951,6 +8951,16 @@ static void scx_root_enable_workfn(struct kthread_=
work *work)
>  	if (sch->ops.cpu_acquire || sch->ops.cpu_release)
>  		sch->ops.flags |=3D SCX_OPS_HAS_CPU_PREEMPT;
> =20
> +	/*
> +	 * Enable the tid hash static key before taking scx_fork_rwsem so
> +	 * static_branch_enable() -> cpus_read_lock() cannot deadlock against
> +	 * CPU hotplug creating kthreads via kthreadd -> scx_pre_fork().
> +	 * Concurrent scx_post_fork() inserts before scx_fork_rwsem are handled
> +	 * by tolerating -EEXIST in the enable task walk below.
> +	 */
> +	if (ops->flags & SCX_OPS_TID_TO_TASK)
> +		static_branch_enable(&__scx_tid_to_task_enabled);
> +

[Severity: Medium]
Can this leave a freed task_struct linked in scx_tid_hash?

static_branch_enable() does not switch all call sites atomically across CPU=
s;
jump-label sites are patched sequentially before synchronization completes.
Because scx_post_fork() precedes sched_ext_dead() in ext.c, a newly forked
task can be inserted into scx_tid_hash before sched_ext_dead() is patched:

CPU0                   CPU1                   CPU2
scx_root_enable_workfn()
  static_branch_enable()
    [patch scx_post_fork]
                       scx_post_fork(p)
                         scx_tid_hash_insert()
                                              finish_task_switch()
                                                sched_ext_dead(p)
                                                  [unpatched: skips remove]
                                                put_task_struct_rcu_user(p)
                                                  ... -> free_task(p)
                                                  <-- use-after-free
    [patch sched_ext_dead]

scx_tid_hash holds no task reference and relies on sched_ext_dead() to unli=
nk
p->scx.tid_hash_node before p is freed.  Leaving a freed task_struct in the
table leads to slab use-after-free in scx_bpf_tid_to_task() and in later
rhashtable rehash or unlink operations.

Gating the scx_post_fork() insertion on scx_init_task_enabled (set under
scx_fork_rwsem after static_branch_enable() returns, similar to how
task_should_scx() gates on scx_task_switch_enabled) would close this window
and avoid needing allow_exist in scx_tid_hash_insert().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-patch-fix-=
kern4-scx-fork-hotplug-deadlock-v1-0-69cfb2ec7e8f@gmail.com?part=3D1

