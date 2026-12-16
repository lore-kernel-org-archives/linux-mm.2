Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2FACC606A31D
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 21:22:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=NsS7d9p6
Received: by kanga.kvack.org (Postfix)
	id A80CB6B05C3; Wed, 16 Dec 2026 16:22:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A58B06B05C4; Wed, 16 Dec 2026 16:22:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 947C86B05C5; Wed, 16 Dec 2026 16:22:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 6DF976B05C3
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 16:22:06 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id EBEDF1A05B9
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 21:22:05 +0000 (UTC)
X-FDA: 85551119010.18.76383EE
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	by imf05.hostedemail.com (Postfix) with ESMTP id 305B4100012
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 21:22:04 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=igalia.com header.s=20170329 header.b=NsS7d9p6;
	dmarc=pass (policy=none) header.from=igalia.com;
	spf=pass (imf05.hostedemail.com: domain of andrealmeid@igalia.com designates 213.97.179.56 as permitted sender) smtp.mailfrom=andrealmeid@igalia.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797456124;
	b=dbrUHKfunL1YK9JIOJr7eG2+eoziW/DDAJQH3NsXLjZpDoNojOjv2mCDuQJPKwWwbjJAqU
	majneWT+BpTW198BHABX4WOyjsk8k5QQ8ajAX0X9WBV13cljgBM6AWTWo7KX+AaX9CrWRs
	E8YNKahrro49P5B10QSrhKm0XlbBGkg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797456124;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=USaRpFrZQ0+bNtg711RSPqOPeZYRXzl4jb710Kq/K5s=;
	b=nFeVqYNR/WXL+FV0qQM4ZGq58FDqz0VaRfN4Eus1QgJKYjKZvs6axE6Wu1OCSLK1jzqCQZ
	dhCqTJsN2bIFU1WUqQllF1gtn9sfXvD+zj4j40WkUcp7vbpwYLayO0R/E8MAdZJXE8GtAs
	szNiM4kfEfyhVOVENUYNX0TzxeVRcVY=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=igalia.com header.s=20170329 header.b=NsS7d9p6;
	dmarc=pass (policy=none) header.from=igalia.com;
	spf=pass (imf05.hostedemail.com: domain of andrealmeid@igalia.com designates 213.97.179.56 as permitted sender) smtp.mailfrom=andrealmeid@igalia.com
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Cc:To:Message-Id:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Subject:Date:From:From:Reply-To;
	bh=USaRpFrZQ0+bNtg711RSPqOPeZYRXzl4jb710Kq/K5s=; t=1797456123; x=2112816123; 
	b=NsS7d9p6NW6wU9bGTzf6opa45q/bjkH8rXl+RTBe1BNwoCIh8H8xDksZAhXFVooqshXlPBOPpI8
	JyNYE7qd0n34qq4NnrWooMUcJThrHCWc/io9nxJS3r3rztgGZuI8QajDIT8Ss2rGFxeiMYiCn3VUr
	0fFmwm0KjMtgzABLv0NpCyYAOskFvbEHpSEZZhlyPoEj0/ZLt7wV4PcUYTtmPrw20FofBd0hBPh++
	lxBwKsFR23qXMegsFmWZWMmeH1YlOlamICK7QOlzbtjnjgiltMwHQM8lWlz/JgS72DdFJC/TSGiVd
	mKmwj2shTC2vX7ffVHmW6oX6AnEPHOOuqM1A==;
Received: from [191.19.134.178] (helo=[192.168.15.100])
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
	(envelope-from <andrealmeid@igalia.com>)
	id 1xdwRl-000000071VG-2GVJ;
	Wed, 16 Dec 2026 22:22:01 +0100
