Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D7399606A33B
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 03:27:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cst5ndY3
Received: by kanga.kvack.org (Postfix)
	id BA7206B05BA; Fri,  4 Dec 2026 22:27:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B57CA6B05BC; Fri,  4 Dec 2026 22:27:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9A9956B05BD; Fri,  4 Dec 2026 22:27:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 54BA36B05BA
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 22:27:09 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id C51411401ED
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 03:27:08 +0000 (UTC)
X-FDA: 85508493336.16.E0AE9C1
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf16.hostedemail.com (Postfix) with ESMTP id 3005318000E
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 03:27:07 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Cst5ndY3;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf16.hostedemail.com: domain of jarkko@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=jarkko@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796441227;
	b=DQaxH7wqhqhLtQr4qL+lO5/bsd/T7dw97wjmTqMnIlL4HXaHNX5tBxtQYWgBNLR0kC3u/i
	onUzCF/WNF9ErKh8CBvT8i4Xzh0VG/dY3lsUmi6DLEnP0RJb2CuZlW1jDgrJsAn4oa3t82
	BCzRGlecXQrjhgpJ4oo78ve150n8nZ0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796441227;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=l3BxF7eKc8H9WX2SeKI00rPkbSvVT1UJBee/DhqmTQQ=;
	b=x/oULFRUkbcSV5KOscPmNNgIJBF566BuWjACEDSqR6z8VOH52Gz59SH7VHV67ykHCblW4o
	2x4Bl7IgMz0Jpcwiod5kpcEdw6HrmC4qo2E3pNd8w8KDLbUl8AhT2qlQikyTmwpDG97RMD
	+tI7id0vGKq4oIM0EVhrmst3w2MEE+w=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Cst5ndY3;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf16.hostedemail.com: domain of jarkko@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=jarkko@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with UTF8SMTP id 0FA2161170;
	Sat,  5 Dec 2026 03:27:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 0F2571F0092B;
	Sat,  5 Dec 2026 03:27:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796441225;
	bh=l3BxF7eKc8H9WX2SeKI00rPkbSvVT1UJBee/DhqmTQQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Cst5ndY3hD6+vqPKOWe+bgfuXO12tvgEzUeXzZBtXgFt4warioW5izggy6qsBCEwG
	 IP96RkvcTlzlyrO6PJJzXUZJ1s2Y4FwZqUFF27qSXO8a/0LAus3OHphv3xm3bFn7VU
	 gkT6vAZnHMk6rR7sSf4CtDgjJ2A+fZWyPytVTm4TWj/N3eMiNmVJwHQtzZGBUs5JlP
	 rnxQvLsEgQ7vSfsnlh234O5DJG/TLjmrqV1ocN6y8fLbI68t5jUN9/jsTB99uolyre
	 I5COB6uU6NC9TMhpM5KMHdWJDDOUcTT65vX01P9BERhK8F/p5JvPyWKFQ3yb53nor2
	 j+yZ3CDse6afw==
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
Subject: [RFC PATCH v10 04/28] mount: Enforce mount_too_revealing() for foreign mntns
Date: Sat,  5 Dec 2026 05:26:09 +0200
Message-ID: <20261205032633.1702772-5-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261205032633.1702772-1-jarkko@kernel.org>
References: <20261205032633.1702772-1-jarkko@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 3005318000E
X-Stat-Signature: rxtsi8xrhijk5pa4jhjt4ji3wog6mbx8
X-Rspam-User:
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796441227-594720
X-HE-Meta: U2FsdGVkX19rcZUIHQbm6WzGSMG2gdK+in0ADsxm2TZ/yj0kfi1s7vQvAowSVN+5x7tq2/stPHODFRkWf3QemrUtVgecaJYfZASwWW3M5ujMmHAZnJ0gJk4ClT2DABqMdkaeAF3EIXWe+zJY2ImpR4Oc4xiuouTB13VS2Gg9pZ/G2M9IvK0in1EcAktCRKlhgxI8lljo+N2i579hA/urmJ2K29kWTKIR46AYva1Kk1wBWz5vnqTgyNMAuNLzknrYaZhNmzSYQqiKsS8iVkNJy0xeBpftK35ccuOFazk9JKVvz+dgqoUTWIXOWdA5S02h/xIVruvg4A5HyVvPRBVBED1nHfzzDqE8IAMy+e/s0h2/mb5k41pzq1Ii8rVBc6BT4bBlSrVa1frX+hS9oLTDsjLpttzuhyY3Cn8u4N8bnJVzOWT4AJdJVxEweVb0aIX15dtYYErUbMe3qp8VX2YOi5NxKQbTQwgrLFFYZz34FNCM7l/AlGjmCDovSt+zEnQNuyTSXIydK9MXvBvpf95eiNLWs6hEPmP0f4uxjvo7sZ5iLZje15kxlOHDdaTdFs/CnEXTa//9mPrrktVSCDHNNRBCF2ua99chtksuZWrAgti+WyVcvNLeq3SDZP+BYFlocmJTg2Ao5rUKKv+Q+EswUm+O6dZxO6oDFJ/rx1jxfWawOCAHH8B/Re3PYQ3gzspdjce+7JGR6Wo7CSF9YUZkAvm9jKhJGumUY35WTLkh1gnXAYunoNTf5CJiNoVmWmcvKrzajivD13wJ7gjCU1b/fC/gzGN7pbasqtxYVhy8E1x96sMS22bfhPLskZrOOOekCrILVfL5tv4Jme+JQNs/ibai+xWrrAMsyJjC/P0FtPzVAIUx/cV/7pqUADdeYu90Kjn2PEcd3M4+vyOOpzp5sNdq2GM3GoQ6kM+W7FisbAB+i4zs5zxmz1sda/A/s5XkZyl2s1FmYYYZK+U75kK
 ykKCZ2Jm
 7el3bKhtN9spLbYTRm2wQaBBvWCZim0YxSn4u9eDNpV7ADEg8ISzE5z6NY5V2hy/QGg2I+c8ZDXsLode2IbFNfptcIXXZdFmZrQwf2f5d6q3O8CPl8BdVXfj0hE4kMygj/Ck3O8SfImVeW/b/PH87k0wEF7DbflDcOxqHl7d+37XVt/9SfiSGfdaNwy5RCe3pqmP5kGVTFhmsDPeS48y/+BE15nT8M3f81jvIkxFEvnSulGv0M5nJUViwt0t8Juo3ePZ7TY6ay+/SRwbnEbxv1okAzDvFD/Ccmb6TrHWTLwjVURR5mQoa6fwsrizALI+o9Nx2avXhDVLhkQQ5CKN4RyFjqHr9Pb0HB34dXfs3GEpWnCWP2Lc25rEzt4AT3SUJmXyxoEniL9sQ6n4uvbPaaoYDZa1FEKaG14IkSK7U3bFeuLY+qvDCyeGUR0U1BnuuZyWfH/AkVgR/A8N/hbkHJwWxO6u3WtRpkqj3J/wAlpyd+Hk9btRFXnbvrZxUXugUhdOf7RyfkAkZcO6Yc/QOTb7HNQ2LnXuttDTav1XW9Etn0wW0NGieO43/Ew==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

