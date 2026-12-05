Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 13CAC606A330
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 04:02:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l9BdDFtH
Received: by kanga.kvack.org (Postfix)
	id F01116B05C4; Fri,  4 Dec 2026 23:02:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id ED83C6B05C5; Fri,  4 Dec 2026 23:02:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E151B6B05C6; Fri,  4 Dec 2026 23:02:33 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 9E9286B05C4
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 23:02:33 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 787E9C02A1
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 04:02:32 +0000 (UTC)
X-FDA: 85508582544.10.A5ECA51
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf06.hostedemail.com (Postfix) with ESMTP id E403B18000F
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 04:02:30 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=fail ("headers rsa verify failed") header.d=kernel.org header.s=k20260515 header.b=l9BdDFtH;
	spf=pass (imf06.hostedemail.com: domain of bot+bpf-ci@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=bot+bpf-ci@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796443351;
	b=dtWhm758cTHsvpWvIT+w5vYPNZifoPtjj3CQxDrED+9cMMnVdCEpovQBtROpIo/VRmU2Ia
	+rtqluDkYNOXN0Ji0tLEsGvw7cCck3MkEOCV7inV4yQDaGCH2z/fAri/MN9tf7e/62nOCz
	AGYnpqwF9ichpm89nxHu2OuJux2v0T0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796443351;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=M08IlqyETf7rzIglDC/pDdY3CJI2WfWIQmF5F71I0SM=;
	b=SkBS/9cEORtTMjF8x5qYckw0axZrujr8VypsKY+edEmRBekF9PoIKytkbVhWfdI5pq29bl
	J0AeIK4c6clq+Qkp90FZQf86qzO4f6IdUlxZyr9SO0YWZBd88tT4hO/t0Zt3ccd2ddksI+
	e6u5LpNtRi9dEV2d2rG3U60gKpLPwf0=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=fail ("headers rsa verify failed") header.d=kernel.org header.s=k20260515 header.b=l9BdDFtH;
	spf=pass (imf06.hostedemail.com: domain of bot+bpf-ci@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=bot+bpf-ci@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6BC036182E;
	Sat,  5 Dec 2026 04:02:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 87CB31F00936;
	Sat,  5 Dec 2026 04:02:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796443350;
	bh=M08IlqyETf7rzIglDC/pDdY3CJI2WfWIQmF5F71I0SM=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=l9BdDFtHLkha+vX8O2NzYdQUcTJ7MP+0ZsB3A+k3cbI3f6JV9BWIpIgE8CJoQAL9Z
	 QzWGYd6/H4el9yN9FcXT065SPH0JaJ+k0HNXWFmPUFMmJwjgjIB1TDE/f106uWjHMO
	 hRp2XWDXTo/xkgCQ6YVBJQiIFZJrP2UyKkHkfjmEtXL4RmTCBGbdvhWN9ZCUyPLgzf
	 UODXvTg7GMvBd/lsG7VnIbZHEFJChxq1KRavz8dbze5tXRbTzg69QO/zgjLeTVwny7
	 135PK0ZWuntVIbBP003w84k5ssydzIx7mdcqAcvbfi2zM1mR1IMCeKDCvEy5T16KFs
	 vPPdIBl6Ka5mw==
Content-Type: multipart/mixed; boundary="===============2596976776024200306=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <deb3eea29fe95c62e2e3a0dc1fb12e54069adaba2ab511c0b28222a3aab9b398@mail.kernel.org>
In-Reply-To: <20261205032633.1702772-22-jarkko@kernel.org>
References: <20261205032633.1702772-22-jarkko@kernel.org>
Subject: Re: [RFC PATCH v10 21/28] ipc/mqueue: Implement ->set_run() fs_context operation
From: bot+bpf-ci@kernel.org
To: jarkko@kernel.org,fsdevel@vger.kernel.org
Cc: jarkko@kernel.org, bpf@vger.kernel.org,
	containers@lists.linux.dev, linux-api@vger.kernel.org,
	linux-arch@vger.kernel.org, linux-doc@vger.kernel.org,
	linux-fsdevel@vger.kernel.org, linux-integrity@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
	linux-mm@kvack.org, linux-security-module@vger.kernel.org,
	aleksa@amutable.com, alex@amutable.com, viro@zeniv.linux.org.uk,
	ast@kernel.org, akpm@linux-foundation.org, andrii@kernel.org,
	luto@amacapital.net, arnd@arndb.de, baolin.wang@linux.alibaba.com,
	bsegall@google.com, brauner@kernel.org, daniel@iogearbox.net,
	david@kernel.org, dhowells@redhat.com, dwmw2@infradead.org,
	dave@stgolabs.net, dietmar.eggemann@arm.com, eddyz87@gmail.com,
	emil@etsalapatis.com, ebiggers@kernel.org,
	georgia.garcia@canonical.com, giuseppe@scrivano.org,
	gnoack@google.com, hughd@google.com, ihor.solodrai@linux.dev,
	mingo@redhat.com, jmorris@namei.org, jack@suse.cz, jgg@nvidia.com,
	jlayton@kernel.org, jolsa@kernel.org, john.johansen@canonical.com,
	corbet@lwn.net, josef@toxicpand.kvack.org, a.com@kvack.org,
	juri.lelli@redhat.com, kees@kernel.org, kprateek.nayak@amd.com,
	kpsingh@kernel.org, memxor@gmail.com, lennart@poettering.net,
	liam@infradead.org, manfred@colorfullife.com, martin.lau@linux.dev,
	matt@bobrowski.net, mgorman@suse.de, mhocko@suse.com,
	mic@digikod.net, rppt@kernel.org, neal@gompa.dev, oleg@redhat.com,
	paul@paul-moore.com, ptikhomirov@virtuozzo.com, peterz@infradead.org,
	rdunlap@infradead.org, serge@hallyn.com, sergeh@kernel.org,
	skhan@linuxfoundation.org, song@kernel.org,
	stephen.smalley.work@gmail.com, rostedt@goodmis.org,
	vschneid@redhat.com, vincent.guittot@linaro.org,
	yonghong.song@linux.dev, zygmunt.krynicki@canonical.com,
	ast@kernel.org, andrii@kernel.org, daniel@iogearbox.net,
	martin.lau@kernel.org, eddyz87@gmail.com, yonghong.song@linux.dev,
	mason@kernel.org, ihor.solodrai@linux.dev
Date: Sat,  5 Dec 2026 04:02:23 +0000 (UTC)
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: E403B18000F
X-Stat-Signature: ecg6jadt9dhat1kcm6yrx9891sq3y1y7
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796443350-374555
X-HE-Meta: U2FsdGVkX18UgmdygMsW+9319DxGwRX3Qf+RBYRmcav+zKbOQz9NMMNTZk+aqwGhftUNV9QZ6BQMwK2bRWjx4tXzzS9FxDbmRx3A9t4TUiFFi+fnxNUn56Wbj6ejAIRxi52iijwqPFZxvzM6fwyoMjXAJ7XwM45Lna0JL/tnbNS3sz6BT5JFnDgYvIXtvTETOtd1kpyzfnxm9bTj9Pd8VN73JJ+3VQQHfl9ayFmuHhsXvHKiVAoawvliWRR9kU/AMJYt5Ip7k+goo3AqFg1fmMFAuH/uKdfYBZnA7EfOhb/y+VN7Yhrwrjc3JP2xOpb2zXOUb0a1OLXa71ruQ9GX99dvEDxPzUDts+d1ZPwMbjv5oJ734D9DyBCQuAY8FlL6U77pfb8EJBd3DyBNQHNsxURd5ykf4HknzesWNnE8oDKJFWAIx215tg+6zEvY+51gxaFsi6hFfxstab3QrkxzF6iKlWHKFR0m9bmH914kXXsm5hF1oAgGDPZZp6s/6uj/dc6KDYahyPNdfW4F8Hsfkxm+AFNmZ4jYR5OI4HAuCBhOq1GPwOhntkKohxtNMEJKdhjG2HKQF/3//2O79Gwev1Acug4kRO6Y/dZf7UDYKT0UQtYYpf1O1A4yreHyGPlJe7Z41esbSfL8rJwsC3a5An5rNXQeLnlr8uL1WBDDsi0S8azfhPlDxb8LVnGgh0UKjvJPnF3lwQdxpLDRgRi3cwI7aiJxC49jQc/v3RNke4PkWzsRXpaUOC2NGNMKezIqpI2fmF88IWl66HRXy8DGX2EU1PqfCXv8JbLfxLbyQ1B/IruQSxK48UIO6YR1cWFvGvgUTKjiW9DzPdTlefzJjscxnyl9ddb8wwri+13MFhb3nDkISFun2a6aEVhZiWFaQSufWckChftTVZEAh20Z6YlKIAjXap8OwVH2Aa/aiqOGoRFxbVlV2unvkjyeep6fCWfUE+K6/KTcO7Q9+LK
 mKHLint7
 aHYMk5mlyf2gsqXshSebigAVGbKAGCiSw3x/ybnNsJKQAqsqQS8YY9nQgL9vjxwFGTI+lcyBADLQnAaSqpB43pATUTpYkoVwhP8a3NIQM+/cWIn4M9EyxozwI+ebQUQ6m/ALe9rMc9b0RY+LvLOJeXT6bxWysTW6564b7BD/HqkVnVvsu6HyxSL3e8wKZqQ3la1m3Y6HBMIQSjlWicH+sFjihOUDiU1+BsCpu0hxwz1D563dgsD6MKm2hQt5zK1AjzifxJ/uyNSX4Y7PsIvux1Gd/TfR79SzthvDKIO76JBMasP6VlvDaPEsNA7M+4lR/DI3F7atHNPVecXb+4UPy76v/BfD8HMyEnsYab4HmKNoa7fsPKhVCDg12KDcPVJc9aWXlbgFNcWHFD/niEXb0qQ9CO+pv6UelR0vwOWPvdyqgVGTGljhfa4SBIg+2pWcaz1USBBCXzr871crqRoA3XElwVtsYf375mSDscALb1jsKqtpzav0YsMQ8LNKmqeMsP/I2DjvBMte3sLUoWSyuWHCLQrGqpmSvn6h1U3L5uRsDoBURjoswT7PgziYaqUklJFuJRpGopdoT68+KtnrjCrU0VE2EtcqZdXXImnxTvrZPFYwYJtc+wsSihFNig4nOpMa/V8EZHWWgkdWIEyo4Spni8HfHgPsynSECWwEQjwVSgskExpixM38TjJjob9amD46F9PqDxJlPqMDrySEEYKoflzEWsLDVfJoEp1ZP4USWU3feOMPGH22lrtkfZvD3jvOm5zhA8VLLaGc03iQf/Yo9hQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============2596976776024200306==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> ipc/mqueue: Implement ->set_run() fs_context operation

TL;DR: Commit message only: mqueue_init_fs_context() now skips IPC namespace
capture on reconfigure (fspick, remount) without saying so, and the new
comment is confusing. Not a bug.

>     ipc/mqueue: Implement ->set_run() fs_context operation
>
>     mqueue_init_fs_context() captures current->nsproxy->ipc_ns and resets
>     fc->user_ns to ctx->ipc_ns->user_ns, overriding the user namespace
>     delegated by FSCONFIG_SET_RUN and leaving the context bound to the
>     caller's IPC namespace.
>     Wire up mqueue_set_run() to switch ctx->ipc_ns to the target
>     run's IPC namespace, update fc->user_ns to match, and mark mqueue
>     with FS_RUN_MOUNT.
>     Co-developed-by: David Howells <dhowells@redhat.com>
>     Signed-off-by: David Howells <dhowells@redhat.com>
>     Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>

> diff --git a/ipc/mqueue.c b/ipc/mqueue.c
> --- a/ipc/mqueue.c
> +++ b/ipc/mqueue.c

[ ... ]

> @@ -453,9 +468,16 @@ static int mqueue_init_fs_context(struct fs_context *fc)
>  	if (!ctx)
>  		return -ENOMEM;
>  
> -	ctx->ipc_ns = get_ipc_ns(current->nsproxy->ipc_ns);
> -	put_user_ns(fc->user_ns);
> -	fc->user_ns = get_user_ns(ctx->ipc_ns->user_ns);
> +	/*
> +	 * Reconfiguration keeps the superblock's user namespace and does not
> +	 * use ctx->ipc_ns, which put_ipc_ns() could be tearing down via
> +	 * sb->s_fs_info.
> +	 */
> +	if (fc->purpose != FS_CONTEXT_FOR_RECONFIGURE) {
> +		ctx->ipc_ns = get_ipc_ns(current->nsproxy->ipc_ns);
> +		put_user_ns(fc->user_ns);
> +		fc->user_ns = get_user_ns(ctx->ipc_ns->user_ns);
> +	}
>  	fc->fs_private = ctx;
>  	fc->ops = &mqueue_fs_context_ops;
>  	return 0;

This isn't a bug, but the changelog only describes the new ->set_run()
operation and the FS_RUN_MOUNT flag.  It doesn't mention that
mqueue_init_fs_context() now skips capturing the IPC namespace and
overriding fc->user_ns when fc->purpose == FS_CONTEXT_FOR_RECONFIGURE.

That change applies to every fspick() and remount of mqueue, and to the
re-initialisation done after fsmount(), not only to run-bound contexts.
For those paths ctx->ipc_ns is now NULL, and fc->user_ns stays as the
superblock's user namespace.

The new comment is also hard to follow.  It says ctx->ipc_ns is something
put_ipc_ns() "could be tearing down via sb->s_fs_info", but neither the old
nor the new code reads sb->s_fs_info here.

Could the changelog say why the FS_CONTEXT_FOR_RECONFIGURE case is now
skipped, and could the comment be reworded to say that, unlike proc, mqueue
does not take the superblock's IPC namespace from sb->s_fs_info?  Or would
this hunk be better as a separate patch?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/47474652355
--===============2596976776024200306==--

