Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3FDB5606A680
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 14:45:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FnKVbM13
Received: by kanga.kvack.org (Postfix)
	id B05786B05C6; Tue,  8 Dec 2026 09:45:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A67616B05C8; Tue,  8 Dec 2026 09:45:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 909166B05C7; Tue,  8 Dec 2026 09:45:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 5F17A6B05C5
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 09:45:30 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id E348CA8B52
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:45:29 +0000 (UTC)
X-FDA: 85521089178.06.CA0BFFA
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf10.hostedemail.com (Postfix) with ESMTP id 3EBC9C0018
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:45:28 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=FnKVbM13;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of jarkko@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=jarkko@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796741128;
	b=epaffw8ufyI9TQ9UkW5UpNHIUt2dWr2RO1j2VfBt1MFdffun8PYKsK3r3dgLUDP5YShJkt
	X71xxzXXZo0DGexGNM5Vm+XG1KxTUvQC9Abf5E5Z8iCAy/GNA/kpOIi7IYAbvdq4jgCboy
	elo+OumzWZ1m5o+cZVXW6n28LUMPMhw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796741128;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ks7VSf6u9v9/XsxGxbdDyxeRg60b27m5eUTTAQaeGeE=;
	b=WAF69feXtpa/BGlysWdYTnOzlHJe5eNlFax0RkI9cOdI6lQrQ6PqH+XpqG000ZHTSIibgk
	iZt/R4sQ9yz/rQ6xQBj52AewvTmaPcIGVe9HWZYG79bCfAeS/2Y/EnNt5TsUAfRJ95v4fD
	AMTN3nAo0fSxh/D2+rycp1cyS1JXA8Y=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=FnKVbM13;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of jarkko@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=jarkko@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with UTF8SMTP id 3907761FCE;
	Tue,  8 Dec 2026 14:45:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 2C4001F00936;
	Tue,  8 Dec 2026 14:45:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796741126;
	bh=ks7VSf6u9v9/XsxGxbdDyxeRg60b27m5eUTTAQaeGeE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FnKVbM13VntcOgJVpYaLYZ97DBpKlwT7rfJ6JeeU91mw7PFA2WAxJc/2vGR+o4CNT
	 XFziY9D8o1u+B8R+H0bYpR4nKkTsukDPAZp34ow5MCteuUAzjjEAs8kat50urKuNA4
	 VPFSxHPftHhMU4UY40Hb21R31dLuDOG7IpWCi75m8JVxOuPHoZBn4VSCFIUM/s95bp
	 lY+Csjm++0n6XG0Y4nHtX2BzYxnlS71aq+WiQr8kmfuZyZkNAgdzZoy0vHiPUwTYPI
	 POcimTRv3t8qyn3KyNdIOMy26UsRkfs5sO5Z57vO3y+vQDdXRmSSSo4m7n6hs2kJhT
	 vGmYDemaEzPQw==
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
Subject: [RFC PATCH v12 04/30] mount: Enforce mount_too_revealing() for foreign mntns
Date: Tue,  8 Dec 2026 16:44:34 +0200
Message-ID: <20261208144501.1176622-5-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261208144501.1176622-1-jarkko@kernel.org>
References: <20261208144501.1176622-1-jarkko@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 3EBC9C0018
X-Stat-Signature: a8t8qboy8zxwu44pp1grt6uqic9fqkce
X-Rspam-User:
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796741128-253043
X-HE-Meta: U2FsdGVkX1/BjBn91gqgt/KOyl+3wk447dy49MJqt3jdHSvUzw6bha8VrY3uLaSEDePcOmzaHwBf/J2iaQwUPeszs0O0c4I/1p8/fuTrJOG9XjZbVZga6Lo0G9wI47xkNPDBsTBJTZPHtr//v1IWii0dEq4Ae2RrXRfraJ/OheKPDGPbMHYhPYf7XQo4wvPtMv20BTSRg8IAY6v0Fd3Y1urUpu69ys4EVqQ+GEIbDkh23huzS1aT4qj7UTNdYGrI6gA5hLFFl73jULzVnIl5jik9MwY0oBkZD8LObqCedMwJ00yzmAsZA5YwhOkKpNy7Q2DI9TCFEjawmJp29pjZ3lBR1fGgOHI8GALwX/Kn+HSPVewKqnkU6f6hbn2bmSf8XhNHb1u1TLSnALKg1Vv/D0eBMEHx9iyarZ5HSW4oa+QMSZk2/P2Azt/suAoV4tl+qRH6g3urHqvhFLoe3rdmuj2GcFFmZIPTTyrWhuKuxR8VX2EqfvX19QflE3crDydhq0nntrWAhbt2dSdqygsanG5OKxYVPuNdjyT4dXoZX58ou4Y2IdeHrcQG4xynOUDRhBC5+0zqV6z5gbc2S9v5OvjcKUB4ifr+FxSxO34tvYX8NOFvMGvem5SjwhPg06qNmvSvkgJAc3QtsWgVYxqJDZ27ev/xFZuraY9Ba8PNehCaQ+fb93bsjJLwxD97kDnmWlEAPyOb3nfcLk0ZNYU/Faqw5+X535A4oOp8zOOXA2Qx8IXzlNDvy+rJ+s/Q+I4OuGwNuhBT1nhxIAGFYU58cH6wNi5Ko4x+f5LRduF96YiqDn7qnXLMBOD7UA0SunRSNJTD2d+zPOEX+0BQ7Ru7GKguMtwrqAgowGxsV3H1ZRtcQzl4xy8Umfo5+c1MKyDgFDM+mzhAwvmja1cpasHji6mh/EgWSI9LkD5GV2nhW8S88JOIdNLhMHZy/MkGTfHjiOYvkd2jKrGZXvbaEVT
 I8gQ5Uil
 CerKWaOADu6C/VQAR9ohrxuUIQbR8/w21ToFNhWR0ob/Haf0t3YMxOkf6gyrqqZ+MD8dbkyTOG24DanraN0XVn0LZ818tB5g6t6IYrkvJJ/OLsOjkjH2dG2SxNCrgTz3/rMitEM366loVWjDMfyHW6z1NEPYLoeuV3yXKzsgZQy6rGmuDRQne7vLxGuMiXcEjKkkw1xGYQIqty0+g1zGxIdy08iJsGNoP3GanJ1fJ8mRZFakmT+oUoknhOd9Ct/EYPSa8dQIdrd6268pqF7F2eH24+yFcD7JDGRYUNqkG+xgfGDQF2y/FynoZR8hoZfKFbTDF266K0744Tm/d9+ghg1UMFZzayKKMKP9KDo7N3ECnGuJgp22kBoeWPYlTlzrdvfKNX4hDWhLbcu5RArB/VjPMXvEyJxrVux7JNmRXelVHKvAqicyloMo+ZfFswi6lyYE41AnGIl6BieIE0wPk+oj+sIY7/ubrMi6no7CnLlPQrWpySaiJ5M+cgYUolNdKL8veAV3xPeBTtQZgSpI/A8pomXrrrKYZ2X2fRyaslvDND9tKkfEnFKynaQ==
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
during mnt_already_visible() checks. Hold mount_lock while examining
mount flags so concurrent remounts cannot expose a partial update.

