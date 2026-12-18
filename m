Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 61543606A32D
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 12:17:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ENUpoN6X
Received: by kanga.kvack.org (Postfix)
	id 11DA76B060A; Fri, 18 Dec 2026 07:17:07 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0CE2B6B060B; Fri, 18 Dec 2026 07:17:07 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id F00466B060C; Fri, 18 Dec 2026 07:17:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id AB3486B060A
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 07:17:06 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id E31F4140769
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 12:17:05 +0000 (UTC)
X-FDA: 85557003210.17.96381AA
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf15.hostedemail.com (Postfix) with ESMTP id 22134A000B
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 12:17:03 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ENUpoN6X;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf15.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797596224;
	b=rAW9+qeFI3D9zlLlwkNOknAJvWsZcgCjexoRxy8i03Jy+0a/e0LktVGrJm5wU/QcdbTuxK
	FNQe3JunmyCmk+jjzcHyawnfw60CUzoYCaR9ohd+JI773o//8KACnhB4NnJHXjKbteENwC
	ZamwS3pXW0jgYdyN3ccFkvA8CSeAvCE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797596224;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=xKXWJU9xUZ3+xssmzKnYkEfqdKsfgm9ZOlIaB527f6I=;
	b=veS6/af64M7mGNb+FUMSl0swTRsdnaA1X5/IvthXDUaoWc/wYEncGPl8n03h8W/pzZDKFw
	/9/bhHTAEaI3V0kYP9Vz8oRAXqdKsZ50EDvqUqHKK6fsy1JBpXDvJWEKw0tcWHuRBQ3Eor
	sPaf05MBZ82MMrtY2ytRc1Mu3hEA9qY=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ENUpoN6X;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf15.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4C70241F9E;
	Fri, 18 Dec 2026 12:17:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0463B1F000D9;
	Fri, 18 Dec 2026 12:17:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797596223;
	bh=xKXWJU9xUZ3+xssmzKnYkEfqdKsfgm9ZOlIaB527f6I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ENUpoN6XdFooqhJ24NYjI3MUE21F5Kl7w74Iq4MRNAuwFB9fbYsBbgeQI0JV1v59w
	 ssM0SW1SQ49oHtg9+JRnFFf3579HBgdTQJC6ZFLamEqFW4m33L2vK9SEMb8zzspHMe
	 WtTkBr3vfgNkFPvOo0BEU4gd+BGekBlAeHyZzGRfWJ3Lt5XjHo/3R9Bn7QSktCluhO
	 7iFB4pEfs8yOVzgBOdNx5Husj/g1DqqAKbLiZn0VWkScLXEVcIg12RZ55LN7FRzx31
	 BxsyS9xztpDyYbiWarCyspclbstMJw5bSCDSJWSpLl4MWGE1rLC+kt4JR87LUtMiWe
	 5267nm7+RXDGQ==
Message-ID: <sashiko-outbox-277575@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v5 2/6] security: kap: add the LSM ID and internal
 headers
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
In-Reply-To: <20261218115947.11385-3-harisudhan@armoriq.io>
References: <20261218115947.11385-1-harisudhan@armoriq.io>
 <20261218115947.11385-3-harisudhan@armoriq.io>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 12:17:01 +0000
