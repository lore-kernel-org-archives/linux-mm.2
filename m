Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9BC2B60A2618
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 03:28:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ogrMWO48
Received: by kanga.kvack.org (Postfix)
	id 881FA6B05C7; Fri,  4 Dec 2026 22:27:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 84AA86B05CB; Fri,  4 Dec 2026 22:27:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 625786B05C7; Fri,  4 Dec 2026 22:27:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 15E4B6B05C7
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 22:27:32 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 5578F1C3B17
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 03:27:31 +0000 (UTC)
X-FDA: 85508494302.16.B58CAE2
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf17.hostedemail.com (Postfix) with ESMTP id A1C7A40007
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 03:27:29 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ogrMWO48;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf17.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796441249;
	b=eCamraIgpblFxowD9IQzea7PqI0XQtJ+k82To/QwASoJKz4bxN0RvRowedXlfFTZqaU1UK
	c5CBYsR2X9Ygd7rQ4FSrTO7B08tWiPHLqxWs5sn3DzLI4dByVNToOHjbgygByX/BfNJaEA
	Hd0tSYmrnu1/AZZp8NufoM5g1L68cSQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796441249;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=+ss1/DWbAJodKqfeeF1N8miwHGXM5BQntqHpWL4pIlo=;
	b=Kry9PLuWZFZq+S1m5Ll7vNcZh2bKbWh1InU0ZKAzyPX+GDlEF91YQXJIt46g85tLvfBNtX
	ockjDKN//DCU2pHR+pVfYgXSjIoEGD3AbQbAjarMmfanGAOods9jbBKExiLq/NRu0084PA
	qOrdqMKmxzz970mLvifPbWzj+zM8jC4=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ogrMWO48;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf17.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with UTF8SMTP id EEDE643AAA;
	Sat,  5 Dec 2026 03:27:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 28BF21F00A21;
	Sat,  5 Dec 2026 03:27:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796441248;
	bh=+ss1/DWbAJodKqfeeF1N8miwHGXM5BQntqHpWL4pIlo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ogrMWO4829+sh1BNIEGLYUQ3NNaufUNpq42W7JM3JvzNkeecSvjT8pUqgb7Hhi0Ui
	 3NyZR5eNH/iByrrcf3d+oFb13q5hqNK0t30d4Lq/X8jS31txj7vcS6AydfCWqNwW82
	 sPS4k8YvRuM7KxAaPMKZHegPbZgeNsgyZPskhW1owzfp+7uOWoMPHzmGcfW1hN7SEg
	 ga72cMG3YaxiqWpilAJr2Pq3yq01CjvgjwJjWKaQFevxv0Q/Y1jHauDWVuYUskmnZR
	 mRwlIExW3oLMiiXn/lvZKmyUkt4Syp5z+5zliK13684y/PQ5kJCy7k9J6cPdhsZ6DZ
	 LkUWXeDlwCzJg==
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
Subject: [RFC PATCH v10 10/28] nsproxy: Expose create_new_namespaces()
Date: Sat,  5 Dec 2026 05:26:15 +0200
Message-ID: <20261205032633.1702772-11-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261205032633.1702772-1-jarkko@kernel.org>
References: <20261205032633.1702772-1-jarkko@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: i3moj7h1es8xdfdts4rosn8zcfs4yqai
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: A1C7A40007
X-Rspamd-Server: rspam07
X-HE-Tag: 1796441249-188854
X-HE-Meta: U2FsdGVkX18pxMfTOF0Ss6m3qSxI1m9QVWYrx96xWcRrgWzrIZzP4Tqv7nm1qotqh5KqL1MHD5jILtG7k6nvw9nNuQCSqWJ6lIdsIe+bE5ceBgXVDXtiK6uQZjYmig4CG9F1MnL70c2TRLAsPSSRQFxzBkqfHsySmnhNQwZb9H9qumUSLSdaMZKuc5K0vkVEc3oUpuP5rIxMUsblxwl2Vn2g5HOpf5UciGc4lTYsGUvEBKTyT3N4YlMlXmVBO1DyV8FTfvnLp6MH1OXvuX3yTz6qrimwychRdHqcAgsPj9rfM2q+kW34ijwLPW7fy9WlyhSFfdjGZWil430UU5/TzjpefS9w7kIhMUEc9GyF3lP3xDkW53OMzU/zgQ0ZHGpQHrQm9vhmktECb4rqa6qJjSgsFaoqzQPCJINWS+lw7++C0Va2UTnUQoutYxBjsNiNCeZWxBlFzBHu0MR56k8PJ33Lfhc43cEFFpfm1V/6LPy5FIUx6JcWPY+fI5UMaZlGAZTW8A3RJRh5wYZTxes96USo780Wffi7Bn+SysYN79kM5Gm0uXKO940YIabr8XVmSJ2+AuCMKIbT1nyBrIUrd2q5a6Z+ta2/zIb9xF40n7Ja1GAttXGUxZXAeTOglZg6kJOjIxu4CjhiqQhCdWvvVlWlBJHfgir/Ki58fYGuRmE2RajklFdb7KNo8QeZoV+qhIG/KwWDd6R0rXRlQ0ptkzLclc8WuzIwBGYfO2wbNm0E87kuVPB/UiR9pNj9Dt0Y8EUSOROsnwwpxrtF7wAvleuAOSyLxfi+BhRsQXFVse5uAglVTN4v76BlSudHANBLWrbjAm6Qoqaa6+ZXKwoCxpAraqEonD0ippb1ivT7BvJtZxDp6ZnyoHq48nOxrE4Pn5+O+YFtN7ko53JIBl0N0I7V60vp7cdUolox4RM/OrKlTRJqj+gxz1CtoKZdnpHqbWfsXTWM3wnb7Syrezg
 nHVQV2oP
 2Jx6vPvPMZ4Sa2tULX46bAoH+6Fwmqft1gyQ9n7ChdH+t0nq5+7RFz2YaUZJKDczXwRBPUHTTqHsU5H7+xlpQVxYqZmOAzOo8t1JFlKnbi+fwdghvQBMhPuDZRqUoEsOXTW9pA29s5UVNhMrI4FgIq0JAyKJ9guartf9qRXRdHjtkfz7iiknunISyjeVhKbqQylpxJbJeaAZYOvJhMuacettvNjbljj9muHNEpy/1JEzlsf44ZsOZOjSlaVt1hkZk8a8HsLD40KWpMzN/9EUl2B8PhTeR42AsdE9bOpybeRAifozcwKKXn0yusAdYXyLT503rxStDQYq/UIBilWkVR7Q33Z1LUdWiR9Ipi2S1mW1V3RZU0TGWMkM8+vDGMYvA3HDQxpMfhLOyIxkDL+81WJikWoDQjuph5c7abHRTEU0qu3neGQrJN4PTr9pAf/CEkWThil22MN2996N1ttLAB/RXHLUjGrVtJa1MnJwX/xwgEsYVrbYS/uriTIb5qcVAHJ4Ef+eX6UEQ4nCqf+/aUdkH2wVFsAQKXBBoeuJV9wd7yBqr1YNHAeGV5A==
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


