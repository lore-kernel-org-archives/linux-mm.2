Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C4A56606A31D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 23:36:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HENf+mpU
Received: by kanga.kvack.org (Postfix)
	id C2CFE6B05B3; Mon,  7 Dec 2026 18:36:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BB5586B05B4; Mon,  7 Dec 2026 18:36:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A7E006B05B5; Mon,  7 Dec 2026 18:36:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 359536B05B3
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 18:36:51 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 40D6E12051F
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 23:36:50 +0000 (UTC)
X-FDA: 85518799380.17.525DCC5
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf19.hostedemail.com (Postfix) with ESMTP id 9484F1A000C
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 23:36:48 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=HENf+mpU;
	spf=pass (imf19.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796686608;
	b=LKc4CadOCNU8j5OvOO5qHshI4jLeFEgTsSe0cgs4iQWOx57P8AamZzj2xSbpen4P85YtcU
	eIQSloIUFIsm4OHs35G3B5ApFzzS1Kb2ilsEjNRKo3QUc0gvs/9uyI3hMTafkmmUhiYdpx
	ludTkqEcPZw5ER3HI/JfBxWZwu5IJsQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796686608;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=RItvus+68zhmMKNnMDiiygTJ4VdB0UeSS8p7qGw71lk=;
	b=ugkK4Wu8LMbhni/BzppTSflS1Z3N//O8S/HQimgx2UKUwL7NOYP/DLB+tzhiy/oCTgPkZQ
	XZ9l6GTzWDd5axsh58xWOc+UXZsUE9XN4kQNwnWEaLjDi5VXFysJm9sKvJbnEh/czTff/X
	6OQqa+oVL0Xefvtnq7VmNbwZPph9gy8=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=HENf+mpU;
	spf=pass (imf19.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D6FF740BF8;
	Mon,  7 Dec 2026 23:36:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3FAF31F00936;
	Mon,  7 Dec 2026 23:36:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796686607;
	bh=RItvus+68zhmMKNnMDiiygTJ4VdB0UeSS8p7qGw71lk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HENf+mpUsAuDB7INjenQLcGI1bWUWrybDcXaS0TqiTYq7pQsZcWIcWBCd3+mlQRBr
	 tr2MufWADKStm5jGkbiTG51l2klNpjJCgVVxAKCOlRRSZ7gQpOVgJVL0ICqL4cb9Ea
	 H2kQm9+5mFZ8eg/p/pT0YPRRQ7AvrK1hQe5u1Y/foC1GTL03BQMMeaf8A/BT7rfF3C
	 r22ExptI+7OmR/Gh2EY9s60WvHe7FMefC/6WAdyFvgLzl5/vQJ2q5nEDnjSif6GFS8
	 xrsm5DfUrRLGI2uxXak2vWSmYsZ0pnMkTWR0rmLqWgFCYohEFUiUXQFFCAo7DDOj22
	 aAGbw8e8iJdsQ==
Message-ID: <sashiko-outbox-255397@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC v2 12/21] selinux: revalidate inherited files before
 taking exec_update_lock
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christian Brauner" <brauner@kernel.org>
Cc: "Jann Horn" <jannh@google.com>, "Linus Torvalds" <torvalds@linux-foundation.org>, "Arnaldo
 Carvalho de Melo" <acme@kernel.org>, linux-perf-users@vger.kernel.org, bpf@vger.kernel.org, selinux@vger.kernel.org, "Kees
 Cook" <kees@kernel.org>, linux-mm@kvack.org, linux-security-module@vger.kernel.org, apparmor@lists.ubuntu.com, "David
 Hildenbrand" <david@kernel.org>, "Peter Zijlstra" <peterz@infradead.org>
In-Reply-To: <20261207-work-exec-update_lock-v2-12-74de97910ece@kernel.org>
References: <20261207-work-exec-update_lock-v2-0-74de97910ece@kernel.org>
 <20261207-work-exec-update_lock-v2-12-74de97910ece@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 23:36:46 +0000
X-Stat-Signature: 6dpnwn3t51fezdtcz5zemhmns5ho8hjf
X-Rspam-User:
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 9484F1A000C
X-Rspamd-Server: rspam01
X-HE-Tag: 1796686608-537219
X-HE-Meta: U2FsdGVkX1+sV5297SBBIBTH447Aet1U+8HwzkUAZSGn49oueZi1lPfNkUEbcu+t7kPc7Cul6jX11kZ2mHRdzK8IPUFHKv0aVqCeyqjeyUXOY/IYsSL6OsEwZDqzFpt/r6eGr6Uvt4LffEM3U+2s+ZgBiSeK1Pnlj9fDeSGZirqG/qIUzPfJ6z4U9bzcPJ4/FFKcy4ta3irGJnXfU8e6GrNsu3ktPOeUWclZKIMR8eBKRswP9IQM0q8MgCgXbjmP1/akG3jlWvzpfVCbb9MxxAZhw/5RPYEP7BMIghsDvEAlREE+uZcDBKeXP6WjVF4Tr+Pd4c+fpN57+2+QgqpT3s6ndSbC1D5yZramVZDbTUst9WFpup9YMc+YnwKTMkxjbNxhyLwW6MbkXbFwNqUGwZMbf6ybAOyOmTkxsZNL+Bv44PJaeMsOA81iLndriM2DXJP2wbPk0QJGpPAFfMFrf+JadkhQlEirlDjMn2ebdlIdnytDPAS2kMaY1LL6vTq3K4yagfyy3HQ9TnipcXpwnJIgUyTJdeTx6mVsLCSqZGUBVIB4evDXGBi3AKwQkpR9D109xMeJ+UGVnte2VySt/W1+1/TGvLtTIKfIyQIkrAtB0InF+KpNfjlfhmCIdQMx5eQI3lT5JM+NXRpu1x1B4TyUJBF/NxNVTdZTxx65bULmtHGtipqM3HAxoB5rjZ9K3AFdigy1NNco/LabpGDX6pfkFSRYoLaVOT3PqMWN75Icv+dl9tThsH8mzcy7a0QBWUgqqEQfo4IkPALPsDY2PHGELB5e8wC4/dYYDSJTrPwg//8IOuQlni1ES+0p35OMInfnEHDPTKZQ0A2Wu4ZwhoWG95VH+T8p0tQIgb5XiV2/erdPu9qs336+/VN9D2JtLlyKYl5dk9kay0trPOFXxAuWkj4Zp8MuIn+QTyy4mD30CUuFaejFXqTNB0b2fi3AWvz+nDu+VvWq7OcLm5W
 l5pyFsuO
 7+f2LSB075qLOdIbGB7zKm43Kux1SZ9pBDfC0TrMmYAg+QJapXq6CV5hTvZNtH1Shp3NwlVYiQnNqcQAoSa5WN+5VIjcyNpcso66XqieZOgpLuq5vtPo7sgdiLJFxALZKkjmhM/FC2pH5kSzPQlm4o2a3vsnKmP5xExIFFJd+e+m3uEs/TJpp7NomFvPMuDlHnn4hbpwkVclTpvFBjHRa5xPxA2UBHT5B1DuHmOT0/wlH4dEY05OOsPOvsVxSuenkJxEDj1ZGiatAOF1uOfsDtZlBk8Tvqcul68QP252NuokDg5nV1kJuwUZdn3MsMZPqettsrF1RZ/wmB7U3M7/Ji9dnYO3lz+TPAIeAp0jKbCWNg8G8O4hEpwKK5uaoHjuIWhmQc2g6smuht7ezRZarAlhmEPk2+w79u9q124ucb4yZQ0ZjGmzKnYXfItJI073Po3Hk+YSEAsBVSBc+Qvl+0VwKpe5L5ktFHOGcSpH4yQdzSfq6jW1RZQcKJtK/eI/OUe5TbIWVvC7gKIAHQ75pPQ4cNpPzhU/QFyfic+pkD+8Ot1Od+2Kt0UW141+MkEvB9alKUfMZxqwPrGPZ1g2XGw2Bl9YMC419m6LYLjFDXCr8Jus5UJttNk1Z8sMgQKkLLNM5DjmvfCsIpWMMcWrvYNDVhhWylvwaG5x/hje9B1w6X1hjmdHbVhL9VLxIEBW/aon4NeAFoV73iXs8pr0e/VcvJlUS3U/hPiIf52BTvbR8W1pFLJkFdzFLIFNlIMVJut426nMPa2hJs7HXVKljuUpxpzPrMB00gmaEXdZsbW+7apbXwsZat+bgU5oDFFgpMch42f2lrvnzEWcM6qk/8ohtFQJRbBrHaKKcibQx8cdhUHKLiDF834rseJdubBnt0hYa
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] selinux: no_tty() runs before flush_signal_handlers() on exec
--