X-Rspamd-Queue-Id: 22134A000B
X-Stat-Signature: xzwezz66qar6apt1wrtirxaze9754sg4
X-Rspam-User:
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797596223-481756
X-HE-Meta: U2FsdGVkX18tRW16PJ6t8H0042t8nDQHaCPUtedgefnErJpXyL2+9JulcxJeqjpgxNjODtBA/2MJUGVgk20fG9FTy2L+Vpy857/KKB6hoMQ/lAhBO8vrM77w2ojHdxwY7tL72v0FZMVvj2KakvG0nhE4Qwt9GSepyTKVRqZCslIASktdyBxpXJPO+lCdE74qIOJ1x4BxsroaCMgpsLx/CaaBfDBHqgt2yAg6L9rVxb4YCZFBu5ajcEo5qWjrko7z0sTO3GURisg9Xn3aP5UP88Zrv+qgJGjAgkcqQiyfWg0BYIMQq1gx7ZU/iEBPIS8dzg7bDSLKXO9BDIZkKhmZYwcrcMph6ZTh9xPQIfPOQiCraIZL61FfncLem/eSvLnIQHEcfxF0esz/xVJe4HSoMZ1+j5/eWFc8wUpLeMDkJIOHW1YVPyw/46IerubqApK0XRsZNx5PyeVDzzaq8Cgf4ZK1619mfcFhaEUYEFXLLxJM1C+dl810KVOOx+VYuwGsXuOYvgER40iKOv/Mnt9pPEcsy4rmnNucyWCLuwi2ymNbbqHtm3avdE1Q/b4d4HDKG6MEKLQ8+WAuqt3Dnmx7ATm7N5HSGbeYCalGBdKPUVCxWM3zOXiL7rTz4mmsz+RUaNk2izmueHtyYk7ZkM/Pasf+X/oIzM1uBHV6Rn1HZ6rJw9+z8X6J5k8wNoQET8cvWeb3gVmQYGWT/E8V3vYZqZOk5h0qqXFHq7vSaEvQ7CwTwfV9t7rC403X4PvhoU/khPCNlv4EAmQ3VPicyebR/UsadfJaxRSLJV5mESo0EBLPowhVALJj7JjiY4DFcepPnS7QApbPL021wYrq6zoz+br+KoZn1xPRAg9sb+TAB+Kuv0/zSFY4DaaE1T/v7qZLNjVXe/tNlnNaTBxdzm04oEkuXcVW8QD+/0nbyMtp2cMy6bXMIvksdMfD5COhK/lwiE1d+9A43Vz9IXC5FBP
 d48WPre0
 wukFZxAFleAGaZtfcUQZ8jp/d7KZB0qKuLAFMziC9ipoOlVn1ApPB52XYs5wj9iMiILlI5/8HiieSPHYqhmlGNh/rUk3qWLdSDoJYdIeCWOTmrBXmiiFhE2rjlpgz1rS7hy8mtk7zdstb0fUQz87JD6k8AqlOPre7Hh2+qd3sXOJ3oGYjc/aHFKcXA+tgxS8uK4kNVZUtXhWUqA0fFXUmTG+/wOnrS0ZDjKu2TxuN+UI7BZtByU+Qud2DmVRmkrtv+GT1v9R26spWgL1tB062iG2Mwjz0jVBQTQ5KbfrBb1cmwCyHdnLj7OySuXJUoXGOzV8op7Wj9hMkTKMSu0pWQ8KtWMFec2Yt5qk4AoQz81J/Wic2lNFLWZYXUPkc5cxIO8mQc86mFk2FWPPvTf64vvHOZGq4yeWAxNc2T27wYGl7em4DGPA3nhKrgvC3O0YFLsxpVBu+Yg47lsSVFg71FgPB9vz4MOFjSALcCvi20iM8qiZq0a80auM7uDINbavioGwCYVu253Z6zlEw306HzfcC6nhRfmFsPdIpoXe4jqly0MwZqmpQM3rWuMM3GsAwoQdcnzUi07hUkc9jP7b/4x6pD0U1U+qqTFv4FRNhy8wkQAYPgOXZMkGIXLuSLD0N3qwu8Ix3gTq+yjC3UdROkvkbyE4H4/uYZMMhgTyqijO7CtzAMMKjDKKfPx2h/IDb19H98UeVL5jDypWpk3+ZcLAe7suh+Ess88urlIdmHMULn4m4f8xhK6X1Rw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] security: kap: global kap_lock and O(N) name lookup on hot LSM
  paths
- [Medium] security: kap: direct kap_check_namespace_flags() callout
  bypasses LSM hooks
- [Medium] security: kap: missing LSM_ID_KAP case in
  lsm_list_modules_test.c
- [Medium] security: kap: raw pid_t in kap_bound_pid causes namespace
  and reuse bugs
- [Medium] security: kap: name-based kap_task_state bloats task blob and
  forces O(N) scan
- [Medium] security: kap: inline 64 KiB arrays bloat structs and split
  hot fields
- [Low] security: kap: undocumented locking and allocator contracts in
  kap.h
--

commit 175ed12921948ed953a222e7a282da3e659a9d5b
Author: HARIHARA SUDHAN. R <harisudhan@armoriq.io>

