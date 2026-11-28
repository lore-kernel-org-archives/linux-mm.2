Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1521B606A327
	for <linux-mm@archiver.kernel.org>; Sat, 28 Nov 2026 23:58:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IhtWG6n6
Received: by kanga.kvack.org (Postfix)
	id 57E066B05BA; Sat, 28 Nov 2026 18:58:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 52F016B05BB; Sat, 28 Nov 2026 18:58:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 444B86B05BC; Sat, 28 Nov 2026 18:58:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id E57606B05BA
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 18:58:41 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 5B24DA07AB
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 23:58:41 +0000 (UTC)
X-FDA: 85486195242.02.998D524
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf21.hostedemail.com (Postfix) with ESMTP id BACFD1C0008
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 23:58:39 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=IhtWG6n6;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of jarkko@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=jarkko@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795910319;
	b=bUwPcRSLBh7qXPp+wZtnqgi2h6oFkOyoeP62MNzuHRygYDkc2jckB1xmnEkqEyKe7YNC3U
	pIvCJPyz5So5/fWBnEapXveEycvJ5IzF2y4zu4mbtWq/SjFFQpx0NB0hj+7ekWJ694tS2B
	LGuzDRefhLGUkk6/PuMqd/W8dZ9zokg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795910319;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=l3BxF7eKc8H9WX2SeKI00rPkbSvVT1UJBee/DhqmTQQ=;
	b=jkvkIL+oyfhULNxAWlYxLSMbN7jqNFocZBgO/A4afa7e7mSj00r9rvYqKUt0djpP1LYg3l
	/5pOHeh9lqthh3+RHa4RzipA14hm30PUBJJAsZGguvQxyrcg+Ho4QqqSpzukTa2PfC2GHN
	g+7wWhPfgaroGSTvQHssoNiLh5Zyzv8=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=IhtWG6n6;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of jarkko@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=jarkko@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with UTF8SMTP id 5710761285;
	Sat, 28 Nov 2026 23:58:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 47FCF1F0089A;
	Sat, 28 Nov 2026 23:58:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795910319;
	bh=l3BxF7eKc8H9WX2SeKI00rPkbSvVT1UJBee/DhqmTQQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IhtWG6n6tLpdx9bggMJJU2tUyq3QINyhXRRSi8z581DkByoX4NkXfHOswz5rTeNZu
	 arKUkWZJ/nssWsG9Qk2g24hz5r+vvEWZdQTPv30j1FZOnWI3gOagqWFBveE5FfXK6m
	 zT+GpfEBMG4qYXxTmLCgf1jC2xMkVG49ighqq6WkodOCqMMVOu4p0mBQWytGUabeh7
	 /PyTomNqM/d3WSpnZc4kwMWxwPVqV99vQQA42eto7VCSViZaiw7yy1yTk5qswGbK0Y
	 AFIYhdLa+SJ1DrddJMDbHMPzqXq3L9k9EXccEaUGM6rDUeurHwE67IsIEVxUhdlD7Q
	 lxH6WxEXmck8Q==
From: Jarkko Sakkinen <jarkko@kernel.org>
To: fsdevel@vger.kernel.org
Cc: Jarkko Sakkinen <jarkko@kernel.org>,
	bpf@vger.kernel.org,
	containers@lists.linux.dev,
	linux-api@vger.kernel.org,
	linux-arch@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-mm@kvack.org,
	linux-security-module@vger.kernel.org,
	Aleksa Sarai <aleksa@amutable.com>,
	Alexander Mikhalitsyn <alex@amutable.com>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Andy Lutomirski <luto@amacapital.net>,
	Arnd Bergmann <arnd@arndb.de>,
	Christian Brauner <brauner@kernel.org>,
	David Howells <dhowells@redhat.com>,
	Eric Biggers <ebiggers@kernel.org>,
	Georgia Garcia <georgia.garcia@canonical.com>,
	Giuseppe Scrivano <giuseppe@scrivano.org>,
	Hugh Dickins <hughd@google.com>,
	James Morris <jmorris@namei.org>,
	Jan Kara <jack@suse.cz>,
	Jeff Layton <jlayton@kernel.org>,
	John Johansen <john.johansen@canonical.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Josef Bacik <josef@toxicpanda.com>,
	Kees Cook <kees@kernel.org>,
	KP Singh <kpsingh@kernel.org>,
	Lennart Poettering <lennart@poettering.net>,
	Matt Bobrowski <matt@bobrowski.net>,
	=?UTF-8?q?Micka=C3=ABl=20Sala=C3=BCn?= <mic@digikod.net>,
	Neal Gompa <neal@gompa.dev>,
	Oleg Nesterov <oleg@redhat.com>,
	Paul Moore <paul@paul-moore.com>,
	Pavel Tikhomirov <ptikhomirov@virtuozzo.com>,
	Serge Hallyn <sergeh@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	Zygmunt Krynicki <zygmunt.krynicki@canonical.com>
