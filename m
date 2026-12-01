Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1C1E2606A571
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 03:13:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VfGPjQIM
Received: by kanga.kvack.org (Postfix)
	id 78D836B05E1; Mon, 30 Nov 2026 22:12:19 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 73DFA6B05E3; Mon, 30 Nov 2026 22:12:19 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5E00D6B05E4; Mon, 30 Nov 2026 22:12:19 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id D73BD6B05E1
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 22:12:18 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 5E7FE1401D7
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 03:12:18 +0000 (UTC)
X-FDA: 85493940756.04.CD82584
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf11.hostedemail.com (Postfix) with ESMTP id B9F6040007
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 03:12:16 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=VfGPjQIM;
	spf=pass (imf11.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796094736;
	b=GClav+BZ8I7aI8N0xWOZ4Yj6Rfup22ECoKY5iNWoxPDlnhYR3y1my4OTfkDIbQMvRWPZdM
	N6ozDB7O0Gv9m/IlT/W6f6dyC0zivu5lTJhl5cC3gOi7uRTGrtV2Z/EkTV5bzwmZAUatXQ
	0ZxpJXBPAscCK165xUzPOh67XUQ7gC8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796094736;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=YQ/PReeHMeYqyXkCSPTmMJeEW6VmwZ3K9bLm0uzN+dM=;
	b=5KLI5CXEh8rho648YYhgt3v9aaLyPbe/cyY3UzLM1ZX5sOKMs34kszZT92Ok3p/GYTRo7y
	yTR8+F16UoySXbBmggRn/irt0F83WbjnsoTdCciV7mOUZZqIT2W4wMY+Ujm0g97iZLMvjd
	QVNsL8IiMZtPOH9BZXWhR9IY3N+cUsk=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=VfGPjQIM;
	spf=pass (imf11.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with UTF8SMTP id 080D444EC1;
	Tue,  1 Dec 2026 03:12:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 337701F0089C;
	Tue,  1 Dec 2026 03:12:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796094735;
	bh=YQ/PReeHMeYqyXkCSPTmMJeEW6VmwZ3K9bLm0uzN+dM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VfGPjQIMHQiGVI6keCkRajfIKtmz8VGrOWPDq5wqQgRuEfZ02xAawMaWOoQDHM+De
	 hFGiLXWdcniJBnc21V8mnlnH/Kt/Fxmq4ne/Nlxzc54feqgAxSC4MOnbvVsutFZz1Y
	 XfEFnsxht63xVPsL7OqvBvMPiKR6TQEKn/YUgN8GfnApxM7M+CEcfdqBZFvP3ldMWy
	 eFTjzW3XBy3h5uQcG0+m5FRs9CFf04qz7rmAk2Zty9cLovbnGKKCvXLs5mXfnIix5F
	 SuqJSDHfJDfYT62qIMENG0w87ZxWJpBIrzNanCQAkWnahNZEJzNyiRPjKEVUBeaSzm
	 YsCdRMjiKqsng==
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
Subject: [RFC PATCH v9 25/29] bpf: Register nsexec LSM hooks
Date: Tue,  1 Dec 2026 05:09:57 +0200
Message-ID: <20261201031002.593830-26-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201031002.593830-1-jarkko@kernel.org>
References: <20261201031002.593830-1-jarkko@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam08
X-Rspamd-Queue-Id: B9F6040007
X-Rspam-User:
X-Stat-Signature: aso9qxciuut8pfijffcnhn3wk95xu5ss
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796094736-477493
X-HE-Meta: U2FsdGVkX1+yD8dGfofqiYzamDGmCcNWKl/aJQW4FYXfTU3MKbiSDolk6XdaL0fLXE1+yEVH0NtFvS6ZEtv6wUMhZXqj5yoZh/BUYLNsZfebte/9sxQOFsIXDNlt3QJEoc14Ul1etJJbI+Jj+Fikcz8jyT5HacU5+diAaFSviHY1XG30N2WHFDIluKNs4BK6DXQNW8nAJkPe8Be6wSReCggjhUgQmwV/60fG5Hzm6DvvZAyG2NSEg8+bsPO7aoqRvZXcXXbLKsL0PqOf0waDQicM+rZ3LpN4oZGKtOo/Nm3E4fH+8fPER2gTD7Bs+E3etvvr9+OFgmKFWjIaBi1u4sGz1Ai48UujLwzlq54tBKWXKq7PGf+dLSdjMdAhJj2bCV9h/FL4xOCMxBpPom+GFNMt0iu2gMDclhha2AelvIR+A3G9O2RYJYVpOFWadr1S3V7o7h4xSadsg1SVvKUk9h8icuEaj7gpkBR+WVozOfYyixWQG/kTvX3+Gvd/9PjjurFqXzyOIIXLq9qid44pnfuhkrdrrX1Hh2I8vlhoh5BrEX5H/nf+ikUHGTcrpunyt/7gTr8r3rI80CbficPaIybKcjqFPtHBPh70AWkMQtJlOeczmM/Okc0Q3VU808ZWnuztttmYUHLbKys1zApzJj6blYzQfp788bR5pAYcz3MhFluCLsCPGtqNIKmiwCzZDhQ4e4aWA36yxA41rnphVnWFinFxtY6yTsIC0JNkfVnAFjebPqLfZBpQjIhgvrdmpZGuVpdqUWXq/H5jzaAa7SrG817L2LJ99JbKv6nNrRVmsJwiJVGDN0LdQJ6mwYfgDeoLAanUk5Ay7jhtruBqmLtei4plvJzIxvZftaczbSadZjCVLRW2kiwFGiEehMpoNyUqJqw+2dgpiIRrW/bB/iOrJg5xAZxD0zAlf8uXCARed3j0kqG5BCgcjVarY5BrhNpbtHyyKtm/bUdyIGR
 Rvm7zDP5
 C2c8Qufair2YKFQLyyE5Cq/rHMzfNSUmcFmuT0Kcjn9js+EDiaaBl3diusdCoVL9zTCZd0ukfQ54LfY9acwcjsGZ7Rmk0xlASnSBptEgH9JmbgiGkuUOSW46yys7c2hxrms2JUSzGU7GVAWpZAsMXYe94vo41dV3VItNr1Ob1c00rWfPMegLc3FOIwt3C/8cxGgcQT49Ll/E4ncqBMD4T/E4lQVqFlhmWVebIslgJSNacsKkphI6xgyg1hkyeGV/qh0awgn5WVgXE46R2yBijjT5vnvlGyYsPX64uIse/CEFLzJdHKqWuZFcXPDDcMGZPgvZJiysXUC7lH9UNhj95J1RQPBzPCFRWwSl3CDnKhi7ANfmzQJZpPQotpPzKbdk3UyRekAaIiByZbuI46AgzilM8x68Cd4oMb30EIgeG3tuqeQ0QyjqyQ5V9Nfto1VPVrJlMSyjLUt/byCSPJGvkI9yxKZ9n82PUWZze1KOiDm+sZN92yFA/f2AtytTVfkABTw0c20lMjq1hOYvrcsd9ZRy/JQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

BPF LSM programs need sleepable and untrusted hook classifications for
the nsexec LSM hooks in order to attach policies to nsexec
allocation, namespace sharing, cloning, signaling, and release.

Register bpf_lsm_nsexec_alloc, bpf_lsm_nsexec_share,
bpf_lsm_nsexec_clone, and bpf_lsm_nsexec_kill in
sleepable_lsm_hooks, and bpf_lsm_nsexec_alloc and
bpf_lsm_nsexec_free in untrusted_lsm_hooks under CONFIG_NSEXEC.

Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 kernel/bpf/bpf_lsm.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/kernel/bpf/bpf_lsm.c b/kernel/bpf/bpf_lsm.c
index ae23511fd811..41a62fb08656 100644
--- a/kernel/bpf/bpf_lsm.c
+++ b/kernel/bpf/bpf_lsm.c
@@ -16,6 +16,7 @@
 #include <linux/btf_ids.h>
 #include <linux/ima.h>
 #include <linux/bpf-cgroup.h>
+#include <linux/nsexec.h>
 
 /* For every LSM hook that allows attachment of BPF programs, declare a nop
  * function where a BPF program can be attached. Notably, we qualify each with
@@ -404,6 +405,12 @@ BTF_ID(func, bpf_lsm_task_setscheduler)
 BTF_ID(func, bpf_lsm_userns_create)
 BTF_ID(func, bpf_lsm_bdev_alloc_security)
 BTF_ID(func, bpf_lsm_bdev_setintegrity)
+#ifdef CONFIG_NSEXEC
+BTF_ID(func, bpf_lsm_nsexec_alloc)
+BTF_ID(func, bpf_lsm_nsexec_share)
+BTF_ID(func, bpf_lsm_nsexec_clone)
+BTF_ID(func, bpf_lsm_nsexec_kill)
+#endif /* CONFIG_NSEXEC */
 BTF_SET_END(sleepable_lsm_hooks)
 
 BTF_SET_START(untrusted_lsm_hooks)
@@ -422,6 +429,10 @@ BTF_ID(func, bpf_lsm_sk_free_security)
 BTF_ID(func, bpf_lsm_task_free)
 BTF_ID(func, bpf_lsm_bdev_alloc_security)
 BTF_ID(func, bpf_lsm_bdev_free_security)
+#ifdef CONFIG_NSEXEC
+BTF_ID(func, bpf_lsm_nsexec_alloc)
+BTF_ID(func, bpf_lsm_nsexec_free)
+#endif /* CONFIG_NSEXEC */
 BTF_SET_END(untrusted_lsm_hooks)
 
 bool bpf_lsm_is_sleepable_hook(u32 btf_id)
-- 
2.47.3


