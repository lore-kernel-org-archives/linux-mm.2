Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3E207606A6A9
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 00:34:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l1Cm1pKr
Received: by kanga.kvack.org (Postfix)
	id 5F6176B00EF; Mon,  7 Dec 2026 19:34:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5A6B76B05B2; Mon,  7 Dec 2026 19:34:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4BD086B05B3; Mon,  7 Dec 2026 19:34:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id D78A86B00EF
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 19:34:41 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id D9A831C3448
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 00:34:39 +0000 (UTC)
X-FDA: 85518945078.21.AC54FFD
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf02.hostedemail.com (Postfix) with ESMTP id 341D280010
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 00:34:38 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=l1Cm1pKr;
	spf=pass (imf02.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796690078;
	b=8Y5y8DGeUQj2bh5o1EkDHbrs8MEO1BJDbHfPEizwmo1yzSHsL3yYQj5a1bYOfFfUDZnntG
	9DZWd8ZXUQvXQp1uwutst/qxCE2mL0K+YwDnCaW0pZpU95zlgiEqgIJEG2AUgbWxHuMr0Q
	894/bs5HHIiiZTi4+jL7A2POf/5/wYY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796690078;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=cZ3w2qWPPcBKMe4mU3V23nNmgg7Zt9FWzf0AVORvg0I=;
	b=JpbSjJjA99bSDld1rtA+sJN7jIa1XnOMqW1aIFEs3dB+8xGJy9ueUVgVw/LUgQby8Y6B6y
	iccEAX6xmzI6kVJCWQmk10zSMP2zB5RlbtJKoyu0HFmiC8HBisPIFuY7zPwMKyJP492k9p
	JNl4vTenoYqakc1VwAsH4S5kKbsNJ0c=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=l1Cm1pKr;
	spf=pass (imf02.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 15327446C1;
	Tue,  8 Dec 2026 00:34:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6AE7F1F00A07;
	Tue,  8 Dec 2026 00:34:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796690077;
	bh=cZ3w2qWPPcBKMe4mU3V23nNmgg7Zt9FWzf0AVORvg0I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=l1Cm1pKrohJBupNuswfyt4eNZUWVYSpzZaoNEnD7gLgtDbn93i5LG2s1834FO/kF8
	 rnhN7Y03s+3tCTHSOs6ena/ArmVz6fLrXIgQZLdmXHsWyngmxJJFYfvVbY6gHEGJBn
	 mlZv8JoPIPoGjzPayrthhj5AdjiuJMJrZIFxmZrBlLA6nKO0YDTdB2V/fRHNkYAm5P
	 WV3W1cDYtKLHJWeHn0toLza8306ndHS7Lfd/EDxF4ulbq5RvmwXd+MNmJBorg9eWRN
	 AA1uEthhz3YPLKeKoy1JJtnAVgmQhO9m+LuoFgX84VrPp9F76DJg5jAcROVgIWV8+C
	 /E1Uwp9dP8wQw==
Message-ID: <sashiko-outbox-255467@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC v2 15/21] exec: switch time namespace after dropping
 exec_update_lock
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christian Brauner" <brauner@kernel.org>
Cc: "Jann Horn" <jannh@google.com>, "Linus Torvalds" <torvalds@linux-foundation.org>, "Arnaldo
 Carvalho de Melo" <acme@kernel.org>, linux-perf-users@vger.kernel.org, bpf@vger.kernel.org, selinux@vger.kernel.org, "Kees
 Cook" <kees@kernel.org>, linux-mm@kvack.org, linux-security-module@vger.kernel.org, apparmor@lists.ubuntu.com, "David
 Hildenbrand" <david@kernel.org>, "Peter Zijlstra" <peterz@infradead.org>
In-Reply-To: <20261207-work-exec-update_lock-v2-15-74de97910ece@kernel.org>
References: <20261207-work-exec-update_lock-v2-0-74de97910ece@kernel.org>
 <20261207-work-exec-update_lock-v2-15-74de97910ece@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 08 Dec 2026 00:34:36 +0000
X-Stat-Signature: at8mjeiwi7ug6cgxpaq4nraeuaoquki7
X-Rspam-User:
X-Rspamd-Queue-Id: 341D280010
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796690078-527142
X-HE-Meta: U2FsdGVkX1/N9AukCtvdOKfgAF7IkdNAx7BXuT0oz2QNrYUc0o5YzBvcyOBErcIoEmcFMz8EkDzj0xIu2Z5BSRWQVKfyS72L/2FVH/ZxtKVGovw1lN2PoGBINp/NApjPtlXI+JRIdOAAmIJEQj7oJ8FAGtowIaSGoGzdnzHvD1/3s61BYyCoJ8nmUTXvYMtFZb6TZPYdXx9rSakd2K/kiFQXoFXNUkeTcjsyUBjNFO13HfeIJ5xfiZcFw1qjHGkvqukbt+dvAGTbSstC1ODi1Owp2PXA7TAVQUKr2ZGIn8y6FvIfjHtKR/qHY9GRfiVyZBV338hS6dDCkbK3qgVbebbcKFW/0HGgJ067CSPgSdUeocu6hvDJeDXMCdiaVr0IZMz1aw2lw50UTUMvScsRQPP3pO0TlFR8FMcAv02ljoCImd4QUwAUzmU/wFzwdzX9D7SGddK0P0ITk5FjP8kU0H6j9JbUFMV2yBesy0DH6OzI8c6iE83KRzL+ZBK8UT6Ox9Oc2tWBel9/16qYtst1vDpcIChmHaxlGe/lt7K26lhdNnbviGfZV8ecqntusogRXPoeDOXR6Zr46seVME2YLansMQwJP34nkt0PZ86GkyMzcfuC2Qp4bMxT5cZiDrDPX4xE0M+WWxAPHYsSfeiC2PVLc3IT2oRkp9gXT3oOjkrgRbSjiS+t1pNyRdDiVwVqPDzbeUypSa42KREXdo3dDoNxkpnuTyjqe9bXkYgU1IBo0Cn7M4ShMVlHx6aBqiA+KZ4hWrbTmmwCuf9n89JIz8GO2w2cpQrfObDzoHRpz1jTLAjVPwrMq1jJgNxU3QeuZdWyw9PyuEKd6e6NTbXIKbXtAuc+X/TRyeOX8tNMzHQ083PIoyxR1521QH0Rts88A1YsdSHK1/o06SR0ZBOv05tJ8QMYpgNfb5VozQqalBHe8NoZSVIZmx3cnEItaD3qm2dGLvJLwpEDLa5Pxm4
 8eb1Y9lz
 4zIq10+eea8GmzJGC8HV+Ss41JiFnR/dhR2JLJ60OEb7ZWMk6U0ENAEsxq6ehlmM+f19cDVwTZ/SG6sPXV2ovu6LnCS67yJW49TRZM1FiI5M6pQnd7zE+nU5yM0H09GEB4LBnZrU7haNYIrMjrvXxAm5so1Z6pUiYeE/22J3Pl/937EUPV+tN8VQ//X2wDhGFFqw0iLuFcdtpjZltXpvDPSUv2oLUFJJZ5ffHRzGcvK0poPOYlHX31hXPuHp/4iOosVfQQE9Dz8wUrpToim/Rdjgxfu/Bb3BIHyxpJhwJVNo/9Y1W2sKs2rNPfoTSrVHtabIZu+hvk6/ovp+ozOBP41Ce3aXK3hzbCSZwDCWfpuM4g/E5R2ocmOWJQPNzakukUsBWWNGWN91RmeMHsmTO3sx+i3dZT0ieEpkkJ4YUTwXZnAnqdybkA9rZvlS+cLAD1k3FXWvwPFGg+DHGzfQeYoNV2XCjIEC8ZvntP2h7ud5orW9MqHiv83+5T3EttRnyrPpCH7KUrQP39eommd8WXRCaI/PDkzCIYcfsIB2oslxS8J6awPyi2p4JrvCzhQcMGc/Kxqr6bZa9DjYgJccfjNaNfzCwDmLskonH/mJrBqWAVTv8V01nrsSW9Fh2CMva3obMscgigDZMMvyN9VrBXMXkHe++R/+6QlSnLQS090VEtECAKFrxbkXVSwee3E14KF4/ljQo1ACqu1sTo+9SjH4fuUEfYYnPC5TmdCeoesWO+4J8GadYLPRg55EZ3Vzyo1Xxd1p+yj3Wts8y/lC59+mrY8GzjrySM839wGUYiIDESX1AekKIBlDMz8CblERcZiUoeLv0SH3n2HAiB63QdtGdyryC2vvYLwjMxMIME+XblD0aTv1c4ETav7dzAiJpqfv2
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
- [Medium] exec: exec_task_namespaces() after exec_update_lock unlock
  races readers
--

commit 52ca31fc3d4a46da3022efa465ae357cf75d1f26
Author: Christian Brauner <brauner@kernel.org>

exec: switch time namespace after dropping exec_update_lock

This commit moves the exec_task_namespaces() call in begin_new_exec()
from under exec_update_lock to after exec_update_lock is dropped and
security_bprm_committed_creds() has run.

> diff --git a/fs/exec.c b/fs/exec.c
> index e039313cefee9..0771d98434a4d 100644
> --- a/fs/exec.c
> +++ b/fs/exec.c
> @@ -1272,10 +1272,6 @@ int begin_new_exec(struct linux_binprm * bprm)
> =20
>  	bprm->mm =3D NULL;
> =20
> -	retval =3D exec_task_namespaces();
> -	if (retval)
> -		goto out_unlock_exec_update;
> -
>  	me->flags &=3D ~(PF_RANDOMIZE | PF_FORKNOEXEC |
>  					PF_NOFREEZE | PF_NO_SETAFFINITY);
>  	flush_thread();
> @@ -1353,6 +1349,11 @@ int begin_new_exec(struct linux_binprm * bprm)
>  	 */
>  	security_bprm_committed_creds(bprm);
> =20
> +	/* Switch time namespace now that the task has a new mm. */
> +	retval =3D exec_task_namespaces();
> +	if (retval)
> +		goto out_unlock_cred_guard;

[Severity: Medium]
Can moving exec_task_namespaces() after dropping exec_update_lock let a
peer open the pre-exec time namespace under post-exec credentials?

proc_ns_get_link(), proc_ns_readlink(), and pidfd_ioctl() for
PIDFD_GET_TIME_NAMESPACE hold exec_update_lock to keep ptrace_may_access()
consistent with task->nsproxy.  When a non-dumpable or privileged task
calls unshare(CLONE_NEWTIME) and execve() into a dumpable domain:

CPU0 (execve)                      CPU1 (peer)
begin_new_exec()
  task_exec_state_set_dumpable()
  commit_creds(bprm->cred)
  up_write(&exec_update_lock)
  security_bprm_committed_creds()
                                   proc_ns_get_link()
                                     down_read_killable(&exec_update_lock)
                                     ptrace_may_access() <-- passes
                                     ns_get_path()       <-- old time_ns
  exec_task_namespaces()
    switch_task_namespaces()

This lets the peer obtain an nsfs fd to the pre-exec time_ns, leaking its
identity, pinning it alive, or entering it via setns().

Separately, because task_exec_state_set_dumpable(TASK_DUMPABLE_OWNER) runs
before exec_task_namespaces() freezes frozen_offsets via
timens_set_vvar_page(), a post-exec peer with CAP_SYS_TIME in the new time
namespace's user namespace can write /proc/<pid>/timens_offsets first.

Preparing the new nsproxy and freezing offsets before exec_mmap(), swapping
current->nsproxy under exec_update_lock, and deferring put_nsproxy() until
after the unlock would avoid holding exec_update_lock across allocations
and teardown without opening this race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-work-exec-=
update_lock-v2-0-74de97910ece@kernel.org?part=3D15

