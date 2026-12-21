Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2F90C606AB01
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 18:48:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lVp0qZcx
Received: by kanga.kvack.org (Postfix)
	id 5729F6B05B0; Mon, 21 Dec 2026 13:48:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4FCCF6B05B1; Mon, 21 Dec 2026 13:48:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3EB076B05B4; Mon, 21 Dec 2026 13:48:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 16A386B05B0
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 13:48:42 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 52A55C0A2C
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 18:48:41 +0000 (UTC)
X-FDA: 85568876442.03.9E8776A
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf01.hostedemail.com (Postfix) with ESMTP id 961014000A
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 18:48:39 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=lVp0qZcx;
	spf=pass (imf01.hostedemail.com: domain of tj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797878919;
	b=Lg3cz7C2XXSXmlHtW4blqbXX/PLfdDswVpwFikqYtsBtQMVNEwm7NJCuIHPT9j0uq8wcxo
	hymTN+4BJ9swsT6RXGHZZ34bR5PPmjJSP5DjAHLi4F0L7ZR2iN/8KfTe2iRfWlQBBtNL2B
	xIB6Vk88CpB2DPgbxUe/+wUS17UQ+78=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797878919;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=cphYsNF71w7qi2PbsaYP7XJeiira2+BkBNQfbT+9JuM=;
	b=ohbAZ0smahlRmwr6hrv037ec80YtJXV7OXfqKIVYKWllpgNv9upnXnJCprzucIiLc28raF
	oYXiDbTLKNcCmvzEWOefNCNtWNwBrZshMnrar8/tEwrbibRcyZ3PIX/4PZuRWwLiGCfNbq
	GiXt9LoJUMUZE0qKKeCoyT1eiMXgDU0=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=lVp0qZcx;
	spf=pass (imf01.hostedemail.com: domain of tj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C415F44685;
	Mon, 21 Dec 2026 18:48:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B4471F000D9;
	Mon, 21 Dec 2026 18:48:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797878918;
	bh=cphYsNF71w7qi2PbsaYP7XJeiira2+BkBNQfbT+9JuM=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=lVp0qZcxT77xU5xwFkIkLxzPICmJxtLMiq8TpABSdrpj20Kwa8Mn+IdgBukZ3EoLD
	 9dPJD9bdWj6BcnCq8nKlRrPFMe8XlwNRrTAhU4rJuXfkP1ah91RM+zterVT0eGqJc+
	 KOQGDcXgfYB71KBR+gxlE3DFS1WKg4X2HiPymchdG9DclF7dnJodUPqKtT9dj6Os5U
	 8vZoYZDaxiykLGhhonhEUbEaGQ+4jDczH4uWPaXKYng+S70Vvk8mXdhC5gY4y93Rqy
	 6GXe0Iwy/ZN3dH+IV30GF4yEuwn7V46CBt6FU57rCk3pf6VnaPvBP7OLyypa9mJVZG
	 EaWeQoaXbsDtg==
Date: Mon, 21 Dec 2026 08:48:37 -1000
Message-ID: <dbe26a7de00fa862c09386a507959ddf@kernel.org>
From: Tejun Heo <tj@kernel.org>
To: Pavee Zheng <pavee.zheng@gmail.com>
Cc: David Vernet <void@manifault.com>, Andrea Righi <arighi@nvidia.com>,
 Changwoo Min <changwoo@igalia.com>, Ingo Molnar <mingo@redhat.com>,
 Peter Zijlstra <peterz@infradead.org>, Juri Lelli <juri.lelli@redhat.com>,
 Vincent Guittot <vincent.guittot@linaro.org>,
 Dietmar Eggemann <dietmar.eggemann@arm.com>,
 Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>,
 Mel Gorman <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>,
 K Prateek Nayak <kprateek.nayak@amd.com>,
 Cheng-Yang Chou <yphbchou0911@gmail.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>,
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>,
 Michal Hocko <mhocko@suse.com>, Kees Cook <kees@kernel.org>,
 sched-ext@lists.linux.dev, linux-kernel@vger.kernel.org,
 bpf@vger.kernel.org, linux-mm@kvack.org,
 Pavee Zheng via B4 Relay <devnull+pavee.zheng.gmail.com@kernel.org>
Subject: Re: [PATCH 0/2] sched_ext: Fix two lockdep-invisible fork/hotplug deadlocks
In-Reply-To: <20261221-patch-fix-kern4-scx-fork-hotplug-deadlock-v1-0-69cfb2ec7e8f@gmail.com>
References: <20261221-patch-fix-kern4-scx-fork-hotplug-deadlock-v1-0-69cfb2ec7e8f@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 961014000A
X-Rspam-User:
X-Stat-Signature: ishpoo3npmumkzdw9eey8qkjeniygkgp
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797878919-109277
X-HE-Meta: U2FsdGVkX1+Gomkz0BZzeEqw0kpw78seyfx/MxHbBZK8TQe3AxMIOjlHpx1vXzv6btJQ3wd6G6SM0tpvz5ujPIySH6v4nhvrpS7eEEjbDu9iJ5M/iRt5e3/Y3HptLpetgpYmAWQ1nGX+XppjyjfHjWvEtc0jXFVtWeT5d2sIKS1CjneoBKnYiJ742HHQRqXuB189I1EjGvC2N5rECEzAu/595dS61iQJdfy2vXetxEwfUjDmAR1KEbfN1gs7kBHbhBW+t0K+emQafjY6zewMRTdbEz6Ewzku6x1JjRI2OTNdMvJIupIffEMH9sBJFFGWMO1s4jqL7bLmXb6RDUYDLYvEflLiIR2snlT/dar4U/CkdCzzyXOgjtlEcbYkO7/n2QdYxIJw+WSxRypBiKJ4SdZ/UmVIOb2opJ2OFiL/boxVfp4vZZ+yk8EcOUbHwf5rXOYokKFqe0qruPlQbSa62YjxgaK2nS63BxlX9jtYTjAbw8o8Y5A7YV9ib2spGyBSyWbeLzC3/WBx/+oD//LP1iTkQZOzvfldPGKdfC1p6OiCAz6UdR/Mg8gwHooIh+UoePJSc15WR6cqpIpKzeCojiRa1KcE16PaauvpgS+l/OP452zwqNF221Py2lCPrRwgDexmLXQjPdku34NEAIJA5z7QDkpXi8M6FCqmY5Lp0wL9qWb6Zm/RsDs/I4sr9fMIHBuucBJowCqv4YbmbTkGNsDAM0+GSbOk41qXOZK5cNdC4dK35EVKYCbNHzdryA19xTGjyc1rIb/x4dex/IGE6cGhuDjBrp4JoUZpmo47phRXaMc9yBxVvxUKIJ9vkrSvYWHEPxInp0Xr48yyAMmttEZzfgZO4aN+8g5Sz1+6abwdbmspuUn7K7W7Bakx9DieuvvwLZGXUtFoE4hF+fnooPYqeKneT+T61ieWFzXXKhrcvavBLTG9LeMBvyMo9jAmiQDjlyKlX1pQo7xCHEM
 IYSFMdKF
 GqrqjMkKVIiLCcNuyWyn8e9oCqNByn58DOKlh5wj8VLWWls9TqtU2FG2F/Zg2LQPGNnYHmauMHR0qq9hSGaMaXk2R5zKQryRnCgpJXZUoSV7mq/+ONUasmJiA94OtG/3EuvgFKhkRAI9FIB69Ud49Vtg+kjUXlERl/vR+XGX70xG+/Fpd1cJqzF/SEzM0iJKr1yNCUi/bTeLKrnj1OQ4I+RlOjECt1UB8taconMYTIwLp+RAsnViq0Xw4aEctx5J/XK+XnHz3rPT0vU49j28eLGTSi83obwNRh2asluodRdHn2xIxE0JuU4FUBbDGMInoMV415M9xZ3Y+1H9nYxLBlXb+64kvt+3QqhP3VfnNb08cztwpZ+dzsmYXeIVDvCUaWMfrpCxkaNwBC+MErq78uN4oKETOuwDfZlVLN4SEqSOkxPVRTLkYUhEgGX+NnDBuYsVw/ZvYjXS8jQWWFEgb74T3j2UigdwZNfMUjhIpu0ZH6Sy2GK0S8AnGUl3vzMvlYtCbd+sICnkeAAKymmu36mW13pFM+Ut++v5tkZTomfm2KzAlfhU3IGcbk+b2Lf1RvuRomPUr4UWoF3qSBhlOqY1YU1Ohf45eJuEiJpEtQBGLB2d+ZFqNOM+kxIaS+eKXU7oZp65MJ1Ej4vbxoeyBEe3T/ay/ngwrXMIj
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello, Pavee.

On Mon, Dec 21, 2026 at 06:29:32PM +0800, Pavee Zheng wrote:
> This 2-patch series fixes two lockdep-invisible deadlocks in sched_ext
> between scx_fork_rwsem, CPU hotplug (kthreadd creation via completion),
> and cgroup_mutex:

Thanks for tracking this down. It's a subtle problem. Given that CPU
onlining depends on fork making progress, moving scx_fork_rwsem inwards in
the locking order makes sense to me.

> 1. Patch 1 moves static_branch_enable(&__scx_tid_to_task_enabled) out of
>    the scx_fork_rwsem write section in scx_root_enable_workfn() so
>    static_branch_enable() -> cpus_read_lock() cannot deadlock against
>    _cpu_up() -> kthread_create_on_cpu() -> kthreadd -> scx_pre_fork().

I don't think this one is right. Can we instead set the locking order to

  cgroup_mutex -> cpus_read_lock() -> scx_fork_rwsem

and follow that everywhere? Then, the key can keep being flipped under
scx_fork_rwsem.

> 2. Patch 2 defers scx_pre_fork() from sched_fork() to
>    sched_cgroup_fork() (re-evaluating p->sched_class under
>    CONFIG_SCHED_CLASS_EXT, scx_fork_rwsem, and p->pi_lock) and reorders
>    all four sched_ext writer paths (root/sub enable and disable) to take
>    scx_cgroup_lock() before percpu_down_write(&scx_fork_rwsem).

The direction looks right but picking the class twice is rather nasty and
sched_cgroup_fork() becomes a misnomer. How about something like the
following?

1. Rename sched_fork() to sched_pre_fork() and sched_cgroup_fork() to
   sched_fork() so that they line up with sched_post_fork() and the
   scx_*_fork() hooks. No functional change.

2. Move the class selection from sched_pre_fork() to sched_fork() so that
   it's picked once there with __setscheduler_class(), along with whatever
   else can be moved. AFAICS, nothing in between looks at p->sched_class.
   What has to stay in sched_pre_fork() is the resetting of the sched
   fields copied from the parent, TASK_NEW, the prio and reset-on-fork
   handling and the -EAGAIN for deadline.

3. Establish the locking order.

   - Fork: Move scx_pre_fork() to sched_fork() so that scx_fork_rwsem is
     read-locked after cgroup_can_fork() and thus nests inside cgroup_mutex
     for CLONE_INTO_CGROUP. As the class selection is already there after
     the previous patch, it stays under the rwsem.

   - copy_process(): Add bad_fork_cancel_sched right above
     bad_fork_cancel_cgroup and drop bad_fork_sched_cancel_fork. When
     sched_fork() fails, can copy_process() jump to the new label instead
     of the function calling scx_cancel_fork() itself? The current code
     already cancels through the error label in that case and it'd keep a
     single cancel site.

   - Root and sub enable and disable: Take scx_cgroup_lock() before
     scx_fork_rwsem as in this patch.

4. In scx_root_enable_workfn(), take cpus_read_lock() between
   scx_cgroup_lock() and scx_fork_rwsem, leave the
   __scx_tid_to_task_enabled flip where it is and switch it to
   static_branch_enable_cpuslocked().

Thanks.

--
tejun

