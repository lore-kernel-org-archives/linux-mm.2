Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B014760A383D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 04:41:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fEHf+xNa
Received: by kanga.kvack.org (Postfix)
	id 0D9626B05B9; Sun,  6 Dec 2026 23:41:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 063B06B05BA; Sun,  6 Dec 2026 23:41:28 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E20216B05BB; Sun,  6 Dec 2026 23:41:27 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id B15EF6B05B9
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 23:41:27 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id EEB4E1A0802
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 04:41:26 +0000 (UTC)
X-FDA: 85515938172.09.B43444D
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf30.hostedemail.com (Postfix) with ESMTP id 6E3368000C
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 04:41:25 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=fEHf+xNa;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of jarkko@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=jarkko@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796618485;
	b=ondBFT0Us1RFt95jsmimuNo5F9YnAktfoO5V3f+F8lBK1zVxRHw26dKlzYS3JH61cNftSa
	zSUO9UU8jKZXTtIisNp8bVQ2Tddb2927VAAlh54k/DAlGWMSYez3Mgcj0JzT+OIJX59eyy
	jVmmB4c5LOxnFy4irTQCs0c+1mjkEFI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796618485;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=fXwHtoDg6JPnl1G+4MU8Xkks1fyOUyc0TSdQ0dXvrCI=;
	b=4+1cnap8wHWBKTgWxY0vXmsvkImrM/qcZsfCFZrbERtG2X1zDw3rNACqm1p3QLKaHuonRd
	r6mEcy01bxTjIFaF+hIDdfDNEfSWqRdeygWiVWUeevwoEGbDLiyd/np6RtT5Y8jZVjGKDA
	Cv+3VkG+VYgrFENhI0oNu+Aibhmx4ss=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=fEHf+xNa;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of jarkko@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=jarkko@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with UTF8SMTP id D54BE60D5B;
	Mon,  7 Dec 2026 04:41:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id C3B3A1F00A15;
	Mon,  7 Dec 2026 04:41:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796618484;
	bh=fXwHtoDg6JPnl1G+4MU8Xkks1fyOUyc0TSdQ0dXvrCI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fEHf+xNaXmUz38ODFOQExrxUqfGeFbenUrED8CwzE200cieBy6I5gQnrjJSgm/ud7
	 oLKp8wYWt1oh0ZcTeDREucN1fFGQ/swyGElQIxfFFwrQ7mzJnbDLdKffBThp7kOAfg
	 IPHxFKWP1szzeC4TXmQUk4STJpVBYvJhMw8YVfyiD9TKqpa5EzwJOUa0ITHmy9modA
	 AHA/isw7jKIuuCvXU9+4AE9yvEtdplmL5LuHt9aVnPWx3JsSmsabM16C5Q91dWiyJT
	 94nKBN49HsRLpNOdQLdN9peEYqr6zMOkVnluKqdXKnKcfmGnyRRrBh+YpEcEelQiIJ
	 EWPlSWlyA5Fzg==