Subject: [RFC PATCH v8 05/29] mount: Enforce mount_too_revealing() for foreign mntns
Date: Sun, 29 Nov 2026 01:57:44 +0200
Message-ID: <20261128235808.2369970-6-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261128235808.2369970-1-jarkko@kernel.org>
References: <20261128235808.2369970-1-jarkko@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: BACFD1C0008
X-Rspam-User:
X-Stat-Signature: 4wnzyypuoh6fn43rxcgiz6afsx9wx4kf
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1795910319-633994
X-HE-Meta: U2FsdGVkX18eq2JkasXGlmRNltUb3cHYE4OOgFfq7DQjw7oLe8vwQLKiZFTFboyu1i6lW7UD0zrL46Bp10vnryYQvf3Mkd/39gIILRafWV7ZXXAwulGDIRdGcCJriGTuT4JGPuvWZTRtb5vSOL4SBWprQGWlHwbWmitcxHQM9toO3MgYFqkCv6ARxu83EJY8SdzkRs7WE+87G9WpJimMZYDmrL5UT8JU6ZMXTVBtS/oJISYUWCeyH9TdqPmTBFwvoWzBsijkll4yD27jruICZzeCdwsWJMQc8aZAQ4v0QVuhnV8KpuLHsZexi49coeoN6fM9XWo1AuRWk9CyI1h5HJBzIoCddBEQuWP4Bcrl9q5UZjY4xywSXI3J8htpKwwqGFmcTzIf/O8zBLxXR3YLo31rCakUIg00C2chZZ2YARiD960xDz8Puwxji668kfnw00vV551eaqC17OYUlhimMZ3vNSq9peBbQfZc06xcmNoqMNADBaVcwhUiY04RBQLZpDys1QsJx+eyUIkYtNhE8Cvb702bfOegfvvW7zQ6WajqDYqqIcNcMTgzNJYMk2nUd09LX7TKS/zWXDEqdzvuF4DtMuKM9waD3KDdpN0xEQfxA6U7/33y/PY4mDxqx8MWj7JSPTp9+hffigvKFjqBm7lVE+VD7W7JCGFBFmZzmMZHeHLcFPZKIBH0KZu7Vc5pS2JOvrw93l+wDjRafR7y7h80WIeKgz142B9u01K5EnwBmrx25+hosXrfxym1MtA1XFMNnwoyqKChZI3itDYLTQ+81qZ8VFxVvw22nTJQaYhT6VLwBsnQl5iGUE0pPBLqPC7WFK3IirrmLi7HhEZZQAwxwaO0H+kMLp8IiYmzI+6OF/wvcABGeGEnDMWiCJvzVuoCybWAApsKG653wf+WWSUkqoXl1GbY/GERJMI4X/KA/L9BxnnAM0fvAb2mbloeJoVyOgd8bT1YT931M8n
 LbsuVJ8d
 G6FfAiBfnQnSJcQ2w7cH+pYmfGUmMlxgSw0xcH87QA8KBS2pP0szn2VS0NA1/lTPSHgbJ7FWKpwDosLGzeHvgXl74xZ5SeqUI8J51xgsM+ceYCw7uGbItkAIVi1GN2al21P4+aKxFpeLabqGNY+VPRHPjuoUT0zsPm9GXsSd8Sl0+fiFxIf/po1sNzUbuUVD9gchphb/aytzOW3BaU4Zn1c/s0LHdX6cxwVj1PDUOOnltlFV8sKnJX/b3wBoPadERq37gUp5/0UCvfaei3AHp8v+K7YL7XxtaBRMLBf2zjNbCpByyRVd2QoB6H00wN4v0QrAdTszUtZ/ptcsMLudSj5IIQyPEFSreWL4e5MrgMHlBVZHRvIPkm3oWRaaURrMKIB03GxTBolalpDxm/RAfc8uQkJBSw7f9yNVYAxEVmax5Fh5HCFH74dkvNeOu4Y4qvoVCwnJdglPSBKAOO4736CpHSUPCwLsSRsvotxhHPPlcpnsSF1HYRot6qbRELE8TMZjx1mGg8D5fTOFn7Mk9eZDcnaj0WT2Pnbf+HmsGIgHMJXE98weZ/tV3Tg==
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