From: =?utf-8?q?Andr=C3=A9_Almeida?= <andrealmeid@igalia.com>
Date: Wed, 16 Dec 2026 18:21:18 -0300
Subject: [PATCH v10 9/9] selftests: bpf: Adapt test for new command name
 length
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261216-tonyk-long_name-v10-9-84c6c6e7172c@igalia.com>
References: <20261216-tonyk-long_name-v10-0-84c6c6e7172c@igalia.com>
In-Reply-To: <20261216-tonyk-long_name-v10-0-84c6c6e7172c@igalia.com>
To: Peter Zijlstra <peterz@infradead.org>, 
 Juri Lelli <juri.lelli@redhat.com>, 
 Vincent Guittot <vincent.guittot@linaro.org>, 
 Steven Rostedt <rostedt@goodmis.org>, 
 Christian Brauner <brauner@kernel.org>, Kees Cook <kees@kernel.org>, 
 Shuah Khan <shuah@kernel.org>, willy@infradead.org, 
 mathieu.desnoyers@efficios.com, David Laight <david.laight.linux@gmail.com>, 
 Linus Torvalds <torvalds@linux-foundation.org>, akpm@linux-foundation.org, 
 Yafang Shao <laoar.shao@gmail.com>, andrii.nakryiko@gmail.com, 
 arnaldo.melo@gmail.com, Petr Mladek <pmladek@suse.com>
Cc: linux-kernel@vger.kernel.org, kernel-dev@igalia.com, linux-mm@kvack.org, 
 linux-api@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Almeida?= <andrealmeid@igalia.com>
X-Mailer: b4 0.15.2
X-Stat-Signature: w156d5sg3aad5tkhw1w3e8g3nob6nfzw
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 305B4100012
X-HE-Tag: 1797456124-91285
X-HE-Meta: U2FsdGVkX19IJ6PoHU8OcgarrLOYD8g0NISa4sT3uI7YTJbhWawXOsbj6NpREbu7ZeGdfvLam01JCTnbT4olvxT1/o60O6cgguVCQuY+Wlel9ih6/JJCsP+NSwvzXYihrpDlA/4kXc+qrDEsMPBLZnaFaRqWk51OTWNVOx3fxi1xhh0iBcPYnxh8r7MT6TmnWPxpdJXc99VXLuejRgYiPD+znKzx6NpgT6T2HRRBvWYtvkqULkUNuKIJXJJ38ITTdGu7BE0UFCLtlpC2iG4ZHbG3iMJGjNvhr0tvlu9CAZpIIHNALAFUK8wXsFXmc9tp7BtZABi0i/yQpQQc7wDhIsWFhXJTN6C14MNCmGzrOJp35w920HFGuBEzkogo5gppqziofUBsZs3KWLgRUDKyRcC9MDH/rDd7jPOYn5cGGbND0mkV3Dtew+4GKkquODlLAXDeb+4WVy3nJ5QyNyAuireUxDHA5L558myP4m7PUs5VL0IAvcjrGkFkvn3AXkdJYVEwA5Io/n0W9r3Hdv6uYlacs5k8Eojg4GyYynG6ga0nh26m8mU5r/Dac2c8EARhaw84y49Tq4POYDHahVysorU7zEtSd+sXTiIWOupsgenTsawfPU5SrnK2Xrb73zgNddb4QDW8UkbY9qYyEQl7LdrYMDLXzrRo8xrQxEOaGImA/hzRVSyQflnk23LCnm40w8IpUqt71NamhGmuiikDWEfOcLkcSpHNG1q/b3SyEs84uHRLcJ6pD84Pv0XoXvRFI4RBZKYfPIGmKRfN9WES0XJMrwRVhE0/Fb4dJy8motu8AY2sbIB5K1XG5FpOUw+TcXfZPnRjz20MycXTpwDRPBoXi4HcKWs48ouXmYe56Srub32inlX9dKPxOnYl2QwLQysIrNoTgvSIWDZwi61PD/Zb2ARaPv1wtZ9vKLjiPuQlbYLoKaxNUNT/4l7zdyd5FokxLIDUKtwMnSKmtg+
 3T/Igum9
 Vh1s2vsJcZjcQR0ky+BmKurWAl1GbyPREEMaLQQ/o2/bPKQN86+OSSU2ymO5Mp90i7wEXH7Ew7YhFK+lMAet0xtm/LrECBuys2MX8agybi6iWCChEQJxjcNvkUXheuj15QNCxjYfKBNlrjE4xmJGOkaQH8D2WLSdQIb8ICn5ONQ6hcm25DC5Xjx+maWAiIsR+iiINVgfZheq/bdpUzZ4s0vKEMQ65uIoo+KRnuw0QhHgmqRTyd9lsHc/ykE5eB81YGL1elxbrsfXLlENjOrRrC5O97ZWBaW+Ecq3ZfZtNH2cUlxtllmz6XoGNOkpSC9u5A66Yw8U3sbJ3xSqHU0SWOwSMkwOrbhwzRS/EGslQnrL7Mv72IBAypC2kit90YixpV8gXs1XeSxMg+LwMyGbNk0IEU8/0D/c5gzNHjMsfCq9Jkcugf7LEvb9oTaJhCuAer6puE82al+CTxqaAkaM1OuHHu+L6t788MnbfQJF8KN7vT2IM1N/CXxGChUZIBDT4jz4ptyRpLQlF6q4N3gN6F8D8kAkK5p9QWLuA70/d7zSu8MBpZ58vH/FsjpHnQ+ncO8WoFY14YKRiOEMZVfzMy6h3uyumXoTdJp0PeI4+0RNAxdjLwp6/rkFaFvylnhpiHp46
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Growing task_struct::comm to 64 bytes in vmlinux BTF breaks bpf selftests,
specially the ones that tries to make out of bounds access:

