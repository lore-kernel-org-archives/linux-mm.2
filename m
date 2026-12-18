Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D9CAE606A32D
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 12:15:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QIvn6PTV
Received: by kanga.kvack.org (Postfix)
	id 8467A6B05CC; Fri, 18 Dec 2026 07:15:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7D06B6B05CD; Fri, 18 Dec 2026 07:15:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6C0026B05CF; Fri, 18 Dec 2026 07:15:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id ED38E6B05CC
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 07:15:41 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 5799D8072D
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 12:15:41 +0000 (UTC)
X-FDA: 85556999682.29.C5A06A4
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf23.hostedemail.com (Postfix) with ESMTP id A35A914000E
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 12:15:39 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=QIvn6PTV;
	spf=pass (imf23.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797596139;
	b=TejjgW9wB65gAhehy+izVgXjdXAaWAIQCauetChrZPRbZr4Tqm1sYTR5qmAJj9mSvBOLTN
	O0KgzIPJQrSXwNiuD9G8jywn61agwykrtGCkQpG3MnXUoEhCzFhZw/ebo2jOFgR/yLQSfs
	r6cFXuPggFx6fyWmUMlRqIlB1xaPBcc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797596139;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=fzf7MM2C2FyEAR5jHxdeC6PpRKhqrmMaMDY8TtVMnck=;
	b=Qi8Ss7tWu9McILlsGqwJEdMF+4NmuciRYzJ5W6ww48a5z1D8acun/kVNkazgCtpA0OHi/Z
	RNS9eRlxgmiCNxUblEIWgJuie2RxG+e2P0kkS9c7hk94otVe62x0zLK0qc16uptgW1Em3K
	Fj/InucdD92gj3Am6YGqTpvne+8qaL8=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=QIvn6PTV;
	spf=pass (imf23.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 60187611F7;
	Fri, 18 Dec 2026 12:15:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CD00E1F000D9;
	Fri, 18 Dec 2026 12:15:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797596138;
	bh=fzf7MM2C2FyEAR5jHxdeC6PpRKhqrmMaMDY8TtVMnck=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QIvn6PTV3PnrC/gichoAEOVSdmTfQaoVnK6gTBzEPFOHnrhQieBWdQaVChKqYXXy5
	 v9pBjTqzxT7qoliCCn1OOa+d4RbebLN/+/uXdpdaGKeVfvrny0h3H836eXFzYexTyB
	 Q9OfDpjQxdIu6CDq8bzwsEKRgdF88PhcM3nCGXxrT9/anxnJFAqqu9mXN7fvSOzgbZ
	 36AkOO/osz2aakFIfi4X49Ru4MzR7HPYp7pjabkEu4hPBOEsiQ51osVwRj8mSZU46W
	 qhsCu74NutQp7ThY8yHXw+7CKQPydbpsTcD47TDOE/QIVrLaZ+wBA3bapQxmLYNtPI
	 UVDh1XSKSrWaA==
Message-ID: <sashiko-outbox-277567@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v5 5/6] kernel: add KAP checks for unshare and setns
Reply-To: sashiko-reviews@lists.linux.dev
To: "HARIHARA SUDHAN. R" <harisudhan@armoriq.io>, bpf@vger.kernel.org, linux-mm@kvack.org, linux-security-module@vger.kernel.org
Cc: "Liam R. Howlett" <liam@infradead.org>, "Serge E. Hallyn" <serge@hallyn.com>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Ben Segall" <bsegall@google.com>, "David
 Hildenbrand" <david@kernel.org>, "Dietmar Eggemann" <dietmar.eggemann@arm.com>, "Ingo
 Molnar" <mingo@redhat.com>, "James Morris" <jmorris@namei.org>, "Jonathan
 Corbet" <corbet@lwn.net>, "Juri Lelli" <juri.lelli@redhat.com>, "K Prateek
 Nayak" <kprateek.nayak@amd.com>, "Kees Cook" <kees@kernel.org>, "Ketan
 Bhardwaj" <ketan@armoriq.io>, "Lorenzo Stoakes" <ljs@kernel.org>, "Mel
 Gorman" <mgorman@suse.de>, "Michal Hocko" <mhocko@suse.com>, "Mike Rapoport" <rppt@kernel.org>, "Paul
 Moore" <paul@paul-moore.com>, "Peter Zijlstra" <peterz@infradead.org>, "Randy
 Dunlap" <rdunlap@infradead.org>, "Shuah Khan" <skhan@linuxfoundation.org>, "Steven
 Rostedt" <rostedt@goodmis.org>, "Suren Baghdasaryan" <surenb@google.com>, "Valentin
 Schneider" <vschneid@redhat.com>, "Vincent Guittot" <vincent.guittot@linaro.org>, "Vlastimil
 Babka" <vbabka@kernel.org>
In-Reply-To: <20261218115947.11385-6-harisudhan@armoriq.io>
References: <20261218115947.11385-1-harisudhan@armoriq.io>
 <20261218115947.11385-6-harisudhan@armoriq.io>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 12:15:36 +0000
X-Rspam-User:
X-Rspamd-Queue-Id: A35A914000E
X-Rspamd-Server: rspam03
X-Stat-Signature: p6kghzai6eyufym5eb599axs55c1o9au
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797596139-861257
X-HE-Meta: U2FsdGVkX1+FciHnve7sKwJhqLkT95ka4o4dVQ1I9a75PML9zK0tsf1dmwGB/TZRnK4wMv6VsBVYJg+7pb0Z9O9JEsQEbCBkemzlXNRv0ORRNIipCBRS0NDkFxydGbPhVBnIqO9noOTb2zCLlJt5ebRHHPjoxDfXwTrgkKarbqzfW7wfZVriBoMZ7gzxs6UXbkWh0hYblEcqmhYS2G9h1Orc/r+8kB4U55b7XBdXxpH2Ae3rVMiK44mwmZsFQAjl4yJO0YhnY3X2gb3Or8Q3qb48D7JGOZJRk1i+/i09vYCwuijzyNpBuiQWwIzIdYjKwhKFhHAY0p+EgfdLRUBMuW+TXqoYJbOze8Hdhft1FjIlCwtGMicnaqRKhG4eESjldqiAPxwGzMRcRN+QuxbxaPSxOUkEfuO/vmPMFhviszKqr2GbxCBanr2JfJh1j9NJYHqYB3XYWhOnHnDtM/AMlV3+3JazO5kCU7m5/eRqOPMPQuzXcDYSFZUdoMmmqDlOwnH5XPj147/3ans081H7cW2M4glsQvD52CAYMjNcx7pZxXefE4Wa4tpn3Zx7zQBCtIoZ/EZ1s/llJg+cq0EWJHOjW7++FkfLtm4qmbKteud4zDzL2WsNPHQXCSJ4q5fvP9LnanxS1Ok1fYUv2simqpzn1CTLGNcViADH8Ew6jZ6D1O+YoRhkfepq7meVlnanhV/aOpcNIgkPSQvwkvr7BGd7SDJ5h7NFeVdx7E802ALqcP/0a/YVo+4OEL//KsDJ0GLcmlsYOTj6qh2mjSNkhYRDlRc2EmG/3h7EO4EskMMGmJ0Kycap52DmcjhUh1c+aWr8+DH1ZG65aR8QezkIl4xUf1qpKqkWM+Miao+Fvcl8nr6tdo+b5aQ35lt+HRzSGhK6cEEzqL4dUkGLk2cIn/THTf2FYZLgTjmEqwUSfhUSzCm3492gMxUXOvMiv/tvbOX40MquHS6RiW9jKc/
 qxIC4TMR
 0ovvdNDWFAOwp6EG6ubtLZn2VJEA+Apus6x4hjWtglcA21QxdUS1Z3aLSAR0yR8IQk7ZIy/l5eZcEfxp5bQ4KlvEOazdyH4CGHu59U69F+Uf/vwgCUY2ISq4JHzm2sp8HkM/sz+LNduICQ4iBpziP7j20XalAgOcFBYd0j/Iy00llCc0HMnv/x2HVzQ7v4zalfKs9ssO4gW5EsVxMYYrTsdk8GyyDq77+o46uLgJZ+xpwF0ARC9WwZPQXVziesBH1QMRoysv3xXv3sCadWGSo3j1DdWrh2xJNd9l0Hdaa2vu8yJHPTtku8s155Dj7GSEIWfZDLhGUj7Wfzwtb9/55gHv7sUEgFSJrZjc8hdCxDholX2GjH/5x4B8h513UNbtp9mXKBMOxrtWfuzm8rRrZQQ/lEKQbpsevhFEOxOJN4S9EE9WG55VvgjpxkSA2tBqNeLQhpKOLc0l93X7EXCDealyJ2ymX4csVNZJBnTBtZpQeupIVnI59/I1+HLRxTsOFfFC31vehwYVA13V4w+qpBbTSdYZXg3SF/S/qcDoNiPV3mYZjzliCZQzcEpqYXh8pOQagw5syfB9ZjRnIr5zB+LYy7/8XWPf+9ih9e0CeWh7VYRKSinz2/8cwGJKmW9w3u3ovK+OmVH6vHY77uvzBALIWVu2x8yg0CjOytnfTUyAp/UuL3xqDQonc55uljhkczsRDmW8JLoWcbvYJbFgbjyAXwC65pdVmAZ6eKAKoadwJusMzI/busVCriw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] kernel: unshare() and setns() call KAP directly instead of
  LSM hooks