From: Jarkko Sakkinen <jarkko@kernel.org>
To: fsdevel@vger.kernel.org
Cc: Jarkko Sakkinen <jarkko@kernel.org>,
	bpf@vger.kernel.org,
	containers@lists.linux.dev,
	linux-api@vger.kernel.org,
	linux-arch@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-integrity@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-mm@kvack.org,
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
	=?UTF-8?q?G=C3=BCnther=20Noack?= <gnoack@google.com>,
	Hugh Dickins <hughd@google.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Ingo Molnar <mingo@redhat.com>,
	James Morris <jmorris@namei.org>,
	Jan Kara <jack@suse.cz>,
	Jason Gunthorpe <jgg@nvidia.com>,
	Jeff Layton <jlayton@kernel.org>,
	Jiri Olsa <jolsa@kernel.org>,
	John Johansen <john.johansen@canonical.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Josef Bacik <josef@toxicpanda.com>,
	Juri Lelli <juri.lelli@redhat.com>,
	Kees Cook <kees@kernel.org>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	KP Singh <kpsingh@kernel.org>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Lennart Poettering <lennart@poettering.net>,
	"Liam R. Howlett" <liam@infradead.org>,
	Manfred Spraul <manfred@colorfullife.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Matt Bobrowski <matt@bobrowski.net>,
	Mel Gorman <mgorman@suse.de>,
	Michal Hocko <mhocko@suse.com>,
	=?UTF-8?q?Micka=C3=ABl=20Sala=C3=BCn?= <mic@digikod.net>,
	Mike Rapoport <rppt@kernel.org>,
	Neal Gompa <neal@gompa.dev>,
	Oleg Nesterov <oleg@redhat.com>,
	Paul Moore <paul@paul-moore.com>,
	Pavel Tikhomirov <ptikhomirov@virtuozzo.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Serge Hallyn <sergeh@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Song Liu <song@kernel.org>,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Valentin Schneider <vschneid@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Zygmunt Krynicki <zygmunt.krynicki@canonical.com>
Subject: [RFC PATCH v11 07/29] mount: Support MOVE_MOUNT_CLONE with MOVE_MOUNT_T_MNTNS
Date: Mon,  7 Dec 2026 06:40:20 +0200
Message-ID: <20261207044042.3902629-8-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261207044042.3902629-1-jarkko@kernel.org>
References: <20261207044042.3902629-1-jarkko@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 6E3368000C
X-Stat-Signature: y3zzfniroc1tyxjqj45osw9q3zym9hd7
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796618485-212030
X-HE-Meta: U2FsdGVkX19tNedvHtV1TP9eqR/dDPW3X+8xk1xobHDcy6RDFlCTVhPaeDcSzFtOmSeTl8ok2aBLHUIbB66LhJwNJ1Hj1+IXvMBwuQYM8HUyF8i5XZfi8LZ6X5oEzmTaA7td5Ky6XJk6t+7uTNSTwdGJQt7sG2Z7kTqKAb17T2Jz22JCA5OTDYbyLOOOziZSRFVO91y2QPU1xD+Jdb5P3eDEdCu9pYkw+b6WZnoeksu2g3GD+T+xXS01310V4UFb2Fykpu4stnR/n6lgYi3a054hqrqbtgsqplVDXiyqzVC0UY1oJMx54qNf/2tUnp5/vNAgQHHxuqW/yvMjP0kbLCWyJzzeScN9mgUX19jCiA/m9zvGUNwRIphWLMt8FA2PT3SaybzrkHfHicHvOagPlaW9Xue0e1wqsTzAl4uHQdYiqZtFI4BLJTuTjMQJf8LXw8RBqdKJTBHJeAgKitFzTqyf/OkJCUNPssxbL7WVhbLfu3blxsH3KTzOt8nDW+95la5wZ1olV2NboxE+LhU0S/5wkyszPx5on4pIJeUeSP1O/k2XZuAEWCnm6I+3LDsmLM6U4X0CM7FpLnRIu3Dz3zbPtQfTKYYHSIpB55eD74AiyhhWm9c9Vyl43atPXcadNnjPXiCeKRA23WYlo3oqlcwQF2ux9KWoY1EjwIeBC000UkjDZlPjBF+gLFIC/nUS3VRkTMgfS22kB08DmokBdD8DgwFR51Rxt+jsur6taEpTk9K8zrkdIAmNTF6ylIcxVFbUdXB4Eh6Ihg5JmJYxjQA90ulRTmRujH26tKRjwU9CB8vUR7AgGOkiHFa20nrUz1qHHzcJpzx1pyOVsdGNEOA8Gcz/FWhz781AR4FZyCUa7Nqr6OE6xcjeSHQefjbc4G9lpjDlWES/S+aMjPabvrsCHsaqRWbMyKGlECIe8MK4CfivLrnOxlZ7biY9pP4PkTO1u7UOfkGF0tsb2fl
 0uF3dz1Y
 GnoNyw9eKjgxKILnCD9Ja/cEyi3ZRB4glskReiEoVqLxFZoJafbSh+rQnWok6YrY3EtWtZ212V5VYh1DTTqwXilAMb8a0+8DHj73DO7pX1yD4QBixGVv6N/9E3ochlxtC2atkSfP7Y2EkoPr2KbFRLqtu1mXJP6KRjqp7Sr7R1j3DLNk1WGQeeDH8llunhBKDF1FXK0mvWF1kUE0J5AFDotmCneGvjVAveLTcS9fy6t/WC3xZtpA+aGxoeQfLNfLOlfBJ0LI4n7l7miZFf7sNkELyTSyqa8LycR7RJKunXAzUfBK7h7BIoS5HjOiFdVIwYrAYnBwF6ylAzaOz3E6W8TI0ggcN2aHDfkzdmKLA6n6ge9ChD9d4hHCTyYjZdXTtYO6vl09PSEf8LlYmEYI5E9BMuEBRrVJ6KKfykrYT/+Gluo2f7N5wEa3P3yCyjIixPUN7DcKBmdgqfjjZ6ALpotoUHJERINvGKcWbn+5voj1yVcTtG0qJmaTaSQVfdqzJ3cYk63WrtUAcT5umBaFQ6cEkSAh3ZU+EMEHB
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Unprivileged container managers cannot use open_tree(OPEN_TREE_CLONE) in
the host mount namespace because it requires may_mount() against the
caller's current mount namespace rather than the destination namespace.

