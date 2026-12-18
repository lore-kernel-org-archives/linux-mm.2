Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7214E606A32E
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 12:21:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CZOGVc7E
Received: by kanga.kvack.org (Postfix)
	id BFE046B0618; Fri, 18 Dec 2026 07:21:25 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BAE9C6B0619; Fri, 18 Dec 2026 07:21:25 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A9C216B061A; Fri, 18 Dec 2026 07:21:25 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 7565C6B0618
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 07:21:25 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id EC1381C3F78
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 12:21:24 +0000 (UTC)
X-FDA: 85557014088.25.92BAC3F
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf29.hostedemail.com (Postfix) with ESMTP id 413C512000E
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 12:21:23 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=CZOGVc7E;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf29.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797596483;
	b=uCSgWC3H/l17beVSyNiXI4sRvmdP9UMvU/RsQI1PEpL1E5epWKnH2PyPWpSChT8/0bcOdG
	pmUDoUmzqA8Ig7GmNaI2z0fXePVV/czX2FDNCfDTWasVQMlHFROjCBoypcEzeORLIeYXqz
	ErRo6jJydqHJvOgykk/MPJjY7niflGY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797596483;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ad+jazCUXy7L8/Li/yzCBAuUf82KfOTN9X8ySm7RapY=;
	b=MbbvAzAFaQeIoFNB9n6npEf0kvnH01oAMnKbexkrIWiUiyd6NohQMkdR1B8HJ0hZ/eqHUW
	cx7NPtuVcZV/cwmiUJ4zomdryKPVrqSVdZJvC6N0EbkoVg2Ee/mth8gtJyEwrl8AkCzkMx
	e7u73FgGwx2K0u0XUPeehw9LMbR0eSY=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=CZOGVc7E;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf29.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A7C33609F6;
	Fri, 18 Dec 2026 12:21:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 13DE91F000D9;
	Fri, 18 Dec 2026 12:21:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797596482;
	bh=ad+jazCUXy7L8/Li/yzCBAuUf82KfOTN9X8ySm7RapY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CZOGVc7EWLKribtcf2Y8WS280s1u0Rq5qcZfyMZce9LwuWZquwzjIgU4u1HUzIY4G
	 luhIiWkOo/Y3xkU6R/PDMfixXduhiMTnrsA8/EngKp4M/lP7swLcffx7BImUOmNccG
	 gDcNWOUs+52AsV0Dw16n/esqUfOpfj5d0WxPLozC3UMzXB9Xf2gs87clnSU2zZIbeA
	 E8eSQV4JYhzdZb8FgSHPw7GulSyWBQk4tSkhppABTd486qIfQq3l/2QNsCM4kUQHUb
	 0mo8utWa4eTein9EF+Lmd1B6N+TQd77PUVLykgoKF0oyl03vuxWqu3PBcYZ4n9lHAP
	 XzAsUOuXIgxAg==
Message-ID: <sashiko-outbox-277587@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v5 4/6] security: kap: add the securityfs control
 plane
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
In-Reply-To: <20261218115947.11385-5-harisudhan@armoriq.io>
References: <20261218115947.11385-1-harisudhan@armoriq.io>
 <20261218115947.11385-5-harisudhan@armoriq.io>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 12:21:20 +0000
