Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 89FFD606A31C
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 20:59:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GWTij6I+
Received: by kanga.kvack.org (Postfix)
	id 50BB46B05C2; Mon,  7 Dec 2026 15:59:05 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4BC986B05C3; Mon,  7 Dec 2026 15:59:05 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3847D6B05C4; Mon,  7 Dec 2026 15:59:05 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id D97476B05C2
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 15:59:04 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 6B89E1409FA
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 20:59:03 +0000 (UTC)
X-FDA: 85518401766.21.AC61901
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf25.hostedemail.com (Postfix) with ESMTP id 9D126A0010
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 20:59:01 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=GWTij6I+;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf25.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796677141;
	b=2bL/Sta4zyDQXnAqaFK4jUJs6iuKk06bWcuGT0o6VItPfyZIQM8zo1pI5V1/AXxgIis//B
	Fi9hZgEP5YwxvdwT79RbNBCfo9S4BcKwatD+B4aGxJnmTHuT9fNN7Wtqj3AH3iXTa894nL
	b9SgG/fTILxUDXaLLZxK1MZaFOZT1Pk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796677141;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=w3/4wd39CWUq23OHLPB2Kea5R6VJk77ZM2YZnsvMVpc=;
	b=S6ZeTAcz3ftLn/3Q5jDCQxLJ1QIPO80x5VIoeu2LUsiohxIZbhp2xz+YIaMdYAJYaL+4sb
	abfxt07bg2ywa5SLNUs6cpYxeZpF6MA47yZXF8vRxBwhW7b6faKWmZSB8Zx2de3z7wOiw1
	bOf4+RFWBa+Vu9qazsEZnHBWzLvFDc4=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=GWTij6I+;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf25.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 042ED42A40;
	Mon,  7 Dec 2026 20:59:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C68891F00936;
	Mon,  7 Dec 2026 20:58:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796677140;
	bh=w3/4wd39CWUq23OHLPB2Kea5R6VJk77ZM2YZnsvMVpc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=GWTij6I+KEGdPoRSfXbAuugFSMPBL3P2ihhbGTuAxj84A/tAtqXHQr6+VbnynZ+VB
	 F4SOaJKt+Nh03LvOU6iQynr4OcP/BlJWCXcN1+BYYd5RzOLUK8MNy+HCGkFC1SDKu6
	 sVqZ3fLQ6Mb/Ysgw7I62O2Sk6pR7o35sA4VKP2azOzdXmHKeKE9iRFeqolIe2UU6LK
	 ed/bn4jd1CJynYWz18kw/82Zfm3yqwbZneyQqGPoo3UdyVI+CSGl5kumgugIQozeDE
	 R2vDpNethSO4b822qcNY37lAtyEUlUqT23sVPLUF16kBBZrbkZYyhEOmIDFKC/gP/P
	 vZHxrjITUlTsQ==