mount_too_revealing() skips visibility checks whenever
current->nsproxy->mnt_ns belongs to init_user_ns, assuming the caller
holds CAP_SYS_ADMIN in its current mount namespace. That assumption does
not hold when an unprivileged caller creates mounts for a child user
namespace while running in init_mnt_ns or another foreign mount
namespace.

Require CAP_SYS_ADMIN in init_user_ns before bypassing
mount_too_revealing() for init_mnt_ns, reject chrooted callers lacking
CAP_SYS_ADMIN in their current mount namespace, and treat existing
mounts and child overmounts in a foreign mount namespace as locked
during mnt_already_visible() checks.

Co-developed-by: David Howells <dhowells@redhat.com>
Signed-off-by: David Howells <dhowells@redhat.com>
Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 fs/namespace.c | 24 +++++++++++++++++-------
 1 file changed, 17 insertions(+), 7 deletions(-)

diff --git a/fs/namespace.c b/fs/namespace.c
index 781380945d78..1bb9f90a6523 100644
--- a/fs/namespace.c
+++ b/fs/namespace.c
@@ -6580,7 +6580,7 @@ bool current_chrooted(void)
 
 static bool mnt_already_visible(struct mnt_namespace *ns,
 				const struct super_block *sb,
-				int *new_mnt_flags)
+				int *new_mnt_flags, bool foreign_ns)
 {
 	int new_flags = *new_mnt_flags;
 	struct mount *mnt;
@@ -6606,11 +6606,16 @@ static bool mnt_already_visible(struct mnt_namespace *ns,
 			continue;
 
 		/* A local view of the mount flags */
-		mnt_flags = mnt->mnt.mnt_flags;
+		mnt_flags = READ_ONCE(mnt->mnt.mnt_flags);
 
 		/* Don't miss readonly hidden in the superblock flags */
 		if (sb_rdonly(mnt->mnt.mnt_sb))
 			mnt_flags |= MNT_LOCK_READONLY;
+		if (foreign_ns) {
+			if (mnt_flags & MNT_READONLY)
+				mnt_flags |= MNT_LOCK_READONLY;
+			mnt_flags |= MNT_LOCK_ATIME;
+		}
 
 		/* Verify the mount flags are equal to or more permissive
 		 * than the proposed new mount.
@@ -6629,7 +6634,7 @@ static bool mnt_already_visible(struct mnt_namespace *ns,
 		list_for_each_entry(child, &mnt->mnt_mounts, mnt_child) {
 			struct inode *inode = child->mnt_mountpoint->d_inode;
 			/* Only worry about locked mounts */
-			if (!(child->mnt.mnt_flags & MNT_LOCKED))
+			if (!foreign_ns && !(READ_ONCE(child->mnt.mnt_flags) & MNT_LOCKED))
 				continue;
 			/* Is the directory permanently empty? */
 			if (!is_empty_dir_inode(inode))
@@ -6649,14 +6654,19 @@ static bool mount_too_revealing(const struct super_block *sb, int *new_mnt_flags
 	const unsigned long required_iflags = SB_I_NOEXEC | SB_I_NODEV;
 	struct mnt_namespace *ns = current->nsproxy->mnt_ns;
 	unsigned long s_iflags;
-
-	if (ns->user_ns == &init_user_ns)
-		return false;
+	bool foreign_ns;
 
 	/* Can this filesystem be too revealing? */
 	if (!(sb->s_type->fs_flags & FS_USERNS_MOUNT_RESTRICTED))
 		return false;
 
+	foreign_ns = !ns_capable_noaudit(ns->user_ns, CAP_SYS_ADMIN);
+	if (ns->user_ns == &init_user_ns && !foreign_ns)
+		return false;
+
+	if (foreign_ns && current_chrooted())
+		return true;
+
 	s_iflags = sb->s_iflags;
 	if ((s_iflags & required_iflags) != required_iflags) {
 		WARN_ONCE(1, "Expected s_iflags to contain 0x%lx\n",
@@ -6671,7 +6681,7 @@ static bool mount_too_revealing(const struct super_block *sb, int *new_mnt_flags
 	if (s_iflags & SB_I_RESTRICTED_VARIANT)
 		return false;
 
-	return !mnt_already_visible(ns, sb, new_mnt_flags);
+	return !mnt_already_visible(ns, sb, new_mnt_flags, foreign_ns);
 }
 
 bool mnt_may_suid(struct vfsmount *mnt)
-- 
2.47.3


