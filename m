Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9298E606A32D
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 12:23:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BnF1jCRO
Received: by kanga.kvack.org (Postfix)
	id 87E386B05C6; Fri, 18 Dec 2026 07:23:12 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 855856B0619; Fri, 18 Dec 2026 07:23:12 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 744916B061B; Fri, 18 Dec 2026 07:23:12 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 2D7396B05C6
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 07:23:12 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 9932380731
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 12:23:11 +0000 (UTC)
X-FDA: 85557018582.16.07442E4
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf08.hostedemail.com (Postfix) with ESMTP id BED4C160019
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 12:23:08 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=BnF1jCRO;
	spf=pass (imf08.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797596588;
	b=4sPl3PB2oqEJaaTM47f7r+f3Mb/5ECUmtV/Esgq2Jp4UDvMzafw4tuK/PUZTyyqeuh617k
	mwVTkauFPaNDAgMXVY9pYMPZh9o3+IKIg1Tlwmyp7b8FAxcP3hYQlsGHZq/iN6nt7Cp3Zs
	6gJ6hrGuk8/HVBKHqxUU93N6K09VDzU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797596588;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=VhIzUOUOJnVrsR8hHTKrhqUSMizoq2sLRwLLB0tcVxc=;
	b=rUIdWKYYcSoZenwGiij57jVApwg+hGC8pE07NBzZvkiaxvhA7Fi1jLa36Ne/dSaA0xffrY
	wkcCHu/6WUMtvtTCZWkB/GCHFR0NVKqRduRauxqXV5TyJDpWDYeeOunmIFYhVZ1fnmz0lE
	i6w3hVfEVu5B5op6oEWOPmKH7RRJRFQ=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=BnF1jCRO;
	spf=pass (imf08.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 29C66609F6;
	Fri, 18 Dec 2026 12:23:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 886901F000D9;
	Fri, 18 Dec 2026 12:23:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797596587;
	bh=VhIzUOUOJnVrsR8hHTKrhqUSMizoq2sLRwLLB0tcVxc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BnF1jCROD/cSITiXzWNxyP+zkOghyNwhIAyE3Q2qYh4PYDlVrc0nWTjdt8AdX7fj3
	 K1/dfJ3HlaYBkiTvfYRLCkRYaEMacfs6EJgGNhxeNeJDk6+tuyl3TBg26CodwmrS6y
	 g6T4hqSR32vKIgz5C4/rGi1/x+K7kfBm7vV1SOQiMYgGxazWNueLAGenHhgS1DqzWF
	 V8wPFaPrwoEqpNVzSQX1Xq8iiAteDfIOcLkaXXCnt7BIt62RE+uTutkri9xdRh97eR
	 lucdRoZR1n6jhOCV1AxiTnsDkC/qaJAJEeRWNU7mchEUtFJ7BupIwSF413Sdbj+aUc
	 p4usq35zHKMIg==
Message-ID: <sashiko-outbox-277592@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v5 3/6] security: add the Kernel Assurance Plane LSM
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
In-Reply-To: <20261218115947.11385-4-harisudhan@armoriq.io>
References: <20261218115947.11385-1-harisudhan@armoriq.io>
 <20261218115947.11385-4-harisudhan@armoriq.io>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 12:23:06 +0000
X-Stat-Signature: j45shr5z9mqcz6kiqiqf4sftrn48ewfb
X-Rspam-User:
X-Rspamd-Queue-Id: BED4C160019
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797596588-506288
X-HE-Meta: U2FsdGVkX19q51vOSAmgS+q/jjWt9Ew39Zwn0mK3mJ7eiJtDnEvwL9jMXv7xmQ9PWLLqUY8Dt4Rf+2S5GZiVnkMMk2TrHjZiiDsW1Z8LizvY5KFD53uLs3eozaokBxpluGWlEMMBnAUTzcYNNsFunR5PGlwz+y3tlwmZVzEpiA3INUhjorFa9doG5TMjpVErPk5T5BcKVBAYTHZ6XJ3Eb51cSuJn+UDsFLi6EsX2g3v/gEYmOD301RG+Md/P0rOFP0lWhDr8xcWyoin1HEIcdNMZQdOA+iGlHPQpL/56DoRpPjzjxsC9HLxqGvoMC7RUixJXZlRgpNrbIGHhREJpmIN/UjBDA5iOdZ9tIMDmeln1lHlZ52UgNQzffEV3HTpKzaWCi1fKB4mgyPIf9eMViUk0PoK5kW2ruSOvK+KFVtFteSuoAxNjIr/XRnTGjshFIaRhYrcC38okY0tx7yO1xJmuv/DXi5CKbty7oxSnv0P+prJxmWXyHltgcF+Dm86hvi9l3mnkKdoHI8kiOzgEH1on3hhDSZwIew18VDLMepzbejk0VGC70gW8M4aebQjpaSL6lVuLxnmlT2wY3Rk6DXaxNsWHzUiCJvTqvt5GlfB/JoZRpfDKRXJtO5DlU1pK7P4eVeMrSLzXcORe6Joqp08n8QCQHrv+wdJLeTOZkIjCpbE2D5beJm9ZZl5uAzzrcBQr8ilv5yLjTRvHMwQYbAYTdBVDxaC2LI0a6SoiZCou6440fERKAgGZXH3kH8mQQk80nbz8whMcJTMI0A7mhra1bm3Drkky7fU/+NQ1ULV1sIKrCQfJSdREinmvCnlacyOcjBCCbXevQdUoyFiCBCS3z8OcjQC55Dysl1QK29siAWc8bt13C09Zgd9WHMQfKoeSl5FvsWZk5nG23D/w46MyT6Aqr7jTjdjO+2GE2+jdAQZlWxzzOX+PDxl64C7wJSGn7x/R4sRMUwHMHQD
 mW31IIq/
 V/xrux7ztmE7gbihBCu2UC9pLlpf0AuVatLC6XWL6r7YAPK8lSaGZ47E561qnL75Lx6BxInXpLtQAZUnZFq6Xc1GUci5kTpa1kqiBqdWxU1ADQLdejswlxX8t4RLW5frfBha9mNBo9ZrzI5GHiFkVcLVJ7Z8WWINisuSk5r6IqhrGIptsozzwXFHPBgr5Vbg2gx36I/mg4i+EeeNGFWa/ADhd0mwWc/ZNIGjLrakgWAclnzdmcFw0W1kYO341DALBWtn3WcPuW49r5sLSmgycZcbQUHcDzkPGreTw29IOYxOxIQMxVFpxa/1KCilpdw/1WpKFAGRvAe/8FmHi7Huo4NNCiGxn2wtqrMUTzZAoMdQrdSt6fWzvAIPNWwu7gQQsmuJ8VjfPhw8q3JuTW1AJGyQZEf9+j+iRA3rwddhZBA+IrUc3tYDVBhVkEYDQLedbRuZr2unx1KKOXOHJ0l8S2iWJY/W2B27z5e+N0e+pu2EPgZvTkqZlvGslGeqSMC2/pIl1qncaKs+uw8D7EHjh1BV007r4Ny3RZofbWzkQ20vdoAdEMgcgDGV/Ux0NscrwM6s8QntPxdYQg+U5ikC4vnMpfad4TbwHe7dgreJASpE13P+K5LxUfT8Aa5XhB87+KRX+1x/VjidduRhOCoOLyvrqZrJe3RQQiRMgQeFb5m6jdbdLf9P1y49n8hDoS5lrSA4rqtXbTwlwBcQsLRYCkALmdRRyma0M1HaLXbsFH4TWcEgRJh4rZWowDa1QaNKTEKGwdkJMN6l2PBo7gOZSBV8JBoxT/a7JomvCA3US2J6tRBE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 35 potential
issues to consider:
- [High] security: kap: unconditional deleted-suffix stripping bypasses
  exec/file allowlists
- [High] security: kap: IPv4-mapped IPv6 and unspecified addresses
  bypass net deny rules
- [High] security: kap: IRQ-inversion deadlock between tasklist_lock and
  kap_lock
- [High] security: kap: fork/clone race allows tasks to escape
  kap_bind_pid_locked()
- [High] security: kap: substring match in kap_path_is_memfd() bypasses
  exec hook
- [High] security: kap: mmap/mprotect hooks skip non-memfd files and
  fail open
- [High] security: kap: kap_path_rename() misses descendant deny rules
  on dir rename
- [High] security: kap: missing socket_sendmsg hook allows TCP Fast Open
  net bypass
- [High] security: kap: per-I/O PATH_MAX alloc and kap_lock in
  kap_file_permission()
- [High] security: kap: exec, memfd, wildcard, and chroot path-mediation
  bypasses
- [High] security: kap: kap_ptrace_traceme() checks tracee instead of
  tracer
- [Medium] security: kap: omitting kap from CONFIG_LSM defaults disables
  LSM at boot
- [Medium] security: kap: missing select SECURITY_NETWORK disables net
  and ipc hooks
- [Medium] security: kap: kap_decide_locked() checks bprm->filename
  instead of bprm->interp
- [Medium] security: kap: mid-line wrap and line truncation in
  kap_append_event_locked()
- [Medium] security: kap: kap_check_current_emit() masks -ENOMEM and
  drops denial events
- [Medium] security: kap: struct kap_bound_pid entries leaked on task
  exit and rebinding
- [Medium] security: kap: strstr-based JSON parser miscompiles predicate
  boundaries
- [Medium] security: kap: false sharing between kap_lock and read-mostly
  fast-path flags
- [Medium] security: kap: missing file_truncate hook allows ftruncate(2)
  bypass
- [Medium] security: kap: kap_path_link() mid-path deleted bypass and
  mount escape
- [Medium] security: kap: mount and execmem hooks truncate paths or fail
  open
- [Medium] security: kap: kap_path_truncate() misses procfs routing and
  masks ENOMEM
- [Medium] security: kap: global kap_lock serializes hot paths across
  heavy work
- [Medium] security: kap: unlocked kap_task_state reads in
  kap_ptrace_target()
- [Medium] security: kap: wrong PID ns in kap_normalize_procfs_self()
  and prefix check
- [Medium] security: kap: unconditional kap_lock acquisition in
  kap_task_alloc()
- [Medium] security: kap: redundant PATH_MAX allocs and duplicate
  d_path() walks
- [Medium] security: kap: incomplete /proc/self rewrite in
  kap_normalize_procfs_self()
- [Low] security: kap: kap_refuse_unbound() logs unsanitized target
  strings to dmesg
- [Low] security: kap: kap_bind_pid_locked() stores raw vpid/TID instead
  of global TGID
- [Low] security: kap: path alloc errors fall through to wrong hook kind
- [Low] security: kap: unmarked data race on kap_task_state->active
- [Low] security: kap: kap_file_permission() drops kap_lock before
  logging denial
- [Low] security: kap: kap_bpf() runs scnprintf() for unbound tasks
--

commit dd59ceab0713baef87a9b52485bfbcaf62469b7e
Author: HARIHARA SUDHAN. R <harisudhan@armoriq.io>

security: add the Kernel Assurance Plane LSM

This patch introduces the Kernel Assurance Plane (KAP) LSM, implementing
Intent Lineage Groups (igroups), compiled allow/deny authority evaluation,
and LSM hooks for task, file, path, network, IPC, credential, ptrace, BPF,
and io_uring operations.

> diff --git a/security/Kconfig b/security/Kconfig
> index f7bf6cdc6229e..c2e6249fb8abb 100644
> --- a/security/Kconfig
> +++ b/security/Kconfig
> @@ -228,6 +228,7 @@ source "security/safesetid/Kconfig"
>  source "security/lockdown/Kconfig"
>  source "security/landlock/Kconfig"
>  source "security/ipe/Kconfig"
> +source "security/kap/Kconfig"

[Severity: Medium]
Does enabling CONFIG_SECURITY_KAP leave KAP disabled at boot because "kap"
is missing from the CONFIG_LSM defaults in security/Kconfig?

DEFINE_LSM(kap) uses the default LSM_ORDER_MUTABLE ordering, and
lsm_order_parse() disables every mutable LSM not listed in CONFIG_LSM or
the lsm=3D boot parameter.  Without adding "kap" to the default CONFIG_LSM
lists, kap_lsm_init() never runs unless the user manually overrides
CONFIG_LSM or passes lsm=3D on the kernel command line.

> diff --git a/security/kap/Kconfig b/security/kap/Kconfig
> new file mode 100644
> index 0000000000000..bd6775928493b
> --- /dev/null
> +++ b/security/kap/Kconfig
> @@ -0,0 +1,14 @@
> +config SECURITY_KAP
> +	bool "Kernel Assurance Plane security module"
> +	depends on SECURITY
> +	select SECURITYFS
> +	select SECURITY_PATH

[Severity: Medium]
Should CONFIG_SECURITY_KAP also select SECURITY_NETWORK?

Without CONFIG_SECURITY_NETWORK, kap_socket_connect(),
kap_unix_stream_connect(), and kap_unix_may_send() are compiled out, yet
kap_validate_authority_payload() still accepts net and ipc predicates.  A
minimal kernel built with CONFIG_SECURITY_KAP=3Dy and no other LSM selecting
SECURITY_NETWORK will accept policy installation while silently failing
open on connect() and AF_UNIX IPC.

> diff --git a/security/kap/igroup.c b/security/kap/igroup.c
> new file mode 100644
> index 0000000000000..ff443fc432124
> --- /dev/null
> +++ b/security/kap/igroup.c
> @@ -0,0 +1,1001 @@

[ ... ]

> +DEFINE_SPINLOCK(kap_lock);
> +/* Set once the control plane exists; until then no task can be bound. */
> +bool kap_ready;
> +/* kap.default: false is "open", the default. */
> +bool kap_default_closed;

[Severity: Medium]
Will kap_lock share a cacheline with kap_ready, kap_default_closed, and
kap_lsm_active?

On production SMP builds without lock debugging, DEFINE_SPINLOCK(kap_lock)
lands in .bss right next to these read-mostly booleans.  Because
kap_task_alloc() acquires kap_lock on every fork/clone and bound hooks
acquire it on every decision, those writes bounce the cacheline across CPUs
reading kap_lsm_active and kap_ready on unbound syscalls.  Separating the
lock with ____cacheline_aligned_in_smp and marking the flags __read_mostly
or __ro_after_init would avoid the false sharing.

[ ... ]

> +		if (addr->sa_family =3D=3D AF_INET6) {
> +			const struct sockaddr_in6 *in6 =3D object;
> +
> +			scnprintf(target, target_len, "%pI6c:%u",
> +				  &in6->sin6_addr, ntohs(in6->sin6_port));
> +			return 0;
> +		}

[Severity: High]
Can an unprivileged bound task bypass IPv4 and loopback net deny rules by
connecting via IPv4-mapped IPv6 or unspecified addresses?

ip6_compressed_string() formats ::ffff:169.254.169.254 with the "::ffff:"
prefix, which does not match an IPv4 deny rule like "169.254.169.254:*",
yet tcp_v6_connect() on a dual-stack socket connects over IPv4 via
tcp_v4_connect() without another security_socket_connect() call.
Similarly, connecting to 0.0.0.0 or :: bypasses "127.0.0.1:*" and "::1:*"
deny rules because ip_route_output_key_hash_rcu() and tcp_v6_connect()
rewrite unspecified destinations to loopback.

[ ... ]

> +	/*
> +	 * d_path renders an unlinked file as "<path> (deleted)". Match on the
> +	 * path so an exact-path deny is not slipped by unlinking the file first
> +	 * while a broader allow on its directory still matches.
> +	 */
> +	if (target_len >=3D dlen && !memcmp(target + target_len - dlen, deleted=
, dlen))
> +		target_len -=3D dlen;

[Severity: High]
Can unconditionally stripping " (deleted)" in kap_file_prefix_match() and
kap_exec_match() let an unprivileged bound task bypass allowlists?

Because this strips a literal " (deleted)" suffix for both allow and deny
matching without checking d_unlinked(), a bound task with exec restricted
to "/workspace/safe_bin" can create and execute a file literally named
"/workspace/safe_bin (deleted)".  The same happens for file allowlists
(including in kap_lsm_check_dir_entry(), where d_path() never appended
" (deleted)" to the leaf dentry name), allowing access to
"/workspace/sandbox (deleted)" when only "/workspace/sandbox" is allowed.

[ ... ]

> +	while (cursor < end && *cursor && *cursor !=3D ']') {
> +		const char *value_start;
> +		const char *value_end;
> +		int rc;
> +
> +		while (cursor < end && *cursor && *cursor !=3D '"' && *cursor !=3D ']')
> +			cursor++;
> +		if (cursor >=3D end || *cursor =3D=3D ']')
> +			break;
> +		value_start =3D ++cursor;
> +		value_end =3D value_start;
> +		while (value_end < end && *value_end && *value_end !=3D '"')
> +			value_end++;
> +		if (value_end >=3D end || !*value_end)
> +			break;
> +		rc =3D kap_intern_pattern(compiled, set, value_start,
> +					value_end - value_start);
> +		if (rc)
> +			return rc;
> +		cursor =3D value_end + 1;
> +	}
> +	return 0;
> +}
> +
> +/* Collect one array across every predicate of a kind, keeping the set c=
ontiguous. */
> +static int kap_compile_kind_array(struct kap_compiled_authority *compile=
d,
> +				  struct kap_pattern_set *set,
> +				  const char *auth, const char *end,
> +				  const char *kind_name, const char *array_name)
> +{
> +	const char *predicate =3D auth;
> +
> +	set->offset =3D compiled->pool_used;
> +	set->count =3D 0;
> +	while ((predicate =3D kap_next_predicate(predicate, end, kind_name))) {
> +		const char *next =3D strstr(predicate + 1, "\"kind\":");
> +		const char *predicate_start =3D predicate;
> +		const char *predicate_end =3D next && next < end ? next : end;
> +		int rc;
> +
> +		while (predicate_start > auth && *predicate_start !=3D '{')
> +			predicate_start--;
> +		rc =3D kap_compile_array(compiled, set, predicate_start,
> +				       predicate_end, array_name);

[Severity: Medium]
Can the strstr-based parser in kap_validate_authority_payload(),
kap_compile_kind_array(), and kap_compile_array() cross predicate
boundaries and miscompile rules?

Scanning backward from "kind" to any '{' and forward to the next "kind"
ignores object braces and string literals.  In sorted-key JSON where
"allow" and "deny" precede "kind", a pattern containing '{' (such as
"/srv/{work}") stops the backward scan inside the string and pulls the
following predicate's arrays into the wrong hook kind.  Additionally,
kap_compile_array() ignores escaped quotes, silently stops returning 0 on
unclosed strings, and pulls subsequent "deny" entries into compiled->allow
if a closing ']' is missing.

[ ... ]

> +static int kap_refuse_unbound(enum kap_hook_kind kind, const char *targe=
t)
> +{
> +	pr_warn_ratelimited("deny igroup=3D<unbound> op=3D%s target=3D%s reason=
=3Dunbound_task pid=3D%d\n",
> +			    kap_hook_name(kind), target ? target : "",
> +			    task_pid_nr(current));
> +	return -EACCES;
> +}

[Severity: Low]
Should kap_refuse_unbound() sanitize target before logging it to dmesg?

Unlike kap_append_event_locked(), this passes raw pathnames from d_path()
directly to pr_warn_ratelimited(), so an unbound task in a child PID
namespace executing a binary or memfd with newlines or control characters
in its name can inject forged fields or control sequences into the kernel
log.

[ ... ]

> +struct kap_igroup *kap_find_igroup_locked(const char *name)
> +{
> +	struct kap_igroup *igroup;
> +
> +	list_for_each_entry(igroup, &kap_igroups, node) {
> +		if (!strcmp(igroup->name, name))
> +			return igroup;
> +	}
> +	return NULL;
> +}

[ ... ]

> +	if (!allowed)
> +		pr_warn_ratelimited("deny igroup=3D%s op=3D%s target=3D%s reason=3D%s =
epoch=3D%llu pid=3D%d\n",
> +				    igroup->name, kap_hook_name(kind),
> +				    escaped_target, reason, igroup->epoch,
> +				    task_pid_nr(current));

[Severity: Medium]
Does holding the single global kap_lock across kap_find_igroup_locked(),
pattern matching, pr_warn_ratelimited(), and the 32 KiB memmove() in
kap_append_event_locked() create a scalability bottleneck for bound tasks?

Every bound-task hook=E2=80=94including per-I/O file_permission, unix_may_s=
end,
uring_cmd, and ptrace_traceme (which already holds tasklist_lock with IRQs
disabled)=E2=80=94serializes on kap_lock while linearly walking kap_igroups=
 across
>131 KiB structs, scanning pattern pools, formatting JSON, printing to the
kernel log, and shifting 32 KiB on every ring wrap.  Storing an igroup
pointer (or RCU-protected reference) in kap_task_state and moving locking
per-igroup would avoid global serialization.

> +	len =3D scnprintf(line, sizeof(line),
> +			"{\"ts_ns\":%llu,\"igroup\":\"%s\",\"decision\":\"%s\",\"operation\":=
\"%s\",\"target\":\"%s\",\"reason\":\"%s\",\"epoch\":%llu,\"root\":\"%s\",\=
"pid\":%d}\n",
> +			now, igroup->name, allowed ? "allow" : "deny",
> +			kap_hook_name(kind), escaped_target, reason, igroup->epoch,
> +			igroup->lineage_root, task_pid_nr(current));
> +	if (len <=3D 0)
> +		return;
> +	if (len >=3D KAP_MAX_EVENTS_BYTES) {
> +		igroup->events_len =3D 0;
> +		return;
> +	}
> +	if (igroup->events_len + len >=3D KAP_MAX_EVENTS_BYTES) {
> +		size_t keep =3D KAP_MAX_EVENTS_BYTES / 2;
> +
> +		memmove(igroup->events, igroup->events + igroup->events_len - keep, ke=
ep);
> +		igroup->events_len =3D keep;
> +	}

[Severity: Medium]
Does the ring-buffer wrap in kap_append_event_locked() slice mid-line and
corrupt the JSON-lines output in kap.events?

memmove() shifts from an arbitrary byte offset (igroup->events_len - keep)
without advancing past the next newline, leaving a truncated partial JSON
object at the start of kap.events after every 64 KiB wrap.  In addition, a
worst-case formatted record reaches 512 characters plus NUL (513 bytes),
so char line[512] can truncate the trailing newline and glue two events
onto one line.

[ ... ]

> +static int kap_exec_decision_locked(struct kap_igroup *igroup,
> +				    const char *resolved, const char *name,
> +				    const char **why)
> +{
> +	int rc;
> +
> +	rc =3D kap_authority_decision_locked(igroup, KAP_HOOK_EXEC, resolved, w=
hy);
> +	if (*why || !name || !*name || !strcmp(name, resolved))
> +		return rc;
> +	if (kap_authority_match(igroup, KAP_HOOK_EXEC, resolved, true) ||
> +	    kap_authority_match(igroup, KAP_HOOK_EXEC, name, true))
> +		return -EACCES;
> +	return rc;
> +}

[Severity: High]
Can bound tasks bypass exec and file path mediation through relative
symlink names, wildcard/prefix mismatches, memfd substring collisions, or
chroot()?

kap_exec_decision_locked() checks the secondary deny rule against raw
uncanonicalized bprm->filename, so chdir() plus execve("./denied_link")
bypasses an absolute symlink deny rule when the resolved target is allowed.
In addition, kap_exec_match() rejects bare directory prefixes and matches
trailing "*" without a slash boundary (letting "/usr/bin*" match
"/usr/bin_untrusted/app"), while kap_file_prefix_match() treats trailing
"*" literally.  kap_path_is_memfd() also matches "memfd:" anywhere in a
regular path, and kap_hooks[] omits path_chroot even though d_path()
resolves relative to current->fs->root.

> +static int kap_decide_locked(struct kap_igroup *igroup, enum kap_hook_ki=
nd kind,
> +			     const void *object, const char *target,
> +			     const char **why)
> +{
> +	if (kind =3D=3D KAP_HOOK_EXEC) {
> +		const struct linux_binprm *bprm =3D object;
> +
> +		return kap_exec_decision_locked(igroup, target, bprm->filename, why);
> +	}
> +	return kap_authority_decision_locked(igroup, kind, target, why);
> +}

[Severity: Medium]
Should kap_decide_locked() pass bprm->interp instead of bprm->filename to
kap_exec_decision_locked()?

On #! script and binfmt_misc interpreter restarts, load_script() updates
bprm->interp via bprm_change_interp() while leaving bprm->filename set to
the script path, so a deny rule on an interpreter symlink name like
"/bin/sh" is skipped when the resolved interpreter binary is allowed.
Also, kap_exec_decision_locked() tests *why instead of rc, re-scanning deny
patterns even when kap_authority_decision_locked() already returned
-EACCES.

[ ... ]

> +	target =3D kmalloc(PATH_MAX, GFP_KERNEL);
> +	if (!target)
> +		return -ENOMEM;
> +	if (kap_object_target(kind, object, target, PATH_MAX)) {
> +		kfree(target);
> +		return -EACCES;
> +	}
> +
> +	spin_lock(&kap_lock);
> +	igroup =3D kap_find_current_igroup_locked();
> +	if (!igroup) {
> +		if (kap_unbound_refused(kind))
> +			rc =3D kap_refuse_unbound(kind, target);
> +		goto out;
> +	}

[Severity: Medium]
Does kap_check_current_emit() mask -ENOMEM from kap_file_target() and drop
denial events when kap_object_target() fails?

If kap_file_target() returns -ENOMEM or d_path() returns -ENAMETOOLONG,
this returns -EACCES before acquiring kap_lock, so no denial is recorded in
igroup->events or dmesg.  In addition, if kap_find_current_igroup_locked()
ever returns NULL for an active task here (and in
kap_check_current_target_why() and kap_check_current_target_emit()), rc
stays 0 instead of failing closed.

[ ... ]

> +	rcu_read_lock();
> +	task =3D pid_task(find_vpid(pid), PIDTYPE_PID);
> +	if (!task) {
> +		rcu_read_unlock();
> +		return -ESRCH;
> +	}
> +	for_each_thread(task, t) {
> +		struct kap_task_state *state =3D kap_task_state(t);
> +
> +		if (!state)
> +			continue;
> +		state->active =3D true;
> +		state->epoch =3D igroup->epoch;
> +		strscpy(state->igroup_name, igroup->name, sizeof(state->igroup_name));
> +	}
> +	rcu_read_unlock();
> +
> +	if (kap_pid_in_igroup_locked(igroup, pid))
> +		return 0;
> +	(*entry)->pid =3D pid;
> +	list_add_tail(&(*entry)->node, &igroup->pids);
> +	*entry =3D NULL;
> +	return 0;

[Severity: Low]
Should kap_bind_pid_locked() store task_tgid_nr(task) instead of the raw
caller-supplied pid?

find_vpid(pid) resolves pid in the caller's PID namespace and matches any
thread TID, so recording raw pid in the global igroup->pids list exposes
namespace-local PIDs in kap.procs, collides across PID namespaces, and
adds duplicate entries when different threads of the same process are
bound.

[Severity: Medium]
Are struct kap_bound_pid entries leaked on igroup->pids when bound tasks
exit or are rebound to another igroup?

kap_bind_pid_locked() appends each node to igroup->pids, but neither
kap_task_free() nor rebinding ever unlinks or frees them.  Over time this
leaks kernel memory, leaves stale or recycled PIDs in kap.procs, and grows
the O(N) kap_pid_in_igroup_locked() scan under kap_lock.

> diff --git a/security/kap/kap_lsm.c b/security/kap/kap_lsm.c
> new file mode 100644
> index 0000000000000..c08d34344b3e7
> --- /dev/null
> +++ b/security/kap/kap_lsm.c
> @@ -0,0 +1,907 @@

[ ... ]

> +	memset(new, 0, sizeof(*new));
> +	/* Under kap_lock, so a bind running now is copied whole or not at all.=
 */
> +	spin_lock(&kap_lock);
> +	if (old && old->active)
> +		*new =3D *old;
> +	spin_unlock(&kap_lock);
> +	return 0;
> +}

[Severity: Medium]
Does kap_task_alloc() unconditionally acquire kap_lock on every fork and
clone even when KAP is not ready or current is unbound?

This contradicts the commit message statement that unbound tasks return
before taking any lock, and forces every process or thread creation on the
system to contend on global kap_lock.

[Severity: High]
Can a task created via fork() or clone(CLONE_THREAD) concurrently with
kap_bind_pid_locked() escape igroup binding permanently?

copy_process() calls security_task_alloc() long before acquiring
tasklist_lock and linking the new task onto signal->thread_head or the PID
hash:

CPU0                              CPU1
copy_process()
  security_task_alloc()
    kap_task_alloc()
      spin_lock(&kap_lock)
      /* old->active =3D=3D false */
      spin_unlock(&kap_lock)
                                  kap_bind_pid_locked()
                                    spin_lock(&kap_lock)
                                    for_each_thread(task, t)
                                      t->active =3D true;
                                    /* misses new task p */
                                    spin_unlock(&kap_lock)
  ...
  write_lock_irq(&tasklist_lock)
  list_add_tail(&p->thread_node, ...)
  write_unlock_irq(&tasklist_lock)
  /* p runs permanently unbound */  <-- confinement escape

An escaped sibling thread shares the bound process's address space and
file descriptors and is not blocked on non-exec hooks even when
kap.default is closed.

[ ... ]

> +static bool kap_lsm_current_active(void)
> +{
> +	struct kap_task_state *state =3D kap_task_state(current);
> +
> +	return state && state->active;
> +}

[Severity: Low]
Is there an unmarked data race on state->active between
kap_lsm_current_active() / kap_current_task_active() and
kap_bind_pid_locked()?

The fast-path helpers perform plain unlocked reads of state->active while
kap_bind_pid_locked() writes state->active =3D true on a live remote task
without WRITE_ONCE() (and before populating state->epoch and
state->igroup_name).

> +static int kap_bprm_check_security(struct linux_binprm *bprm)
> +{
> +	char *target;
> +
> +	/*
> +	 * An unbound task is skipped everywhere else, but under
> +	 * kap.default =3D closed an unbound exec is the one thing that must not
> +	 * proceed.
> +	 */
> +	if (!kap_lsm_current_active() && !kap_fail_closed_kind(KAP_HOOK_EXEC))
> +		return 0;
> +	if (bprm->file) {
> +		target =3D kap_lsm_file_path_alloc(bprm->file);
> +		if (!IS_ERR(target)) {
> +			if (kap_path_is_memfd(target)) {
> +				int rc =3D kap_check_current_target_emit(KAP_HOOK_EXECMEM, target,
> +								       "memfd_exec_predicate_denied",
> +								       "memfd_exec_allowed");
> +				kfree(target);
> +				return rc;
> +			}
> +			kfree(target);
> +		}
> +	}
> +	return kap_check_current_emit(KAP_HOOK_EXEC, bprm,
> +				      "exec_predicate_denied", "exec_allowed");
> +}

[Severity: Low]
When kap_lsm_file_path_alloc() returns an error in
kap_bprm_check_security() or kap_file_open(), should it return the error
instead of falling through to KAP_HOOK_EXEC or KAP_HOOK_FILE?

If a transient allocation failure in kap_lsm_file_path_alloc() is followed
by a successful allocation inside kap_check_current_emit(), a memfd
executable is checked under KAP_HOOK_EXEC instead of KAP_HOOK_EXECMEM, and
a /proc file is checked under KAP_HOOK_FILE without /proc/self
normalization instead of KAP_HOOK_PROCFS.

[ ... ]

> +static bool kap_path_is_procfs(const char *path)
> +{
> +	return !strcmp(path, "/proc") || !strncmp(path, "/proc/", strlen("/proc=
/"));
> +}
> +
> +/*
> + * Rewrites /proc/<pid>/... to /proc/self/... in place. target is a PATH=
_MAX
> + * buffer from kap_lsm_file_path_alloc. Done in place rather than throug=
h a
> + * second PATH_MAX buffer, which would not fit on the stack.
> + */
> +static void kap_normalize_procfs_self(char *target)
> +{
> +	static const char self[] =3D "/proc/self";
> +	const size_t self_len =3D sizeof(self) - 1;
> +	char prefix[32];
> +	size_t prefix_len;
> +	size_t tail_len;
> +
> +	/*
> +	 * /proc/self resolves to the thread-group leader as numbered in the
> +	 * procfs instance's PID namespace, so use the tgid in the current PID
> +	 * namespace rather than this thread's global PID.
> +	 */
> +	prefix_len =3D scnprintf(prefix, sizeof(prefix), "/proc/%d", task_tgid_=
vnr(current));

[Severity: Medium]
Does kap_normalize_procfs_self() use the wrong PID namespace when /proc
belongs to an ancestor PID namespace, and does kap_path_is_procfs() miss
procfs mounted elsewhere?

proc_self_get_link() resolves /proc/self using
task_tgid_nr_ns(current, proc_pid_ns(inode->i_sb)), not
task_tgid_vnr(current).  A task with PID 1 in a child PID namespace
accessing an ancestor /proc mount will have host /proc/1/* rewritten to
/proc/self/* while its own /proc/self fails to normalize.  Likewise,
checking only the literal "/proc" prefix instead of PROC_SUPER_MAGIC lets
procfs mounted at another path bypass KAP_HOOK_PROCFS.

[Severity: Medium]
Can a bound task bypass /proc/self/<entry> deny rules via /proc/thread-self
or a non-leader thread's /proc/<tid>?

kap_normalize_procfs_self() only rewrites a leading /proc/<tgid>.
/proc/thread-self/mem resolves to /proc/<tgid>/task/<tid>/mem, which
normalizes to /proc/self/task/<tid>/mem and matches an allow on /proc/self
while bypassing a deny on /proc/self/mem; a non-leader thread's top-level
/proc/<tid>/<entry> is not normalized at all.

> +static bool kap_path_is_memfd(const char *path)
> +{
> +	return strstr(path, "/memfd:") || strstr(path, "memfd:");
> +}

[Severity: High]
Can a bound task bypass KAP_HOOK_EXEC completely by executing a regular
file whose path contains "memfd:"?

kap_path_is_memfd() matches the substring "memfd:" anywhere in the path
rather than checking for an actual memfd-backed inode/filesystem.  In
kap_bprm_check_security(), executing a regular binary like
"/tmp/memfd:payload" diverts to KAP_HOOK_EXECMEM and returns immediately,
skipping KAP_HOOK_EXEC and bprm->filename deny checks whenever execmem is
allowed.

[ ... ]

> +static int kap_file_open(struct file *file)
> +{
> +	char *target;
> +
> +	if (!kap_lsm_current_active())
> +		return 0;
> +	target =3D kap_lsm_file_path_alloc(file);
> +	if (!IS_ERR(target)) {
> +		if (kap_path_is_procfs(target)) {
> +			int rc;
> +
> +			kap_normalize_procfs_self(target);
> +			rc =3D kap_check_current_target_emit(KAP_HOOK_PROCFS, target,
> +							   "procfs_predicate_denied",
> +							   "procfs_allowed");
> +			kfree(target);
> +			return rc;
> +		}
> +		kfree(target);
> +	}
> +	return kap_check_current_emit(KAP_HOOK_FILE, file,
> +				      "file_predicate_denied", "file_allowed");
> +}

[Severity: Medium]
Does kap_file_open() (and kap_bprm_check_security()) discard the resolved
path and redo two more 4 KiB allocations and a second d_path() for every
normal file?

After kap_lsm_file_path_alloc() allocates PATH_MAX and runs d_path(),
non-procfs files free target and call kap_check_current_emit(), which
allocates another PATH_MAX buffer and calls kap_file_target() to allocate
a third PATH_MAX buffer and run d_path() again.  Passing the already
resolved target to kap_check_current_target_emit() (and similarly avoiding
double PATH_MAX allocations in kap_path_truncate() and short-string 4 KiB
allocations in kap_socket_connect()) would remove this churn.

> +static int kap_file_permission(struct file *file, int mask)
> +{
> +	const char *why =3D NULL;
> +	char *target;
> +	int rc;
> +
> +	if (!kap_lsm_current_active())
> +		return 0;
> +	if (!(mask & (MAY_READ | MAY_WRITE | MAY_APPEND | MAY_EXEC)))
> +		return 0;
> +	target =3D kap_lsm_file_path_alloc(file);
> +	if (IS_ERR(target))
> +		return kap_check_current_emit(KAP_HOOK_FILE, file,
> +					      "file_use_predicate_denied",
> +					      "file_use_allowed");
> +	if (kap_path_is_anonymous_channel(target)) {
> +		kfree(target);
> +		return 0;
> +	}

[Severity: High]
Will kap_file_permission() severely regress read/write throughput for
bound tasks by allocating 4 KiB and running d_path() on every I/O syscall?

rw_verify_area() invokes security_file_permission() on every read(),
write(), pread(), pwrite(), splice(), and iterate_dir().  Here every call
allocates PATH_MAX, walks d_path(), and memmoves the string even for
pipes, sockets, and anon_inodes that are skipped immediately afterward,
and for regular files acquires global kap_lock and linearly scans igroups
and patterns.  Filtering anonymous channels via inode mode/file type
without allocation would at least avoid the per-I/O heap churn on pipes
and sockets.

> +	if (kap_path_is_procfs(target)) {
> +		kap_normalize_procfs_self(target);
> +		rc =3D kap_check_current_target_why(KAP_HOOK_PROCFS, target, &why);
> +		if (rc)
> +			kap_emit_current_event_target(KAP_HOOK_PROCFS, 0,
> +						      why ?: "procfs_use_predicate_denied", target);
> +	} else {
> +		rc =3D kap_check_current_target_why(KAP_HOOK_FILE, target, &why);
> +		if (rc)
> +			kap_emit_current_event_target(KAP_HOOK_FILE, 0,
> +						      why ?: "file_use_predicate_denied", target);
> +	}

[Severity: Low]
Can dropping kap_lock between kap_check_current_target_why() and
kap_emit_current_event_target() attribute a denial to the wrong igroup,
epoch, or lineage root?

A concurrent kap_install_locked() or kap_bind_pid_locked() in the unlocked
gap can change current's igroup or epoch before the denial event is
logged.  Evaluating and emitting denials under a single kap_lock critical
section would also avoid the second lock acquisition and igroup list walk.

[ ... ]

> +	target =3D kap_lsm_file_path_alloc(file);
> +	if (IS_ERR(target))
> +		/* Cannot tell what it is, so let a revoked or expired igroup
> +		 * still deny rather than allowing the mapping outright.
> +		 */
> +		return kap_check_current_target_emit(KAP_HOOK_EXECMEM, "unresolved",
> +						     "execmem_predicate_denied",
> +						     "execmem_allowed");
> +	if (kap_path_is_memfd(target))
> +		rc =3D kap_check_current_target_emit(KAP_HOOK_EXECMEM, target,
> +						   "execmem_predicate_denied",
> +						   "execmem_allowed");
> +	kfree(target);
> +	return rc;

[Severity: High]
Do kap_mmap_file() and kap_file_mprotect() let a bound task bypass
KAP_HOOK_EXECMEM and revocation via any non-memfd file, and fail open on
path-resolution errors?

For any non-memfd file, rc stays 0 and both hooks return without checking
KAP_HOOK_EXECMEM or igroup revocation/expiry.  Even with execmem denied
("deny":["*"]), a bound task can mmap() any readable file with
MAP_PRIVATE and PROT_READ | PROT_WRITE, write code into the private COW
page, and call mprotect(..., PROT_READ | PROT_EXEC) unchallenged.  On
IS_ERR(target), passing the non-empty literal "unresolved" also bypasses
kap_authority_decision_locked()'s (!target || !*target) gate and matches a
wildcard "*" allow rule.

[ ... ]

> +static int kap_path_rename(const struct path *old_dir, struct dentry *ol=
d_dentry,
> +			   const struct path *new_dir, struct dentry *new_dentry,
> +			   unsigned int flags)
> +{
> +	int rc;
> +
> +	if (!kap_lsm_current_active())
> +		return 0;
> +	/* Both ends matter. The destination is the bypass being closed, and the
> +	 * source stops a bound task moving a file out of a path it was never
> +	 * allowed to read.
> +	 */
> +	rc =3D kap_lsm_check_dir_entry(old_dir, old_dentry);
> +	if (rc)
> +		return rc;
> +	return kap_lsm_check_dir_entry(new_dir, new_dentry);
> +}

[Severity: High]
Can renaming an ancestor directory bypass descendant file and exec deny
rules in kap_path_rename()?

With allow "/srv/work" and deny "/srv/work/sub/keys",
rename("/srv/work/sub", "/srv/work/sub2") checks only "/srv/work/sub" and
"/srv/work/sub2", neither of which matches the longer deny candidate in
kap_file_prefix_match().  The denied file is then moved to
"/srv/work/sub2/keys", where subsequent open() or execve() succeeds.

> +	old_parent =3D (old_dentry && new_dir) ? dget_parent(old_dentry) : NULL;
> +	old_path.mnt =3D new_dir ? new_dir->mnt : NULL;
> +	old_path.dentry =3D old_parent;
> +	rc =3D kap_lsm_check_dir_entry(&old_path, old_dentry);

[Severity: Medium]
Can stepping to dget_parent(old_dentry) in kap_path_link() cause a
mid-path " (deleted)" deny bypass and escape a bind mount?

If old_parent was unlinked while old_dentry's inode still has another
link, kap_lsm_check_dir_entry() appends "/%pd" after d_path()'s
" (deleted)" suffix (producing "/srv/work/secret (deleted)/key"), which
kap_file_prefix_match() fails to match against deny "/srv/work/secret"
while allowing "/srv/work".  Also, when old_dentry is a bind mount's
mnt_root, dget_parent(old_dentry) steps above new_dir->mnt->mnt_root so
__prepend_path() misses the mount boundary and climbs to the superblock
root.  Resolving { new_dir->mnt, old_dentry } directly with d_path() avoids
both issues.

[ ... ]

> +static int kap_sb_mount(const char *dev_name, const struct path *path,
> +			const char *type, unsigned long flags, void *data)
> +{
> +	char path_target[KAP_LSM_TARGET_LEN];
> +	char target[KAP_LSM_TARGET_LEN];
> +
> +	if (!kap_lsm_current_active())
> +		return 0;
> +
> +	if (kap_lsm_path_target(path, path_target, sizeof(path_target)))
> +		strscpy(path_target, "unknown", sizeof(path_target));
> +	scnprintf(target, sizeof(target), "mount:mount:%s:%s",
> +		  type ?: "unknown", path_target);
> +	return kap_check_static_target(KAP_HOOK_NAMESPACE, target,
> +				       "mount_predicate_denied", "mount_allowed");
> +}

[Severity: Medium]
Do the mount hooks (kap_sb_mount(), kap_sb_umount(), kap_sb_pivotroot(),
and kap_move_mount()) silently truncate paths at 256 bytes and fail open
on resolution errors?

kap_lsm_path_target() ignores strscpy()'s -E2BIG truncation return, and
the mount hooks format one or two paths into a single 256-byte target
buffer, cutting off suffixes needed to match deny rules.  On resolution
failure they substitute literal "unknown" (just as kap_mmap_file() and
kap_file_mprotect() substitute "unresolved"), which matches wildcard allow
rules like "*" or "mount:*" instead of failing closed.

[ ... ]

> +static void kap_ptrace_target(struct task_struct *child, char *target, s=
ize_t target_len)
> +{
> +	struct kap_task_state *current_state =3D kap_task_state(current);
> +	struct kap_task_state *child_state =3D kap_task_state(child);
> +
> +	if (current_state && current_state->active &&
> +	    child_state && child_state->active &&
> +	    !strcmp(current_state->igroup_name, child_state->igroup_name) &&
> +	    current_state->epoch =3D=3D child_state->epoch) {
> +		strscpy(target, "same-igroup", target_len);
> +		return;
> +	}
> +	if (child_state && child_state->active) {
> +		scnprintf(target, target_len, "igroup=3D%s", child_state->igroup_name);
> +		return;
> +	}
> +	strscpy(target, "unconfined", target_len);
> +}

[Severity: Medium]
Can kap_ptrace_target() read torn igroup_name strings or mismatched
(igroup_name, epoch) pairs because it runs without kap_lock?

kap_bind_pid_locked() updates live tasks by setting state->active =3D true
before writing epoch and overwriting igroup_name in place with strscpy().
Reading those fields unlocked in kap_ptrace_target(), and then acquiring
kap_lock separately in kap_check_current_target_emit(), allows both torn
string reads and TOCTOU target misclassification between "same-igroup" and
"igroup=3D<name>".

> +static int kap_ptrace_traceme(struct task_struct *parent)
> +{
> +	char target[128];
> +
> +	if (!kap_lsm_current_active())
> +		return 0;
> +
> +	kap_ptrace_target(parent, target, sizeof(target));
> +	return kap_check_current_target_emit(KAP_HOOK_PTRACE, target,
> +					     "ptrace_predicate_denied", "ptrace_allowed");
> +}

[Severity: High]
Does kap_ptrace_traceme() check the tracee's igroup instead of the
tracer's igroup?

In security_ptrace_traceme(parent), parent is the proposed tracer and
current is the child asking to be traced.  Checking current's policy lets
a bound parent whose igroup denies ptrace (or is revoked) trace an unbound
child via PTRACE_TRACEME, while wrongly blocking an unconfined parent from
tracing a bound child whose igroup denies unconfined ptrace.

[Severity: High]
Can calling kap_check_current_target_emit() from kap_ptrace_traceme()
cause an IRQ-inversion deadlock between tasklist_lock and kap_lock?

ptrace_traceme() calls security_ptrace_traceme() while holding
write_lock_irq(&tasklist_lock), establishing the lock order
tasklist_lock -> kap_lock.  Because process-context hooks acquire kap_lock
with plain spin_lock() (IRQs enabled) and hardirq handlers such as
send_sig_all() take read_lock(&tasklist_lock), this deadlocks:

CPU0                              CPU1
----                              ----
lock(&kap_lock)  /* IRQs on */
                                  write_lock_irq(&tasklist_lock)
                                  lock(&kap_lock)
<hardirq>
  read_lock(&tasklist_lock)

 *** DEADLOCK ***

CPU0: kap_check_current_target_emit() -> <hardirq> -> send_sig_all()
CPU1: ptrace_traceme() -> kap_ptrace_traceme() -> kap_check_current_target_=
emit()

All kap_lock acquisitions need spin_lock_irqsave()/spin_unlock_irqrestore().

> +#ifdef CONFIG_BPF_SYSCALL
> +static int kap_bpf(int cmd, union bpf_attr *attr, unsigned int size, boo=
l kernel)
> +{
> +	char target[128];
> +
> +	switch (cmd) {
> +	case BPF_MAP_CREATE:
> +		scnprintf(target, sizeof(target), "cmd=3D%d,map_type=3D%u",
> +			  cmd, attr ? attr->map_type : 0);

[Severity: Low]
Should kap_bpf() return early when !kap_lsm_current_active() before
calling scnprintf()?

Unlike sibling hooks such as kap_task_fix_setuid() and
kap_ipc_permission(), kap_bpf() formats target on every bpf() syscall from
unbound tasks before kap_skip_current() discards it.

[ ... ]

> +static int kap_path_truncate(const struct path *path)
> +{
> +	char *target;
> +	int rc;
> +
> +	if (!kap_lsm_current_active())
> +		return 0;
> +	if (!path || !path->mnt || !path->dentry)
> +		return kap_lsm_refuse_unresolved("file_path_unresolved");
> +	target =3D kmalloc(PATH_MAX, GFP_KERNEL);
> +	if (!target)
> +		return -ENOMEM;
> +	rc =3D kap_lsm_path_target(path, target, PATH_MAX);
> +	if (rc) {
> +		kfree(target);
> +		return kap_lsm_refuse_unresolved("file_path_unresolved");
> +	}
> +	rc =3D kap_check_current_target_emit(KAP_HOOK_FILE, target,
> +					   "file_predicate_denied", "file_allowed");

[Severity: Medium]
Does kap_path_truncate() miss procfs routing and mask -ENOMEM from
kap_lsm_path_target()?

Unlike kap_file_open() and kap_file_permission(), kap_path_truncate()
evaluates /proc paths under KAP_HOOK_FILE without /proc/self normalization
instead of KAP_HOOK_PROCFS.  It also converts an -ENOMEM from
kap_lsm_path_target()'s second PATH_MAX allocation into -EACCES.

[ ... ]

> +	LSM_HOOK_INIT(path_truncate, kap_path_truncate),

[Severity: Medium]
Does omitting a file_truncate hook let a bound task bypass file deny rules
and revocation with ftruncate(2)?

do_ftruncate() checks security_file_truncate(file) and never invokes
security_path_truncate() or security_file_permission(), so a bound task
can empty an already-open writable descriptor even after its authority is
narrowed, expired, or revoked.

> +#ifdef CONFIG_SECURITY_NETWORK
> +	LSM_HOOK_INIT(socket_connect, kap_socket_connect),
> +	LSM_HOOK_INIT(unix_stream_connect, kap_unix_stream_connect),
> +	LSM_HOOK_INIT(unix_may_send, kap_unix_may_send),
> +#endif

[Severity: High]
Can a bound task bypass outbound TCP network enforcement via TCP Fast
Open?

tcp_sendmsg_fastopen() connects an unconnected TCP socket directly via
__inet_stream_connect() without calling security_socket_connect(), and
client-side TFO is enabled by default (TFO_CLIENT_ENABLE).  Without a
socket_sendmsg hook, sendto() or sendmsg() with MSG_FASTOPEN establishes
outbound IPv4/IPv6 TCP connections to arbitrary destinations with no KAP
mediation or event logging.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218115947.1138=
5-1-harisudhan@armoriq.io?part=3D3

