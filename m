Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E72B6606A32D
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 03:30:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nXSUU0M+
Received: by kanga.kvack.org (Postfix)
	id BF7406B05DD; Fri,  4 Dec 2026 22:28:29 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BCEDE6B05DE; Fri,  4 Dec 2026 22:28:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id ABE356B05DF; Fri,  4 Dec 2026 22:28:29 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 76ED46B05DD
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 22:28:29 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id BC8281A057C
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 03:28:25 +0000 (UTC)
X-FDA: 85508496570.11.A0C41D1
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf29.hostedemail.com (Postfix) with ESMTP id 0C159120005
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 03:28:23 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=nXSUU0M+;
	spf=pass (imf29.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796441304;
	b=ZDMEmGADnQIdC6p4Xo2uZKlc/oxz2cXqgDJl8rxMawxazqv+E6rQozk+jeUVPpmrqUnB9j
	BaQ9ZOSPXmcVVZkGZJVwcjonTaanxBCmzP9R0420gQt+znZF6tgcj1p+aAnF1J7hzQYZuQ
	HaBxQeMYygqHXkVI0Tt7OQTI1kAoMrE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796441304;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=+V6NMWxc0Hfo1mLlg/ql1+ZNVT1cQJYCnKXGuNsyi0I=;
	b=LXFE2+xuoMIX1JJpPCsC3HfKjeeOjgi5VAfqCFLnVnJotBzAjC8G5zQsW/lvVZGYRbxkIz
	59UpSJhdpdX1JaOhu6CNumQrQMfM/wVt4drKRKNZ7GTZbM00ffoVdigLYTV+a4pI6F81C7
	liDCxcVDh5JaFGj6ybfMPbJNu7EcuRc=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=nXSUU0M+;
	spf=pass (imf29.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with UTF8SMTP id 61C3E45150;
	Sat,  5 Dec 2026 03:28:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 864F81F00A07;
	Sat,  5 Dec 2026 03:28:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796441303;
	bh=+V6NMWxc0Hfo1mLlg/ql1+ZNVT1cQJYCnKXGuNsyi0I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nXSUU0M+OY4jzN3ZzT/1oyMWMFmYIPTe77j9Q5IOnbxI6TNo9IB+FdATdQS8Tq/Sc
	 eZV5cyJIi+I/nLgca67NvG8ZRZXDtwJV+edMYJOCztsZs5dOMsW61ivgHRNbdPuZ57
	 AQyFu83Zl/xntx9Qbd0jEQQTmiSm0PlW6SAdnGv8iVdTbJ+4wlYGXi6kyTGutD943K
	 p9gLAuHlhf2FOjm8lspcpbndKGh9QV/WbHfTXrghBYLzl3r5wy1WvrLX3Fu8I0vWCd
	 ppTjabOdYFxMVT8xAES2kw/E8YCi5eI69qOqpMmCIJh4wKBuVdWBsLf7fZfAyCRib9
	 GhG4QX4YNUvuw==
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
Subject: [RFC PATCH v10 24/28] bpf: Register run LSM hooks
Date: Sat,  5 Dec 2026 05:26:29 +0200
Message-ID: <20261205032633.1702772-25-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261205032633.1702772-1-jarkko@kernel.org>
References: <20261205032633.1702772-1-jarkko@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: 0C159120005
X-Rspamd-Server: rspam03
X-Stat-Signature: 795tj3agbcyck4rdibszxgxak9t6kbau
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796441303-560384
X-HE-Meta: U2FsdGVkX19Esa88jOK3ZeneJilyPlUuL/h8JQxALmW0q/6+Vf18UymxSpJpz8E1CmRGub8HzV+4jPZz6eNHu9o+1AXaOd/Ih6WULTtmnMdXzz1/bLZpMLRFauT/+MQLp1w6dgBStSWEb++ax/dyBJWIXk90DqteePbYlMzYaFmKgBPdjYqLpOviInEkOkvufG+pV4nNvFvfaexYjQU05dNl4bc6hpUWE133yHphbN5ZKMZqnk9XFuqUEbNPYjT07aqtfpe6L15NgK2g5mniggLy4qNXqHUNRWIfogrdF5+RbXx7I0xvsVP/KrtK+274Y5iT7o5hgCz1hJap1VPSv/FziYetzzx+/yKSjx9GYNvIavGEkl0rfTWFVObIVrKE8vxsMtlsvXHDWzTXa9Ihbq5tyJ1sasL/HHkod2HU7NyO/k0Xd1ubeGGYdJZzBG5ZAFq1cMCJuiYSNvZf4si7lEAgLPtmEumuS5t6OhHMGVXrNRuTyAf0fhyNMD9s6x+PJk3BNYz+V7WU6KfNBwe6UteB3+z1yjuT10jGdx+ja07WDGauPEsmj0glzSccU2Id/YjdLmdBYZKcddQtlHxJt/LeN4AQ/9joMxJZdrMXyqRrc53jnR2I2KU1W5ed+7zF/1gp99ZuyRNz0Rz4mx/TucPS9eXjRS6ouAynq3ard1BXKmc5f+/B84JteGwjM+2g+nrhNKZOICsGXEqqO2q0Swm1xPGVaTZ9jwZ1u3DGDUtZedZ9iL04J6mqn6C/me0QCavT5+PwTcBx4VH9Tu0/+DJOnpZYbdGOE4zwX4KNMyKO5gFK+l0JpF4W9wD5mJ3lNnSB4vTCwxd+gDfAPgMunlJh48utnDdFQT7V8WJhsGLAgSHi5Ma18uViyLViSpuZfX5zUzvKr64z7bn6wug26n5aUfPunCKtYSHuricZz2hYqz4aMH+K47nvJti68fONXKhM2ZP0vxIzIsIHM5k
 5qExHbjB
 nHGp2we163f01yjMhW8n4WZxDOqLmDvYElqWC+qRAxyagfLyq0cl1y44X0jjZPOCL6n26tf+pWwCy4BJJEmBwbJPvAsNOrZHF4ZAzRmca5xmUL8hrgD2t/R5QANtm/0I2VJFmHYndJOzJn3jeS40Co1ENekoWoD2T4j0aAZqMLvsr58WF0j9WD1VeocE/wUfDzJgPBLpy8zKavUej+B0nYSzL88mJ6DjLa4S1HJNH2JRcwurULV7CHOhFFM2b08v/m58vCUKQ8LXIEiecDzCzMxLLLLrX6cCu3LHWC6SpZxkBLjQXAp8z9/DeuBLGuttkiiW7hHbrOK9o4aLDBxrzRIuBo8aDaGBYuCW4QoVsUqKY9Ib0Hv69E4UurvyzzxqGGr0I9TNMm5/KC1tyvoGXxsFm7MBkE+sm21KOAmR0G1V4uXOgYA4n/Ej8jGIGr1SC4soothckOL4TokMgdHQGSchbGwaXYAlLd/QgcZbJ0GFz6GMAGIpmj+KFwH+eMvO8HaUEweQlmQCx0WbgUt8knPv09w==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

BPF LSM programs need sleepable and untrusted hook classifications for
the run LSM hooks in order to attach policies to run
allocation, namespace sharing, cloning, signaling, and release.

Register bpf_lsm_runfd_alloc, bpf_lsm_runfd_share,
bpf_lsm_runfd_clone, and bpf_lsm_runfd_kill in
sleepable_lsm_hooks, and bpf_lsm_runfd_alloc and
bpf_lsm_runfd_free in untrusted_lsm_hooks under CONFIG_RUNFD.

Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 kernel/bpf/bpf_lsm.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/kernel/bpf/bpf_lsm.c b/kernel/bpf/bpf_lsm.c
index ae23511fd811..f41cebc1af4a 100644
--- a/kernel/bpf/bpf_lsm.c
+++ b/kernel/bpf/bpf_lsm.c
@@ -16,6 +16,7 @@
 #include <linux/btf_ids.h>
 #include <linux/ima.h>
 #include <linux/bpf-cgroup.h>
+#include <linux/runfd.h>
 
 /* For every LSM hook that allows attachment of BPF programs, declare a nop
  * function where a BPF program can be attached. Notably, we qualify each with
@@ -404,6 +405,12 @@ BTF_ID(func, bpf_lsm_task_setscheduler)
 BTF_ID(func, bpf_lsm_userns_create)
 BTF_ID(func, bpf_lsm_bdev_alloc_security)
 BTF_ID(func, bpf_lsm_bdev_setintegrity)
+#ifdef CONFIG_RUNFD
+BTF_ID(func, bpf_lsm_runfd_alloc)
+BTF_ID(func, bpf_lsm_runfd_share)
+BTF_ID(func, bpf_lsm_runfd_clone)
+BTF_ID(func, bpf_lsm_runfd_kill)
+#endif /* CONFIG_RUNFD */
 BTF_SET_END(sleepable_lsm_hooks)
 
 BTF_SET_START(untrusted_lsm_hooks)
@@ -422,6 +429,10 @@ BTF_ID(func, bpf_lsm_sk_free_security)
 BTF_ID(func, bpf_lsm_task_free)
 BTF_ID(func, bpf_lsm_bdev_alloc_security)
 BTF_ID(func, bpf_lsm_bdev_free_security)
+#ifdef CONFIG_RUNFD
+BTF_ID(func, bpf_lsm_runfd_alloc)
+BTF_ID(func, bpf_lsm_runfd_free)
+#endif /* CONFIG_RUNFD */
 BTF_SET_END(untrusted_lsm_hooks)
 
 bool bpf_lsm_is_sleepable_hook(u32 btf_id)
-- 
2.47.3