commit 0bb3d3afc2ce9f3bf0eaca18ffdbb6f470a99f18
Author: Christian Brauner <brauner@kernel.org>

selinux: revalidate inherited files before taking exec_update_lock

This commit moves flush_unauthorized_files() out of
selinux_bprm_committing_creds() into the new selinux_bprm_revalidate_files()
hook so inherited files are revalidated before exec_update_lock is taken.

> diff --git a/security/selinux/hooks.c b/security/selinux/hooks.c
> index ebad9760038b8..9e12bf079a829 100644
> --- a/security/selinux/hooks.c
> +++ b/security/selinux/hooks.c
> @@ -2531,6 +2531,20 @@ static inline void flush_unauthorized_files(const =
struct cred *cred,
>  		fput(devnull);
>  }
> =20
> +/*
> + * Close files for which the new task SID is not authorized. Called befo=
re
> + * exec_update_lock is taken as closing files may block in the filesyste=
m.
> + */
> +static void selinux_bprm_revalidate_files(const struct linux_binprm *bpr=
m)
> +{
> +	const struct cred_security_struct *new_crsec =3D selinux_cred(bprm->cre=
d);
> +
> +	if (new_crsec->sid =3D=3D new_crsec->osid)
> +		return;
> +
> +	flush_unauthorized_files(bprm->cred, current->files);
> +}
> +
>  /*
>   * Prepare a process for imminent new credential changes due to exec
>   */
> @@ -2544,9 +2558,6 @@ static void selinux_bprm_committing_creds(const str=
uct linux_binprm *bprm)
>  	if (new_crsec->sid =3D=3D new_crsec->osid)
>  		return;
> =20
> -	/* Close files for which the new task SID is not authorized. */
> -	flush_unauthorized_files(bprm->cred, current->files);
> -
>  	/* Always clear parent death signal on SID transitions. */
>  	current->pdeath_signal =3D 0;