security: kap: add the LSM ID and internal headers

This commit reserves LSM_ID_KAP in the UAPI LSM header and adds the public
and internal header declarations shared by the KAP LSM.

> diff --git a/include/linux/kap.h b/include/linux/kap.h
> new file mode 100644
> index 0000000000000..8d11d20d82574
> --- /dev/null
> +++ b/include/linux/kap.h
> @@ -0,0 +1,16 @@
> +/* SPDX-License-Identifier: GPL-2.0 */
> +#ifndef _LINUX_KAP_H
> +#define _LINUX_KAP_H
> +
> +#include <linux/types.h>
> +
> +#ifdef CONFIG_SECURITY_KAP
> +int kap_check_namespace_flags(unsigned long flags, const char *operation=
);
> +#else
> +static inline int kap_check_namespace_flags(unsigned long flags, const c=
har *operation)
> +{
> +	return 0;
> +}
> +#endif
> +
> +#endif /* _LINUX_KAP_H */

[Severity: Medium]
Should kap_check_namespace_flags() be a generic security_*() LSM hook
instead of a direct KAP callout in include/linux/kap.h?

Calling kap_check_namespace_flags() directly from ksys_unshare() and
setns() in commit "kernel: add KAP checks for unshare and setns" bypasses
LSM static-call dispatch, stacking, and lsm=3D ordering.  Even when KAP is
disabled at boot via lsm=3D, both syscalls still invoke
kap_check_namespace_flags() and format stack strings before returning
early.

Also, the commit message only mentions reserving an LSM ID and adding
internal headers, without mentioning this public core-kernel callout.