Add MOVE_MOUNT_CLONE for use with MOVE_MOUNT_T_MNTNS so move_mount() can
recursively loopback-clone a path from the caller's mount namespace
directly into the target mount namespace file descriptor. Authorize the
operation against CAP_SYS_ADMIN in target_mnt_ns->user_ns, apply
CL_SLAVE | CL_COPY_UNBINDABLE | CL_LOCK_SOURCE when crossing into a
foreign user namespace, and lock cross-user-namespace cloned subtrees
with MNT_LOCKED inside attach_recursive_mnt().

Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 fs/namespace.c             | 100 ++++++++++++++++++++++++++++---------
 include/uapi/linux/mount.h |   3 +-
 2 files changed, 79 insertions(+), 24 deletions(-)

diff --git a/fs/namespace.c b/fs/namespace.c
index ffc0f1cecfe7..352579cc16ff 100644
--- a/fs/namespace.c
+++ b/fs/namespace.c
@@ -2577,6 +2577,7 @@ enum mnt_tree_flags_t {
 	MNT_TREE_PROPAGATION = BIT(1),
 	MNT_TREE_MNTNS = BIT(2),
 	MNT_TREE_MNTNS_INIT = BIT(3),
+	MNT_TREE_CLONE = BIT(4),
 };
 
 /**
@@ -3809,31 +3810,28 @@ static int do_move_mount(const struct path *old_path,
 {
 	struct mount *old = real_mount(old_path->mnt);
 	struct user_namespace *src_user_ns = NULL;
+	struct mount *cloned = NULL;
 	struct mnt_namespace *dest_mnt_ns;
 	int err;
 	bool beneath = flags & MNT_TREE_BENEATH;
 
-	if (!path_mounted(old_path))
+	if (!(flags & MNT_TREE_CLONE) && !path_mounted(old_path))
 		return -EINVAL;
 
 	if (d_is_dir(new_path->dentry) != d_is_dir(old_path->dentry))
 		return -EINVAL;
 
+	if ((flags & MNT_TREE_CLONE) &&
+	    mnt_ns_loop_target(old_path->dentry, target_mnt_ns))
+		return -EINVAL;
+
 	LOCK_MOUNT_MAYBE_BENEATH(mp, new_path, beneath);
 	if (IS_ERR(mp.parent))
 		return PTR_ERR(mp.parent);
 
 	if (flags & MNT_TREE_MNTNS) {
-		u64 seq;
-
-		if (!anon_ns_root(old) || old->mnt_ns == mp.parent->mnt_ns ||
-		    mp.parent->mnt_ns != target_mnt_ns)
-			return -EINVAL;
-		seq = old->mnt_ns->seq_origin;
-		if (seq && seq != target_mnt_ns->ns.ns_id &&
-		    seq != current->nsproxy->mnt_ns->ns.ns_id)
+		if (mp.parent->mnt_ns != target_mnt_ns)
 			return -EINVAL;
-		src_user_ns = old->mnt_ns->user_ns;
 		if (flags & MNT_TREE_MNTNS_INIT) {
 			if (mp.parent != target_mnt_ns->root)
 				return -EBUSY;
@@ -3846,6 +3844,38 @@ static int do_move_mount(const struct path *old_path,
 			if (m == target_mnt_ns->root)
 				return beneath ? -EINVAL : -EBUSY;
 		}
+		if (flags & MNT_TREE_CLONE) {
+			unsigned int copy_flags;
+
+			if (!check_mnt(old) || old->mnt_ns == target_mnt_ns ||
+			    (old->mnt.mnt_sb->s_flags & SB_NOUSER))
+				return -EINVAL;
+			src_user_ns = old->mnt_ns->user_ns;
+			if (!in_userns(target_mnt_ns->user_ns, src_user_ns))
+				copy_flags = CL_SLAVE | CL_COPY_UNBINDABLE |
+					     CL_LOCK_SOURCE;
+			else
+				copy_flags = CL_COPY_MNT_NS_FILE;
+			cloned = __do_loopback(old_path, true, copy_flags);
+			if (IS_ERR(cloned))
+				return PTR_ERR(cloned);
+			old = cloned;
+			if (d_is_symlink(old->mnt.mnt_root)) {
+				err = -EINVAL;
+				goto out_cloned;
+			}
+		} else {
+			u64 seq;
+
+			if (!anon_ns_root(old) ||
+			    old->mnt_ns == mp.parent->mnt_ns)
+				return -EINVAL;
+			seq = old->mnt_ns->seq_origin;
+			if (seq && seq != target_mnt_ns->ns.ns_id &&
+			    seq != current->nsproxy->mnt_ns->ns.ns_id)
+				return -EINVAL;
+			src_user_ns = old->mnt_ns->user_ns;
+		}
 	} else if (check_mnt(old)) {
 		/* if the source is in our namespace... */
 		/* ... it should be detachable from parent */