X-Rspamd-Queue-Id: 413C512000E
X-Stat-Signature: 9jdghmktn7w8577fdrtd5rri6aqhdsdq
X-Rspam-User:
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797596483-991515
X-HE-Meta: U2FsdGVkX19j9dt+GS3SaJf9fkJ+ZtI9RoouC1hkfxoe8uAI2awzc3yXtUCpZz3+O9jo+ESxKmPQz7yu4Aa6iJGEhs/81DgS4JDuC0ylNREI4cIR2VRjvud+OKKrpjZeyc7p2WDLqFF3dRd9eVA3i12L/B7cy7Fm8RM233qjtv3NkYfBHCcQcyxwAtpzX8W82wV/puF2Sba4fVN5mhh1etHE9GXAbdiJOgsVN9xSO7NqvFA1a8mKWnPFJpai+aTMykvR0M54iPfHMkDFNzbMcZSFv/7Fbx4H8FactZ7CwL3jgsuAwb8xpifMZFdlJgiKq16GtMyHxcCn+zTV78U10TiPqRzhY1aAKDIY0woP/2tCQLm20Kewal9GZsVPEtDyGGHM8tLAXUo5//No1/6cQX6JJCGf9AAHO63HHkUypXxbnlXSVhMjEmYsUNYJpYXqV+wCkcy9I3EeR1kyV7Ko0l8dtHkpYMGLLQdOKu27IIAPfdkX5Cj7TiINzCcLO2+0pjaszDtq11PkBOZTH6Z3bBha0tC1pdc1a65XhuOCQkd9N67KqpMrjYbt8xySP/22XlPL9couNMpLoy1mJiPsq0Q+oDCd2P2bnH4EkbPhvw/rYgVPCiiZdBQonGIlP3uiPswFLuRWKOH1it7nuzjCOfFQnbEs9r9cV4X9/eOsWWAIBLUOmrGeszMNXySyLJQCFTWI9WOquPtPfsgTqev55F6bbNBWHrZqbgSXrzWnx7ks0bZSAcJenvVSDRYthaDN54HPNxp18Z0CqYnvtLzdvOaGcEsuQL8x7iiOmA+H3E+BOsoRNl8uwKCw9HQaZ/hfKMHgrgDb22qErmhwjdwSCD0gbhSmS7m3uVcq8I6Vqz5DSErVA3LLl2spdONbC8cHTpdL+hQ4OoFcUFquDUurK90aOExVV3LlolnNjX1/q9GXu5osD6sk5kae+lRSqSCBk5WRWpwJFPhbNxTAZly
 xFaJDg8L
 1ZoKCKV81QE7A3/7zSynfDH6jtkdYW3H3sS20BjG3ZDUnjWnvODm5knc48UE7bHVZ7QHq2hj2Z42w1ZdGwiuRM0QDFoAaxYjomzSpcH6Cc+ChQn/wywj4IghLzzygLL6yIYkbA4zZJU54vc27tQc/rQjV5FD2ZII3utu3L+/7lDQNUfzM+bqYzY7THIeGTLFMDV99PwwJn216IyiZYziMU/uFCsrNVvJ6VO/pwQlkI5Un2hg833bXHVj2xk7gKIhCn9roRofENzvVwShkjDSi0ZOY5bOcHW3E+Y+MdU1euAzGHUM2+7mNENxeDDmYyrBjLV84RcFvSAVfssgMbFXIdfjhfNypCjH5R4N32tIH/gZjpcpSfMNX3PbhSqSfYcqQ75UZI0ZRX6YKIyYntlGCaqfXW1CceqTLqVZRcFEYRua/QNRPql7dHvq9xFKnvDyIzsdVFV4qo57XFU5uqUlxctn7J2oh4ukd4tNc/c4EYLM7kkwpo9flWS0oWgoyvGRglEqSRxSuJAvbI10fSkEtTdQZIWoPvTVEW/YPxWVhLeLm3hJQcrgLB5wni2vif+Xxa872a+j8pLp2837GCziU9HaGd7v3+KZVn6tU2MxZHqe/nBdCXoTxypWx+fksIb2V6guW8tgtK/xiznjkvUXLTEOcVmFQPB714deL0n5obxXLwikrfYWoCEhVorii7wc+Hb4dNVuKZB3T6tCf1wX+M2MT42msCoDcIPIkBCRYV2ysBeTmzglJnIFyRmOMF3wynYGWAgdZKxAD08yt/KE6nf9v/wv+HZj78WG7ebArj49G4Ns=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 15 potential
issues to consider:
- [High] security: kap: kapfs omits rmdir, permanently leaking created
  igroups
- [Medium] security: kap: detached kapfs_mnt renders root-relative paths
  in d_path()
- [Medium] security: kap: kap.procs aliases PID namespaces and leaks
  unpruned pids
- [Medium] security: kap: kap_authority_prepare() bounds predicates by
  next kind not '}'
- [Medium] security: kap: kap_lock false-shares .bss cacheline with
  kap_ready
- [Medium] security: kap: unbounded igroup->pids leak in kapfs_write()
- [Medium] security: kap: dentry refcount leak on child files in
  kapfs_mkdir()
- [Medium] security: kap: data race on kap_task_state with
  kap_bind_pid_locked()
- [Medium] security: kap: fork/clone race escapes binding in
  kap_bind_pid_locked()
- [Medium] security: kap: global kap_lock held across seq_file retries
  in kapfs_show()
- [Medium] security: kap: order-5 contiguous memdup_user_nul() in
  kapfs_write()
