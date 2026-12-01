Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A7734606A331
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 04:02:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ADvl0qxB
Received: by kanga.kvack.org (Postfix)
	id 9FDA16B00EF; Mon, 30 Nov 2026 23:02:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 987776B05B1; Mon, 30 Nov 2026 23:02:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8281B6B05B2; Mon, 30 Nov 2026 23:02:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 458A66B00EF
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 23:02:51 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id BF3B9140D0C
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 04:02:50 +0000 (UTC)
X-FDA: 85494068100.15.FCF6CC9
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf03.hostedemail.com (Postfix) with ESMTP id 1A00E2000A
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 04:02:48 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ADvl0qxB;
	spf=pass (imf03.hostedemail.com: domain of jarkko@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=jarkko@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796097769;
	b=pnzd53mifZAzZ8txTZLCaG6jk/lBlU8pSRuCcJJGT/2353tG0c553tay2iMxngfk8bdpOi
	wVRqRs5GiVIbxtanNJBmbn3gkk4lvEeYf1DMmyybVJ3cFXMNJlKAp7qf9Bt3dlFVfABEO9
	3UEPWLxOWKU/2Rnm4xaDNZ1nMQjARck=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796097769;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=qXEydyjw3f2SXt3Sk+5vQm+XeGGfQ63MwTlVrqLywCs=;
	b=7vv2Qs0ULXmF+Iz04Je1WwuSmUaDlnBQPdMVgM49WggUAQanX6PPHXUpv/Do+m3CWm9JdX
	3rQkjsr752qaM2Z2AReYodyNDoS1zuEju8KBc8PGE0nGO9X2k2oUEnaO8d/RocMQukDilV
	jb0Ft/5Kz0AMX9FhLbaxi8qi9Ft3xh0=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ADvl0qxB;
	spf=pass (imf03.hostedemail.com: domain of jarkko@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=jarkko@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with UTF8SMTP id 7596B605FE;
	Tue,  1 Dec 2026 04:02:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 5CB201F000C1;
	Tue,  1 Dec 2026 04:02:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796097768;
	bh=qXEydyjw3f2SXt3Sk+5vQm+XeGGfQ63MwTlVrqLywCs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ADvl0qxBN/hMmYgKPufs5rjP1UnehRkUpp4hz+mkN2KrlMJ9ZaNdbxPRVsPMvMQb4
	 nQkff0MvkG7reNTpdrUFImj95VcXBSVvow0IW1TnXgYgM0Q+DTBw2NxxAGRhUF14TU
	 Dmh5hRbhdf+MwV3VicrAWJa0HGVON+k8enIpFvEzrbrsomaXlzOtwqod7D2Kf/9oYJ
	 4mKNsSu1+aeUFnZl4xraoo2g2pNMJ7lTRVHwadISEb49c8uBhYOJBi2PVWHyJ+/LTy
	 ovd9v6VomWV1YIuddFNmRdn4M0PbHmnvY8vm+b7ZJ2pOt1GlndLL8FQYLM4hU2NDlU
	 T1JTSB6UP9npA==
Date: Tue, 1 Dec 2026 06:02:44 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: fsdevel@vger.kernel.org
Cc: bpf@vger.kernel.org, containers@lists.linux.dev,
	linux-api@vger.kernel.org, linux-arch@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-fsdevel@vger.kernel.org,
	linux-integrity@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org, linux-mm@kvack.org,
	linux-security-module@vger.kernel.org,
	Aleksa Sarai <aleksa@amutable.com>,
	Alexander Mikhalitsyn <alex@amutable.com>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Alexei Starovoitov <ast@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Andrii Nakryiko <andrii@kernel.org>,
	Andy Lutomirski <luto@amacapital.net>,
	Arnd Bergmann <arnd@arndb.de>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Ben Segall <bsegall@google.com>,
	Christian Brauner <brauner@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	David Hildenbrand <david@kernel.org>,
	David Howells <dhowells@redhat.com>,
	David Woodhouse <dwmw2@infradead.org>,
	Davidlohr Bueso <dave@stgolabs.net>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Eric Biggers <ebiggers@kernel.org>,
	Georgia Garcia <georgia.garcia@canonical.com>,
	Giuseppe Scrivano <giuseppe@scrivano.org>,
	=?iso-8859-1?Q?G=FCnther?= Noack <gnoack@google.com>,
	Hugh Dickins <hughd@google.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Ingo Molnar <mingo@redhat.com>, James Morris <jmorris@namei.org>,
	Jan Kara <jack@suse.cz>, Jason Gunthorpe <jgg@nvidia.com>,
	Jeff Layton <jlayton@kernel.org>, Jiri Olsa <jolsa@kernel.org>,
	John Johansen <john.johansen@canonical.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Josef Bacik <josef@toxicpanda.com>,
	Juri Lelli <juri.lelli@redhat.com>, Kees Cook <kees@kernel.org>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	KP Singh <kpsingh@kernel.org>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Lennart Poettering <lennart@poettering.net>,
	"Liam R. Howlett" <liam@infradead.org>,
	Manfred Spraul <manfred@colorfullife.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Matt Bobrowski <matt@bobrowski.net>, Mel Gorman <mgorman@suse.de>,
	Michal Hocko <mhocko@suse.com>,
	=?iso-8859-1?Q?Micka=EBl_Sala=FCn?= <mic@digikod.net>,
	Mike Rapoport <rppt@kernel.org>, Neal Gompa <neal@gompa.dev>,
	Oleg Nesterov <oleg@redhat.com>, Paul Moore <paul@paul-moore.com>,
	Pavel Tikhomirov <ptikhomirov@virtuozzo.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Serge Hallyn <sergeh@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>, Song Liu <song@kernel.org>,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Valentin Schneider <vschneid@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Zygmunt Krynicki <zygmunt.krynicki@canonical.com>
Subject: Re: [RFC PATCH v9 00/29] nsexec: Staged namespace execution
Message-ID: <aw5G5IPF-J-soJ_F@kernel.org>
References: <20261201031002.593830-1-jarkko@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261201031002.593830-1-jarkko@kernel.org>
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: 1A00E2000A
X-Stat-Signature: b197e93hkbom6wgfoie9zxt4chw89mfz
X-Rspam-User:
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796097768-552330
X-HE-Meta: U2FsdGVkX1+j3jXGn9ReyVgBCjudwOSCs83ea0iA2dk0uSU7jbcK1TrX8fnjwdRnqo4naFWIT2NloFsSQw2tUgNlh0LwkswItrdcfPj+52sT6O9B0qqFXfSvaJgyzf//GQAneAuwPIyS4nVbwk5oYyuOoU3CfQOnJnjlcyFwKdLsYwdfZQO18dsDKljjDBJSaQyWqtCNqE6PGi2Ec97V3bp2toC9s/UiuljSRDLXbnHLitU5jVOmGgdUJjoF1Spit/kvPDyHQzIKLQxipLZH0n9VXxk0W2dixCq1tRIBdotOMa26rQu81B8d772F3Xib57NbLLQ0/5oBHGszDyU8AJKZUQ9kg6Ugp4U/BzHCj04T128aFTrl9AVExnOoeOsn/soNLSWHZgTzRINK4U+vEEk90UD64e4mPMRTYO/9PLnOlm+UOuM0FkUvramsJ3mQsJiN8X67E7mzIZeoOyJbD9aMZe6gz1SLfBHT5lEfY3+QK0mb9WDiOFsj2736QV5y3ZNCgXg34MwlE7uf4QPPWDHb8b9ezYvPsQROI0wuZY4INh2PF3Y/mg8NFfjyWnkdNsBxNaWDhBS778a3zV9ptqUrwQajPGZqjOw4VNwUKAkbXKyyC/6v2YT+bz2lUIxFBI7o6WwbLeR+i3LcXgyKnIhQFPBOVhIIglzrsCpGDWEwVqk7wmnPOpyyDeTHlL1s5YC7oheLvF+0KgKUmduUrSPm3D7yoBfg3AuFIC+DMd/NTsYKh6UUcnRHx61BP0ArC5sGesph2IjTqLiee4wty3jqcxTXSZm55hbl1dVEiVTdjzIH1mMp3/U5QyE27DJvww8UbVRi+5GNUmHa6hsmzlrdg69/b7LDx5RZNFgGlGCeqkzmUfBYwnB8Lmw/1VhSieBMRhX8jWr7V0WnNkDvaK2RNk9DeHUkHLg5CX3sxCgmaftWLdAuqb1lZSMkSJf1NSxlZ7y8mWXXEiyAByN
 S/o+pBK1
 jjB6STCYVJDV4npnKOHkGG4sdeEnDF1KNSZ2+ptokTbTj+kjcn1vZEHti5GIle5VuEuM5onyDVP7Y1LhyKGOnE+YjBG8lmuGcqBOqwBCf7Kpg9HUupo+HszGdX4wjGFMxVNG/OA+XOGIDNrwPZnLtmcRjwEApCHSmxD42phKzoHg3/GnJ3gzk07DMRuFAWt591bb+mJKEf81zSCb3PhnivagHlZs+kD3MTJ4MGId+447sSsbRbL0jaRHtAR0VZTTNKYUnfH/4kw9ZSW8Da1wo/m/v5KI/6j87rWtEwMpUF9WkICzqIaWNx5dHhMxXDHRHpFEGOFV8gWrzNzBhk8ZCEZRo8iLSN6StAIJe4iiptgROkPOlInvNV0PKM6jjF2KDWCM1Mgq1wW/utjY6PpTgoHtXm1fVFIAtl99A59Z7taGMmPKFQyrWS+55KzVoatY8XDmsTF0v6FNebOEn6X70I0YrnpQDlqRSIOVuF2rElJvrPJmWErTf/G5UUNQy8U2jysTo7TYQGUrEGtqTg3obUhseQnBYzkv06ehGB7QCMhAPYMm1TQiYlSRDv7pGb1b0ZFArLyiv6cX4/Brf+dJkVN0/rkPnPUresdun23X68Ye9qLHGxFlZhQ+0z8CQF08r9b8hSvnp7VH7ehKrL9vxuALE7bHOr7KkZ98GTT5TvwgOO3y7MZx/h9m1Ii5SHDThCCM7Gtrw/LFyfoGgbTPhAmwhOxhkLw3rHi09uc48OjHS2mdvSa3cKrWEElpL8ETgDOv3xNy8EV/KTSRU906DUL4gBbZvd9j5zWa9ea10iLNmXMjaKdRja5osTJ/VJY/TorBFB3qLqroQu6uhC8ywpiACjAYPsnH/fLz8Ted9lJlueSzMM+pW5dHvZQ3B/QJhtbGbywBmhWqKnhp4wapcKikQAQDBWh67dXJSZlNd/Nw+WKLexi5Z2eBEAOMGaciMahXHI3p0EWJmo2bUtuhcQXCOlBZW
 UgKVpjj/
 y094MbxbhnEM/+dFff+dvc1zc0gvZJvUYtYypBKIroFh2HozrznGTZwv4rlY5atvaJ8zudD4ZgIGEXd0X4TOFS9uQ12oSKXplg+m/D3R/iRKnbNOnL7TTrqlhsUx1wgX3O6JyWw+UF+ZikQKOXwEzW8g1jUciYai44nsuymgAcM1nYTsUS2ABBrDymtRqtXm+yPSTG9OIM5oJWoCpPZgc8RDpaKAM5Zm+nVaCrc2KFitxN18l6+h9PK2O5jhhuF7vK6ctv+hJXcF0Mtk3txhmuSeBe8FVg6iLvrXPjSxNsjHyZDFHQjWnC11mIwN9h/MI0uo8lWV/iavTmwtXbUB+LQDnHjlvKdDd1Vv4Yq54y9GLZ6zh5HoZpSk1h5VcTdsHP0OzZ2ro7I/afPCP2GN4V3BnKc9ze1uqjlihnVJcUnZN0HQ9H2J6KC8+UqJtfkxC1ot8t27k5byKPDafC2MudleRqqrFTZ2KPFK327QNoYhFpdYrc7pkg+yKfUCteWDoOdZvxidAmutfc2qPOg6uh/jj037B13WFGANVdWy8ShOj140PxjmIdf1mK+yrysZaOfrhZVxxXv5SQRs/o54Y0fu5j7rHREwKzhfWIm+5x7N83K9WBX/nf2qav84NibbVHU5OJJXLMhEngvspqwrj3cQFkFF7dLOU4M9J3Vh8+mKKzWtG9DXXxQZVjVJGEIpTAEMCruJXdKa7bBEfQXt6I21XHOPcwW9foBYhlzL5RacT+dVVwLFRTDB0TwyhKaE/LSJHfcP9T9UcSM6kQpibfZIiqoPGrkorbx/qO3bdDMmodv3diBC2VXSyIDCEXwGuS8FF/hMI8WyMItSyP4rQn9tFrEQmszz8LM4t+Ut14wxb2dN9ipN7ICx24IURXVrNDVIHypyxNelHdEtdWRh9CoRvwQaCtNK0IVpj6oxBh5a53YkyTtclQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 05:09:32AM +0200, Jarkko Sakkinen wrote:
> MOTIVATION
> ==========
> 
> Self-modifying uninitialized state in containers is probably one of the
> biggest security challenges we have at the moment.
> 
> The primitives for namespaces, credentials, and mounts were designed to be
> invoked from inside the process being isolated, one step at a time.
> 
> Container runtimes and sandboxes (runc, systemd-nspawn, bubblewrap, etc.)
> approach the problem with a chain of short-lived helper processes, which
> are managed by pausing them behind pipes or socket pairs.
> 
> While this is happening, the parent process does the whole shebang of
> obscure management tasks:
> 
> 1. Writes /proc/<pid>/uid_map and /proc/<pid>/gid_map.
> 2. Clones the host's entire mount table only to tear it back down with
>    pivot_root() and fork yet again before PID 1 can finally call execve().
> 
>    runc has one of the worst-case scenarios in this regard given that the
>    Go runtime is always multi-threaded. This disallows calling
>    unshare(CLONE_NEWUSER | CLONE_NEWNS) or setns(CLONE_NEWUSER) directly
>    from Go. The workaround addressing this is based on a C trampoline.
> 
> I.e., packing the cargo happens exactly at the time when the ship is
> lifting the anchor and detaching from the harbor, and with the current
> syscall API there's no common-sense way around this.
> 
> For what it is worth, any practical cryptography such as authenticated
> measurement is also not doable, because the primitives can only measure a
> static and immutable target.
> 
> OVERVIEW
> ========
> 
> If the root of the problem is that an isolated process has to assemble its
> own prison from the inside while already running, the natural alternative
> is to invert the sequence: construct the entire execution environment from
> the outside while it is still inert, and only spawn a process once setup
> is complete.
> 
> Building on David Howells' earlier work on kernel container objects [1],
> this series introduces nsexec: an anonymous-inode control descriptor that
> splits namespace setup and process execution into distinct build and live
> phases.
> 
> Opening an nsexec descriptor allocates a fresh user namespace together
> with a detached set of mount, PID, UTS, IPC, network, cgroup, and time
> namespaces. Crucially, the mount namespace starts completely empty
> (CLONE_EMPTY_MNTNS) rather than cloning the caller's mount table, and no
> task exists inside any of the new namespaces during the build phase
> (NSEXEC_INIT).
> 
> Because the caller's own credentials, root directory, and thread group are
> never mutated during construction, even a multi-threaded runtime such as Go
> can drive the entire setup directly over file descriptors without helper
> processes or C trampolines. Rather than introducing a parallel namespace
> API, nsexec plugs into existing descriptor-based syscalls for ID mapping,
> filesystem configuration, mount placement, process creation, waiting, and
> signaling.
> 
> [1] https://lwn.net/Articles/780364/
> 
> SOLUTION
> ========
> 
> The standalone primitives at the front of the series (patches 01-09) make
> both user namespaces and mount namespaces configurable via nsfs file
> descriptors without a paused child task, while the remaining patches tie
> them together around the nsexec lifecycle.
> 
> 1. Allocating namespaces and programming ID maps
> 
> A manager begins by calling nsexec_open(), which returns a close-on-exec
> control descriptor in NSEXEC_INIT. While in this build phase, the manager
> can optionally opt individual cgroup, IPC, UTS, network, or time
> namespaces into existing nsfs descriptors via ioctl(NSEXEC_SHARE_NSFD), or
> extract nsfs descriptors for member namespaces via ioctl(NSEXEC_GET_NSFD).
> 
> Instead of formatting text into /proc/<pid>/uid_map and gid_map while a
> helper blocks on a pipe, userns_set_idmap() programs UID, GID, and project
> ID extents (along with USERNS_SETGROUPS_ALLOWED) atomically on the user
> namespace descriptor:
> 
>     nsexec_fd = nsexec_open(NSEXEC_AUTOKILL);
>     userns_fd = ioctl(nsexec_fd, NSEXEC_GET_NSFD, CLONE_NEWUSER);
>     mntns_fd  = ioctl(nsexec_fd, NSEXEC_GET_NSFD, CLONE_NEWNS);
> 
>     struct userns_idmap_extent ext = {
>             .first = 0,
>             .lower_first = 1000,
>             .count = 1,
>     };
>     struct userns_idmap map = {
>             .nr_uid_extents = 1,
>             .nr_gid_extents = 1,
>             .uid_extents = (__u64)(uintptr_t)&ext,
>             .gid_extents = (__u64)(uintptr_t)&ext,
>     };
> 
>     userns_set_idmap(userns_fd, &map, sizeof(map), 0);
> 
> Parent ID ranges are authorized against the caller of userns_set_idmap(),
> allowing an unprivileged runtime to pass userns_fd over SCM_RIGHTS to a
> privileged mapping helper without keeping an embryonic child alive.
> 
> 2. Assembling the mount tree without pivot_root()
> 
> With ID mappings in place, superblocks can be instantiated directly inside
> the nsexec's user, network, PID (proc), and IPC (mqueue) namespaces by
> binding a mount-API context via FSCONFIG_SET_NSEXEC. Filesystems opt into
> unprivileged delegation with FS_NSEXEC_MOUNT (tmpfs, ramfs, devpts, proc,
> and mqueue) or FS_USERNS_DELEGATABLE.
> 
> To populate the empty mount namespace without entering it, move_mount()
> learns two flags: MOVE_MOUNT_T_MNTNS resolves to_dfd as a mount namespace
> descriptor (attaching "/" onto its nullfs root once, and resolving
> relative paths beneath that root thereafter), and MOVE_MOUNT_CLONE
> recursively bind-clones a source tree without requiring OPEN_TREE_CLONE or
> host CAP_SYS_ADMIN:
> 
>     fs_fd = fsopen("tmpfs", FSOPEN_CLOEXEC);
>     fsconfig(fs_fd, FSCONFIG_SET_NSEXEC, NULL, NULL, nsexec_fd);
>     fsconfig(fs_fd, FSCONFIG_CMD_CREATE, NULL, NULL, 0);
>     root_fd = fsmount(fs_fd, FSMOUNT_CLOEXEC, 0);
> 
>     mkdirat(root_fd, "usr", 0755);
>     move_mount(root_fd, "", mntns_fd, "/",
>                MOVE_MOUNT_F_EMPTY_PATH | MOVE_MOUNT_T_MNTNS);
>     move_mount(AT_FDCWD, "/usr", mntns_fd, "usr",
>                MOVE_MOUNT_T_MNTNS | MOVE_MOUNT_CLONE);
> 
> Mounts crossing user namespace boundaries are locked with MNT_LOCKED, and
> LSMs mediate MOVE_MOUNT_CLONE as MS_BIND | MS_REC. The same
> MOVE_MOUNT_T_MNTNS path remains available after boot for live mount
> hotplug, which workloads can observe via fanotify(FAN_MNT_ATTACH) and
> statmount().
> 
> 3. Spawning PID 1 and supervising the lifecycle
> 
> Once "/" has been installed, clone3() with CLONE_INTO_NSEXEC spawns the
> first child directly into the configured environment as PID 1,
> transitioning the descriptor from NSEXEC_INIT through NSEXEC_FORKING to
> NSEXEC_RUNNING:
> 
>     struct clone_args args = {
>             .flags = CLONE_INTO_NSEXEC,
>             .nsexec = nsexec_fd,
>     };
> 
>     pid = clone3(&args, sizeof(args));
>     if (pid == 0)
>             execve("/sbin/init", argv, envp);
> 
>     waitid(P_NSEXEC, nsexec_fd, &info, WEXITED);
> 
> Subsequent CLONE_INTO_NSEXEC calls join the running PID namespace directly
> for management or diagnostic sessions. To prevent half-transitioned task
> state, CLONE_VM, CLONE_FILES, CLONE_FS, and CLONE_SIGHAND are rejected;
> when the caller originates outside the target user namespace,
> exec_state->user_ns stays anchored in that outer namespace with
> dumpability reset to suid_dumpable until execve(), blocking member tasks
> from tracing the child or reading /proc/<pid>/{exe,mem,fd}.
> 
> At runtime, pidfd_send_signal() broadcasts signals across member thread
> groups, poll() reports EPOLLHUP once PID 1 exits and the PID namespace is
> reaped, and waitid(P_NSEXEC) reads init's exit status without consuming
> it. Dedicated LSM hooks (wired into Landlock and BPF LSM) mediate
> allocation, namespace sharing, process entry, and signaling.
> 
> Experimental userspace support with runtime fallback on older kernels is
> maintained for systemd [2], bubblewrap [3], and podman [4], integrated end
> to end in linux-tpmdd-test [5].
> 
> [2] https://github.com/jarkkojs/systemd/commits/nsexec
> [3] https://github.com/jarkkojs/bubblewrap/commits/nsexec
> [4] https://github.com/jarkkojs/podman/commits/nsexec
> [5] https://git.kernel.org/pub/scm/linux/kernel/git/jarkko/linux-tpmdd-test.git/
> 
> CHANGES
> =======
> 
> v9:
> - The main theme is the refactorization of userland_open() into nsexec()
>   and rewriting the cover letter to be focused on execution rather than
>   data structures, as latter should be only consequence of the former.
> - Rewrite the kselftest as a seed-replayable model-based fuzzer.
> - Rename userland to nsexec across syscalls, ioctls, clone3(), waitid(),
>   fsconfig(), LSM hooks, documentation, selftests, and MAINTAINERS.
> - Rename USERLAND_KILL_ON_CLOSE to NSEXEC_AUTOKILL and drop
>   USERLAND_CLOEXEC in favor of unconditional O_CLOEXEC on nsexec_open().
> - Recheck CAP_SYS_ADMIN on fc->user_ns after ->set_nsexec(), gate
>   FSCONFIG_SET_NSEXEC on CONFIG_NSEXEC, preserve proc and mqueue
>   namespaces on FS_CONTEXT_FOR_RECONFIGURE, and validate proc gid= against
>   fc->user_ns via fsparam_gid().
> - NOTE: Despite the patch set size grows, the feature size does not,
>   which is about 2400 lines added and 260 removed. This patch set is
>   dominated by the Python test suite (for a good reason).
> 
> v8:
> - Pass MOVE_MOUNT_* flags to security_move_mount(), mediate
>   MOVE_MOUNT_CLONE as MS_BIND | MS_REC in AppArmor, and enforce Landlock
>   namespace restrictions on userland entry and sharing (Sashiko).
> - Move USERLAND_ALL_FLAGS out of uAPI, rename USERLAND_CLOSE_ON_EXEC to
>   USERLAND_CLOEXEC, drop unused userland_copy(), userland_exit(), and
>   fsconfig_set_userland() code, and reset exec_state->dumpable whenever
>   exec_state->user_ns originates outside the target user namespace
>   (Sashiko, Askar Safin).
> - Fix sys_userns_set_idmap() kernel-doc range syntax and document
>   CLONE_INTO_USERLAND pre-execve() ptrace_may_access() isolation
>   (Sashiko, Askar Safin).
> - Route unshare() and setns() via ctypes for Python 3.9 compatibility,
>   isolate /tmp mount propagation when running as root, and derive the
>   E2BIG buffer size from SC_PAGE_SIZE in selftests/userland (Sashiko).
> 
> v7:
> - Move userland_copy() outside tasklist_lock, loop in userland_waitid()
>   across bootstrap retries, defer fsmount() may_mount() on
>   userland_bound contexts, and clean up mount/idmap helpers (Sashiko).
> - Move userland.rst prose into modular kernel-doc comments, document
>   ->set_userland() in mount_api.rst, and harden selftests/userland for
>   x32/i386, CONFIG_TIME_NS=n, and SOCK_SEQPACKET fd passing (Sashiko).
> 
> v6:
> - Rename rootns to userland, replace ROOTNS_WAIT and ROOTNS_KILL ioctls
>   with waitid(P_USERLAND) and pidfd_send_signal(), and add
>   USERLAND_SHARE_NSFD plus security_userland_share().
> - Gate FSCONFIG_SET_USERLAND on FS_USERLAND_MOUNT, pass
>   USERNS_SETGROUPS_ALLOWED via syscall flags, bound userns_set_idmap()
>   size to PAGE_SIZE, and tighten mount and pidns checks (Sashiko).
> 
> v5:
> - Split standalone fd-based user and mount namespace setup ahead of core
>   control object patches, and add userns_set_idmap() (Andy Lutomirski)
>   plus MOVE_MOUNT_CLONE.
> 
> v4:
> - Consolidate control syscalls into an anonymous-inode fd, add LSM hooks
>   and bpf_lsm wiring, disallow CLONE_VM, and rewrite kselftests in
>   Python (Sashiko).
> 
> v3:
> - Replace MOVE_MOUNT_T_ROOTNS_ROOT with MOVE_MOUNT_T_MNTNS, add
>   GET_NSFD ioctl, and support unprivileged FSCONFIG_SET_ROOTNS mount
>   configuration (Andy Lutomirski, Sashiko).
> 
> v2:
> - Rely on user_namespace ownership for setns() isolation and replace
>   rootns_enter() with clone3() entry (Andy Lutomirski).
> 
> VERSIONS
> ========
> 
> v8: https://lore.kernel.org/linux-fsdevel/20261128235808.2369970-1-jarkko@kernel.org/
> v7: https://lore.kernel.org/linux-fsdevel/20261122193539.3334213-1-jarkko@kernel.org/
> v6: https://lore.kernel.org/linux-fsdevel/20261122011809.2667684-1-jarkko@kernel.org/
> v5: https://lore.kernel.org/linux-fsdevel/20261121000844.1863324-1-jarkko@kernel.org/
> v4: https://lore.kernel.org/linux-fsdevel/20261119224312.1037966-1-jarkko@kernel.org/
> v3: https://lore.kernel.org/linux-fsdevel/20261118193539.240065-1-jarkko@kernel.org/
> v2: https://lore.kernel.org/linux-fsdevel/20261117231352.3816603-1-jarkko@kernel.org/
> v1: https://lore.kernel.org/linux-fsdevel/20261117050841.3289652-1-jarkko@kernel.org/
> 
> Cc: bpf@vger.kernel.org
> Cc: containers@lists.linux.dev
> Cc: linux-api@vger.kernel.org
> Cc: linux-arch@vger.kernel.org
> Cc: linux-doc@vger.kernel.org
> Cc: linux-fsdevel@vger.kernel.org
> Cc: linux-integrity@vger.kernel.org
> Cc: linux-kernel@vger.kernel.org
> Cc: linux-kselftest@vger.kernel.org
> Cc: linux-mm@kvack.org
> Cc: linux-security-module@vger.kernel.org
> Cc: Aleksa Sarai <aleksa@amutable.com>
> Cc: Alexander Mikhalitsyn <alex@amutable.com>
> Cc: Alexander Viro <viro@zeniv.linux.org.uk>
> Cc: Alexei Starovoitov <ast@kernel.org>
> Cc: Andrew Morton <akpm@linux-foundation.org>
> Cc: Andrii Nakryiko <andrii@kernel.org>
> Cc: Andy Lutomirski <luto@amacapital.net>
> Cc: Arnd Bergmann <arnd@arndb.de>
> Cc: Baolin Wang <baolin.wang@linux.alibaba.com>
> Cc: Ben Segall <bsegall@google.com>
> Cc: Christian Brauner <brauner@kernel.org>
> Cc: Daniel Borkmann <daniel@iogearbox.net>
> Cc: David Hildenbrand <david@kernel.org>
> Cc: David Howells <dhowells@redhat.com>
> Cc: David Woodhouse <dwmw2@infradead.org>
> Cc: Davidlohr Bueso <dave@stgolabs.net>
> Cc: Dietmar Eggemann <dietmar.eggemann@arm.com>
> Cc: Eduard Zingerman <eddyz87@gmail.com>
> Cc: Emil Tsalapatis <emil@etsalapatis.com>
> Cc: Eric Biggers <ebiggers@kernel.org>
> Cc: Georgia Garcia <georgia.garcia@canonical.com>
> Cc: Giuseppe Scrivano <giuseppe@scrivano.org>
> Cc: "Günther Noack" <gnoack@google.com>
> Cc: Hugh Dickins <hughd@google.com>
> Cc: Ihor Solodrai <ihor.solodrai@linux.dev>
> Cc: Ingo Molnar <mingo@redhat.com>
> Cc: James Morris <jmorris@namei.org>
> Cc: Jan Kara <jack@suse.cz>
> Cc: Jason Gunthorpe <jgg@nvidia.com>
> Cc: Jarkko Sakkinen <jarkko@kernel.org>
> Cc: Jeff Layton <jlayton@kernel.org>
> Cc: Jiri Olsa <jolsa@kernel.org>
> Cc: John Johansen <john.johansen@canonical.com>
> Cc: Jonathan Corbet <corbet@lwn.net>
> Cc: Josef Bacik <josef@toxicpanda.com>
> Cc: Juri Lelli <juri.lelli@redhat.com>
> Cc: Kees Cook <kees@kernel.org>
> Cc: K Prateek Nayak <kprateek.nayak@amd.com>
> Cc: KP Singh <kpsingh@kernel.org>
> Cc: Kumar Kartikeya Dwivedi <memxor@gmail.com>
> Cc: Lennart Poettering <lennart@poettering.net>
> Cc: "Liam R. Howlett" <liam@infradead.org>
> Cc: Manfred Spraul <manfred@colorfullife.com>
> Cc: Martin KaFai Lau <martin.lau@linux.dev>
> Cc: Matt Bobrowski <matt@bobrowski.net>
> Cc: Mel Gorman <mgorman@suse.de>
> Cc: Michal Hocko <mhocko@suse.com>
> Cc: "Mickaël Salaün" <mic@digikod.net>
> Cc: Mickaël Salaün <mic@digikod.net>
> Cc: Mike Rapoport <rppt@kernel.org>
> Cc: Neal Gompa <neal@gompa.dev>
> Cc: Oleg Nesterov <oleg@redhat.com>
> Cc: Paul Moore <paul@paul-moore.com>
> Cc: Pavel Tikhomirov <ptikhomirov@virtuozzo.com>
> Cc: Peter Zijlstra <peterz@infradead.org>
> Cc: Randy Dunlap <rdunlap@infradead.org>
> Cc: "Serge E. Hallyn" <serge@hallyn.com>
> Cc: Serge Hallyn <sergeh@kernel.org>
> Cc: Shuah Khan <skhan@linuxfoundation.org>
> Cc: Song Liu <song@kernel.org>
> Cc: Stephen Smalley <stephen.smalley.work@gmail.com>
> Cc: Steven Rostedt <rostedt@goodmis.org>
> Cc: Valentin Schneider <vschneid@redhat.com>
> Cc: Vincent Guittot <vincent.guittot@linaro.org>
> Cc: Yonghong Song <yonghong.song@linux.dev>
> Cc: Zygmunt Krynicki <zygmunt.krynicki@canonical.com>
> 
> Jarkko Sakkinen (29):
>   userns: Factor out idmap validation and commit helpers
>   userns: Add userns_set_idmap() system call
>   arch: Wire up userns_set_idmap() system call
>   mount: Add mnt_ns_get_root()
>   mount: Enforce mount_too_revealing() for foreign mntns
>   mount: Support MOVE_MOUNT_T_MNTNS in move_mount()
>   security: Pass flags to security_move_mount()
>   mount: Support MOVE_MOUNT_CLONE with MOVE_MOUNT_T_MNTNS
>   apparmor: Mediate MOVE_MOUNT_CLONE as recursive bind
>   userns: Factor out install_user_ns_cred()
>   nsproxy: Expose create_new_namespaces()
>   nsexec: Add core infrastructure
>   nsexec: Track init lifecycle via copy_process() and pid_namespace
>   nsexec: Add nsexec_open() system call
>   nsexec: Add NSEXEC_GET_NSFD ioctl
>   nsexec: Add NSEXEC_SHARE_NSFD ioctl
>   exit: Support P_NSEXEC in waitid()
>   signal: Support nsexec fds in pidfd_send_signal()
>   fork: Support CLONE_INTO_NSEXEC in clone3()
>   fs: Support FSCONFIG_SET_NSEXEC in fsconfig()
>   proc: Implement ->set_nsexec() fs_context operation
>   ipc/mqueue: Implement ->set_nsexec() fs_context operation
>   security: Add nsexec LSM hooks
>   landlock: Enforce namespace use restrictions on nsexec
>   bpf: Register nsexec LSM hooks
>   arch: Wire up nsexec_open() system call
>   docs: Document nsexec uAPI
>   selftests/nsexec: Add nsexec test suite
>   MAINTAINERS: Add entry for NSEXEC
> 
>  Documentation/filesystems/mount_api.rst       |   35 +-
>  Documentation/userspace-api/index.rst         |    1 +
>  .../userspace-api/ioctl/ioctl-number.rst      |    1 +
>  Documentation/userspace-api/nsexec.rst        |   77 +
>  MAINTAINERS                                   |   11 +
>  arch/alpha/kernel/syscalls/syscall.tbl        |    2 +
>  arch/arm/tools/syscall.tbl                    |    2 +
>  arch/arm64/tools/syscall_32.tbl               |    2 +
>  arch/m68k/kernel/syscalls/syscall.tbl         |    2 +
>  arch/microblaze/kernel/syscalls/syscall.tbl   |    2 +
>  arch/mips/kernel/syscalls/syscall_n32.tbl     |    2 +
>  arch/mips/kernel/syscalls/syscall_n64.tbl     |    2 +
>  arch/mips/kernel/syscalls/syscall_o32.tbl     |    2 +
>  arch/parisc/kernel/syscalls/syscall.tbl       |    2 +
>  arch/powerpc/kernel/syscalls/syscall.tbl      |    2 +
>  arch/s390/kernel/syscalls/syscall.tbl         |    2 +
>  arch/sh/kernel/syscalls/syscall.tbl           |    2 +
>  arch/sparc/kernel/syscalls/syscall.tbl        |    2 +
>  arch/x86/entry/syscalls/syscall_32.tbl        |    2 +
>  arch/x86/entry/syscalls/syscall_64.tbl        |    2 +
>  arch/xtensa/kernel/syscalls/syscall.tbl       |    2 +
>  fs/devpts/inode.c                             |    8 +-
>  fs/filesystems.c                              |   15 +
>  fs/fs_context.c                               |   21 +-
>  fs/fsopen.c                                   |  131 +-
>  fs/internal.h                                 |    7 +-
>  fs/namespace.c                                |  376 ++-
>  fs/pnode.c                                    |    7 +-
>  fs/pnode.h                                    |    3 +-
>  fs/proc/root.c                                |   61 +-
>  fs/ramfs/inode.c                              |    2 +-
>  include/linux/cred.h                          |    4 +-
>  include/linux/fs.h                            |    1 +
>  include/linux/fs_context.h                    |    6 +
>  include/linux/lsm_hook_defs.h                 |   10 +-
>  include/linux/lsm_hooks.h                     |    3 +
>  include/linux/mnt_namespace.h                 |    2 +
>  include/linux/nsexec.h                        |  136 +
>  include/linux/nsfs.h                          |    1 +
>  include/linux/nsproxy.h                       |    8 +-
>  include/linux/pid_namespace.h                 |    4 +
>  include/linux/sched/task.h                    |    6 +
>  include/linux/security.h                      |   43 +-
>  include/linux/syscalls.h                      |    5 +
>  include/linux/user_namespace.h                |    9 +-
>  include/uapi/asm-generic/unistd.h             |   10 +-
>  include/uapi/linux/mount.h                    |    5 +-
>  include/uapi/linux/nsexec.h                   |   55 +
>  include/uapi/linux/nsfs.h                     |   46 +
>  include/uapi/linux/sched.h                    |    5 +
>  include/uapi/linux/wait.h                     |    1 +
>  init/Kconfig                                  |   10 +
>  ipc/mqueue.c                                  |   28 +-
>  kernel/Makefile                               |    2 +
>  kernel/bpf/bpf_lsm.c                          |   11 +
>  kernel/cred.c                                 |   20 +-
>  kernel/exit.c                                 |    4 +
>  kernel/fork.c                                 |   85 +-
>  kernel/nsexec.c                               |  760 +++++
>  kernel/nsproxy.c                              |   15 +-
>  kernel/pid_namespace.c                        |    2 +
>  kernel/signal.c                               |    4 +
>  kernel/sys_ni.c                               |    4 +
>  kernel/user_namespace.c                       |  459 ++-
>  mm/shmem.c                                    |    5 +-
>  scripts/syscall.tbl                           |    2 +
>  security/apparmor/include/mount.h             |    2 +-
>  security/apparmor/include/path.h              |    1 +
>  security/apparmor/lsm.c                       |    4 +-
>  security/apparmor/mount.c                     |   50 +-
>  security/apparmor/path.c                      |    6 +-
>  security/apparmor/policy_unpack.c             |    6 +-
>  security/landlock/fs.c                        |    3 +-
>  security/landlock/ns.c                        |   63 +-
>  security/lsm_init.c                           |    6 +
>  security/security.c                           |   79 +-
>  security/selinux/hooks.c                      |    2 +-
>  tools/include/uapi/asm-generic/unistd.h       |   10 +-
>  .../perf/arch/arm/entry/syscalls/syscall.tbl  |    2 +
>  .../arch/mips/entry/syscalls/syscall_n64.tbl  |    2 +
>  .../arch/powerpc/entry/syscalls/syscall.tbl   |    2 +
>  .../perf/arch/s390/entry/syscalls/syscall.tbl |    2 +
>  tools/perf/arch/sh/entry/syscalls/syscall.tbl |    2 +
>  .../arch/sparc/entry/syscalls/syscall.tbl     |    2 +
>  .../arch/x86/entry/syscalls/syscall_32.tbl    |    2 +
>  .../arch/x86/entry/syscalls/syscall_64.tbl    |    2 +
>  .../arch/xtensa/entry/syscalls/syscall.tbl    |    2 +
>  tools/scripts/syscall.tbl                     |    2 +
>  tools/testing/selftests/Makefile              |    1 +
>  tools/testing/selftests/nsexec/Makefile       |    7 +
>  tools/testing/selftests/nsexec/cells.py       | 1560 +++++++++
>  tools/testing/selftests/nsexec/config         |   13 +
>  tools/testing/selftests/nsexec/machine.py     |  333 ++
>  tools/testing/selftests/nsexec/oracle.py      |  386 +++
>  tools/testing/selftests/nsexec/selftest.py    | 2887 +++++++++++++++++
>  tools/testing/selftests/nsexec/settings       |    1 +
>  tools/testing/selftests/nsexec/test_smoke.sh  |   11 +
>  97 files changed, 7745 insertions(+), 265 deletions(-)
>  create mode 100644 Documentation/userspace-api/nsexec.rst
>  create mode 100644 include/linux/nsexec.h
>  create mode 100644 include/uapi/linux/nsexec.h
>  create mode 100644 kernel/nsexec.c
>  create mode 100644 tools/testing/selftests/nsexec/Makefile
>  create mode 100644 tools/testing/selftests/nsexec/cells.py
>  create mode 100644 tools/testing/selftests/nsexec/config
>  create mode 100644 tools/testing/selftests/nsexec/machine.py
>  create mode 100644 tools/testing/selftests/nsexec/oracle.py
>  create mode 100755 tools/testing/selftests/nsexec/selftest.py
>  create mode 100644 tools/testing/selftests/nsexec/settings
>  create mode 100755 tools/testing/selftests/nsexec/test_smoke.sh
> 
> 
> base-commit: fd7e96c6c90bb18c9b23f2bbfbbde4d89ac6d88a
> --
> 2.47.3
> 

I.e. this is the beef:

	int nsexec_fd = nsexec();
	if (nsexec_fd < 0) {
		perror("nsexec");
		exit(1);
	}

	/*
	 * Configure mount points and shared namespaces
	 * (NSEXEC_SHARE_NSFD), credentials (userns_set_idmap()) and
	 * what not. Nothing is going on right now except cargo
	 * is being loaded.
	 */
	bootstrap(nsexec_fd);

	struct clone_args args = {
		.flags = CLONE_INTO_NSEXEC,
		.nsexec = nsexec_fd,
	};

	int pid = clone3(&args, sizeof(args));
	if (pid == 0)
		execve("/sbin/init", argv, envp);

	waitid(P_NSEXEC, nsexec_fd, &info, WEXITED);


Br, Jarkko