@@ -3885,23 +3915,36 @@ static int do_move_mount(const struct path *old_path,
 			over = mp.parent->overmount;
 		err = can_move_mount_beneath(old, over, &mp);
 		if (err)
-			return err;
+			goto out_cloned;
 	}
 
 	/*
 	 * Don't move a mount tree containing unbindable mounts to a destination
 	 * mount which is shared.
 	 */
-	if (IS_MNT_SHARED(mp.parent) && tree_contains_unbindable(old))
-		return -EINVAL;
+	if (IS_MNT_SHARED(mp.parent) && tree_contains_unbindable(old)) {
+		err = -EINVAL;
+		goto out_cloned;
+	}
 	dest_mnt_ns = is_anon_ns(mp.parent->mnt_ns) ?
 		      current->nsproxy->mnt_ns : mp.parent->mnt_ns;
-	if (!check_for_nsfs_mounts(old, dest_mnt_ns))
-		return -ELOOP;
-	if (mount_is_ancestor(old, mp.parent))
-		return -ELOOP;
+	if (!check_for_nsfs_mounts(old, dest_mnt_ns)) {
+		err = -ELOOP;
+		goto out_cloned;
+	}
+	if (mount_is_ancestor(old, mp.parent)) {
+		err = -ELOOP;
+		goto out_cloned;
+	}
 