- [Medium] security: kap: unbounded O(N) kap_igroups scan on hot LSM
  paths
- [Low] security: kap: kapfs_write() ignores ppos while kapfs_fops
  exposes seq_lseek
- [Low] security: kap: kapfs_write() ignores embedded NULs and
  empty-line writes
- [Low] security: kap: global kap_lock held across 64 KiB copy/scan in
  kapfs_write()
--

commit d0a50d832a528d054535ef9562b681b69cfaf571
Author: HARIHARA SUDHAN. R <harisudhan@armoriq.io>

security: kap: add the securityfs control plane

This commit adds the KAP control plane under /sys/kernel/security/kap, using
an internal kapfs mount reached through an igroups symlink so userspace can
create igroup directories with mkdir and configure them through per-igroup
control files.

> diff --git a/security/kap/kapfs.c b/security/kap/kapfs.c
> new file mode 100644
> index 0000000000000..c9f03c2d8c0ac
> --- /dev/null
> +++ b/security/kap/kapfs.c
> @@ -0,0 +1,530 @@

[ ... ]

> +static int kapfs_show(struct seq_file *m, void *v)
> +{
> +	struct kap_file_ctx *ctx =3D m->private;
> +	struct kap_igroup *igroup =3D ctx->igroup;
> +	struct kap_bound_pid *entry;
> +
> +	spin_lock(&kap_lock);
> +	switch (ctx->kind) {
> +	case KAP_FILE_PROCS:
> +		list_for_each_entry(entry, &igroup->pids, node)
> +			seq_printf(m, "%d\n", entry->pid);
> +		break;
> +	case KAP_FILE_IGFD:
> +		seq_printf(m, "igroup=3D%s epoch=3D%llu root=3D%s\n",
> +			   igroup->name, igroup->epoch, igroup->lineage_root);
> +		break;
> +	case KAP_FILE_LINEAGE_ROOT:
> +		seq_printf(m, "%s\n", igroup->lineage_root);
> +		break;
> +	case KAP_FILE_AUTHORITY_EPOCH:
> +		seq_printf(m, "%llu\n", igroup->epoch);
> +		break;
> +	case KAP_FILE_AUTHORITY:
> +		seq_write(m, igroup->authority, igroup->authority_len);
> +		if (igroup->authority_len && igroup->authority[igroup->authority_len -=
 1] !=3D '\n')
> +			seq_putc(m, '\n');
> +		break;
> +	case KAP_FILE_TRANSITION:
> +		if (igroup->has_sequence)
> +			seq_printf(m, "last_sequence=3D%llu\n", igroup->last_sequence);
> +		break;
> +	case KAP_FILE_MODE:
> +		seq_printf(m, "%s\n", igroup->revoked ? "revoked" : "enforce");
> +		break;
> +	case KAP_FILE_EVENTS:
> +		seq_write(m, igroup->events, igroup->events_len);
> +		break;
> +	case KAP_FILE_EXPIRES_AT:
> +		seq_printf(m, "%llu\n", igroup->expires_at);
> +		break;
> +	case KAP_FILE_DEFAULT:
> +		seq_printf(m, "%s\n", kap_default_closed ? "closed" : "open");
> +		break;
> +	default:
> +		break;
> +	}
> +	spin_unlock(&kap_lock);
> +	return 0;
> +}
> +
> +static int kapfs_open(struct inode *inode, struct file *file)
> +{
> +	return single_open(file, kapfs_show, inode->i_private);
> +}

[Severity: Medium]
Can reading kap.events, kap.authority, or kap.procs hold the global kap_lock
spinlock across repeated seq_file buffer reallocations?

single_open() starts with a PAGE_SIZE buffer and seq_read_iter() doubles it=
 on
each overflow, re-invoking kapfs_show() every time.  For a 64 KiB authority=
 or
events buffer (or a large igroup->pids list), kapfs_show() reacquires kap_l=
ock
multiple times and copies up to 64 KiB or formats all entries under the
spinlock that also serializes every system-wide fork in kap_task_alloc() and
every bound-task LSM hook.  Using single_open_size() or a seq_operations
iterator would avoid holding the global spinlock across retries.

[ ... ]

> +	if (len > (ctx->kind =3D=3D KAP_FILE_INSTALL ? KAP_MAX_INSTALL_BYTES
> +						 : KAP_MAX_PREDICATE_BYTES))
> +		return -EINVAL;
> +	if (ctx->kind =3D=3D KAP_FILE_EVENTS || ctx->kind =3D=3D KAP_FILE_IGFD)
> +		return -EINVAL;
> +
> +	tmp =3D memdup_user_nul(buf, len);
> +	if (IS_ERR(tmp))
> +		return PTR_ERR(tmp);

