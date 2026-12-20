Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EE680606A31A
	for <linux-mm@archiver.kernel.org>; Sun, 20 Dec 2026 21:44:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fi4IJp4u
Received: by kanga.kvack.org (Postfix)
	id C0DBA6B05C2; Sun, 20 Dec 2026 16:44:36 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BBEB26B05C3; Sun, 20 Dec 2026 16:44:36 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AD4016B05C4; Sun, 20 Dec 2026 16:44:36 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 2C0EA6B05C2
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 16:44:36 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 9A1171A11E7
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 21:44:34 +0000 (UTC)
X-FDA: 85565690868.02.3E0BA15
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf23.hostedemail.com (Postfix) with ESMTP id 05218140013
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 21:44:32 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Fi4IJp4u;
	spf=pass (imf23.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797803073;
	b=KzNixyDfDlUk0ALsqwKqxzV0SlcuNsk3YCUkgamZWX6Q9BaCQhMgTQgiSjClkdJDByLUUz
	oH/Mltcr+B7746XQ3cyVI3S5tiSYyo6bvWA10zwCif80fwwMEjwBZ+t8V4Dz9riib3Gylx
	8p1Z4X3jRWtZ0BSfK7pNOqVWbPd8WIY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797803073;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=nxR9g2KTq326tHIYtWFb+G+qhyJvGe7qtLQLoCar/+k=;
	b=IDie5jCIoCC+r8ednMlRPm0i1yAVNAVuXU+kZchO4fRhBNU6ZSAOnxvFUQhMI+zBToFD/G
	T3kXI+N+7VDHyDGeWIUl/Ol3mkgozvKu9/dWLhUuRQhnLT/IJ06A0U3iSWFdmhRxnQULDT
	j7XEQ4c6plg/rq/37hRnd5dvBmiYl8A=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Fi4IJp4u;
	spf=pass (imf23.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6A90E605DF;
	Sun, 20 Dec 2026 21:44:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CE19B1F000D9;
	Sun, 20 Dec 2026 21:44:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797803072;
	bh=nxR9g2KTq326tHIYtWFb+G+qhyJvGe7qtLQLoCar/+k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Fi4IJp4uCyjWdduk6BQQoxakVY4X94x48aXIdAl2miLi1uBoKkOi2gWmGBRA2SUDF
	 qNPeKk+YoG6yNfQmlGXN46oas9LVmZvsMuOYejcDttwjLUXBxHiiDzup06fnb1TwZ+
	 dmmGhHnrDByCyqrJNsLN4DbvYUkegb27lMLIgSRhHasLnFW/kqG+0ahhpemSWLwPy0
	 pEMUKiKhviX5AsMChZwLw/lSYCqploYgnlDl/YiGmkjZjDNDW91gofg6SxvnEA/Zec
	 QhcZFgQKS4R2t04Lrr2pOwEIMbSRdOl/x+ZZ0RJ5I0sviedBi5DD1cDh4BZtL5fDE/
	 PMjhjUVoKJyKg==
From: SJ Park <sj@kernel.org>
To: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
Cc: SJ Park <sj@kernel.org>,
	akpm@linux-foundation.org,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	rostedt@goodmis.org,
	kunwu.chan@gmail.com,
	linux-trace-kernel@vger.kernel.org
Subject: Re: [PATCH v3] mm/damon/core: add damos_quota_goal tracepoint
Date: Sun, 20 Dec 2026 13:44:24 -0800
Message-ID: <20261220214424.111042-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261220193709.65224-1-ravis.opensrc@gmail.com>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: kurcz39zq31yerk6p49jadwjbuj5wte5
X-Rspam-User:
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 05218140013
X-Rspamd-Server: rspam01
X-HE-Tag: 1797803072-55268
X-HE-Meta: U2FsdGVkX1/LySbhyHMYD9s9anIrkQg4iTTcbde1oW5xTTodWINFuzXiFusJo+7VOkMMvw3/Vt0IMt8EpVRLuCPxlaQDOa0bBfC1suhNQA50x0YR6RAOvS0yEy7LJkqHhh5dkJCC0+Xkzgc50cAyLcGmbYnegFF9QBjhOZr2uAMa3SggricmlVLXD4eYsc6jq+AWziQJfUoP7kivWKdnFCxGoWfLALG+TSj2pRflqxxU9wQoznb70fQp830tI/yzU//0Db02bTctwHTJJqGg+QPvFVOA9bslktMZ0V+KFTWQe4WSVEjUax6AXXR0DqARyXxr5R34GjdZWTeTCd1ZIl3L2HdSqJVYKmB9sqYNCba7U9hJQDagZv6d+j0i06NVkVAnPxjjSE6OE9/+SjJZO2Mc244ozo6XCIwG9Cd0TOzlqZvRV11cQ2cGuLVLfs3aNbadf5+ikma5g1SHG4VTt+nOFBAKvkzcf2AZfrcoXhQ+37q8o5R/xvg9ImcJ3vF6GpUORLzOdnnYEsOC/zWqYFEmHtR+119aTlKjy4Aolfoh/WPkTd57uMmhG/IMMS16Fjb+ZqeM56hshepzYKuLr9ymqh17QWUlwKRFqSToFCd9J3BJAXWIMA4FPtgWVmhMGJz+m3SFG0vvHht/iMEaBzvLTAoyu5ZksdDIpMj+AG7A38+cFYT9jJkhl2a4q7n6PUttx9iRouzS623mgqQsNnT9r7miziDnRgcfx7tVbpHszAeNIVV891IpKsECQNafci0vOzG24gB+j1Cm4JXAOklszOEeamED8kVYLkrEVc+pB/UqZFhtA9mEpqQBhczL72SWt3LCaCXM6Rzb1Ck1TuFYj6okj0yQ3dXo0GS4vzvabNgbOT9DM7XOj96JUzSDIVMhQFUptD+TJD9e1WoTFNbyxw9/N2L05fsHT/twGTCX5gTvN5ic442kgMQvxxdsb3AetvV/ey5skZftVA/
 K0ubDpUo
 3bUUMuF+FuVfw3J+kiFVpfuyABwv6lwAK5keXV2Wodqu105nVVoXa7Bp7dOKoNV420xOnhhP5ClF+K1JwGxwdHxdmFml5SrArIWcqg8qjRUq7SBuD2tOmpHGsgcDNTu4xGbb87YHNQV5hJODG3RaWA5LDy9JgmWFX5KtaJ1t1z0ceFBwZvzHCXqK3BY/zTXz/ah9Mibo9Mwai2VpO+/Gp1Z7dKxiKCp88B9EKsOpl4mGKDwQfFWyzX+3fwPk4g6CY6Ey0eqUcVBY4hz3sG5oU+PfyFtYsDNPNG50Levr9bMWgRx5GyHQUzmqYic5WZafNn3C/PTonwvYCILLyiDfWpN2uLDo2oFvK7KGLiH4pAlTLr/mOZ7CrXXhSZa43txEpjA0MsJRKhUGzGxThGOZpNND3x8U32nWO2gLFXmpfA0YphhFoA1ZGwU07rtJCw8+E0P9QxiJrerA8yu09m5pgIY2A4Yvv8R1PMfhZm85RDTEz6D8ac4+Qfx9/qNftxUjvCHDA9Z/KyJFDJKqg6c0MMlgR0MkFSFbDJfgaNK28ZVEdHCTk6osQOECMwE4KBU2cCBUWSvVWWhWkadb/L1lKQoDiNpzI3sqiF9xV
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello Ravi,

On Sun, 20 Dec 2026 11:37:09 -0800 Ravi Jonnalagadda <ravis.opensrc@gmail.com> wrote:

> With the temporal goal tuner, the effective size quota only tells
> whether a quota goal is met.  It does not tell how close the goal's
> current value is to its target value.  User-space tools that adjust
> goals at runtime need that to know whether a change has settled, and
> the live current value of a DAMON-measured metric such as
> node_eligible_mem_bp is not read back through sysfs;
> goals/<G>/current_value only stages user_input values.
> 
> Add a tracepoint emitted for each quota-goal evaluation, carrying
> context_idx, scheme_idx, goal_idx (matching sysfs goals/<G>), and the
> goal's current_value.  The current value is the one used for the score,
> after complement handling.  context_idx is zero, as for the other DAMOS
> tracepoints.  The indices let user-space tools associate the value with
> the goal configuration they supplied.
> 
> Document the tracepoint in the usage guide,
> including its fields and current_value units.
> 
> Suggested-by: SJ Park <sj@kernel.org>
> Signed-off-by: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
> ---
> Changes from v2:
> - Drop metric, target_value, nid and memcg_id. Keep the
>   context, scheme and goal indices and current_value; users
>   know the dropped values from their settings.
> - Use trace_call__damos_quota_goal() under the enabled check,
>   as Steven Rostedt suggested.
> - Drop the redundant comment and wrap TP_printk.

Thank you for continuing the revisioning.

From the next time, please do following though.

- Post a new version as a new thread, instead of a reply to the previous
  version thread.
- Take time (~1 day) before posting a new version after the last message on the
  previous version thread.
- Add full changelog for whole versions.

>  Documentation/admin-guide/mm/damon/usage.rst | 37 +++++++++++++++++---
>  include/trace/events/damon.h                 | 26 ++++++++++++++
>  mm/damon/core.c                              | 19 ++++++++++
>  3 files changed, 77 insertions(+), 5 deletions(-)
> 
> diff --git a/Documentation/admin-guide/mm/damon/usage.rst b/Documentation/admin-guide/mm/damon/usage.rst
> index 3258139dc1a9..7a906c3d28b5 100644
> --- a/Documentation/admin-guide/mm/damon/usage.rst
> +++ b/Documentation/admin-guide/mm/damon/usage.rst
> @@ -1077,8 +1077,9 @@ Tracepoints for Monitoring Results
>  Users can get the monitoring results via the :ref:`tried_regions
>  <sysfs_schemes_tried_regions>`.  The interface is useful for getting a
>  snapshot, but it could be inefficient for fully recording all the monitoring
> -results.  For the purpose, two trace points, namely ``damon:damon_aggregated``
> -and ``damon:damos_before_apply``, are provided.  ``damon:damon_aggregated``
> +results.  For the purpose, trace points such as
> +``damon:damon_aggregated`` and ``damon:damos_before_apply`` are
> +provided.  ``damon:damon_aggregated``
>  provides the whole monitoring results, while ``damon:damos_before_apply``
>  provides the monitoring results for regions that each DAMON-based Operation
>  Scheme (:ref:`DAMOS <damon_design_damos>`) is gonna be applied.  Hence,
> @@ -1091,9 +1092,7 @@ While the monitoring is turned on, you could record the tracepoint events and
>  show results using tracepoint supporting tools like ``perf``.  For example::
>  
>      # echo on > kdamonds/0/state
> -    # perf record -e damon:damon_aggregated &
> -    # sleep 5
> -    # kill -9 $(pidof perf)
> +    # perf record -a -e damon:damon_aggregated -- sleep 5
>      # echo off > kdamonds/0/state
>      # perf script
>      kdamond.0 46568 [027] 79357.842179: damon:damon_aggregated: target_id=0 nr_regions=11 122509119488-135708762112: 0 864

Looks like the above changes are not really needed?

> @@ -1123,3 +1122,31 @@ fields are as usual.  It shows the index of the DAMON context (``ctx_idx=X``)
>  of the scheme in the list of the contexts of the context's kdamond, the index
>  of the scheme (``scheme_idx=X``) in the list of the schemes of the context, in
>  addition to the output of ``damon_aggregated`` tracepoint.
> +
> +Another tracepoint, ``damon:damos_quota_goal``, reports quota
> +goal evaluation for schemes with automatic quota tuning
> +goals. It is emitted once per goal each time the scheme's
> +quota score is evaluated, for example::
> +
> +    # perf record -a -e damon:damos_quota_goal -- sleep 5
> +    # perf script
> +    kdamond.0 46568 [027] 79357.842179: damon:damos_quota_goal: ctx_idx=0 scheme_idx=0 goal_idx=0 current_value=5731
> +    [...]
> +
> +``ctx_idx`` is the index of the DAMON context (currently
> +always 0), ``scheme_idx`` is the index of the scheme in the
> +context, and

ctx_idx and scheme_idx are explained on damos_before_apply tracepoint
documentation.  I think we can simply say those are same to those of
damos_before_apply.

> ``goal_idx`` is the index of the goal in the
> +scheme, matching the ``goals/<G>`` sysfs directory the goal
> +was configured through. ``current_value`` is the goal's
> +current value as used for the score, after complement
> +handling, in the units of the goal's metric: basis points
> +for the ``*_bp`` metrics, microseconds for
> +``some_mem_psi_us``, and the user-supplied unit for
> +``user_input``. Comparing ``current_value`` with the
> +goal's configured ``target_value`` over time shows how
> +close the goal is to its target and whether a runtime
> +change to the goal has settled, which the effective quota
> +alone does not show. In particular, the live current value
> +of a DAMON-measured metric such as ``node_eligible_mem_bp``
> +is not read back through sysfs; ``goals/<G>/current_value``
> +only stages ``user_input`` values.

It feels like too much details, and sentences are bit long.  What about
something like below?

    ``ctx_idx`` and `scheme_idx`` are same to those for the
    ``damos_before_apply``.  ``goal_idx`` is the index of the goal.
    ``current_value`` is the goal's current metric value.

Remaining parts look good to me.


Thanks,
SJ

[...]