-	return attach_recursive_mnt(old, &mp, src_user_ns);
+	err = attach_recursive_mnt(old, &mp, src_user_ns);
+out_cloned:
+	if (err && cloned) {
+		lock_mount_hash();
+		umount_tree(cloned, UMOUNT_SYNC);
+		unlock_mount_hash();
+	}
+	return err;
 }
 
 static int do_move_mount_old(const struct path *path, const char *old_name)
@@ -4834,11 +4877,17 @@ static int lookup_move_mount_from(int from_dfd,
  * @flags: MOVE_MOUNT_* flags
  * @mflags: mount tree flags for the attach
  *
- * Attach a detached anonymous mount tree to the mount namespace referred to
- * by @to_dfd. If @to_pathname is "/", the tree becomes the initial root mount
- * on top of the nullfs root of an empty mount namespace, which can happen only
- * once. Otherwise @to_pathname must be relative and is resolved beneath the
- * live root of the target mount namespace.
+ * Attach a mount tree to the mount namespace referred to by @to_dfd. If
+ * @to_pathname is "/", the tree becomes the initial root mount on top of the
+ * nullfs root of an empty mount namespace, which can happen only once.
+ * Otherwise @to_pathname must be relative and is resolved beneath the live
+ * root of the target mount namespace.
+ *
+ * Without MOVE_MOUNT_CLONE, the source must be a detached anonymous mount
+ * tree. If it has an origin mount namespace, the origin must be either the
+ * target or the caller's current mount namespace. With MOVE_MOUNT_CLONE,
+ * the source is recursively cloned from the caller's mount namespace,
+ * without requiring OPEN_TREE_CLONE or may_mount() there.
  *
  * The caller must have CAP_SYS_ADMIN in the user namespace owning the target
  * mount namespace. Source trees crossing user namespace boundaries are locked
@@ -4943,12 +4992,17 @@ SYSCALL_DEFINE5(move_mount,
 	if (flags & ~MOVE_MOUNT__MASK)
 		return -EINVAL;
 
+	if ((flags & MOVE_MOUNT_CLONE) && !(flags & MOVE_MOUNT_T_MNTNS))
+		return -EINVAL;
+
 	if ((flags & (MOVE_MOUNT_BENEATH | MOVE_MOUNT_SET_GROUP)) ==
 	    (MOVE_MOUNT_BENEATH | MOVE_MOUNT_SET_GROUP))
 		return -EINVAL;
 
 	if (flags & MOVE_MOUNT_SET_GROUP)	mflags |= MNT_TREE_PROPAGATION;
 	if (flags & MOVE_MOUNT_BENEATH)		mflags |= MNT_TREE_BENEATH;
+	if (flags & MOVE_MOUNT_CLONE)
+		mflags |= MNT_TREE_CLONE;
 
 	if (unlikely(flags & MOVE_MOUNT_T_MNTNS)) {
 		if (flags & (MOVE_MOUNT_T_EMPTY_PATH | MOVE_MOUNT_SET_GROUP))
diff --git a/include/uapi/linux/mount.h b/include/uapi/linux/mount.h
index 7d413418426a..cb4f7175db02 100644
--- a/include/uapi/linux/mount.h
+++ b/include/uapi/linux/mount.h
@@ -78,7 +78,8 @@
 #define MOVE_MOUNT_T_MNTNS		0x00000080 /* Resolve to_dfd as mntns fd */
 #define MOVE_MOUNT_SET_GROUP		0x00000100 /* Set sharing group instead */
 #define MOVE_MOUNT_BENEATH		0x00000200 /* Mount beneath top mount */
-#define MOVE_MOUNT__MASK		0x000003f7
+#define MOVE_MOUNT_CLONE		0x00000400 /* Recursively clone from path */
+#define MOVE_MOUNT__MASK		0x000007f7
 
 /*
  * fsopen() flags.
-- 
2.47.3