[Severity: Medium]
Can memdup_user_nul() fail with -ENOMEM or stall in compaction on valid
kap.install or kap.authority writes?

Writes up to KAP_MAX_PREDICATE_BYTES (64 KiB) or KAP_MAX_INSTALL_BYTES
(66,560 bytes) request up to order-5 physically contiguous memory through
memdup_user_nul(), exceeding PAGE_ALLOC_COSTLY_ORDER on 4 KiB-page kernels.
Using kvmalloc(len + 1, GFP_KERNEL) with copy_from_user() and kvfree() would
match how kap_authority_prepare() and kapfs_mkdir() allocate large buffers.

> +	kap_trim_newline(tmp);
> +	if (!tmp[0]) {
> +		kfree(tmp);
> +		return len;
> +	}

[Severity: Low]
Should kapfs_write() reject empty writes and embedded NUL bytes instead of
silently returning len?

A newline-only write or NUL-prefixed buffer hits !tmp[0] and reports success
without validating or updating state, which also makes kap.lineage_root ign=
ore
empty writes even though kap.install accepts an empty lineage_root=3D value=
 to
clear it.  An embedded NUL after a valid prefix (such as before expires_at=
=3D in
kap.install) also silently truncates C-string parsing while reporting all l=
en
bytes as consumed.

