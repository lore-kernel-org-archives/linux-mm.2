Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BFF17606A68D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 14:54:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hUjP1gk/
Received: by kanga.kvack.org (Postfix)
	id 328A56B05CE; Wed,  9 Dec 2026 09:53:52 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2B2256B05CF; Wed,  9 Dec 2026 09:53:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 179656B05D0; Wed,  9 Dec 2026 09:53:52 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id D66846B05CE
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 09:53:51 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 4DCF41203EE
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 14:53:51 +0000 (UTC)
X-FDA: 85524739062.23.ACE3EE3
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf31.hostedemail.com (Postfix) with ESMTP id 75EB02000B
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 14:53:49 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="hUjP1gk/";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf31.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796828029;
	b=YPkQwo11/5/UUSUW6fjoRLkP/CMhT9ptuazHzw3J+uHW70uijXlT9wfvx5RRWYphWoSMBe
	rpPkAxVtH3nQF+tcnPWG9nQk2jxfs98e9rEaCJBT9I2VCbAVGcv7A0Z4IcctM1111xUOPd
	Wpz0uT+lb7CCDp6E7rH9Fe7s6raoKZk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796828029;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=5Ob/Drt6D41I6B2RNO+RKZaNXp0JNQCsdmZo0YPjtOk=;
	b=QHSoxXTRNaUU66n8DBG6H6sb5hBzIaStO7Wps9lVAJ7Uw8RI+3LyeFAjQ75FChr0K1TJew
	ALEVDmgonie/vLiXT3EcZu/x2Mc0ZNv8TlPaV1ZT+i/RuXYWYUsU0HQiG3Z8ZIbwoih8mI
	ZPYfVNgyle/h7+TdA6q4+ISRFzPWqQE=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="hUjP1gk/";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf31.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id CA04B4145E;
	Wed,  9 Dec 2026 14:53:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB3F31F00A13;
	Wed,  9 Dec 2026 14:53:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796828028;
	bh=5Ob/Drt6D41I6B2RNO+RKZaNXp0JNQCsdmZo0YPjtOk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=hUjP1gk/VMBklGw77tYJ3WAgYpNECHLilEdcpTULDsj/HdFub25xHrAiyIS6cEznu
	 ZW//7X8xbXhBI9CiNa1qhUzYwVDplcQKiR7gvpu5/xHpnKH+SQRvo7t3gMbxjhcrd0
	 iZKQAqe602V+Xi0V3BaQitrCs9nWGSXzdVbyz2F51DZYFZc1pdVNECQEK6SEqgtJ/r
	 IM6n3FjJCEmqTqKpVgvojNUlvSwTV3JqbneXgcaUiAP8k/esW37qFciUmtUej69ohE
	 JQmIlSTq8IykvFqjekdsVDbYIlsV0Z/lSM6rnRIgcn52mu0PglhP42z7svVkmX4mBT
	 0Nxdf7rjJATUw==