[Severity: Medium]
Does moving flush_unauthorized_files() here cause no_tty() to run before
flush_signal_handlers() and break SIGHUP delivery on controlling-tty
revocation?

In begin_new_exec(), security_bprm_revalidate_files() runs before
exec_mmap() and flush_signal_handlers(me, 0).  Previously, no_tty() ran
from selinux_bprm_committing_creds() after caught signal handlers had
been reset to SIG_DFL.

When a session leader in the foreground process group has a custom
SIGHUP handler and transitions to a domain denied tty access and
PROCESS__SIGINH, no_tty() -> disassociate_ctty(0) -> kill_pgrp() sends
SIGHUP while the custom handler is still active.

complete_signal() then sees sig_fatal() as false and queues SIGHUP
without setting SIGNAL_GROUP_EXIT or SIGKILL.

Since flush_signal_handlers() does not promote queued signals,
selinux_bprm_committed_creds() sees !fatal_signal_pending(current) and
flushes shared_pending, silently dropping SIGHUP so the new program
survives instead of terminating.

Additionally, when SIGHUP is already SIG_DFL, no_tty() now sets
fatal_signal_pending(current) before exec_mmap(), allowing a contended
down_write_killable(&tsk->signal->exec_update_lock) to fail with -EINTR
and abort begin_new_exec() before commit_creds().

Since no_tty() does not close files or call filesystem ->flush()
methods, keeping controlling-tty revocation in
selinux_bprm_committing_creds() would avoid both regressions.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-work-exec-=
update_lock-v2-0-74de97910ece@kernel.org?part=3D12

