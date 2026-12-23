Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5B15F606A31A
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 11:54:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PgoaY8NJ
Received: by kanga.kvack.org (Postfix)
	id 5B9A36B00EF; Wed, 23 Dec 2026 06:54:01 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 56A856B05B0; Wed, 23 Dec 2026 06:54:01 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 480366B05B2; Wed, 23 Dec 2026 06:54:01 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 271566B00EF
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 06:54:01 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 96AD2160622
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 11:54:00 +0000 (UTC)
X-FDA: 85575089040.12.81D5EB7
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf14.hostedemail.com (Postfix) with ESMTP id ED2AE10001A
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 11:53:57 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=PgoaY8NJ;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf14.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798026838;
	b=XG/U2GXjNqorYgthFFVdzHeo9b7GOZXO46dIHWnz5F9rcIsXf8FMpu0Xmd10yH9DFwZRb1
	+GRScO8VsN5rV3V/oArsomi7/CGch0UecF+cSJMpcHUQ2fFlE5nIFmWic8bBltt0ScajUS
	3awNdNn0e4lV4WjNQJ70BqqITnmnhmA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798026838;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Afv0Kznsvo+tetjxLEFAnhOrjbmy2bYpyAKMxQyw0qg=;
	b=e3y9P52pdAOUPqJ0+LEyWT9X/tint6yc2j+mTXJ/Jt8G7ccuV8EYetGSL1pZNO8oQHZY+d
	qhB5244aD0zKd861T3P0Wz56XlY7YhGr8VEpVPbtWqBH7Di7649tjHq5iKc6lufY/JAeNK
	efaq4X/oAhr+acfaAnS1FGR9Y1e49As=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=PgoaY8NJ;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf14.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id DA4F340301;
	Wed, 23 Dec 2026 11:53:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F7861F000D9;
	Wed, 23 Dec 2026 11:53:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798026836;
	bh=Afv0Kznsvo+tetjxLEFAnhOrjbmy2bYpyAKMxQyw0qg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PgoaY8NJhMDgwp+9hu+F1J1OnbBosgSP5Uql16uXViQYk3itZ0IhsGFvJmE3HE/Pw
	 UjNI7/9Y0e6VD1mELCUO3iuOvo9r7gCeF29pIlsbrvFuAtplwfeL/vqSa+WfzNcU4d
	 TAMG0qPajo7eH12BQVVIrGi6+Tl5tumjiE37wEBpEl6rcaPgSyL3+gngYFpsMwj2Eh
	 1HQ+dyyO1ctFwRxsOsOL4946f6jzp0s6AWLz6gIWLCuk2FjuChjG6vOVGwSSxAMnSW
	 0prXOS2mKvfmgX3dMr+Pz0UQnr44iu2MMjkQaeBvvqTR36Ao49A1I7VPbQc1GfThmk
	 G8A4Bmg5R61cQ==
Message-ID: <sashiko-outbox-286029@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] mm/mempolicy: fix TOCTOU between access checks and suid
 exec