From: Christian Brauner <brauner@kernel.org>
Date: Wed, 09 Dec 2026 15:51:59 +0100
Subject: [PATCH RFC v3 16/26] lsm: let bprm_committing_creds set
 bprm->tty_detach
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-work-exec-update_lock-v3-16-c581732d7247@kernel.org>
References: <20261209-work-exec-update_lock-v3-0-c581732d7247@kernel.org>
In-Reply-To: <20261209-work-exec-update_lock-v3-0-c581732d7247@kernel.org>
To: linux-fsdevel@vger.kernel.org
Cc: Jann Horn <jannh@google.com>, 
 Linus Torvalds <torvalds@linux-foundation.org>, 
 Arnaldo Carvalho de Melo <acme@kernel.org>, 
 linux-perf-users@vger.kernel.org, bpf@vger.kernel.org, 
 selinux@vger.kernel.org, Kees Cook <kees@kernel.org>, linux-mm@kvack.org, 
 linux-security-module@vger.kernel.org, apparmor@lists.ubuntu.com, 
 David Hildenbrand <david@kernel.org>, Peter Zijlstra <peterz@infradead.org>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=5350; i=brauner@kernel.org;
 h=from:subject:message-id; bh=rOoN12/RgSCBNaRvrbY2kFpZExOO9CPnEVTU4tSq+HA=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrGWstgd9MQ/kJ8R+aarc71Nn1LLuApyKl9+5eQ
 eJ2sQc1Z86JAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxlrLQAKCRCOsFbVPuyx
 LXHSEACvVpUx+aOexTJw2yrPy7OVhoHNJ9cJLnhtcoPjZFJV6HOMi5jSmYzb2R78Wn8tQDswdre
 P+JT+KsNjUZUmVA1Fq1lf9b5DL4CDWaHB9Rgu8irkCNqAMMub+yeY0XlrF/DWqt6Vjgu1Jd+RPY
 Xq5i5pEJXKdOehagSDZOCl3X6ps8CNb5YXC5B0EqymMBHjVIfS9Yyveby5GPJ+Uy95OGLiD3PpP
 6jmu2BWiqLUiWC3w7z0xO2GF7irzta6TTZI8571o9H2KMkcWbOvw8dENcXTFIoHN4iH/D4SuxDV
 B3bQF/RMClRrJYKDeiqcjogoPkeqdDZ6clKrdMb8P3A4voQvP2qFlStjXdTZXo/SKBw6pUXJgBt
 +pRRXEwwBBvB/gvzd1EQevQGVct8dhdyLqHVOdkIip9Jx/DpqXal/21RPgi5z9/Ych4Qo8FjEoP
 pcQW2CxsArYHPm+BjCQ5245S1zqm7F6BMBizOcRQ0uP7HpTLTDwfvKsHfcB3NtfaV1dkHfc9IPw
 bepWuk6TqR/DPN5KSkEdLj8KNwCzgJXdVzAz94WpvCfO9fIQbW2Iht+/knc3Sr8cf2BKPsSKQOO
 EhjZvA05Sc2jM20NQXysvc2++wHcNC2PlF01XPALZ1SXVt+2gApG4M09rcvFGyCSxOADGBA94jB
 mja+ITY1i6NjSZA==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
