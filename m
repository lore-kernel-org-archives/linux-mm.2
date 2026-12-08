Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 04710606A68E
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 14:46:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fg7yTYSA
Received: by kanga.kvack.org (Postfix)
	id 6C0766B05CF; Tue,  8 Dec 2026 09:45:58 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 697D36B05D2; Tue,  8 Dec 2026 09:45:58 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 55D3C6B05CF; Tue,  8 Dec 2026 09:45:58 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id D631E6B05CF
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 09:45:57 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 70D9D40CBF
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:45:52 +0000 (UTC)
X-FDA: 85521090144.03.4961864
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf11.hostedemail.com (Postfix) with ESMTP id C57F74000F
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:45:50 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Fg7yTYSA;
	spf=pass (imf11.hostedemail.com: domain of jarkko@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=jarkko@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796741150;
	b=xmxbGu1AMtsxSXaxhjoG9W7q0TAqiffhD8KAhK5xm+sm8YJytUAQ7eII84TZmSC6goR1kC
	qS2LWNbo4KGS0cWx9t73iNy0Qct7crRoOIwTFMTgNoPkzXtsla/ihYQRyg9KEPSPfrLW6/
	Pa3p83ITD1zND9hCE1IDU5ynRpiDQH4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796741150;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=uNlpzyaPdhF2e3HcyWU3cx3+15DyHnklsTKUxKZVQfA=;
	b=veBJpkDp2O4Iid4uKPCC1+pgaQXF8Y8+rvvnCwTDoHzhEsV2G6ArkvgndtOlloCJYhcm5r
	BRQLwRDKaKuH5/dH2n/ShUbwJZd9wzfg88e7HDrrrcH9LBECkmun+tSI6gGQ66CrXSFpm1
	aPsGuTytEapOylf2Pc+7uXxJXrGH9KQ=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Fg7yTYSA;
	spf=pass (imf11.hostedemail.com: domain of jarkko@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=jarkko@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with UTF8SMTP id 4DAB562609;
	Tue,  8 Dec 2026 14:45:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 4EAD11F00A14;
	Tue,  8 Dec 2026 14:45:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796741150;
	bh=uNlpzyaPdhF2e3HcyWU3cx3+15DyHnklsTKUxKZVQfA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Fg7yTYSA5AuHUoqB1uXKE2wRXWSmFJbjB+fAApfkmOFunsaoRdcFCqXw77KBi5LWA
	 WPHkXZTswmbJG5FtvCUy/Kvo3Y6wIE/EW7vbWw31aQPJW/hESFhndAn+TprcNsquKp
	 a6FgWvJnMGTNQt6If9LBSV1z46VjsFIvphsowkt5MTHAJ2+hrin5S87dig+cKsSPTS
	 NUHTNbQnbY9rWnWqMC7IkaQxi9C3F8QdTeQVidAmWGWO2FKa2gJV4uwhP+l0h5hb/f
	 W81fD43FtaaYOXfm4i1QqogHczHGC0Qsuzcv6EfOsH4shva+oU4nyOIl5Dx9ZVJ9kV
	 LWpJd8h9+NF3w==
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
Subject: [RFC PATCH v12 10/30] nsproxy: Expose create_new_namespaces()
Date: Tue,  8 Dec 2026 16:44:40 +0200
Message-ID: <20261208144501.1176622-11-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261208144501.1176622-1-jarkko@kernel.org>
References: <20261208144501.1176622-1-jarkko@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: C57F74000F
X-Rspam-User:
X-Stat-Signature: dpowbauiuo3zwy3xfyj41kesucm3p3s5
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796741150-435272
X-HE-Meta: U2FsdGVkX19qqycZpm3sEM8BNZz6fDlWYr3jv4Bx5s3ilb/rM/+ThzVTI+84XNzm93/aK8iv+LmuVvQKejfX9HfIBfkavrwquYVMuHJKklBoawT6j5O4J7Uu4+xlDK2WL2GhrKW0NntSZr6p3Ifya9b/S3Z1BvX32nf0nyQKBVZxjyO61VoNoR59Dwzjpmia+qT+XvXKxUiTqU3mEC0GV1sdr/17ZvL5ToN49tmWnCK4u4aibL/yJhjqXkabCNLRSoOv49nj1pAATYI+wXY+kAQVWyPsrY7g3+5LNQGQDswycvZCRpLXRyZosiaTnIGa/Wg6Q+5aFdhEq3l6seCT/623ROnLIbme3MoehY1lv8JTZLQWNc2xFblxXv+HU8E1jaIAg5hIwKx1uvkjXl/fInbLh7OaY1QVmxH+55nnhywpydoN//5jDt6brjTPd0MlfdS8hG6G0SxzEw0K8KazwBV6Po0qik/juZITtHYvMO0flV0n4JTR6CBsfdwS+LIQ25wjpG92tWH5kWTXiIydkxpSMWmn/pceRSD2tK+ZOetsa9eL07EEIg4JX0+jJpLyW1ulmO6Y88TVmCeHAH/YtpKr4+57STDE+zKPQkzaCO4tof1diSlQ2IpcpleMYiF1PEdUPKDjcgrqnuMZLYsHU6iRVBmd+4Qrch6RFDqQPoqELMHeBfKTdy64zbyLJTTF9oP7YdITYIX0yfr+MIQH9Dv0g/PzBvUUeQrQzHFhEwq4HLrbWCj6T6L8SXCWMxHxMbs35IQN9GLZI7uvxLo5kWT4/rGUXYQaliYMhdIVNv0DhnfJsaqZDCVoRGGKbrfq3iBesLMekwu3R/Kuc1Ewj0lwRnsTliq7tDXV2rzRqUWbYKcv88wwm+RcN4oykDapXxmze8saYcqXQF8iSDCeRScD0NWOYl4fi1Heg+uXMwMsn+euI45HGHeUzp7hEI71pTiCVyJsFKqo7NU7TBl
 qwmaTvPY
 Uhvn011V0ITxKa7nLlIvJAJ7QSMGPaxC+tRj7nmtU7Nk3Xn6J94kuZNgeX4qotM191MnVa/MrqzFi6WfbpjHnzgpU6//3hpoG/uhVpSp6nS1A9fUbvMsVrFgPE3DkQYO7vBquckYlqrabjBR1qOWJPmJtGNAgV7y7LgHsmTdUiv9Ssc6wuFlA4SbJUalzPH0SLRjsvNnVj+5kamqWqKjihgNtRuzaTDn+Zl4SpT9KrzxsWG6jS8EKSroHxIAi8uSUvViZGYLyi7gZ/qZVqCWeRuS4CjjyeVjLEaPQsQ3P1sqVbgH33xeyr76Z+ZJqwXv6pJKMDZ8DtrDhLPWOK80iqVzpCklt7p7by7vdpbwbDPG0+PHUszMMLR5DMM/142qfA89Uy1pfu/GMfl4E3514GkNEg05/mP0Brz5LXsYOs6NQ59Ip84thZpk0JdpJuGIRM+lt//UUXI1oHylnRKuDSRJebzhVi1wtMusvZQlUTVqfNoIlOEm/gyRTP/m+ZXxOcClP85gy/tRj4iI2ztbTusXpVJrdknNO0YlyvuRD3OKqEX/frqrcN9cbHg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

create_new_namespaces() is currently static to kernel/nsproxy.c,
preventing callers outside kernel/nsproxy.c from constructing a child
nsproxy without mutating a task.

Expose create_new_namespaces() in <linux/nsproxy.h> so runfd()
can allocate a detached namespace set from current.

Co-developed-by: David Howells <dhowells@redhat.com>
Signed-off-by: David Howells <dhowells@redhat.com>
Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 include/linux/nsproxy.h |  4 ++++
 kernel/nsproxy.c        | 24 +++++++++++++++++-------
 2 files changed, 21 insertions(+), 7 deletions(-)

diff --git a/include/linux/nsproxy.h b/include/linux/nsproxy.h
index dc2447f5f092..d611c40cb4ce 100644
--- a/include/linux/nsproxy.h
+++ b/include/linux/nsproxy.h
@@ -12,6 +12,7 @@ struct ipc_namespace;
 struct pid_namespace;
 struct cgroup_namespace;
 struct fs_struct;
+struct user_namespace;
 
 /*
  * A structure to contain pointers to all per-process
@@ -92,6 +93,9 @@ static inline struct cred *nsset_cred(struct nsset *set)
  *
  */
 
+struct nsproxy *create_new_namespaces(u64 flags, struct task_struct *tsk,
+				      struct user_namespace *user_ns,
+				      struct fs_struct *new_fs);
 int copy_namespaces(u64 flags, struct task_struct *tsk);
 void switch_cred_namespaces(const struct cred *old, const struct cred *new);
 void exit_nsproxy_namespaces(struct task_struct *tsk);
diff --git a/kernel/nsproxy.c b/kernel/nsproxy.c
index 2dcf105e8ee2..8e6f08f85050 100644
--- a/kernel/nsproxy.c
+++ b/kernel/nsproxy.c
@@ -80,14 +80,24 @@ void deactivate_nsproxy(struct nsproxy *ns)
 	nsproxy_free(ns);
 }
 
-/*
- * Create new nsproxy and all of its the associated namespaces.
- * Return the newly created nsproxy.  Do not attach this to the task,
- * leave it to the caller to do proper locking and attach it to task.
+/**
+ * create_new_namespaces - create a detached namespace proxy
+ * @flags: 64-bit clone flags selecting which namespaces to create
+ * @tsk: current or an unpublished child being created by current
+ * @user_ns: owning user namespace for newly created namespaces
+ * @new_fs: private filesystem state to update for a new mount namespace,
+ *          or NULL to skip the update
+ *
+ * The caller validates the clone flags and checks permission to create the
+ * requested namespaces. The returned proxy is not attached to @tsk and holds
+ * passive namespace references. Release it with nsproxy_free() unless it has
+ * been activated, after which put_nsproxy() releases it.
+ *
+ * Return: The new namespace proxy or an ERR_PTR() on failure.
  */
-static struct nsproxy *create_new_namespaces(u64 flags,
-	struct task_struct *tsk, struct user_namespace *user_ns,
-	struct fs_struct *new_fs)
+struct nsproxy *create_new_namespaces(u64 flags, struct task_struct *tsk,
+				      struct user_namespace *user_ns,
+				      struct fs_struct *new_fs)
 {
 	struct nsproxy *new_nsp;
 	int err;
-- 
2.47.3


