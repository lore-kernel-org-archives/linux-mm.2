Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4E371606A32D
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 12:14:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QtHlqOsn
Received: by kanga.kvack.org (Postfix)
	id 7A77F6B0606; Fri, 18 Dec 2026 07:14:19 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 77F386B0607; Fri, 18 Dec 2026 07:14:19 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6BB736B0608; Fri, 18 Dec 2026 07:14:19 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 45F8E6B0606
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 07:14:19 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 832921C3E37
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 12:14:17 +0000 (UTC)
X-FDA: 85556996154.26.5EB006B
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf27.hostedemail.com (Postfix) with ESMTP id C165A40012
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 12:14:15 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=QtHlqOsn;
	spf=pass (imf27.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797596055;
	b=W5/bubVE1vCgWfCG1h2nGVrmZD5FuiSRjAvK33x0FkAC3krd67j25a1Xf5Golwr8c8lxY/
	G1kGmeWY0+2l7KntgzLwu0u58GYqPbvgaod9C/FvhpcS7GDUvgGsYhw5u2G5J8x8agIH6i
	M8WN60ogrDIbD/AHgg68lC359nGbTUM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797596055;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=/f+Be6q74jn63qNwSOsjyeE/jCeX2yaJmoyfhHjNVto=;
	b=PXdu9Tj5JNJRCRv8i28Ek1KdBiAxxv+02JnGItCKqfAwnMxHfDyc9wHdvTHQpWN7b2AIGc
	vnobGDQGl5GzysSTtGQ4rywysNY95iTctUIB5nl3NkQak8W4DGMYfTUJ6XexDONAfxcIaS
	0CEdNdLt5k8b33GLGJAsI89puHbhHhk=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=QtHlqOsn;
	spf=pass (imf27.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 01AE145620;
	Fri, 18 Dec 2026 12:14:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A985C1F000D9;
	Fri, 18 Dec 2026 12:14:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797596054;
	bh=/f+Be6q74jn63qNwSOsjyeE/jCeX2yaJmoyfhHjNVto=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QtHlqOsnXo57jQcf9BaNYm1cMmk5xLC+paK0MxlOJ6O6G9xDoh1BC7dujEI9gqhMY
	 25vNfJEvuZYWzmJSg9fsvx+AEnBdrvyImfchP0LzPmogXoFRzQC471GeN7fycIFiaH
	 lHIk/8rFvSwZM4Cq+E4duhbiBO+vQK41jBVrK2mFvYTRrIg7ZeXszNmQoZHagCO05j
	 QdpKz6IeH25LlBGTwjExcWVK0HOB3S6CPelIr01dTT2CYFJ5aGnDwvSIxgs7vSaHGq
	 /eW4vmr3ABx67HVGenkXmvQ674Q5QZjoVy69tlzm5uStlKsy4Mr8i7YMu4idhzhY6Q
	 GasuD0Uxg1mNg==
Message-ID: <sashiko-outbox-277560@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v5 1/6] docs: security: Describe the Kernel
 Assurance Plane design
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
In-Reply-To: <20261218115947.11385-2-harisudhan@armoriq.io>
References: <20261218115947.11385-1-harisudhan@armoriq.io>
 <20261218115947.11385-2-harisudhan@armoriq.io>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 12:14:13 +0000
X-Stat-Signature: e3oht5aedp6grkdfykssw3epmf9eu1fb
X-Rspam-User:
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: C165A40012
X-Rspamd-Server: rspam01
X-HE-Tag: 1797596055-484953
X-HE-Meta: U2FsdGVkX18ZbbzLfPA4lqKkcFa/s9AzdoGAU9W839Dw21Ie3TlkCCVsO3dldEaiacwVwOfxnGuwSKp/AEgJqkTEOFLyd7iGKJX/f1JaC/vVtZXEjFGAQjw1K/4Yj/jdcHTPXN2bXu7kisMlHyXGTxj7VB6xyXpq3GAiYvwixQDijXkhHzDB27pt+kO+1tMCnI3fqdPHXZjdYhwvoUlmjl95wGicUdw9cB3RnKGjymDZCBEztR4CT7+lUpSQ0cCL+zTd/5WcE1o/+okfyWtf7PvnsWRIiCPrt1ThWsyJf7AJpxJLqzKIKz2v7qykah/vtXijGPHUJs9g0aSnweJJs5MoDICmPdBz9uaJTo4tpY5Va0YfhTc3JT4GBZEDjQqtIWHUXseicIRA5k44Vgn7oc9C4ud9CeSeXfOo6/EwCaED7lxife2buU7kvrKpgQzeE+ny4PlsRUtH+arGtli95ZBX5Wicat1GzOwQDF83/r8oTo5GVQVhRtnk/jn+aI8S4Vp9sJ/ozKffYl16gAGGVkRuEKxUBxdLSRcGRRAZKl6CO9qb07SV6eKaggb0phnekc+4TVF2TBPnet8m1QB+Ch3vX6GLF7rrXwuvGXmvQOtu1PhmTFoJajd68BbUOEFmZIGFAJfmqtKXWpLMzkMscymN7uQfT9zAnNVqFneOyooO82LmAEpIg9lgTTk5KaRN/WWO6KBKiHd5wDPHMJ006zwj9S8BqQTIw7QMkmtZsylxA4NC3NQ6gLOj1YUrjE9jsur4OkpFc9cUt9dXZq5KZPhtJ4ZjUpDhPeeE7OajZO52ldwuub9tq1sby/JYucnN/r0Up++iMcjY5L64XEtdV5pvnQovxxJt/9x0hVZKGM8G2T0uq1at2VK7e6YjckcOd67O4F16s1liLDqbDmVi+Jy10y7pL05Kk8iiUDgvQpp+Bx4rfWouCg6TLohsDbzVxWc1H6DnB7nAO42Oc9D
 BJONeoK/
 5WUdodjhw0o41n6Hp/7xA7evlxS2TqRCNla4pueebLlPpj28YDTecH9+IhYIlcCCAwolkv0vJ1Ubev0W9eMHpfogVBlo03PsoU0L1vUm1bFJT3Ifb3HWrCtU4QYjZT7G/eaGjmDytkz+FIF8fdMLP6gkSwR7eVqwKsd/z+CZev1ps/NVcPoowTB0mhTgk9UocZbN8vNS44vS2GCF8jjTBcoyYCPfcdjXjlkgqz2hEfX2AQ9hRgU5w8HZDVK5A49VvWhYKHoQ/KVXEPAHGL+GhWqhsidjfsHRT+Ym5/CAtNnlxdO6Xhg8XuGBiTYD725EH6apLQdBnniv1aZJKfrvr+90ccI1+o/9qS2vc0UVYNphMWSLBGCeXZr320jlp3vdncoF5AUlq2wSyH590Hk7T4lGFZ8cFJkx1DsUtdEaVtf9wPPpb/AZuWOej78GnoQDvd5tltJ3doiwnupa+wyxtXdSgQMzEiV6fT1EG4ic4Jd8NqA+pRQweRzGVDXTG2N6KI9PP/XiD9wFOHEYLh6vWLzhN/BLZJGxd5SfTA4hDWQ8hw6WhFGRMzWMPFPWlVDew2zNA6gCPt6ZrAxUFg65SYTlc6KkO5WYunc0jv3GLaWwv9Cbut0SUc18dFrY5iOSbqBSIapE0Vdmu1XNRcfDQOf4Ggt7DbBzy9h+EhuNFLROGUoMFKJL4D5GHytL8tk8kq+uhD7qiJOeR8nvg4YO8Cve7LqL5I70srf9zPlR+5bJlFtR0iY1Bh/oWtQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 9 potential
issues to consider:
- [Medium] docs: kap: wall-clock Unix epoch in kap.expires_at allows
  clock rollback
- [Medium] docs: kap: raw PID binding in kap.procs has PID-reuse TOCTOU
  and read flaws
- [Medium] docs: kap: global non-init pidns scope of kap.default breaks
  unrelated tasks
- [Low] docs: kap: experimental RFC ABI and placeholder KernelVersion in
  ABI/testing
- [Low] docs: kap: inconsistent revoked-mode clearing rules across kap
  docs
- [Low] docs: kap: missing wire formats and pattern matching rules in
  kap docs
- [Low] docs: kap: equal-epoch writes silently clear revoked mode and
  ABI omits it
- [Low] docs: kap: motivating example contradicts uncovered sockets,
  UDP, and mmaps
- [Low] docs: kap: misstates clone hooks and describes direct core calls
  bypassing LSM
--

commit 2e605423b7c13303d9512b79e88176753ae6c03f
Author: HARIHARA SUDHAN. R <harisudhan@armoriq.io>

docs: security: Describe the Kernel Assurance Plane design

This commit adds design documentation for the Kernel Assurance Plane (KAP)
under Documentation/security/kap.rst, links it from the security index, and
documents the proposed securityfs control plane under
Documentation/ABI/testing/securityfs-kap.

> diff --git a/Documentation/ABI/testing/securityfs-kap b/Documentation/ABI=
/testing/securityfs-kap
> new file mode 100644
> index 0000000000000..066de0b9dab59
> --- /dev/null
> +++ b/Documentation/ABI/testing/securityfs-kap
> @@ -0,0 +1,111 @@
> +What:		/sys/kernel/security/kap/
> +Date:		October 2026
> +KernelVersion:	RFC
> +Contact:	Ketan Bhardwaj <ketan@armoriq.io>
> +Description:
> +		Kernel Assurance Plane control directory in securityfs.
> +		The ABI is experimental and intended for RFC review.

[Severity: Low]
Should an experimental, unfrozen RFC interface be placed under
Documentation/ABI/testing/?  Documentation/ABI/README reserves testing/ for
interfaces considered stable after main development is complete, and
Documentation/admin-guide/abi-testing.rst automatically publishes every file
there.

All entries also set KernelVersion to "RFC" instead of a kernel version or
omitting the optional field.  In addition, documenting kap.igfd here as a
single-line text status file conflicts with kap.rst reserving the name for
future igroup file descriptors.

> +
> +What:		/sys/kernel/security/kap/kap.default
> +Date:		October 2026
> +KernelVersion:	RFC
> +Contact:	Ketan Bhardwaj <ketan@armoriq.io>
> +Description:
> +		Read or write "open" or "closed". When closed, a task
> +		outside the initial PID namespace that is bound to no igroup
> +		cannot start a program.

[Severity: Medium]
Won't scoping kap.default=3Dclosed to all tasks outside the initial PID
namespace break unrelated namespaced workloads on the host?  Containers,
systemd services with PrivatePIDs=3Dyes, and browser sandboxes that do not
participate in KAP would all have exec refused once closed mode is enabled.

It also misses the intended containment in two ways: an unbound worker in t=
he
initial PID namespace whose bind failed silently bypasses the check, and an
unbound task in a child PID namespace that forks without calling exec is
never blocked.  Scoping fail-closed enforcement to an explicit parent conte=
xt
or igroup hierarchy would avoid colliding with unrelated PID namespaces.

[ ... ]

> +What:		/sys/kernel/security/kap/igroups/<igroup>/kap.install
> +Date:		October 2026
> +KernelVersion:	RFC
> +Contact:	Ketan Bhardwaj <ketan@armoriq.io>
> +Description:
> +		Write the lineage root, authority epoch, optional expiry and
> +		transition, and the authority as one key=3Dvalue document in a
> +		single write. The fields commit together or not at all.

[Severity: Low]
Should the kap.install description note that a write clears revoked mode?
Documentation/security/kap.rst states that "Writing an epoch, or installing
authority, also clears revoked mode", while securityfs-kap mentions this si=
de
effect only under kap.authority_epoch.

In the implementation, kap_install_locked() clears igroup->revoked whereas
writing kap.authority leaves it unchanged, so both securityfs-kap and the
ambiguous "installing authority" phrasing in kap.rst should distinguish the
two files.

> +
> +What:		/sys/kernel/security/kap/igroups/<igroup>/kap.procs
> +Date:		October 2026
> +KernelVersion:	RFC
> +Contact:	Ketan Bhardwaj <ketan@armoriq.io>
> +Description:
> +		Write a pid to bind that process, with all of its threads,
> +		to the igroup. Reads return the pids written.

[Severity: Medium]
Can binding by raw numeric PID here race with process exit and PID reuse,
binding an unrelated process to the igroup?  A pidfd-based or spawn-time
attachment interface avoids that TOCTOU window.

The description also leaves unspecified which PID namespace the written (and
reported) PIDs are resolved in and what happens when re-binding a process
already in another igroup.  Finally, returning the PIDs written conflicts
with fork inheritance and task exit, since forked children are omitted while
exited (and potentially recycled) PIDs remain listed.

[ ... ]

> +What:		/sys/kernel/security/kap/igroups/<igroup>/kap.authority_epoch
> +Date:		October 2026
> +KernelVersion:	RFC
> +Contact:	Ketan Bhardwaj <ketan@armoriq.io>
> +Description:
> +		Read or write the current authority epoch. A lower value is
> +		refused, and a write clears revoked mode. Bound tasks whose
> +		recorded epoch is stale fail KAP checks closed.

[Severity: Low]
Does allowing an equal-epoch write to clear revoked mode create a fail-open
hazard?  Because only a strictly lower epoch is refused and in-place
narrowing writes the current epoch, writing the same epoch to
kap.authority_epoch or kap.install silently un-revokes an igroup revoked via
kap.mode while already-bound tasks still match that epoch and immediately
regain access.

The kap.mode entry also omits that writes to kap.authority_epoch or
kap.install implicitly clear revoked mode.

> +
> +What:		/sys/kernel/security/kap/igroups/<igroup>/kap.authority
> +Date:		October 2026
> +KernelVersion:	RFC
> +Contact:	Ketan Bhardwaj <ketan@armoriq.io>
> +Description:
> +		Read or write the authority document for the igroup, in a
> +		strict subset of JSON, with a "predicates" array, each predicate havin=
g a
> +		"kind" and "allow" and "deny" arrays of patterns. The
> +		Kernel Assurance Plane design document lists the kinds and
> +		how patterns match.

[Severity: Low]
Does Documentation/security/kap.rst actually specify the pattern-matching
rules referenced here?  The exec example in kap.rst uses a trailing "*"
wildcard whose semantics are never defined, and kap.rst groups exec with fi=
le
as directory-prefix matched even though kap_exec_match() matches exact paths
or trailing-"*" globs rather than directory prefixes.

Several other wire formats are also left unspecified: the accepted key names
and newline-delimited layout for kap.install, the required record format for
kap.transition (such as sequence:<u64>), and the remaining id fields under
the cred predicate kind.

> +
> +What:		/sys/kernel/security/kap/igroups/<igroup>/kap.expires_at
> +Date:		October 2026
> +KernelVersion:	RFC
> +Contact:	Ketan Bhardwaj <ketan@armoriq.io>
> +Description:
> +		Read or write the authority expiry in seconds since the Unix
> +		epoch, or 0 for none. An expiry already in the past is
> +		refused. Once it passes, every check for the igroup fails
> +		closed.

[Severity: Medium]
Can a wall-clock step backward silently re-enable an expired fail-closed
igroup?  Evaluating kap.expires_at against Unix epoch seconds
(CLOCK_REALTIME) means an NTP adjustment, RTC correction, or VM snapshot
restore that moves the clock back can un-expire an igroup, while a forward
step can prematurely revoke active workloads.

Anchoring expiry to a monotonic clock such as CLOCK_BOOTTIME (or accepting a
relative TTL converted in-kernel) would prevent wall-clock changes from
reversing or corrupting expiration.

> diff --git a/Documentation/security/kap.rst b/Documentation/security/kap.=
rst
> new file mode 100644
> index 0000000000000..3dbc92b8078a6
> --- /dev/null
> +++ b/Documentation/security/kap.rst
> @@ -0,0 +1,341 @@

[ ... ]

> +From its next check, the already running O1 worker is held to the narrow=
er
> +authority. It cannot reach the cache or the network even though it could=
 a
> +moment ago, it was not asked to drop anything, it was not restarted, and=
 O2 is
> +unaffected. To revoke O1 instead, the controller raises O1's epoch; the =
bound
> +worker's epoch no longer matches the igroup's and its next check fails c=
losed.

[Severity: Low]
Does this motivating example overstate what in-place narrowing blocks?  The
Model section notes that net predicates mediate only connect() and do not
cover already-connected sockets, and descriptor predicates do not cover
already-established memory mappings, so the running O1 worker can still use=
 a
pre-existing TCP socket to the package registry or an existing mmap() of a
file in /package-cache after narrowing.

The net predicate limits also omit unconnected datagram sockets (UDP or raw=
),
which can send outbound packets via sendto() or sendmsg() without calling
connect().

[ ... ]

> +5. For namespace transitions through unshare, clone and setns, this seri=
es calls
> +   KAP directly. If the target tree has, or would accept, LSM hooks for =
those
> +   transitions, we would use them instead of calling KAP directly. Which
> +   existing or proposed hooks should we build on?

[Severity: Low]
Is this accurate for clone?  In the series implementation, clone namespace
transitions already use the existing task_alloc LSM hook (kap_task_alloc())
and CLONE_NEWUSER uses userns_create (kap_userns_create()); only
ksys_unshare() and setns() call KAP directly.

Calling KAP directly from core namespace syscalls bypasses LSM stacking and
modularity; those transitions should use generic security_*() hooks instead.
More broadly, carrying a self-contained 12-kind predicate engine and
in-kernel JSON-subset parser duplicates Landlock and existing LSM hooks whi=
le
expanding kernel attack surface.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218115947.1138=
5-1-harisudhan@armoriq.io?part=3D1