- [Medium] kap: unshare(CLONE_NEWUSER) skips user:unshare and checks
  user:create
- [Medium] kap: data races on kap_task_state in unshare(), setns(), and
  bind
- [Medium] kap: non-atomic per-flag locking in
  kap_check_namespace_flags()
--

commit 60b451ec08bf8a36dfd6ad50e69d6e91a1069581
Author: HARIHARA SUDHAN. R <harisudhan@armoriq.io>

kernel: add KAP checks for unshare and setns

This commit adds direct calls to kap_check_namespace_flags() in
ksys_unshare() and SYSCALL_DEFINE2(setns) to enforce KAP authority checks
on namespace transitions.

> diff --git a/kernel/fork.c b/kernel/fork.c
> index eb198c8dfdc71..4216a2de3eb69 100644
> --- a/kernel/fork.c
> +++ b/kernel/fork.c

[ ... ]

> @@ -3276,6 +3277,9 @@ int ksys_unshare(unsigned long unshare_flags)
>  			 current->fs !=3D current->real_fs);
> =20
>  	err =3D check_unshare_flags(unshare_flags);
> +	if (err)
> +		goto bad_unshare_out;
> +	err =3D kap_check_namespace_flags(unshare_flags, "unshare");
>  	if (err)
>  		goto bad_unshare_out;
>  	/*

[Severity: Medium]
Should ksys_unshare() and SYSCALL_DEFINE2(setns) go through generic
security_*() LSM hooks instead of calling kap_check_namespace_flags()
directly?

Hardcoding a KAP-specific call in core syscall paths breaks LSM layering
and prevents other security modules from stacking on unshare() and setns().

Bypassing LSM static-call dispatch also adds overhead whenever
CONFIG_SECURITY_KAP=3Dy, even if KAP is disabled at boot or the task is
unbound.  Because kap_check_namespace_flags() has no early readiness or
active-task check before its loop, every call iterates kap_namespaces[]
and formats target strings before kap_skip_current() returns 0.

[Severity: Medium]
Can unshare(CLONE_NEWUSER) silently bypass or break user:unshare policy
rules?

kap_check_namespace_flags() skips CLONE_NEWUSER whenever operation is not
"setns", deferring the check to unshare_userns() -> kap_userns_create(),
which checks "user:create" instead of "user:unshare":

security/kap/kap_lsm.c:kap_check_namespace_flags() {
    ...
		if (kap_namespaces[i].flag =3D=3D CLONE_NEWUSER &&
		    strcmp(operation, "setns"))
			continue;
    ...
}

Because Documentation/security/kap.rst documents namespace targets as
TYPE:OPERATION for unshare, an explicit allow rule for user:unshare fails
with -EACCES, while a broad allow paired with a deny for user:unshare
allows unshare(CLONE_NEWUSER).

On combined calls such as unshare(CLONE_NEWUSER | CLONE_NEWNS), this also
logs a namespace_allowed event for mount:unshare and allocates new_fs
before unshare_userns() later denies user:create.

> diff --git a/kernel/nsproxy.c b/kernel/nsproxy.c
> index 3fb1595a4a593..d41d7f5e94589 100644
> --- a/kernel/nsproxy.c
> +++ b/kernel/nsproxy.c

[ ... ]

> @@ -589,6 +590,10 @@ SYSCALL_DEFINE2(setns, int, fd, int, flags)
>  	if (err)
>  		goto out;
> =20
> +	err =3D kap_check_namespace_flags(flags, "setns");
> +	if (err)
> +		goto out;
> +
>  	err =3D prepare_nsset(flags, &nsset);
>  	if (err)
>  		goto out;

[Severity: Medium]
Are there data races on kap_task_state when a task is bound concurrently
with setns() or unshare()?

On setns(pidfd, flags), validate_nsset() -> ptrace_may_access() ->
kap_ptrace_target() reads active, epoch, and igroup_name of both tasks
without holding kap_lock, while kap_bind_pid_locked() sets active before
updating epoch and igroup_name:

CPU0 (setns pidfd)                    CPU1 (kap.procs write)
validate_nsset()                      kapfs_write()
  ptrace_may_access()                   spin_lock(&kap_lock)
    kap_ptrace_target()                 kap_bind_pid_locked()
                                          state->active =3D true;
      if (child_state->active)
        strcmp(..., igroup_name)  <-- torn read before epoch/name update
                                          state->epoch =3D igroup->epoch;
                                          strscpy(state->igroup_name, ...);

This can expose a stale epoch or partially copied igroup_name and produce
wrong same-igroup or igroup=3DNAME authorization decisions.  Acquiring
kap_lock in kap_ptrace_target(), as kap_task_alloc() already does, would
prevent the torn read.

Separately, kap_check_namespace_flags() in both setns() and ksys_unshare()
calls kap_current_task_active(), which reads state->active without
kap_lock or READ_ONCE(), racing with the plain store in
kap_bind_pid_locked().

[Severity: Medium]
Can a multi-flag setns() or unshare() be authorized across two different
authority snapshots?

kap_check_namespace_flags() acquires and releases kap_lock per flag inside
kap_check_current_target_emit().  Since kapfs_write() (KAP_FILE_AUTHORITY)
and same-epoch kap_install_locked() swap igroup->compiled without changing
igroup->epoch, an update can split one syscall across two policies:

CPU0 (setns pidfd, NEWUSER|NEWNET)    CPU1 (kap.authority write)
kap_check_namespace_flags()
  spin_lock(&kap_lock)
  check net:setns (Policy 1 allows)
  spin_unlock(&kap_lock)
                                      spin_lock(&kap_lock)
                                      igroup->compiled =3D policy2;
                                      spin_unlock(&kap_lock)
  spin_lock(&kap_lock)
  check user:setns (Policy 2 allows)  <-- split-policy pass
  spin_unlock(&kap_lock)
commit_nsset()

If Policy 1 allows net:setns while denying user:setns and Policy 2 does
the opposite, setns(pidfd, CLONE_NEWUSER | CLONE_NEWNET) succeeds even
though neither policy permits both.  Per-flag locking also logs
namespace_allowed events for earlier flags when a later flag fails.

Holding kap_lock across all flags evaluated for a single syscall would
make the check atomic and avoid repeated lock acquisitions.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218115947.1138=
5-1-harisudhan@armoriq.io?part=3D5