> diff --git a/include/uapi/linux/lsm.h b/include/uapi/linux/lsm.h
> index 938593dfd5daf..7cb3d64e5529f 100644
> --- a/include/uapi/linux/lsm.h
> +++ b/include/uapi/linux/lsm.h
> @@ -65,6 +65,7 @@ struct lsm_ctx {
>  #define LSM_ID_IMA		111
>  #define LSM_ID_EVM		112
>  #define LSM_ID_IPE		113
> +#define LSM_ID_KAP		114

[Severity: Medium]
Will adding LSM_ID_KAP without updating
tools/testing/selftests/lsm/lsm_list_modules_test.c break the LSM
selftests?

When KAP is active, TEST(correct_lsm_list_modules) does not recognize
LSM_ID_KAP, falls through to the default "INVALID" name, and fails
ASSERT_EQ() against "kap" from /sys/kernel/security/lsm.

> diff --git a/security/kap/kap.h b/security/kap/kap.h
> new file mode 100644
> index 0000000000000..bb71b1061c13b
> --- /dev/null
> +++ b/security/kap/kap.h
> @@ -0,0 +1,160 @@

[ ... ]

> +struct kap_task_state {
> +	bool active;
> +	u64 epoch;
> +	char igroup_name[KAP_TASK_IGROUP_NAME_LEN];
> +};

[Severity: Medium]
Can struct kap_task_state store a refcounted struct kap_igroup pointer
instead of a 64-byte igroup_name string?

Embedding igroup_name inflates every task_struct LSM blob system-wide to
80 bytes (even for unbound tasks) instead of 16 bytes, and forces
kap_find_current_igroup_locked() in commit "security: add the Kernel
Assurance Plane LSM" to scan kap_igroups with strcmp() on every hook
decision.  Identifying igroups by mutable name also prevents supporting
igroup removal without name-reuse ABA hazards.

[ ... ]

> +struct kap_bound_pid {
> +	pid_t pid;
> +	struct list_head node;
> +};

[Severity: Medium]
Should struct kap_bound_pid hold a refcounted struct pid pointer rather
than a raw pid_t?

kap_bind_pid_locked() resolves the PID in the writer's PID namespace via
find_vpid() and stores the raw integer, which kapfs_show() later prints
without pid_vnr() translation, causing collisions and wrong PIDs when
kap.procs is accessed across PID namespaces.  Nothing removes entries
from igroup->pids on task exit either, so exited tasks leak struct
kap_bound_pid nodes and leave stale or recycled PIDs in kap.procs.

[ ... ]

> +struct kap_compiled_authority {
> +	char pool[KAP_MAX_PREDICATE_BYTES];
> +	u32 pool_used;
> +	struct kap_pattern_set allow[KAP_HOOK_LAST + 1];
> +	struct kap_pattern_set deny[KAP_HOOK_LAST + 1];
> +};
> +
> +struct kap_igroup {
> +	char name[KAP_MAX_NAME_LEN + 1];
> +	u64 epoch;
> +	bool revoked;
> +	bool has_sequence;
> +	u64 last_sequence;
> +	char lineage_root[KAP_MAX_ROOT_LEN + 1];
> +	char authority[KAP_MAX_PREDICATE_BYTES];
> +	size_t authority_len;
> +	/* Expiry in Unix seconds, 0 for none. */
> +	u64 expires_at;
> +	/* Swapped wholesale on a successful install; NULL until the first one.=
 */
> +	struct kap_compiled_authority *compiled;
> +	char events[KAP_MAX_EVENTS_BYTES];
> +	size_t events_len;
> +	struct kap_file_ctx files[KAP_FILE_COUNT];
> +	struct list_head pids;
> +	struct list_head node;
> +	struct dentry *dentry;
> +};

[Severity: Medium]
Do the inline 64 KiB arrays in struct kap_compiled_authority and struct
kap_igroup cause unnecessary allocation waste and page-level splitting of
hot fields?

Because both structs sit just over power-of-two boundaries (65,732 and
131,464 bytes), kvzalloc_obj() in kap_authority_prepare() and
kapfs_mkdir() rounds up to 128 KiB and 256 KiB contiguous allocations or
falls back to pinning 17 and 33 vmalloc pages regardless of policy size.
Placing the 64 KiB buffers between hot fields also splits name, compiled,
node, and allow[]/deny[] across multiple 4 KiB pages on every lookup and
check.

Moving allow[] and deny[] ahead of a flexible char pool[] sized with
struct_size(), and allocating the raw authority and events buffers
separately, would keep the hot structs small and compact.

[ ... ]

> +extern struct list_head kap_igroups;
> +extern spinlock_t kap_lock;
> +extern bool kap_lsm_active;
> +extern bool kap_ready;
> +extern bool kap_default_closed;
> +
> +struct kap_igroup *kap_find_igroup_locked(const char *name);

[Severity: High]
Will serializing all igroup lookups and enforcement checks behind a
single global kap_lock create severe hot-path contention across CPUs?

In commit "security: add the Kernel Assurance Plane LSM",
kap_task_alloc() takes kap_lock on every fork/clone system-wide even for
unbound tasks, and every hot LSM hook for a bound task (such as
kap_file_permission() and kap_file_open()) holds kap_lock across the
O(N) kap_find_igroup_locked() walk, pattern matching, event formatting,
and event-buffer memmove().

Storing a direct struct kap_igroup pointer in struct kap_task_state,
publishing compiled authority via RCU, and using a per-igroup lock for
event updates would avoid global lock contention on hot paths.

> +int kap_bind_pid_locked(struct kap_igroup *igroup, pid_t pid,
> +			struct kap_bound_pid **entry);
> +int kap_parse_transition_sequence(const char *payload, u64 *sequence);
> +int kap_install_parse(char *payload, struct kap_install_request *req);
> +int kap_authority_prepare(const char *doc, struct kap_compiled_authority=
 **out);
> +int kap_install_locked(struct kap_igroup *igroup,
> +		       const struct kap_install_request *req,
> +		       struct kap_compiled_authority **compiled);

[Severity: Low]
Should kap.h document the locking scope, lock ordering, and allocator
ownership contracts for these cross-file APIs?

Neither kap_lock nor the *_locked() helpers document what kap_lock
protects or that it nests beneath outer locks such as task_lock() from
ptrace_may_access(), and commit "security: add the Kernel Assurance Plane
LSM" already reads struct kap_task_state without kap_lock in
kap_ptrace_target() while kap_bind_pid_locked() updates it under
kap_lock.  Likewise, kap_authority_prepare() and kap_install_locked()
transfer kvzalloc_obj() allocations that callers must free with kvfree(),
whereas kap_bind_pid_locked() takes a slab-allocated entry freed with
kfree(), without documenting either requirement.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218115947.1138=
5-1-harisudhan@armoriq.io?part=3D2