From: Christian Brauner <brauner@kernel.org>
Date: Mon, 07 Dec 2026 21:57:16 +0100
Subject: [PATCH RFC v2 11/21] bpf: mark bprm_revalidate_files as sleepable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-work-exec-update_lock-v2-11-74de97910ece@kernel.org>
References: <20261207-work-exec-update_lock-v2-0-74de97910ece@kernel.org>
In-Reply-To: <20261207-work-exec-update_lock-v2-0-74de97910ece@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1081; i=brauner@kernel.org;
 h=from:subject:message-id; bh=rPPS1sDO2Bgw335yezNfrliLxDbc2OtIPZHSnEHhBrg=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrFx3MWzucoqcJDXkEstSTUVc3QtlQhvVgt4NNS
 6rFJeoZ15CJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxcdzAAKCRCOsFbVPuyx
 LYLmD/4/7NbvJ5G3nd1fki4dFn+2wAZg+9gGRu8K9ksXqqCyaMtYuQ81DKBjpFZnGQcIHjUnfTy
 XgSMnR786FYqG1Bo/7p7s2rpDcsH6PpcSfQX9PKvGIVV6ZaLeQh2K2VaQ+YyjTv7jWL5R7t8DYx
 0J0H1/NZgzjvGnb/t4aCJdqlvU/KHm8gWkhduTYuqgUTSAXHae6aasBWPYv9EFGRe5uWavp//kR
 3BWG2FalgjZmAYwQ2PBkP9zZN5H3x6mVaOULwSQoQiccpEZpReen4E7lb4mqa4tHUH508eesuhh
 pwG7BbciQu4orpqgXC2zHijoSNvcg2zPvHMZgEYhDT8QPlgLR5X2/I5rZeP+FE7BmZQT9cm8ofF
 1b9rqa77oBnLs0WcvtSj7yob+1UhmXJ40z+J4HErlDuzXdQoM8DnuODfEZAIYsGIJ8dDLboqZYc
 c53sHDOtcZY6bsZtXdi720Wf53q6BcR+K5wlxPP/skvlql31OrXg7CWDH9KScNmmMObtHFy/OC0
 dn3fXFFIOZtOPass0/ooXm7ZpP0cIHa86mPPSbiYzpf0zjNc3cOQDH7oz1iMM69puyl0HO6Pjll
 fp7vgum4MeVi/dOmSQzk1HpvUCd4D6xXBZj8RjeLYh0bgRtrLKTTKyfnIVsP9lGKSOIOyfpq3Vo
 izp/Xl380wCJ0aQ==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: x6edyp7fnutghcshhtru5sc8oyff4aty
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 9D126A0010
X-HE-Tag: 1796677141-134665
X-HE-Meta: U2FsdGVkX18mWGDDPXxucaejkPb+GUBb20T2fwJrZGyoYkPuUBgJcGCokJIXB56S3aBFp69Opt6L0ccHJvREM9Zp5fpSAJ6toBDd5AKyboJ5PIF201wtKKoHgDPnnxqbkflfNwAc2lEOzy3zsUJM+XZDUjC8B8b9SEpCsSpTt0wn+Auu2E7EIotaEuHxpk2KpSy6Sk4sXmWqueuTrgL2jZqquhX4+4u6+jU36E+QKM0SWYp6W+SXz1/rpBY6+Z9O8uDwJdEHPhJaI6RB7NPtet4vsKQf4AgoKtQ1J93mQHrXfrc5NHFUGtF7H7jQD9Sp7j2bR/2DDleAqJvjzFI9qvklZBXmhjeklPyobYOVGmkdys2zZeU+i1597D0gYZyAm/D6ZwDC6x1BUjLzS1zF+9TgyM5iyCFAQjUIoLVKXi75EUqfYPEve8nWsqk5GEZ5lp8JcKiBRL3GzTQILMrdAkDWC/3XOBqZvKBkwfMNq0wxEt/pIO9uza8wtcHfDmHnbqrLmkOkkg4NiK8x2p2I4EE7NKmY7BVohW+D+k/x8x6pZyR4vERVjAV1mFE2Gl20kkh7GJCOsyTCTJvrqaslOXCzeTRR7raAlOHQE9EERYEnOiCoyzhIsXMKXjydz7z/BJG/S7rmKw12+6eW3YWQ4XDvv2/CtFauHEBj96Ky90LhYdkvnUzXRosCWOoWxD1Bka1PXjGpQEuuryk51lAEhGpVio/NIVYml8Xsd0n7tPOATlTF0NGVRW524gWTruT++kgNjtm+vBIgx3+0G/aOBKY6SDuJq4DRGOOANDDjmh7q0a7ILNYshf6eMd5RVBy6qAF/j0AA43u0SIRqaH3s3kATczLvltgRw40LMfJLcf8Vxh/fGxHmJnxcPTgUx/17/W7+0VZXOOPIG+jvLW8N+0GNpXFRX9a5fhgvgA3b4OqNJFvfXUptsKHrb+qgi+V2lrKY8jSdSMI8PVBg8j2
 ne074cTu
 yeD/EpZ2oV3FD8J6hfxOqcqgRMTRLmoEHDNslxYoOCt7TKnxCfqWliQOBT4O8JBzC3OoFv1tZ0y9ZzYp6dlP2Rc97cxH3IAZCUyre7Qh5bHqL4jqscoiQ5RLrtIgLMfRZAAWAD48+gjdi7OFsyWYFTQN+HidhIduUWw0B1w+GPjdxjNllzkFjYQBwBF/jD27fF4MVmwuP8Wdd6+AFpFa5NnapKU8YU6Rc3RMLT4ITUtVFml8oxvUFrzg0fjmAFFrzr60o+n7Oa0x93HAw/83GDOoaR1y6gnL5G2MQTcTVb/9XtGARpuga+wr+ZIHgnjC6w1DZeL2PZgzL79uIwv6XV28R2E7zmiFLMCCmXOtmCYmhGw47Qln30nphZjgLjWwJKKuNDhzT6a0BpwyO0qt5Xs6cbZG7VRkiYH0igkRV6Eooa8Rng/+LENmKlYh5drArcugXQhV1J59T2vteOQY0DYTHA+oSjfNLmhRp1Sg6auEfHI8sGyEuXj4gfYy8aswmBouSLw3WhaWQpziUV8i8+lk3nlXxvuYjwdvB
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The bprm_revalidate_files hook is called from begin_new_exec() right
after the close-on-exec files have been closed. It only exists so that
an LSM can revoke inherited files before exec_update_lock is taken as
that may block on the filesystem. So it's always called from sleepable
context.

Add it to sleepable_lsm_hooks so that sleepable bpf lsm programs can
attach to it. All the other bprm hooks are sleepable already.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 kernel/bpf/bpf_lsm.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/kernel/bpf/bpf_lsm.c b/kernel/bpf/bpf_lsm.c
index ae23511fd811..be9a1d04ed3f 100644
--- a/kernel/bpf/bpf_lsm.c
+++ b/kernel/bpf/bpf_lsm.c
@@ -324,6 +324,7 @@ BTF_ID(func, bpf_lsm_bprm_committed_creds)
 BTF_ID(func, bpf_lsm_bprm_committing_creds)
 BTF_ID(func, bpf_lsm_bprm_creds_for_exec)
 BTF_ID(func, bpf_lsm_bprm_creds_from_file)
+BTF_ID(func, bpf_lsm_bprm_revalidate_files)
 BTF_ID(func, bpf_lsm_capget)
 BTF_ID(func, bpf_lsm_capset)
 BTF_ID(func, bpf_lsm_cred_prepare)

-- 
2.53.0


