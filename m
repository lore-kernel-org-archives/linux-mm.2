Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 66A0E606A690
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 14:46:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kpCGzDgb
Received: by kanga.kvack.org (Postfix)
	id 4EC5F6B05D3; Tue,  8 Dec 2026 09:46:05 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4C4966B05D5; Tue,  8 Dec 2026 09:46:05 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 27A6B6B05D4; Tue,  8 Dec 2026 09:46:05 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id ABB6E6B05D2
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 09:46:04 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 278421607F4
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:46:04 +0000 (UTC)
X-FDA: 85521090648.07.33E5E17
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf14.hostedemail.com (Postfix) with ESMTP id 791BC100010
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:46:02 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=kpCGzDgb;
	spf=pass (imf14.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796741162;
	b=hOXz8WF4fx2dgl+JK5YV2d0EsolNmdr+eqy0U/28zazJIYLCHqHjBFORAc5p51BqkKVWPV
	GjnstrHIkaQ9RZcT8cru2pr1tbfIt5m0JCZo3DVh7h15p2OYrp85U2D13i8bCNFrQ80UrY
	idZt7j7SWdqk0W8qpiVzZCrXNg5hUyg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796741162;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=RdDpP/QBlZAeFABbKrhQuZ3wrsbvuziA9KJn2mXknLw=;
	b=rXC7BAfPGJjvb+GQSNl6ouf+geSYseIvHvDFRk+r+VyoMOc4GwPGYpGjQ7qP8Mdz2TDs5o
	6W9QNiG5PmGU3xqr3mDM8iU8WASUAjrwIXq2aRaLuz+kCg62NszEV8y70A0Egcs3RKzJEy
	FGZKtQGYegJXrlfDdX+F0bxVoYiVbI0=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=kpCGzDgb;
	spf=pass (imf14.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with UTF8SMTP id C2BA741922;
	Tue,  8 Dec 2026 14:46:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id F094E1F00A10;
	Tue,  8 Dec 2026 14:46:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796741161;
	bh=RdDpP/QBlZAeFABbKrhQuZ3wrsbvuziA9KJn2mXknLw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kpCGzDgb72WIKSwvZzKAo1/w0CijPcaggiZSCJMnIlSUTQpEusimTo6PropvNe/vJ
	 DFfDBszKYkPQ0ktGtDDw+kUszdZYf/mYA+ktY+X4GY4riqi9w0Zub0bb64c/+GcSZj
	 6BATUg62bHy6TJq1eclaWIvNYPuqoBp3aLqCUph1oxLawrjpTJwP0fp85QgStmWXnH
	 HsXEzR8NZT8gB9CKRVG+eqaVU4ComQYPOU2q+YCkPDzqKrJ8Z3zwBl8AoeEbmA92QO
	 XEa/NSaJDCJAaWu0vgpidB+c5FdQpBVM5NG0AAO6JY0wnnUopyHogDWzsw7hcZmy+x
	 9854S0ADVdAWA==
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
Subject: [RFC PATCH v12 13/30] security: Call namespace_free hook without a security blob
Date: Tue,  8 Dec 2026 16:44:43 +0200
Message-ID: <20261208144501.1176622-14-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261208144501.1176622-1-jarkko@kernel.org>
References: <20261208144501.1176622-1-jarkko@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 791BC100010
X-Stat-Signature: kc4i1ua5inhz765pabhqpy8ukw6bpiyb
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796741162-853863
X-HE-Meta: U2FsdGVkX18hdRcnChT635EhFkKq8oPW+iF2XHCwwTaacrLaVKUkV+1wBLYK2JjMz/17Q1ivtwxFp45Q+fkYRTYh7eKo9SSKMoa4vtKLAIIdrLCNOSfw61thmW6GWXPmDNSOkM+QSZToL6sctpJOPRkbBtBKteTFCTn3eVJuXnGSTXjysp7v5893kDrte/aMK9qVn4HWlV3TJyiYCKY0HWGxZkaFWa2KggdwmZtge+zmH6AaRurCWMeFF6mCfZ4P2S4NiUifpf3nBgl1YhscVjvs2WJDiRgrONuXWOLPsetAIoWwMLGwdTP7PDN97EGh5qz7nf2bHqi9KzOJqTRxQLgQHkXgxluGQrJ7Sgid12/JUoZk7Vrct3c/rosmexIcC+hIMvbZSgCud1Tf9WcLZrHgMQAGPjPZ2HoCGtc0SS1Bj6+93oR/Hme3T1JqXhj+1Y/yeKNvEFZD6eGXtfkgJAcEOROz2TpUs5b5b9y12hwbdssKdop7Qcjh/FBhyEpPPKJKrtBZdu/umHj7YpUhEm8ae7YPRH7wXNlQ2HecQ0jHW9IbPDF4p3QlqDc6OP1qonIzgiefcQehorxn0wDraD+Bfx0KEjnbdMyb0FX1+Sgo/1StkzN2nR+E20xIHrLlGl0PLSf02Qnc1ZHjRwE94Ca43s18cJnBYjcWW2/AJdyIBk/uqmwWgTgaFkHNABbuAcISwE7Z0nQv/CVhoktvFeCMLYzKP7qPGQRTcIe5/KjJFhxhDem2lI45A4JDgYuOMGA+258pEpbdrONlqvpg9s08YpZlKLkVoJZ+SWijseFivP0NXlmIHEjPzIYDNC437UTvIemBjONiwItuvk9okyqMbrzxPtnT0V0fjLL0dxc5plReqKUHnJo93o6n4EwO+omjNve0WbEsgYNdg4TQhVLKWRXz9XcB8hROk9qCBORDUtR69io4xY4cmaTND5cqQUkXO4dcwGjg5zG2oA2
 +700dpY/
 FtfK3KQCB5ymZr7gnt60lWPLck6827jfLlWIesguZYqNV6vu+f2oNIJdZUknk7vu7sLJXmy9OjYZbzAfVq2qZm7W6sfWa8nwHZYO/ipHqFnL9L4c3K2ulfrKDjR4sNo0Kf1+sfSHryZ+t59+qwBCs8PHIlk/AHJVDibcudKGHVVEJU4kSmoYKYxvywNckNCJV1efu16R9o4/qZrcGvDtKJ3LROMKjhXS3ypV4/GlrxXhwWInjdxGpqJKbrzMidC9NYXBvUpNdmMwEQ4gJA22FJe/K+VthfbWCzySwRPrH36AwvduKMGk4kmwbBKXCF1OqTLni2c/TkvS9OAGbrUz55NDbwQ4DDxf19Qdzwy6rAdNlim5LuOEF0IoP+DM4W7Efdl3arVw51V+5alocV7UhvV7Ax9VGn/SYa8xJNt46Yz+2zho5JK8ITzFFJlIMCR1Wm63MhXxP/WEgiWo/t7W0crSbM+8G6khxm3cKPG+bujPGPAZfTsli4o0FJhFAysehLdElXWWqew+6uUWe5itT0cYc03DBpiZD6wUlcVCo9ZAX4JPMCFQYb19/E0DDINQJmaND
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

security_namespace_free() returns early when ns->ns_security is NULL,
skipping the namespace_free hook whenever no LSM allocates a namespace
blob. Policies that keep namespace state outside the blob, such as BPF
LSM programs using maps, are then not told when a namespace goes away.

Call the hook unconditionally. kfree() already accepts NULL.

Fixes: f675d2e95569 ("lsm: add LSM blob and hooks for namespaces")
Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 security/security.c | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/security/security.c b/security/security.c
index edef3bb3b939..b7d57ca7197e 100644
--- a/security/security.c
+++ b/security/security.c
@@ -3422,11 +3422,7 @@ int security_namespace_init(struct ns_common *ns)
  */
 void security_namespace_free(struct ns_common *ns)
 {
-	if (!ns->ns_security)
-		return;
-
 	call_void_hook(namespace_free, ns);
-
 	kfree(ns->ns_security);
 	ns->ns_security = NULL;
 }
-- 
2.47.3