X-Stat-Signature: 1uw8pistbtj9sdxd3s98syi6c45bkiin
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 75EB02000B
X-Rspamd-Server: rspam07
X-HE-Tag: 1796828029-228225
X-HE-Meta: U2FsdGVkX19MzgEDmu05PhwjROkVWtvTbBOUmzTiT8Rg7zFYC8zLRwco0K1L8IaeT0hE5u9q90458f9OtKc7NH6fT8bnGXKHUMRz/ZqkFIP0xx3IO3ZB4rXkXnuxiGnzQz4pbJ0VTADqqhvZrULA8fst/A5TkHDq6lGlegJ23YHwS062X+O5zYhm0/pzob0bz/VWJjWaCSXwtBeIWhRBULjj3X3sVWpEIyTINQuQUxJQV8hTkNUHKZ17TanPpJR8sEWWUrheqokwsUtKveaSPZm4cAhpNUJPxL2v1jN8KhmSbc/NBftPUW9MbqJTCZ7LxVWexWXclrW+boZTOJ1CA2C+ITaQbyabS2rmz6+HmT6d/mT4G28C0LDgcXXVa+PKNGu+vfD2ymrRDTAxxY+9k4h+pmywY8dU/1GJLSn6PZwCHKaQjUuce0q51/uBzOxBd1lY7h57g2e7opYQth2+prCM/71bD9W+sjIv/0X2y9q253iVKPGWNANbnIDblspRsq/iRxpmC4+iZiacOChas9+xPq01eKQnMExPjw0Ad+4VpA5xootROpxfxVyK04PyXIGUgmM5SKgO5DN4iBWn9fK3BVjsJc3yfogSg1EeZY4GKr5UGWjo1UmCY96R2AzpSB2UN8pZHi1tbI1GwbzuR0galCkkyHjyJjpI2/FmVuxqfWLHwAz+OwcmZzhVBn2avYQVvXaNpZQZ+PLTBFNJNO88jzi20OBD1iHig+duxlmyqA5W4jTpYVhZaNY7Km/qkjruwAKVoefB3Cd9Chu44ikno8lb4nbXLnRIRRAfIZ50s8DE1XKSl4JMN2sVTqqQhdQRRSSD73PFqiQs/cS/fIcXAPDvYGpvOPElTAiEUU0EWOw5OhKhai+wnFCQDWAjmyFvCvqxHb5ZZ72v4drsN7fbwmoRtXljazAA882JYomC48AvDOvfd+bF2fp0hDOER/HUurEz1jHYWAy5Ur+
 Bs1ORIOm
 ZmC0ICj5qqvlYGkBqxUQDKWyEmRO2kakFGTVPVOLHOh0IoowvIuz9lOf/9WqwAgxWfs3IXFtFhkoUAYaAkui6ker+cFs+PlIhR5G/4csKG2tHOAoSNAsVQ4NNqSdHyYRFSz75Fv5P7bAPc7XGE6vn2vJo+XgwRWT7b9Xxx0EdaTRXHjSfjesIh2Ill0vODXSYTDSI0QbFDsKOnuFU7/fHOgba2l7Iu5WtzsihxRwGMqjPTpbsJ5sBGo9DhZvLA228hafZ4wvS44XDCBU+Nn96dtxhB3VDMt10PTE6mIHNLyVcqFo7henDyQeqovoxlzIULH2x0RvPamxkfcR+Avfhgv1b3XmaZNQUG4ewkSULaPJvUZzUfvDeTIkX5U6/1tA0m2FZXbxHEmp4B1N7086YVDgEAcrW1qFtEgWrVXt0JCaCxdb6bvjyeM3vsjyvfQCWVMjCulTEmiXmA1emfVMfxF0M/tpCT71FHmixhHvjbab+j09jNwUDBcs9LIXA6UKtQ2igAbbdRP99kc0XIM7yLbJK4Uo5jmPxkAF2BSa32y8Muj4=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SELinux and AppArmor take the controlling terminal away from a task
that execs into a context that may not use it. They will do that in two
steps: hang up in bprm_committing_creds and detach in
bprm_committed_creds once exec_update_lock has been dropped. So they
need to remember in between that the terminal still has to be detached.

The bprm is the right place for that as it lives exactly as long as the
exec. Add a tty_detach bit to it.

No functional changes.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 include/linux/binfmts.h       | 8 +++++++-
 include/linux/lsm_hook_defs.h | 2 +-
 include/linux/security.h      | 4 ++--
 security/apparmor/lsm.c       | 2 +-
 security/security.c           | 2 +-
 security/selinux/hooks.c      | 2 +-
 6 files changed, 13 insertions(+), 7 deletions(-)