Fixes: 5e8969bd1927 ("mount: add FSMOUNT_NAMESPACE")
Co-developed-by: David Howells <dhowells@redhat.com>
Signed-off-by: David Howells <dhowells@redhat.com>
Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 fs/namespace.c | 36 ++++++++++++++++++++++++------------
 1 file changed, 24 insertions(+), 12 deletions(-)

diff --git a/fs/namespace.c b/fs/namespace.c
index a8692ee2724b..394feef98260 100644
--- a/fs/namespace.c
+++ b/fs/namespace.c
@@ -6625,7 +6625,7 @@ bool current_chrooted(void)
 
 static bool mnt_already_visible(struct mnt_namespace *ns,
 				const struct super_block *sb,
-				int *new_mnt_flags)
+				int *new_mnt_flags, bool foreign_ns)
 {
 	int new_flags = *new_mnt_flags;
 	struct mount *mnt;
@@ -6650,12 +6650,18 @@ static bool mnt_already_visible(struct mnt_namespace *ns,
 		if (sb_visible->s_iflags & SB_I_RESTRICTED_VARIANT)
 			continue;
 
-		/* A local view of the mount flags */
-		mnt_flags = mnt->mnt.mnt_flags;
-
-		/* Don't miss readonly hidden in the superblock flags */
-		if (sb_rdonly(mnt->mnt.mnt_sb))
-			mnt_flags |= MNT_LOCK_READONLY;
+		/* Mount flags can change without changing the mount topology. */
+		scoped_guard(mount_locked_reader) {
+			mnt_flags = mnt->mnt.mnt_flags;
+			/* Don't miss readonly hidden in the superblock flags. */
+			if (sb_rdonly(sb_visible))
+				mnt_flags |= MNT_LOCK_READONLY;
+		}
+		if (foreign_ns) {
+			if (mnt_flags & MNT_READONLY)
+				mnt_flags |= MNT_LOCK_READONLY;
+			mnt_flags |= MNT_LOCK_ATIME;
+		}
 
 		/* Verify the mount flags are equal to or more permissive
 		 * than the proposed new mount.
@@ -6674,7 +6680,8 @@ static bool mnt_already_visible(struct mnt_namespace *ns,
 		list_for_each_entry(child, &mnt->mnt_mounts, mnt_child) {
 			struct inode *inode = child->mnt_mountpoint->d_inode;
 			/* Only worry about locked mounts */
-			if (!(child->mnt.mnt_flags & MNT_LOCKED))
+			if (!foreign_ns && !(READ_ONCE(child->mnt.mnt_flags) &
+					     MNT_LOCKED))
 				continue;
 			/* Is the directory permanently empty? */
 			if (!is_empty_dir_inode(inode))
@@ -6694,14 +6701,19 @@ static bool mount_too_revealing(const struct super_block *sb, int *new_mnt_flags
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
@@ -6716,7 +6728,7 @@ static bool mount_too_revealing(const struct super_block *sb, int *new_mnt_flags
 	if (s_iflags & SB_I_RESTRICTED_VARIANT)
 		return false;
 
-	return !mnt_already_visible(ns, sb, new_mnt_flags);
+	return !mnt_already_visible(ns, sb, new_mnt_flags, foreign_ns);
 }
 
 bool mnt_may_suid(struct vfsmount *mnt)
-- 
2.47.3


