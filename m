Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4D2F4606B5A9
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 04:42:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lR42ijoz
Received: by kanga.kvack.org (Postfix)
	id A9EFF6B05BC; Sun,  6 Dec 2026 23:41:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A28476B05BD; Sun,  6 Dec 2026 23:41:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8EF7F6B05BE; Sun,  6 Dec 2026 23:41:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 5CE026B05BC
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 23:41:39 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id D4013A7EE9
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 04:41:38 +0000 (UTC)
X-FDA: 85515938676.09.873E33A
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf25.hostedemail.com (Postfix) with ESMTP id 3CD44A000A
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 04:41:37 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=lR42ijoz;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf25.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796618497;
	b=MMfbt12AaDvDzNLEBQI3kKw7VM0Z1dg0ZaNJtlGvrZOnMNyGYS6HNP2SqpmxVo/hVuCN++
	zCctJHwLf/0g+WwaBMonDNLVR1WUVh+NfCzzpICwpxLnRnukcTcQq9Ikt7OPvUTeU9E7q1
	Y1H5qfuHjo4M/m+w3YqarBDBmFEvQb0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796618497;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=+ss1/DWbAJodKqfeeF1N8miwHGXM5BQntqHpWL4pIlo=;
	b=Xp6TIEcazAiDMhLdkNC6V1GpK6wmj9awYE6If/n2gMYGF8p+8WlBXPCsk1BxnQ1mUFSWfH
	Cxwbe4p8DJ2BhzFf9S/b5L1DXMk6FmF+0eEiNOKkg2T8JTp64SRLAfz/2tWXOIbDKN1at5
	kq66Qst5foD4ru52KtKQqJB8hpe/nI0=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=lR42ijoz;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf25.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with UTF8SMTP id 86F9D438A6;
	Mon,  7 Dec 2026 04:41:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id A58121F00A21;
	Mon,  7 Dec 2026 04:41:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796618496;
	bh=+ss1/DWbAJodKqfeeF1N8miwHGXM5BQntqHpWL4pIlo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lR42ijoz6e7NNg/fCc1fl/VxprO/p45VwITtLY8dF0tXJ4GS8kGMrqOFbYRe0OYR6
	 EVPPb0187880Npbftq6L+tw5BLmjf/4zKuE8q0hGpjM1z6S1U5NFOxpAszc/6QNIKz
	 9lzSzVsbq7o1qeb/68ZNuTcCwhNPw0+ik4rCpJoryt/fHRyGFda0AjJdkT9wUr77U4
	 nW2MURr0WLfHIWCuQrPMWL6NRb0Ml+ppLxlA4LIbCTdmmJUtwqdYzWT90VRtXCvrA9
	 EwS1N8SbTi2FH564/kvOnmFjLV32i0fh+UgCiRe3ZuzltjEh/bQzykk91djYUGSf03
	 6sFqI0wjvicKA==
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
Subject: [RFC PATCH v11 10/29] nsproxy: Expose create_new_namespaces()
Date: Mon,  7 Dec 2026 06:40:23 +0200
Message-ID: <20261207044042.3902629-11-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261207044042.3902629-1-jarkko@kernel.org>
References: <20261207044042.3902629-1-jarkko@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 3CD44A000A
X-Stat-Signature: cb3niqsk6ruprux98bwf58m5ji843nd1
X-Rspam-User:
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796618497-8248
X-HE-Meta: U2FsdGVkX19hr+1mEwpmA3XQBpbw0u74z0H4IY/WJFo1xB1ynNBkokKxmukXj8HuQP31EYoAmqwu3k9IZr0wexLhImTA3hr459610UmHmm4CkJl5AaMningyO4d/PhLCeJGZbcz6M5Cda7KWkA1peUtTDR8mbw2SmdzrShqQfzLkvafG1Pe6JorUjCwPX3/J7JEesa5yLqkpIgefXUCjvgwiSptbqwsT+DuHZ7KvzxRrkGWrV2T/9VteLziGbTDv8f8jHghEHig7iSTfD0wVPD45HuZjkSkHLHiHD+8y/BGbQcV/52YTosyNNQ/lgT9D2V4zDxpnz22e7wI9ksvqPZzm7COzMpfr52j+F1l8VeFZrqsWDTFFSYn0RGOWzqsBiwZCwGVPYo9HnjL65tKTD07r8twoDEjMb00Ww1EG70XCt+G61toAIVE+eUs5DTVj/dgupZyWAiybRH7e9K/JTQkl+bZTMsWE4CHytYD6Des5NrY6elF7rTLuf45QIG59ltAx9STGhBsPdgBjrLvLm/6AGp5PW5wWzPoxeDBjc3BHCHWg1e/+YpOZnU1u6KsTJZ9+CQXOXmszJYxI4bL0hRF/nGEx6BiVlZzYqfngfIi+j2mhogISTBky+9ZbiqcHWlnra5Mgcee2SgA83NuPQVWHnf0Fdl2RtOyklvurh/0QGXnbj3I1ZnPYxGdIVe3Lnu+z9SgV1WrQ2kBxrWxK8hy5qTHRghG4/9dwTx/CTw9PJVjlmBj8eDg/XuuypACccA6IJJUODqDjpmJDGl+L4jtkTVxvld06NRLeQirl/dg7T0ivJMjhUWsDs9FQNrOcojHYcUdH2xXwCHFdyfrU5XkN9KnqGp/dkqxTgo53tSxcx+Yfa5vgrR/lAmEjk5i15I4e3w1JWEGCrd6Vwze9z64o3TrXHtHN17+ybqRMdionJ36hGoBCMRmdfvTMnWZHxjJhrYr4cFgfUkg2CRa
 XOi9tn6R
 GL1IqVUd9iZAs7o2HwO9Ig3YCTXoIwyYWGHfp2OfPckItBtpTnFg5MaIdQne2UH5JS9rnAxOCitUAsvFY1vIwnQfaw/W49tNBAErC1hwQbPr0Yq/oXmIyZBQdfguN3s6jCbCyixuiVsHlwYsfCC11v0M27nHadIrHz7nKOkgpyoWvzSn3masFk9TxPHVXbyV5SVzgd1UJG6LIh0dB9rX4NlLGe4qdCqQbbE79zc5jJU5OdKZMM0xO30EFrZn0f+hyrFDi/xAKhDtrirYCQ1pmaYNLMpZG6fWPQfa+HJ5UBgn7XyLD1aawHyV1HFQwbOFXYayBRl9CV5/N0XgopJ27+gj7gAZPgMv0YtsWkywKDUBx1+MiIPO/Q6bqKIsAJNn9Ao886MJh3iuHHS0zI8ciE8frWGRce9sn+GPzfmDX8w2P/CHxniSR5dXMm0P6tgrkgeIZyWHTofN28Cui5eBb3M9oyNzuuH2ObNid83jE0H0FMqge2n2V0EOasi8JA3FEViVA/1StSmfKFd6d7z2ov5c1cW9LHmMw0TrMOz9pZtknbo43gN2PCAdsteRWKYf2lu0J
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


