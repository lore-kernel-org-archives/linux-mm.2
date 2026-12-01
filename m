Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7CC8B606A684
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 03:10:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XXszRNvm
Received: by kanga.kvack.org (Postfix)
	id A6F4E6B05B7; Mon, 30 Nov 2026 22:10:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9F8E56B05B8; Mon, 30 Nov 2026 22:10:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8994E6B05B9; Mon, 30 Nov 2026 22:10:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 47C446B05B7
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 22:10:48 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 81E42A8C1E
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 03:10:47 +0000 (UTC)
X-FDA: 85493936934.25.ADAFEE8
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf09.hostedemail.com (Postfix) with ESMTP id CCC97140009
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 03:10:45 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=XXszRNvm;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf09.hostedemail.com: domain of jarkko@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=jarkko@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796094645;
	b=EnapPp8qn+wBC5imly0cNcJ98X3RmEiLEW0xWxS9XvmEOPBKzwiGOedEgdpeLxiRmqXnsc
	81kiYtOgyN9c4Dq6JFlvDHypdd1m+v0yp01X8sBwiD+a50aTb0P6ZpchxIiWkVfFRD9EDG
	qeYvAjdWDCljXul3qxa1Rlnz8rBPbEY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796094645;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=l3BxF7eKc8H9WX2SeKI00rPkbSvVT1UJBee/DhqmTQQ=;
	b=LWnyPF5tXlzN+GkPKQMtbsKYRjAoOpKYJI7I6HxjOZo0pbapznaQJ8isMt6mEdkzv3KIYO
	0blFHixD3xCwtUozuBNvMcS/y0MuQe4FJ59glebFJsazu9SMyypRMTP3DiVa9NsEFxtQf/
	wyj1JxNF4ZakGJR2MrHx9pTXhFCp19Y=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=XXszRNvm;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf09.hostedemail.com: domain of jarkko@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=jarkko@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with UTF8SMTP id 0AE08618DC;
	Tue,  1 Dec 2026 03:10:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 0B09F1F00897;
	Tue,  1 Dec 2026 03:10:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796094644;
	bh=l3BxF7eKc8H9WX2SeKI00rPkbSvVT1UJBee/DhqmTQQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XXszRNvmIKfzAJaQoY5Ohm2AAqy5t8chnJ4CBgmEnDENw/X5IwRBMMJ71mLp2d2Ry
	 eR1DHeqUIlRAK7EURIWuiK3u8N8f00K31xWagB+yFRmFvDFkFObKxG6+uCflBZHw/9
	 boHwXVRrfM+4wOyEljrugemmFDDTg8jKPSahewDSCvxPoLa2A1GZ6TyxwUSOsmhJUB
	 3gDYcHeoh+OfwgOlAvON4mvJX6MwXb8NS5vhane8DWw4CBRjrT33ekgTHTKh6+3WM1
	 C8ns6qUucF9pmWRTRLngNdcQmizMY80Q1mLfl7LqAd/7Jlmg3Y0oyLJH3c0yT3blvE
	 Aby1ycIc5DDiQ==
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
Subject: [RFC PATCH v9 05/29] mount: Enforce mount_too_revealing() for foreign mntns
Date: Tue,  1 Dec 2026 05:09:37 +0200
Message-ID: <20261201031002.593830-6-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201031002.593830-1-jarkko@kernel.org>
References: <20261201031002.593830-1-jarkko@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: gz185komhtofefjkfggk7xuojeks61mt
X-Rspamd-Queue-Id: CCC97140009
X-Rspam-User:
X-Rspamd-Server: rspam05
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796094645-165641
X-HE-Meta: U2FsdGVkX18n06pyi3ifWMqqWWhN8N4ktyb1ttBkgCVSmQ+ZuJv9ePlrz+34wKhNnBa22KY/QsZA5hbFgyv9r/5Tttyc+zy+pYW6iGZPZmxhVkfDH3VwDvjVuLx2n0jlbvhxWUQ7oohQvBn22tSmv0+16kjA+/Hpyznnja/rIiOxKhMOZowpjdDWMR1gWtbzlpizuuFgM4aMFxzpVMFzk1ihlz4lpIJsq7/GWuYjGeuvvOJTqyTnH5P8UTaJCxCaeZASwhiiEX3UKPz9IGF1HgNm47xiOQ9PNn3YFNJHX+X/HTn1ItNJZSPI8xqDu5WogPa0sqETdMIewW9o2vI4x363/3yVQbMEsNZoPAagmMx9OnqK62hbxdT2uTmCNo5xyp7cp/8dK4IqUmVQ1cFNawrBISecqS6xD8IAXWfh7yCTxvtAS5722z+pnUfO7uT/92+uDHSC5t7XcTRr4E0BBEzrTLKNCAV/jKDVJQ3MxWlQuapbtNEU2xnCTzLCLziKpAg1HNw15wuyuN4q4cI7IVSC8YgjiZ8tZTSaL4p8MtMUFJYbFLLCeAg9YWTgOIO0PgUc3Km3LBdDgupVSFNFyOcNrh/AubBejJiCaqs7IDZZEWEqzmV+OBtF85PvTlWOjDg96jczNeJpN+IxZ4dAQhWvsnMuNZg76ntyJBZ07HjihqW7JFAjjIFzrZxjObOEBRcp2VFk80bYAQoabsvBML1vq5fu79rLohfMKc5IsPXorgQdmPQsSwVj333xM+LrUpMgYvjrfqnuLkjDqIb8TNCLvhfCHBMNU0DYyP5JMgDrF3PdzbG3NrTv6p9YjR+xklMUuBnkjgCDeBm3tFhXK0CXrBRspbUrmPR9DOmCoeLr/L4+r9/AtTHHFBBVaG0jOe7DpSPE7ZXMX+QG6I4+teG0LR5Ol2saaC8hddz41qP3UmWLO9AgDDEGsOchuBDX8eLt4FRVQr42uRK7xJh
 WFmm71Gf
 bsTxoX8MbJG5qptKwwclDCm3vLbmWCTr16cZDYfzS18hreekh++lgdKCX61nCYJR3MZ66YZwGH2xbCEmkAkyl8lFyy1c/oqzHKorC4/YdC2gBjl/5yAUujGGlOGzrRbvJR2dk95rs3uDuxIRNEYseZbWGXJMT/BHszn+EKUWUAhvwKINYzr9cc6PAhu8AfV6hhPwVnPPa0Bg1dMzovwg91MOzwHqhMGpuitCIqxefarSH77JWEi9trP2IKIQO4/qPhsAq0l3QJEaaF5/DXH6qkonqWgayAgLYZMaIjjdOwE8kJINwuBnGTJeOBJNVuIP159+Od+S2eglmJJdXCiJdrJiwfiNEfUP9D7RpFCbRkGgqEEzBoItTjglf4pCjZ4vB8aHWEtZUeMezJQGfStjrm1Puqs6UN5KalNuGyXmho1S1pX5WL+Z3M41uvV1SRq8pVWdScubGC3tLRcz03v3yKddS8vUITmTWJt20RMunAkWU7xb9qCYFdT2GYuHlMs/FVeM7CW5rr+TkRm/S9qSvuZySMdBIQ57Vrul7nd0wK104Kf9Z4kEokqbjJQ==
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