Reply-To: sashiko-reviews@lists.linux.dev
To: Syh-Xiong <1850029304@qq.com>, david@kernel.org, gourry@gourry.net, ziy@nvidia.com, akpm@linux-foundation.org
Cc: joshua.hahnjy@gmail.com, rakie.kim@sk.com, ying.huang@linux.alibaba.com, linux-mm@kvack.org
In-Reply-To: <tencent_B481B41FF2D3D7EDA8645F0E6E5CD5D56E05@qq.com>
References: <tencent_B481B41FF2D3D7EDA8645F0E6E5CD5D56E05@qq.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 11:53:55 +0000
X-Stat-Signature: o8owapro8bwxdgtutuhj1athxcff9rds
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: ED2AE10001A
X-HE-Tag: 1798026837-902539
X-HE-Meta: U2FsdGVkX193AB4cXtiLrFhMyiob8Yxa4hTjFEXfwo8loG219cevP/JJLagYoWo19z077hZ6K8el+bfbxstthQId2DqiQNAKKwbGnU0kpS7OBUR9UpXmQA0zKhHTpLK41oGkKGljNMH8pL/F8vmLa322BCJRQ9h42nNLueAokLlsJrENdJN0gc1OUvi+K4g9tOxNvdkAKg4SR6F2wB2tFjZBaVq1tJmbhoIhU/iP4qeHvP/xUtjR2vBXi9HZjgTvZ733CubTEN3ohpC0cRQ/LhCz4JG3pA6Cy77XykoaMKF82WbaMGE61IERTVJRdMpXUxj3tQX2nVaBg31b2juxYyh+H8359taq6evoWltPPax/DXqkzAboI+9xkZuaAc8RY9nS9+oUgBEqOmlOOKQMBdX2+v5bCL9nLUHLZofsG2sTCkDi8kSoxvq+TL6mfR/yoW/RhW9WTABq9gHNaiGjhhN9q7kP7OzeSTshxv31f/9kANZLKSTOoRcoTuaK/NwIYDRR3j/6mHH2DJ4OKT+nUCH8A03okw6ThaX5kidc7ODQPETHpcUpDCH3pSYwJ8POB3hvphdRy1q5DPMXrIZSrxCGTxKq1+B5jdRVSiaofOCXMWKRkNWWRmAOogaSRKiWojeT0ErsVLqQbB0PNChTtiOM9UhKRgm/GXRFjrhMc5L2wdpSMzZx0oyhmVWSU87Vm/XooIt51UjAh43wvMb06DRPMUf9x+T2mo3UiZxWOC1QkH/2rgjrJDZWCh+83ulDxtsipvOEslktDBU7fufIg40XqO81DIz9l1/K6X2nNadFWWsHdmhy60InH+nBwwWQTP9d0kSSA1lEVoQH7xjU5iZ9ozStIcxcyHj0Lp5sYeFakENlHb6Ne4/ezfBwaSNqHDwOuM7/bM3NNJdC+aZaZHLygEvW4pp8KR5A+3FR4Hb9aBqYDHwRD0fIGpUZ/IsyWOyW6wewBQ0npFmTd5K
 IeXGp5PA
 vBJXxj0ojdVf2BwzjRqsce7CJLyOsswIDdLp/QI77uJ3gl8ZVMOJRtxnGEBD3sR30fbF8wSNezWogPqgmccplXzxfxxsw8bk9xlafAJyGLbbUmlgIRL9sPMvngVMR1vhj9DMmycoSFoAqCXNYaBgkrL1a9c4u1hBttBIIiGDLlcBzYG0FpMM/G8HduqSgHyY2fjKqLI5RjzSuVsaKvhlyzTSvK1Y7yPV9lt88/BxKHKzLWxX3J7mfua448xiS2DGW8JsLBxRkSvJkA9TmpGTetixIonkMztB93WB+nmEpheepZeVRRhNNB/0Lt0Nk0NgTjC7F3XzlUsGfMSrpPJgfiYMPL+obOprsCMvv3UWqvP7rJNt7maej31O8JUfEVlsndh4fVSgTFsE3i/VbKx0OCGTBX0eycisple0xDZqBtIAQR5dPo2SGe+IjQlqR6rLhn9aEoGgEjr4Ga5LWAmsq6qXEalwIJsszjeWjooJpEUO3JyxhdndzPrTLPbb496rY+H2oF6HRoX48K8t4DN8ojTt9Ui1WT3ltU0Bxd1m/qxSbihFeGE2743tnVEyMPKAx3K0ITgHc33+S8E9fgRvArVS4pnvVcsS+ObQfsIzz2FKy9X7mxF2MJa3FfEyuH1p+Q4F/LOy9UN9fDz/sF6gsLg3uyNuHJIxo2dG7tMaTgHKvFg+1HNkBgXNUzB831pCLt0aXQenNcUKYNyfdrN4wuoD7tRCAHPix30JMu37rsXTPLUUSQkBvJ+y8MNQpK4p7dZM0FHy8MrJiiVj/ZutqeXSV8ch741pnT2L538umZk+xbABkOHw+rap4TkDRdvel/2/sOgSu8Fm4w2Tvcx71E0kvsg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] mm/mempolicy: deadlock in kernel_migrate_pages() with Landlock
  TSYNC
--

commit 4e0c3e1ea5b274219aeb4d37ba1823708cdcf4e1
Author: Syh-Xiong <1850029304@qq.com>

mm/mempolicy: fix TOCTOU between access checks and suid exec

This patch takes task->signal->exec_update_lock for reading around the
permission checks and get_task_mm() in kernel_migrate_pages() so a
concurrent exec cannot replace the target task's credentials or mm
between the checks and the mm lookup.

> diff --git a/mm/mempolicy.c b/mm/mempolicy.c
> index 03974f08d3ae4..7eb4f2faa7c3c 100644
> --- a/mm/mempolicy.c
> +++ b/mm/mempolicy.c
> @@ -1918,36 +1918,41 @@ static int kernel_migrate_pages(pid_t pid, unsign=
ed long maxnode,
>  		goto out;
>  	}
>  	get_task_struct(task);
> +	rcu_read_unlock();
> =20
>  	err =3D -EINVAL;
> =20
> +	if (down_read_killable(&task->signal->exec_update_lock)) {
> +		err =3D -EINTR;
> +		goto out_put;
> +	}

[Severity: High]
Can taking exec_update_lock with down_read_killable() here deadlock with
Landlock's LANDLOCK_RESTRICT_SELF_TSYNC when pid is 0 or a sibling thread
in the same thread group?

CPU0                                CPU1
landlock_restrict_sibling_threads()
  down_write_trylock(
    &signal->exec_update_lock)
                                    kernel_migrate_pages(0, ...)
                                      down_read_killable(
                                        &signal->exec_update_lock)
                                        <-- sleeps in TASK_KILLABLE
  task_work_add(..., TWA_SIGNAL)
  wait_for_completion_interruptible(
    &all_prepared)  <-- waits for CPU1 to run task_work

Landlock queues its sibling task_work with TWA_SIGNAL, which sets
TIF_NOTIFY_SIGNAL and only wakes TASK_INTERRUPTIBLE sleepers.  Because
down_read_killable() sleeps in TASK_KILLABLE, CPU1 never wakes to run
the task_work while CPU0 holds exec_update_lock waiting for it.

Both threads remain deadlocked in the kernel until killed with SIGKILL.
Skipping exec_update_lock when same_thread_group(task, current) avoids
the deadlock, since de_thread() kills sibling threads before exec
replaces mm or credentials.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/tencent_B481B41FF2D=
3D7EDA8645F0E6E5CD5D56E05@qq.com?part=3D1