diff --git a/include/linux/binfmts.h b/include/linux/binfmts.h
index 2e87faf9a8c2..51ea279861a7 100644
--- a/include/linux/binfmts.h
+++ b/include/linux/binfmts.h
@@ -62,7 +62,13 @@ struct linux_binprm {
 		 * Set by user space to check executability according to the
 		 * caller's environment.
 		 */
-		is_check:1;
+		is_check:1,
+		/*
+		 * Set by bprm_committing_creds hook when it hung up the
+		 * controlling terminal and bprm_committed_creds still has
+		 * to detach it.
+		 */
+		tty_detach:1;
 	struct file *executable; /* Executable to pass to the interpreter */
 	struct file *interpreter;
 	struct file *loader;
diff --git a/include/linux/lsm_hook_defs.h b/include/linux/lsm_hook_defs.h
index c1bb7501d530..9c33a7bb72e6 100644
--- a/include/linux/lsm_hook_defs.h
+++ b/include/linux/lsm_hook_defs.h
@@ -53,7 +53,7 @@ LSM_HOOK(int, 0, bprm_creds_for_exec, struct linux_binprm *bprm)
 LSM_HOOK(int, 0, bprm_creds_from_file, struct linux_binprm *bprm, const struct file *file)
 LSM_HOOK(int, 0, bprm_check_security, struct linux_binprm *bprm)
 LSM_HOOK(void, LSM_RET_VOID, bprm_revalidate_files, const struct linux_binprm *bprm)
-LSM_HOOK(void, LSM_RET_VOID, bprm_committing_creds, const struct linux_binprm *bprm)
+LSM_HOOK(void, LSM_RET_VOID, bprm_committing_creds, struct linux_binprm *bprm)
 LSM_HOOK(void, LSM_RET_VOID, bprm_committed_creds, const struct linux_binprm *bprm)
 LSM_HOOK(int, 0, fs_context_submount, struct fs_context *fc, struct super_block *reference)
 LSM_HOOK(int, 0, fs_context_dup, struct fs_context *fc,
diff --git a/include/linux/security.h b/include/linux/security.h
index e1a85b2f7005..1694a1f08c8c 100644
--- a/include/linux/security.h
+++ b/include/linux/security.h
@@ -361,7 +361,7 @@ int security_bprm_creds_for_exec(struct linux_binprm *bprm);
 int security_bprm_creds_from_file(struct linux_binprm *bprm, const struct file *file);
 int security_bprm_check(struct linux_binprm *bprm);
 void security_bprm_revalidate_files(const struct linux_binprm *bprm);
-void security_bprm_committing_creds(const struct linux_binprm *bprm);
+void security_bprm_committing_creds(struct linux_binprm *bprm);
 void security_bprm_committed_creds(const struct linux_binprm *bprm);
 int security_fs_context_submount(struct fs_context *fc, struct super_block *reference);
 int security_fs_context_dup(struct fs_context *fc, struct fs_context *src_fc);
@@ -758,7 +758,7 @@ static inline void security_bprm_revalidate_files(const struct linux_binprm *bpr
 {
 }
 
-static inline void security_bprm_committing_creds(const struct linux_binprm *bprm)
+static inline void security_bprm_committing_creds(struct linux_binprm *bprm)
 {
 }
 
diff --git a/security/apparmor/lsm.c b/security/apparmor/lsm.c
index e3d047f18be2..95caf5646128 100644
--- a/security/apparmor/lsm.c
+++ b/security/apparmor/lsm.c
@@ -974,7 +974,7 @@ static void apparmor_bprm_revalidate_files(const struct linux_binprm *bprm)
  * apparmor_bprm_committing_creds - do task cleanup on committing new creds
  * @bprm: binprm for the exec  (NOT NULL)
  */
-static void apparmor_bprm_committing_creds(const struct linux_binprm *bprm)
+static void apparmor_bprm_committing_creds(struct linux_binprm *bprm)
 {
 	struct aa_label *label = aa_current_raw_label();
 	struct aa_label *new_label = cred_label(bprm->cred);
diff --git a/security/security.c b/security/security.c
index 8fc135e6cf08..abaad5fe0b03 100644
--- a/security/security.c
+++ b/security/security.c
@@ -871,7 +871,7 @@ void security_bprm_revalidate_files(const struct linux_binprm *bprm)
  * Use the bprm_revalidate_files hook for that.  This is called immediately
  * before commit_creds().
  */
-void security_bprm_committing_creds(const struct linux_binprm *bprm)
+void security_bprm_committing_creds(struct linux_binprm *bprm)
 {
 	call_void_hook(bprm_committing_creds, bprm);
 }
diff --git a/security/selinux/hooks.c b/security/selinux/hooks.c
index 5c964602b110..77af01716d51 100644
--- a/security/selinux/hooks.c
+++ b/security/selinux/hooks.c
@@ -2554,7 +2554,7 @@ static void selinux_bprm_revalidate_files(const struct linux_binprm *bprm)
 /*
  * Prepare a process for imminent new credential changes due to exec
  */
-static void selinux_bprm_committing_creds(const struct linux_binprm *bprm)
+static void selinux_bprm_committing_creds(struct linux_binprm *bprm)
 {
 	struct cred_security_struct *new_crsec;
 	struct rlimit *rlim, *initrlim;

-- 
2.53.0


