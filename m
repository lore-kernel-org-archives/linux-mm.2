Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7DF5D606A339
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 03:11:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KNiiWZEM
Received: by kanga.kvack.org (Postfix)
	id 4CBC06B05C1; Mon, 30 Nov 2026 22:11:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 47B756B05C2; Mon, 30 Nov 2026 22:11:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2CEBA6B05C3; Mon, 30 Nov 2026 22:11:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id DEA196B05C1
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 22:11:16 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id A3356160D3C
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 03:11:15 +0000 (UTC)
X-FDA: 85493938110.17.152B913
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf24.hostedemail.com (Postfix) with ESMTP id 08B4B180004
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 03:11:13 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=KNiiWZEM;
	spf=pass (imf24.hostedemail.com: domain of jarkko@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=jarkko@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796094674;
	b=bqjzrNXU09epKIjD9kzjd8Iox01SzeG79LMBMU924LFzHifZUBtlXnv3CT85xPp28bNIHv
	FOAu5Y6/f1/kLinvK7qmn0WBrLQABwN15n/eXvoy8m6c8cEWsgKUBQ68+NuEyU5gytdfep
	wMlYGFmTZNAg333M9TnL9E1T54vyzCM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796094674;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=HpMpOTJbeA8Fm3zBRtj4LWDBXmpYlDVM/4qwTWTUTh8=;
	b=WeODOZuzTm9IeQ/3HXsRYXeS7YbOcwSq7E+l4zMO2IMtgshhXMFoc6kaGEQuEdmt0jWZXj
	fZG2xexPsICo3H+m4YM0xNHYakjHU+vEDcP+3fspf1W5SgwaJ4NP5APWW0H0kEY40+RxKP
	8A1RYxb9Kap2FnJZx6DaQm8LKr3lQHw=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=KNiiWZEM;
	spf=pass (imf24.hostedemail.com: domain of jarkko@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=jarkko@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with UTF8SMTP id 8D7D562044;
	Tue,  1 Dec 2026 03:11:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 22E461F00897;
	Tue,  1 Dec 2026 03:11:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796094672;
	bh=HpMpOTJbeA8Fm3zBRtj4LWDBXmpYlDVM/4qwTWTUTh8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KNiiWZEMCGJrY4Fh1aqXmn075tolCo8yQp+0pajCj4tP469PhEPNdAVo/p/ZKSoSA
	 c0PlVk7aHzarn9PQds0aZ7GTpLquxwXCz+CwA+7syoPySVt/nl0ivumFrFYNigIgVB
	 3sSTE8skaNLZjGJ03BB+SvchSANY4vhuYuiAiaMHENunzx8X2VMqtXbNlGn5aJ/xob
	 XtSJZr06GXYZCcWbkDf+Jbzr+bOsDIZrA0RXfLFSf/M3ydtPLXcJ+8o2i/OKMp11A4
	 ZFhCvalo8MRYt5AMaeZrkVQO3gAynxCkX3dU6jfJl2fgIt3lKja8Lj4LGR99GMBWNB
	 0dA9nNlcY/+qQ==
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
Subject: [RFC PATCH v9 11/29] nsproxy: Expose create_new_namespaces()
Date: Tue,  1 Dec 2026 05:09:43 +0200
Message-ID: <20261201031002.593830-12-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201031002.593830-1-jarkko@kernel.org>
References: <20261201031002.593830-1-jarkko@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 08B4B180004
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: 9t61xghyypk1ohojsndr5xdcpuq5msxu
X-HE-Tag: 1796094673-750972
X-HE-Meta: U2FsdGVkX18tlJZi95Noou4m+el3Rm/JRJFwxnjNjoycESJsmQa/w4gQd4i++FvseHvBaJ/gxsSkC8LLBcwKjWup9p1pC0dLCU3dKbwDUT7pJTYM0/t3XALyTSBI4vqkYirmeRgX8ahBwwC5H6+HJxvhTDyAXLNr+SvOvBFKNZ4V8LIEMzGRnmIB2+CqDoG51ic2LmgooItDFuFYbmL5fEkAQcCFMmVKFfgx0fQSFozGOqGz6g8qiRZJK9xDDt08mdAf68gydoyDu3lhOn2txbieUDRniQuDSa2EHh62qFgxQLh9qbNj23rJCUiV5hFFaavnoiVDwrmoFeo3ELKFQpbTCr+E1WYT26rDuBSfZ2vKPBENuuxQNGhYQbLfVhsM/4UwPKfVyCeMWjpF4B9+MJeQ0qIp/P1oDD6LhkSFUwSuUwKktswMwrrlkzIa9lDwMbErjWO/2XAp6WSY3t5ZmaBKXJ87+JE3G3hch57YJNDoIgcdspnSl5HVDZPhoaHcnGUXK2y3/PGwBKhyAgyctR+var8C8ilVKiI83TU+obfeNCRxxfBB6u2EqMj8nM3i33DnM91C18O3gd0pK/zeqwOE+/2Rspv+BfMGIOqJBbM6l0TOLFJCbX3OAVEYbWprG3SB1MdqkIPL955SefY/8M0L5uCR2fpMG+gdeXGwUBNNYCDHaljAKv6yNY0rKssBRL3sboRZj3JNijLxjOq3I5w/BO7nu2QlRWWEG+s4gM+VFe7/6CfeQFrGFH6DWaxYodrqEp2c4JNa8qjQg67EWvOME5AyMtPSV4NqBW+9q9TmzfJHMMb247epyU2KVG2ApRLuz/XjMxh0MbgGd0s/dd/eoscIuR/y4uDm+uuhByJ33jyFojozgdMHwSYvpWtXP2ZEo1MaGplu59PqcF3O2Vs58daLzLNr+CbAdZP2tmmr4lS2A3fEwbDWF82CAJoYh6loT8gYe9wOJY8lFdX
 cH8ZeZ6p
 N94VBsPHbaamk94qb9vO/5VCLyn0zxlPdjzpf4U85tqdKPi+Ef4Uja9sdikpr/Ard08qlWi+LdNVfyTw3sM15HI9E3PC1gbG0HnuKq3/eVPP7tNeMbZaQhRWmFs18fVQhmd2iWScxqiBZwN9y4L+sFmrEfHXaJYtxaaGVHFE0EyQxDBRA9sCDax3rXd7ASxEECMcvERPvkn1iP+WrbkbdINrYthXdRyMBmXexZZe8kK5fvKJDR+z4MMCA4xcaNkpNyWdw258R6TTSgvnJZxVM4luWsILLFKP7Mc4+wjUirvwOZw9fgj73lCffSRBb9Csy4oIrVa+aNYIwMSTfxcvIISjK1ziQ04xhU/NH2hALr40nhIc2mTlGfQ/odPuGbq+iZlVOR8Wt0xnzh/jk7x1IBUSUOXw+rL/wIbHRNB8DEUOHWcDkmhA8BtK/dARbzcpIpU/e7aGKtTbvkyQDv0NVnnCCWA2qfsdIFFnislWQ5TD0IRYL/8ARAmmvUyCE9nyi7O7GpEKRUgQdFrgtTzM0bCGg56+GNZsYOnWZQj9+rW0rkA0s4T/kGmJBHQ==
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

Expose create_new_namespaces() in <linux/nsproxy.h> so nsexec_open()
can allocate a detached namespace set from current.

Co-developed-by: David Howells <dhowells@redhat.com>
Signed-off-by: David Howells <dhowells@redhat.com>
Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 include/linux/nsproxy.h | 4 ++++
 kernel/nsproxy.c        | 6 +++---
 2 files changed, 7 insertions(+), 3 deletions(-)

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
index 2dcf105e8ee2..3c4161515c3c 100644
--- a/kernel/nsproxy.c
+++ b/kernel/nsproxy.c
@@ -85,9 +85,9 @@ void deactivate_nsproxy(struct nsproxy *ns)
  * Return the newly created nsproxy.  Do not attach this to the task,
  * leave it to the caller to do proper locking and attach it to task.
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


