Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7C878606A336
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 14:45:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dSNFY+Ld
Received: by kanga.kvack.org (Postfix)
	id 49DB66B05C8; Tue,  8 Dec 2026 09:45:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 426496B05C9; Tue,  8 Dec 2026 09:45:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 315596B05CA; Tue,  8 Dec 2026 09:45:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id ECCBA6B05C8
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 09:45:37 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 3E0B0120C5C
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:45:37 +0000 (UTC)
X-FDA: 85521089514.27.5B39A33
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf21.hostedemail.com (Postfix) with ESMTP id 970F31C0012
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:45:35 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=dSNFY+Ld;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of jarkko@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=jarkko@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796741135;
	b=8klm73gxJM7EXbcQyqJidTcnEE+9f4pSaRTT2Lu16MBgrz6Vtyq0HFJN5ahv6lR9HoYdIL
	eeafoqvfjBMVTCik0GqB2StcrNVTnNXjtSsDshokQdw/MKNo4WqUN3UEhdTkX2EUXAz+ah
	LEoL4uNEqpt92CBSruvR32MZJwGGrFc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796741135;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=yaTPoxX5JgCX5LYxp5s9Vvu0jHmLJMl/06tFmLTCr7M=;
	b=zqDGHg4wZ4hCyw1eGfQzN8dSFQQGTYgjRxM8mhQVzF8GSIvnewpDLtzO2DoCZVW5Co/TNU
	MI2aUiQw1XLEp5+A7JSvDZKNTu/TlBVsdp4F4pwBbig07u/xcfBm04mbdGHbLyCZnQSwO9
	wNyprmVigx8CXVtCe6mzUhc4+3g/DZk=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=dSNFY+Ld;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of jarkko@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=jarkko@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with UTF8SMTP id 08AD0624D8;
	Tue,  8 Dec 2026 14:45:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 022211F00A17;
	Tue,  8 Dec 2026 14:45:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796741134;
	bh=yaTPoxX5JgCX5LYxp5s9Vvu0jHmLJMl/06tFmLTCr7M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dSNFY+LdeyxafqBJ4bk5OHebmTgMKnR1Sx7ydxkA6tmJSHK1QqgrDoEacOetJDoVL
	 Ht5cm9NcbVVVvOWaLS953tfkas6Wyv50lVh99gPCu7fVOuga1hJvsrF/zz+79Z7lTK
	 hcg2RpRFKZ6JYHrFqIZdZUQ5zUuzemPzNZS6pkYCBBe0Un3uTdXzMImS0n+qDOw4Cp
	 Pijl12P75sHRsC2PoG/jGI8bpkjeg/GtuV/pdVfrkZWgtsgHlrNSJQ94rJvNoczgT5
	 BnolCIL5eW2DVKL22mcaz3MFDoSVshQG/JMn1V8Zpt65SA2XMqb+qi/+M0Fl/AXcu5
	 C3v5rI4/MvjbQ==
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
Subject: [RFC PATCH v12 06/30] security: Pass flags to security_move_mount()
Date: Tue,  8 Dec 2026 16:44:36 +0200
Message-ID: <20261208144501.1176622-7-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261208144501.1176622-1-jarkko@kernel.org>
References: <20261208144501.1176622-1-jarkko@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: pnyfir4y7ug8ib1w6jgymzjicue34mgc
X-Rspamd-Queue-Id: 970F31C0012
X-HE-Tag: 1796741135-622734
X-HE-Meta: U2FsdGVkX1/jJD2ptakzPohReLV1K+PNfbO6NS3TyQukSwKR2AOc7V7rup4OgJe0XEE/kfZuDRhKxxJr5wPY1Rj0vfuVr23Xnoom9fPp6Zgps5gtcNL8OHnL84uZW136TlUKRQOyz9DCEZescs7MqRzsKG9PfhkS5dm06cJdbnq/bGt8PjRJKSIZ7HQ5ydsR2DUJFm5/ASGj/Xd64vuVSkSx+i4uW8kolv11Uqy4ubrltLd022tyrYLEiqdeOCyS+ygodW+zEz05rC95WWtPulUxsO0R5KV9bfjkHzY+yHwVcRafSusRluOt2HtPONeWPkPVCPhXCyQPrFEYWJv+iB9aLcex7MW0B3WgrccKw9JmQ4bZXVXoMI1f9y/SRbHDdUcVwC36fxR6ppbLH2deUoQU0XLnIymER8ifwyOBZ/DWS1+Mdeate4Jv0cWnCPRCf2wQj9G//aUWylvT+JCM6Ykb9PoB/i6Taf9pilVws2mwOgwoTCt4EpGszANzo13p7/6Y50gL0V03stddGwmjSvzf13qSoNL1ukIQxDU81BvJtZ6YvBc5a+TE/Rut+HOLIMK4Fr9PIBmSDex0il/l9+JMpM3Q/52o1BRMY/3WZNzTYn0Blc6n+4YFeb57Cpqjge95CeDoZgsGDBkg7ZgQlDPly+3N5olmyvFjkTZ8QnhO7eEo2bjTQ+MehpZ3gjxTOIFs80frS51rJ2Li/RiE2/suVqTRWN9RzT6GZ8AMexmIvT75JGUq90T/yYNmfAjUcyO3SbfsElEL47jRvZ8psaclWq9UNj4lnDWfnzoA4OV81d7189ibuIf/NZC2pKInRwEAzSjR8v0J/V+nyg17S6fWZ+aJYyxagsKUhKujTEsxYTMtvsTNwk/Bz9RKtNlRJSgHwHrL/6G+hQYniQ2qD6Mf2jd4+h9PzQKDpn0+0xsUHAqyj4Myq8aVhiLip8zxNDB8Sl49y09nFzYvBYx
 aN08CHdz
 wTaT77kXoRV/SQS+MeTSgjqnn21JpUwm6PzYDvNo8bh6+NkAjdMO92YicRRKsHdRQ9o3+7JfcBVg/vuRpNr+8L1K4wn7AKQWbyd8YBJYiQSuxTjqISKhTGRu8ycEGqKXnUmjKavjk1xzFMtgmnQ/AROvRpNve+x/dbchTM3gbs5N+THpN3ZheX1IUCtXIk7TSuxZ21pZTltiPco2r9QDcwvlm8xaO8z9Fwm538Kp0c3B2b6bAy/eqeazWVhLtpnr8mHCHI56Y/YpFPULV94LalZfnl0GIOYWhWVi7fW+NkJp//287dE/r4aqkfk9U9knDdm3qugIQApO2cTQVrh+/4iUCZUFH6r1Fv9u54coDuh2bKeAc6rv4h0dBv/5a4sn740BgNTBJKYudeIe3f4BiEU54edtdDCnetK8aj0qkIIZpv/5iN729+cozle8z1BCfC/CGqprAebXG3NiCrrQsG+b3Q3gOaYrpzAP/CJQfJivyhv4aKmW0M2QlXMNrbv9oBGZWfc9vr/LpHkwpfES2iLoHB1QsiCdyfHXM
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
index e2f5bfa8a7fc..b1de3a7eda39 100644
--- a/fs/namespace.c
+++ b/fs/namespace.c
@@ -4827,12 +4827,13 @@ SYSCALL_DEFINE3(fsmount, int, fs_fd, unsigned int, flags,
 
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
 
@@ -4959,8 +4960,8 @@ static int move_mount_mntns(int from_dfd, const char __user *from_pathname,
 	if (ret)
 		return ret;
 
-	return vfs_move_mount(&from_path, &to_path, mflags | MNT_TREE_MNTNS,
-			      target_mnt_ns);
+	return vfs_move_mount(&from_path, &to_path, flags,
+			      mflags | MNT_TREE_MNTNS, target_mnt_ns);
 }
 
 /*
@@ -5030,7 +5031,7 @@ SYSCALL_DEFINE5(move_mount,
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
index c50f833d55a6..c93c94103d2e 100644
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
index 5f6a81868341..efa003d0e142 100644
--- a/security/selinux/hooks.c
+++ b/security/selinux/hooks.c
@@ -2835,7 +2835,7 @@ static int selinux_mount(const char *dev_name,
 }
 
 static int selinux_move_mount(const struct path *from_path,
-			      const struct path *to_path)
+			      const struct path *to_path, unsigned int flags)
 {
 	const struct cred *cred = current_cred();
 
-- 
2.47.3


