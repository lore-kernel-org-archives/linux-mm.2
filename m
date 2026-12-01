Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 78677606A325
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 03:11:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=beBOVXyV
Received: by kanga.kvack.org (Postfix)
	id DA3CD6B05BB; Mon, 30 Nov 2026 22:10:58 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D54DD6B05BD; Mon, 30 Nov 2026 22:10:58 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C1DFB6B05BB; Mon, 30 Nov 2026 22:10:58 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 1F4C36B05BB
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 22:10:58 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id A4E89A0D33
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 03:10:55 +0000 (UTC)
X-FDA: 85493937270.07.D04708D
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf31.hostedemail.com (Postfix) with ESMTP id 1A13C20005
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 03:10:53 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=beBOVXyV;
	spf=pass (imf31.hostedemail.com: domain of jarkko@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=jarkko@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796094654;
	b=iLV8D7+uJxG+piJSRz6VYlogSNdc727hyWGhaKiw7ZxrMFrBlDixNSlZnm1rx6/3Wm9AiK
	au3nsthexEDG8E8AdziQtm2aC5P3b5FdQMC87CAeYUHZxdHYCPqfBxmcBCwqV2WKOYA2Yl
	KQKM7IqHjheTRAu0yEKkWOrnrd7zg3U=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796094654;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=LRHW7KrdJm+gSovgiGxVgPV1JxEhlGgGanpdp7fC2h8=;
	b=TSWyvFgFaM9PLr66ZgjNRmBBeJCep0TzkKBgykzXscY17xzV8nl5m+rSv/9cIyffv+6V2V
	9GUA+uaDIndmV9PV+w4Moxi1NNFC3d3DA0vcsE/1XzBUwwEU0MrxYb84ikJ/xre1P5ZbV8
	n4e/moow6ZpwtdxHFh+ytN+DkY+4mes=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=beBOVXyV;
	spf=pass (imf31.hostedemail.com: domain of jarkko@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=jarkko@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with UTF8SMTP id AB4C4620F6;
	Tue,  1 Dec 2026 03:10:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id C27E31F0089A;
	Tue,  1 Dec 2026 03:10:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796094653;
	bh=LRHW7KrdJm+gSovgiGxVgPV1JxEhlGgGanpdp7fC2h8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=beBOVXyVmuFk7xqnHMrn3pVifniEWpBJxw722vooefm1gpTFJJGTe1gXBNpwqaZ1J
	 NuRRqCTKnb/AlpUGcvQqhOCyvZmGfjpURlrKdi8l74qW3xWlHjV1R2yY2w0rJ3KUD5
	 rVPFBR+hPyhjJv6pYYgdIz6HBMmEXq25pOqY5UJniE0hA2JIxM55y8ei+m6KYZ+GG+
	 1ZKeZTqmmNX6JLyLbZ25c2Gld6PBxVqtnCjVmQfJlk+YwkY+R50bIwl0wXlz17ql24
	 rI9ozPvCNEIbdS2pZ5oJnPiJCy3cONCC/q+yBHObw9SHXZkolrYooxy0y/r9naOHYE
	 KU19oI4Jj9QWA==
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
Subject: [RFC PATCH v9 07/29] security: Pass flags to security_move_mount()
Date: Tue,  1 Dec 2026 05:09:39 +0200
Message-ID: <20261201031002.593830-8-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201031002.593830-1-jarkko@kernel.org>
References: <20261201031002.593830-1-jarkko@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: 1A13C20005
X-Stat-Signature: pcdhomnda8fg7r5wcjdxics1zjqszatf
X-Rspam-User:
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796094653-454084
X-HE-Meta: U2FsdGVkX18rgjfAtV8CSEGX5QH7CsmzDcCrfwICEMpG8nI6L0itG1Zw8W6fcO0Ix9SgbLUJAvv0GcCYQhhOG3mMXcy6/vea4mUyMAkkfrTcQpHkCVeT9pO6qK3GGH0u0O7cnuBQJc/NWyF+Z88VjXHzjxL++8KdvsEWoFhfZ+9KLGgcc2+d4ecAK0O4Fhuu1dDprV21usXAgnKReddKL3YFSZyNMrP/xS8FeKhKmsii2lL3Pgm0Yyim1uf11D91D9nMUP1Xof11L/FOD0llcfEqyp8ALnm82F4T8O9iTKTSxbT54l4DaSRRJWDDBcvzJPDQxPy07rVUnncOOFUlBZKjV1I6A6a6C/QulPiwD2LIhFcadHVpZIyr6JnWqncFNSwMKY1K+uo2RCrr66UDRl5s8Z4Nxjxus7MeEIXQrm+Jg/tvalX5OWUirGtpCdE1oZ1nR+sxhZwFkogxKbaMkyfn8UXC9mGNQ/FEAcNSNu1uKIvkjgUKHbO2iRnFlKAfPFiYRbUvRAh97uL+TmTbytaMgWqJPOw/GBrKAUMVHFaLhsSTBrldYiw61/6AmVoMxHgCdLMdWZvcAhg+Tc4AyZWRiUGbSPpRNddXaKM+ToTKSmPUdcEzG2oLkF5PmbWRkZ0eovMFkSpJZDH6nyqKuTxfyWemsgCDr9+elOcL+svcAzfCch4X3q3mBOd7qpMV/2z7irDsrEvDrV/iVYRtjz7uk5o3+A2RT/DJBXk7HxqKwX2wE6g2igYd7x3J/przDVcfazxhALiuMhE69Yh5NAfn0QyKmi6VR1g1bmlFv3h2ebAR3sQGvELyh/aDtzWYRa3+jZgPeGIsAmPfP5kb9/lkM5XHf3whRUPpjWSEUgnHkRzB7pXLSnf19YHGP9J8senr0EQGBL9Vqoqz9vW/WpoFNeP78Yq6zTIM6kdYr5NekTlJMXZbZa4Dm0vvK1pA0xlL6ndyxsjr5qr+nND
 Mg/xJ4tE
 +enGLYO5QhYc2KSJDOJRvQbAjcz6cuMexGLCL1whBFMhASzovuk2XWUa1y8xe43zz+JCdHkEOii2aBddRtjYhzlgMyZaxApoHAyQYN/ym2zkDLt0xUT1V8SIOKghxf2RP4bRBfz/akfplR0DJJEeJjN5v2IgyYNkmVUChjFB3Z7X7+gdT2YAw/lGqIa6hGOgnNqXyJhyNiunrojL3BKW6OZTKIaSB5TwAbPcwW2nZlT1U2Nik6xV2YlWCbI6a8D9siXbExf0sP6zSN6F04dBy4z60o+r9KApung0WAhYul4245f+OBj5Te9pJHmaJjB058CCyg0tpgjSlxauX6yt3Ov2IFpmd39X2FXlEsnOF1JciknhP89WXHf9WD2ltGFuwzevu9cDbyWkP9U92vVxXUASTuWhHFkTXFn+KLu/cEOSnu4Qt8nZPuLv93wFSixMYQMWt00t5/D+9DqeB1QWsK3g3Nk3jC5LBemeGvFLjfkSKstiXpCWbTKxyI3hhuPCigP7vtilqa8jtQNG9O3imeoUKUiMXZ2tBawya
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Pass the MOVE_MOUNT_* flags from move_mount() to security_move_mount()
and the move_mount LSM hook so security modules can distinguish mount
operations that carry behavioral flags such as cloning versus moving.

Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 fs/namespace.c                | 9 +++++----
 include/linux/lsm_hook_defs.h | 2 +-
 include/linux/security.h      | 6 ++++--
 security/apparmor/lsm.c       | 2 +-
 security/landlock/fs.c        | 3 ++-
 security/security.c           | 7 ++++---
 security/selinux/hooks.c      | 2 +-
 7 files changed, 18 insertions(+), 13 deletions(-)

diff --git a/fs/namespace.c b/fs/namespace.c
index 8eea00d1dbdb..fadc4c3b1fb2 100644
--- a/fs/namespace.c
+++ b/fs/namespace.c
@@ -4782,12 +4782,13 @@ SYSCALL_DEFINE3(fsmount, int, fs_fd, unsigned int, flags,
 
 static inline int vfs_move_mount(const struct path *from_path,
 				 const struct path *to_path,
+				 unsigned int flags,
 				 enum mnt_tree_flags_t mflags,
 				 struct mnt_namespace *target_mnt_ns)
 {
 	int ret;
 
-	ret = security_move_mount(from_path, to_path);
+	ret = security_move_mount(from_path, to_path, flags);
 	if (ret)
 		return ret;
 
@@ -4909,8 +4910,8 @@ static int move_mount_mntns(int from_dfd, const char __user *from_pathname,
 	if (ret)
 		return ret;
 
-	return vfs_move_mount(&from_path, &to_path, mflags | MNT_TREE_MNTNS,
-			      target_mnt_ns);
+	return vfs_move_mount(&from_path, &to_path, flags,
+			      mflags | MNT_TREE_MNTNS, target_mnt_ns);
 }
 
 /*
@@ -4980,7 +4981,7 @@ SYSCALL_DEFINE5(move_mount,
 	if (ret)
 		return ret;
 
-	return vfs_move_mount(&from_path, &to_path, mflags, NULL);
+	return vfs_move_mount(&from_path, &to_path, flags, mflags, NULL);
 }
 
 /*
diff --git a/include/linux/lsm_hook_defs.h b/include/linux/lsm_hook_defs.h
index 87d9d06710cb..005a350681c3 100644
--- a/include/linux/lsm_hook_defs.h
+++ b/include/linux/lsm_hook_defs.h
@@ -80,7 +80,7 @@ LSM_HOOK(int, 0, sb_clone_mnt_opts, const struct super_block *oldsb,
 	 struct super_block *newsb, unsigned long kern_flags,
 	 unsigned long *set_kern_flags)
 LSM_HOOK(int, 0, move_mount, const struct path *from_path,
-	 const struct path *to_path)
+	 const struct path *to_path, unsigned int flags)
 LSM_HOOK(int, -EOPNOTSUPP, dentry_init_security, struct dentry *dentry,
 	 int mode, const struct qstr *name, const char **xattr_name,
 	 struct lsm_context *cp)
diff --git a/include/linux/security.h b/include/linux/security.h
index 40831fab5470..9c8f8da83251 100644
--- a/include/linux/security.h
+++ b/include/linux/security.h
@@ -387,7 +387,8 @@ int security_sb_clone_mnt_opts(const struct super_block *oldsb,
 				struct super_block *newsb,
 				unsigned long kern_flags,
 				unsigned long *set_kern_flags);
-int security_move_mount(const struct path *from_path, const struct path *to_path);
+int security_move_mount(const struct path *from_path,
+			const struct path *to_path, unsigned int flags);
 int security_dentry_init_security(struct dentry *dentry, int mode,
 				  const struct qstr *name,
 				  const char **xattr_name,
@@ -858,7 +859,8 @@ static inline int security_sb_clone_mnt_opts(const struct super_block *oldsb,
 }
 
 static inline int security_move_mount(const struct path *from_path,
-				      const struct path *to_path)
+				      const struct path *to_path,
+				      unsigned int flags)
 {
 	return 0;
 }
diff --git a/security/apparmor/lsm.c b/security/apparmor/lsm.c
index eaebc3c60c5a..aefa71bc1cd2 100644
--- a/security/apparmor/lsm.c
+++ b/security/apparmor/lsm.c
@@ -742,7 +742,7 @@ static int apparmor_sb_mount(const char *dev_name, const struct path *path,
 }
 
 static int apparmor_move_mount(const struct path *from_path,
-			       const struct path *to_path)
+			       const struct path *to_path, unsigned int flags)
 {
 	struct aa_label *label;
 	int error = 0;
diff --git a/security/landlock/fs.c b/security/landlock/fs.c
index 2ab67bcad198..32d882a79001 100644
--- a/security/landlock/fs.c
+++ b/security/landlock/fs.c
@@ -1547,7 +1547,8 @@ static int hook_sb_mount(const char *const dev_name,
 }
 
 static int hook_move_mount(const struct path *const from_path,
-			   const struct path *const to_path)
+			   const struct path *const to_path,
+			   unsigned int flags)
 {
 	size_t handle_layer;
 	const struct landlock_cred_security *const subject =
diff --git a/security/security.c b/security/security.c
index 4727b8347fc4..b4d60dcf4880 100644
--- a/security/security.c
+++ b/security/security.c
@@ -1185,15 +1185,16 @@ EXPORT_SYMBOL(security_sb_clone_mnt_opts);
  * security_move_mount() - Check permissions for moving a mount
  * @from_path: source mount point
  * @to_path: destination mount point
+ * @flags: MOVE_MOUNT_* flags
  *
- * Check permission before a mount is moved.
+ * Check permission before a mount is moved or cloned.
  *
  * Return: Returns 0 if permission is granted.
  */
 int security_move_mount(const struct path *from_path,
-			const struct path *to_path)
+			const struct path *to_path, unsigned int flags)
 {
-	return call_int_hook(move_mount, from_path, to_path);
+	return call_int_hook(move_mount, from_path, to_path, flags);
 }
 
 /**
diff --git a/security/selinux/hooks.c b/security/selinux/hooks.c
index 6c4c64d6e904..67079105e9de 100644
--- a/security/selinux/hooks.c
+++ b/security/selinux/hooks.c
@@ -2833,7 +2833,7 @@ static int selinux_mount(const char *dev_name,
 }
 
 static int selinux_move_mount(const struct path *from_path,
-			      const struct path *to_path)
+			      const struct path *to_path, unsigned int flags)
 {
 	const struct cred *cred = current_cred();
 
-- 
2.47.3