> +	/* Parse, allocate and compile first: kap_lock is a spinlock. */
> +	switch (ctx->kind) {
> +	case KAP_FILE_PROCS:
> +		rc =3D kstrtoint(tmp, 10, &pid);
> +		if (!rc) {
> +			entry =3D kzalloc_obj(*entry, GFP_KERNEL);
> +			if (!entry)
> +				rc =3D -ENOMEM;
> +		}
> +		break;

[Severity: Medium]
Does igroup->pids leak a struct kap_bound_pid entry for every distinct PID
written to kap.procs?

kap_bind_pid_locked() links each entry onto igroup->pids, and nothing ever
removes or frees it: kap_task_free() only clears kap_task_state, and rebind=
ing
a process to another igroup leaves its entry on the previous list.  Over ti=
me
this leaks slab memory, keeps dead or recycled PIDs in kap.procs, and makes
kap_pid_in_igroup_locked() and kapfs_show() scan an unbounded list under
kap_lock.

> +	case KAP_FILE_LINEAGE_ROOT:
> +		if (strlen(tmp) > KAP_MAX_ROOT_LEN || !kap_valid_lineage_root(tmp))
> +			rc =3D -EINVAL;
> +		break;
> +	case KAP_FILE_INSTALL:
> +		rc =3D kap_install_parse(tmp, &req);
> +		if (!rc)
> +			rc =3D kap_authority_prepare(req.authority, &compiled);
> +		break;
> +	case KAP_FILE_AUTHORITY:
> +		rc =3D kap_authority_prepare(tmp, &compiled);
> +		break;

[Severity: Medium]
Can kap_authority_prepare() attach a subsequent predicate's allow or deny
entries to the preceding predicate when JSON keys precede "kind"?

Both kap_validate_authority_payload() and kap_compile_kind_array() bound ea=
ch
predicate at the next "kind" key rather than the closing brace of the curre=
nt
object:

security/kap/igroup.c:kap_compile_kind_array() {
	...
	const char *next =3D strstr(predicate + 1, "\"kind\":");
	const char *predicate_start =3D predicate;
	const char *predicate_end =3D next && next < end ? next : end;
	...
}

For a payload like {"predicates":[{"kind":"file","deny":[]},{"allow":
["/etc/shadow"],"deny":[],"kind":"exec"}]}, the first predicate's slice
includes the second predicate's allow array, so validation accepts the
malformed predicate and compilation applies /etc/shadow to the file hook.

[ ... ]

> +	spin_lock(&kap_lock);
> +	switch (ctx->kind) {
> +	case KAP_FILE_PROCS:
> +		rc =3D kap_bind_pid_locked(igroup, pid, &entry);
> +		break;

[Severity: Medium]
Can writing kap.procs from a non-init PID namespace alias PIDs in
igroup->pids?

kapfs_write() checks CAP_SYS_ADMIN in init_user_ns without restricting the
writer's PID namespace, and kap_bind_pid_locked() resolves pid via
find_vpid(pid) while storing that namespace-local pid_t verbatim in
igroup->pids.  A writer in a child PID namespace writing 1 binds that
namespace's init process while recording 1 globally, colliding in
kap_pid_in_igroup_locked() and showing up as host PID 1 in kapfs_show().
Storing struct pid references and translating on read, or rejecting writes
outside init_pid_ns, would avoid the aliasing.

[Severity: Medium]
Is there a data race on struct kap_task_state when kap_bind_pid_locked()
updates live tasks concurrently with LSM hooks?

kap_bind_pid_locked() sets state->active before populating state->epoch and
state->igroup_name under kap_lock, while kap_ptrace_target() reads all three
fields without holding kap_lock:

CPU0                              CPU1
kapfs_write(KAP_FILE_PROCS)
  spin_lock(&kap_lock)
  kap_bind_pid_locked()
    state->active =3D true;
                                  kap_ptrace_access_check()
                                    kap_ptrace_target()
                                      if (child_state->active)
                                        strcmp(..., child_state->igroup_nam=
e)
                                            <-- reads empty name and epoch 0
    state->epoch =3D igroup->epoch;
    strscpy(state->igroup_name, ...);

On rebind, strscpy() also overwrites igroup_name concurrently with strcmp()
and scnprintf() in kap_ptrace_target(), which can misclassify same-igroup
versus cross-igroup ptrace checks.  kap_lsm_current_active() and
kap_current_task_active() also perform plain unlocked reads of state->active
without READ_ONCE()/WRITE_ONCE().

[Severity: Medium]
Can a concurrent fork() or clone(CLONE_THREAD) escape igroup binding during=
 a
kap.procs write?

copy_process() invokes security_task_alloc() (kap_task_alloc()) well before
attaching the new task to signal->thread_head and the PID tables:

CPU0                              CPU1
copy_process()
  security_task_alloc()
    kap_task_alloc()
      spin_lock(&kap_lock)
      /* old->active is false */
      spin_unlock(&kap_lock)
                                  kapfs_write(KAP_FILE_PROCS)
                                    spin_lock(&kap_lock)
                                    kap_bind_pid_locked()
                                      for_each_thread(task, t)
                                        /* misses new task p */
                                    spin_unlock(&kap_lock)
  ...
  /* attaches p to thread_head and PID */
  wake_up_new_task(p)             <-- p runs unbound

The new thread or child runs with state->active false (or retains the old
igroup on rebind) without KAP mediation even though kap.procs returned
success.

[ ... ]

> +	case KAP_FILE_AUTHORITY: {
> +		struct kap_compiled_authority *old =3D igroup->compiled;
> +
> +		strscpy(igroup->authority, tmp, sizeof(igroup->authority));
> +		igroup->authority_len =3D strlen(igroup->authority);
> +		igroup->compiled =3D compiled;
> +		compiled =3D old;
> +		break;
> +	}

[Severity: Low]
Does holding global kap_lock across the 64 KiB strscpy() and redundant
strlen() add avoidable spinlock hold time?

Both this branch and kap_install_locked() copy up to 64 KiB into
igroup->authority under kap_lock, discard the length returned by strscpy(),
and immediately rescan the buffer with strlen(), even though authority
compilation is already done outside the lock to keep the critical section
short.  Swapping a pre-allocated buffer alongside igroup->compiled (or at
minimum reusing the returned length) would avoid this work under kap_lock.

[ ... ]

> +static const struct file_operations kapfs_fops =3D {
> +	.owner =3D THIS_MODULE,
> +	.open =3D kapfs_open,
> +	.read =3D seq_read,
> +	.write =3D kapfs_write,
> +	.llseek =3D seq_lseek,
> +	.release =3D single_release,
> +};

[Severity: Low]
Should kapfs_write() reject non-zero *ppos or advance *ppos since kapfs_fops
exposes seq_lseek?

kapfs_write() neither checks *ppos !=3D 0 nor updates *ppos, so a pwrite() =
at a
non-zero offset or a buffered write split into multiple write(2) calls (for
example on a large kap.install payload) is silently processed as a fresh
offset-0 write instead of failing with -EINVAL or -ESPIPE, breaking the
single-write atomic contract.

[ ... ]

> +	spin_lock(&kap_lock);
> +	if (kap_find_igroup_locked(igroup->name))
> +		rc =3D -EEXIST;
> +	else
> +		list_add_tail(&igroup->node, &kap_igroups);
> +	spin_unlock(&kap_lock);

[Severity: Medium]
Will the linear kap_igroups scan in kap_find_igroup_locked() degrade hot LSM
paths as igroups accumulate?

Every mkdir permanently appends a ~132 KiB kvzalloc-backed struct kap_igroup
to kap_igroups, and once kap_ready is true, every bound-task LSM hook
(including kap_file_permission() on read/write syscalls) walks kap_igroups
with strcmp() under global kap_lock.  Because each entry lives on its own
vmalloc page, lookup latency and global lock contention grow linearly with =
the
total number of igroups ever created.

[ ... ]

> +	inode_lock(inode);
> +	kapfs_instantiate(dentry, inode);
> +	igroup->dentry =3D dentry;
> +	for (i =3D 0; i < KAP_FILE_COUNT; i++)
> +		kapfs_instantiate(files[i], inodes[i]);
> +	inode_unlock(inode);
> +	return NULL;

[Severity: Medium]
Does kapfs_mkdir() leak a dentry reference on each of the KAP_FILE_COUNT
child control files?

d_alloc_name() returns each files[i] with a reference count of 1, and
kapfs_instantiate() calls d_make_persistent(), which takes an additional
reference via dget_dlock(), leaving every child dentry at refcount 2.  Call=
ing
dput(files[i]) after kapfs_instantiate() (as sel_make_file() does) keeps
dentry reference accounting balanced so future removal or unmount will not
leave dentries pinned.

[ ... ]

> +static const struct inode_operations kapfs_root_inode_ops =3D {
> +	.lookup =3D simple_lookup,
> +	.mkdir =3D kapfs_mkdir,
> +};

[Severity: High]
Why does kapfs_root_inode_ops omit .rmdir, leaving created igroups impossib=
le
to remove?

Every mkdir allocates a ~132 KiB struct kap_igroup, an optional ~65 KiB
kap_compiled_authority, 11 inodes, and 11 persistent dentries, and permanen=
tly
consumes the igroup name on kap_igroups.  Documentation/security/kap.rst
states that userspace creates and destroys igroups, yet rmdir always fails
with -EPERM, leaking all per-igroup resources until reboot.

[ ... ]

> +	kapfs_mnt =3D kern_mount(&kapfs_type);
> +	if (IS_ERR(kapfs_mnt)) {
> +		rc =3D PTR_ERR(kapfs_mnt);
> +		kapfs_mnt =3D NULL;
> +		goto err;
> +	}
> +	kapfs_mnt->mnt_sb->s_flags &=3D ~SB_NOUSER;

[Severity: Medium]
Does clearing SB_NOUSER on the detached kapfs_mnt cause d_path() in KAP's o=
wn
LSM hooks to render root-relative paths instead of
/sys/kernel/security/kap/igroups/...?

kap_igroups_get_link() jumps path lookup onto the detached kapfs_mnt->mnt_r=
oot
via nd_jump_link(), and d_path() ignores prepend_path()'s detached-mount
status, rendering /sys/kernel/security/kap/igroups/<igroup>/<file> as
/<igroup>/<file> (and / for kapfs_mnt->mnt_root).  Because kap_file_target(=
),
kap_lsm_file_path_alloc(), and kap_lsm_check_dir_entry() feed raw d_path()
strings into policy matching, rules targeting /sys/kernel/security/kap fail=
 to
match, naming an igroup "proc" misroutes control-plane accesses through
kap_path_is_procfs(), and kap.events records misleading root-relative paths.

[ ... ]

> +	WRITE_ONCE(kap_ready, true);

[Severity: Medium]
Does kap_lock false-share a cacheline with kap_ready and kap_default_closed
once kap_securityfs_init() enables enforcement?

In security/kap/igroup.c, DEFINE_SPINLOCK(kap_lock), kap_ready, and
kap_default_closed are declared consecutively in .bss without __read_mostly=
 or
____cacheline_aligned_in_smp annotations.  Once kap_ready is true, unbound
tasks reading kap_ready and kap_default_closed on the lockless fast path in
kap_skip_current() suffer cross-CPU cacheline bouncing whenever any CPU
acquires kap_lock on fork/clone in kap_task_alloc() or in bound-task LSM
hooks.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218115947.1138=
5-1-harisudhan@armoriq.io?part=3D4