- task_access_comm1: a 17-byte read of task->comm is now in bounds
- task_access_comm2: a 16-byte read at task->comm + 1 is now in
  bounds
- kernel_btf_array_out_of_bounds: a variable-offset access in [0, 31]
  is now in bounds

Add TASK_COMM_EXT_LEN to the bound limits to make the tests accessing out
of bounds memory again.

Signed-off-by: André Almeida <andrealmeid@igalia.com>
---
 tools/testing/selftests/bpf/progs/task_kfunc_failure.c        | 4 ++--
 tools/testing/selftests/bpf/progs/verifier_btf_array_access.c | 5 +++--
 2 files changed, 5 insertions(+), 4 deletions(-)

diff --git a/tools/testing/selftests/bpf/progs/task_kfunc_failure.c b/tools/testing/selftests/bpf/progs/task_kfunc_failure.c
index 12c8ac6099ca..992d0cf86249 100644
--- a/tools/testing/selftests/bpf/progs/task_kfunc_failure.c
+++ b/tools/testing/selftests/bpf/progs/task_kfunc_failure.c
@@ -320,7 +320,7 @@ SEC("tp_btf/task_newtask")
 __failure __msg("access beyond the end of member comm")
 int BPF_PROG(task_access_comm1, struct task_struct *task, u64 clone_flags)
 {
-	bpf_strncmp(task->comm, 17, "foo");
+	bpf_strncmp(task->comm, TASK_COMM_EXT_LEN + 1, "foo");
 	return 0;
 }
 
@@ -328,7 +328,7 @@ SEC("tp_btf/task_newtask")
 __failure __msg("access beyond the end of member comm")
 int BPF_PROG(task_access_comm2, struct task_struct *task, u64 clone_flags)
 {
-	bpf_strncmp(task->comm + 1, 16, "foo");
+	bpf_strncmp(task->comm + 1, TASK_COMM_EXT_LEN, "foo");
 	return 0;
 }
 
diff --git a/tools/testing/selftests/bpf/progs/verifier_btf_array_access.c b/tools/testing/selftests/bpf/progs/verifier_btf_array_access.c
index 9dc2c9a5f8b7..af7b08dec824 100644
--- a/tools/testing/selftests/bpf/progs/verifier_btf_array_access.c
+++ b/tools/testing/selftests/bpf/progs/verifier_btf_array_access.c
@@ -348,7 +348,7 @@ int kernel_btf_array_in_bounds(void *ctx)
 	return val;
 }
 
-/* task->comm[i], i in [0, 31]: max offset runs past comm. */
+/* task->comm[i], i in [64, 127]: min offset runs past comm. */
 SEC("syscall")
 __failure
 __msg("invalid variable offset access into struct task_struct")
@@ -363,7 +363,8 @@ int kernel_btf_array_out_of_bounds(void *ctx)
 	r1 = %[task];						\
 	r1 += %[off];						\
 	r2 = %[i];						\
-	r2 &= 31;						\
+	r2 &= 63;						\
+	r2 += 64;						\
 	r1 += r2;						\
 	%[val] = *(u8 *)(r1 + 0);				\
 "	: [val] "=r"(val)

-- 
2.56.1


