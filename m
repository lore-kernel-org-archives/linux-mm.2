Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3E56D60A2607
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 04:41:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f0xySuV9
Received: by kanga.kvack.org (Postfix)
	id 25F926B05B4; Sun,  6 Dec 2026 23:41:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1E9F36B05B5; Sun,  6 Dec 2026 23:41:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 014AF6B05B7; Sun,  6 Dec 2026 23:41:15 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id AD0066B05B4
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 23:41:15 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 19FB21A0800
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 04:41:15 +0000 (UTC)
X-FDA: 85515937710.18.C56BA3D
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf15.hostedemail.com (Postfix) with ESMTP id 6E171A0007
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 04:41:13 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=f0xySuV9;
	spf=pass (imf15.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796618473;
	b=HSU3YlvL/waWh32XNmiG/twXdk1hsHQbNeMnPYL8vZgSqpf8iiTj7tXq1ucbDgcfY0qPYP
	dV+7mvs+O2nmxoQNWBR2zxYAmunlIcT+8UVKb8qou2ctn4F9nIRHyD95S4vRtXcNI2SkhC
	qUgtEZu/XdrIqbXq7HcPcJqNpDAU4zs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796618473;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=3OZ5DK/ImWEGQaeCKK5+fIWHaijnG5lswfuvmjm4yx8=;
	b=AX2JyAAQKywSvb7A+2/1aqInlVH/aUy2/V7n4I5VR8qCnetxlG7H+6wCN2m5da28Tg14n/
	rR9EKQt2w5kIvPuglmeL30E5IPTlJ2cc/4d5fHXBgrLCndz9VxL39600L+urh/qJfzEf6J
	FF70zrrY3dA2k1hdE9+mMWY27LVCsDU=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=f0xySuV9;
	spf=pass (imf15.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with UTF8SMTP id B9C2D44148;
	Mon,  7 Dec 2026 04:41:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id E81D31F00A12;
	Mon,  7 Dec 2026 04:41:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796618472;
	bh=3OZ5DK/ImWEGQaeCKK5+fIWHaijnG5lswfuvmjm4yx8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=f0xySuV9sZ70nhepUyE4zOuzvs+XoOSf/fHWn/I0OAjyWqBa4FuJveizNR1IuGL//
	 zwNjqjizAk9gYY/IvZgqBYLVAAJiwNtSLrstBA45aMvahQXHdiUNA/7RBTssdQfn3l
	 xlgcavyl+5IYlCwaGwXr8d4UAqkoC5JkobSEUo+kjEdmc5OoY+G2HVjXzIE8RadngZ
	 RsMUIXLsyIs0AolJOdOmvTm7/CFvkt+MGRde2GfkM9pjpleM3GjEGa3r9OkyXTto07
	 j+pBOXwOswq5CnTJ7qH2WE97WX1FlELkCPi6x+JkgTlX8ae+DBBwqgPpUzEvaELI0Y
	 VArlZUT9XRrnQ==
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
Subject: [RFC PATCH v11 04/29] mount: Enforce mount_too_revealing() for foreign mntns
Date: Mon,  7 Dec 2026 06:40:17 +0200
Message-ID: <20261207044042.3902629-5-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261207044042.3902629-1-jarkko@kernel.org>
References: <20261207044042.3902629-1-jarkko@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 6E171A0007
X-Rspam-User:
X-Stat-Signature: 5frxesigtnbukswm7gcka4mq9qae8it4
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796618473-285729
X-HE-Meta: U2FsdGVkX19KdI17yJGiHJ8qDtMz4zI6Cq9IuJTRHL+/aw5XpdIEt2JzhdMY0AVftUCLzlywa19qBK218jsXczI/GCvIXxMOVmywgI0oskXlbvaSPVkUduewYWMR7VkR/W85jB/XAsm3fMLl1rK6mxFXZfNGLMJg1DmyZsNAfEUNMVS0nQfk3PjGStaQjr0hnMT8dPVWbZ/s+8mXEXgaSELN5lC9hLwY6Rpt8I2l5wLuSGKEIhAboDy3+RJgrwOXxm8ut+u8xJNfv+mDuKZuy6d09BfERXBsmn8Itd5OPlMDNtQeSIfzvEmkvjIR0JEvgAOOohRhnluLGgFB5U9tmkBaJ1GtasrNsG1EwHAhHe4wQTQfe+B2dgzhmNkzjjWtdTjPKGxaBCE9ZgvTl0KysCLEXRhpsSK76pHxKVpg8L5YVckKgdg/KRGFyyws0QPNXP4cEWsIcwof5M7Jj3h4dm/HG2pCPfUx6inrNUnZzUk82Ds6U43U2aHrgYY0i8Shyl9H/VC9XEslRMYu3CP8maPQJ7fi4mWb2Oh3oEYAZ4P+UeoB5D9/EOu6GH9a7aL8SS+QAYMM+fAwGrZhaIM8Vu72njGdfg88F0Mxft818zoBhK9o2nt1sxPz3CBHarSCVMepvRxZaMpmqNmunyPB/zXLRqe4IuDdMqYp5W3kYvSIwPqSQTAKRzUXqdgQEL7qV4i65aTzbRiLylyg6+5LuEXQpNk1AAPLO9XsWzHVcsuV4o86RVgRdb8FDoMHzPRYKqXEJODntqvhee2dqqYa2pcUNdpYjlqIsCbxXb2E0Sa2s01wrBpXHqMdtYy+ijwClNsTXWG2EdcxeKWIg5+A6jcjxL5aFBIaGcIcmpA51htCx7TBarMtvUPX0cKTfPRdkp/jyjmcQS4ChXeDa0SkTD0unawMa1IDAI0909ntPDTAOgNlnXCMrKWkiSBznzES5pqkXcj16F5Pv/CbpNR
 6XO7S1JO
 JTTXLsPKBtNzs3u/SLonRJG+b/fQMEKEyks6WmxPiS+eb6vN9m8CohuHh+F2kypoHZ8Sjngi2Vb8zvLYJ0zNZZZW75pI50qFL1l3oT9tN6bUsXgNimRBoqhTd65E0V2XFMfnIVvF8fHQC3/7n/kMnnjHp159Vz6E/yrAtFu7k07pLnypEmOa6z0iDWND6GA1AZXpxGtZ4/6fzKOy+m7VzLBnliJlaW82P9+xgRRHgwWtmud+ctkXk/87DDuql+GOY12YQfM06+EMmB6VfxyHtzfP40BhoJ5GwNpA7PNLs98cLofmLqoBNm749RONhYFCVXsMf7OZrM4zaaHh9DCzWlni9NQEnZ6DAqx+KL97OO4U+7ixEzP+vr8cIQk5LeibB1Qhzin670XZZZB8XrYe2q81raqMe9h2YmG7+utnCX0HbD+DfD0kfWAof2XfaoE3L57mexP3N1PDpZZp4qpWROJ9aeeWQuj+lBsXJOeExCRCxyV4eWRBGJQFW+NaIcOfLBTWPrO1N05ffL9wHHcYuBEtdipN6e+6ZoulN3o2/OL5rq+Wqboi1GkphTQ==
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
 fs/namespace.c | 24 +++++++++++++++++-------
 1 file changed, 17 insertions(+), 7 deletions(-)

diff --git a/fs/namespace.c b/fs/namespace.c
index e762174ea2e1..8039935db8d8 100644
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
@@ -6590,6 +6590,7 @@ static bool mnt_already_visible(struct mnt_namespace *ns,
 		return false;
 
 	guard(namespace_shared)();
+	guard(mount_locked_reader)();
 	hlist_for_each_entry(mnt, &ns->mnt_visible_mounts, mnt_ns_visible) {
 		const struct super_block *sb_visible = mnt->mnt.mnt_sb;
 		struct mount *child;
@@ -6605,12 +6606,16 @@ static bool mnt_already_visible(struct mnt_namespace *ns,
 		if (sb_visible->s_iflags & SB_I_RESTRICTED_VARIANT)
 			continue;
 
-		/* A local view of the mount flags */
 		mnt_flags = mnt->mnt.mnt_flags;
 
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
+			if (!foreign_ns && !(child->mnt.mnt_flags & MNT_LOCKED))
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


