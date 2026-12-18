Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 15B31606B9CE
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 19:20:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cij2N0EN
Received: by kanga.kvack.org (Postfix)
	id 608006B05DC; Fri, 18 Dec 2026 14:19:46 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 590886B05DE; Fri, 18 Dec 2026 14:19:46 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 40A206B05DD; Fri, 18 Dec 2026 14:19:46 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 0691A6B05DC
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 14:19:45 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 4FCDF14096C
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:19:45 +0000 (UTC)
X-FDA: 85558068330.25.6AFD6C9
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf22.hostedemail.com (Postfix) with ESMTP id 21D45C0009
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:19:42 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Cij2N0EN;
	spf=pass (imf22.hostedemail.com: domain of devnull+ackerleytng.google.com@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+ackerleytng.google.com@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797621583;
	b=oMcZRGUUzW7uVxnOt/nVmKSy59JFJS1OgyWkeyJP9UPkAmY5JtHU+ezn3afB5zKUINjahI
	tdkKDv4n9g6FWgY8pRUTJo/3DLD4AyqGSUEubKc2HcjsaBgXoliW6nfu4YfcrsuSPl2lj+
	0LfFp5FiYYpn5HAzdmnex4dbeIHOamE=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797621583;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=lG+/RhNchGcFK0yPi+H70LzklzeoDovya0JLwPovzUw=;
	b=OsqjDUaIV2JEouIF2SDazgy63mjdZQqCnHqyQwDgTiTOAYILpm5MYs9NC/G9DE4vVHwwEL
	UKMcH/zxKIDkh899R6Su1HFmzEHpvVKQDAeIyHLfEXSMo/iaV9s/M28JlYGw3WcPDdDXUO
	7HQPEUF5P5zbs3b/sFOWqQbw+minOs0=
ARC-Authentication-Results: i=2;
	imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Cij2N0EN;
	spf=pass (imf22.hostedemail.com: domain of devnull+ackerleytng.google.com@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+ackerleytng.google.com@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 71D31416A7;
	Fri, 18 Dec 2026 19:19:42 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797621582;
	b=h8evUi1YWAr5Os+My+drmmG7A7I4zSsMsjrbyI0GiZZ8jUH1L3EczP6+dADEhkwxxuJg
	 7OxQpNuTB+QblH8tdvVZpE2EIyoGp6Jlwr83tjg49vn+eHQQQXQQmQYMwRCDq2xid8bfY
	 rpEZ2hfRAYRVz3O65O04rFWrClE4BgSJaIM2U+lTmuIGOLaJ6Lu9StcyfxplAaHt8JLxN
	 Am8IBI8EPBdctxGxwDa1JMLriHrdKYnqcF4q3H9XlKWc7gmopm7C+fGKp5vbaFx0LGiWi
	 hAFrQHQyTUrtWlUj55+OurAQH6ntI00xtGmN2YS/Yi+5K4UeFga4imh7CmuqLuyVI9w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797621582;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=lG+/RhNchGcFK0yPi+H70LzklzeoDovya0JLwPovzUw=;
	b=ppPzN6j5zfZIKsxIukK9BRnTkvf3D4K7EWxBHcsl3bJsYxpXaJRDxrXHgzBt3ol7rWmG
	 GHReFfqkRhGqcCV/Z+6VBQqEQGsgBHWP9oY9Ton5z4PRKvaHKgZjrMxLZvJnSB8m1xjwR
	 tXhUTzWY+NvxAh38TqYzmANzq1cEerMKxiTPNIxBKsggUogleaoH/PFSvwcCCtE/pPBzP
	 JTf/X5nMAOhR6uJshl8wbGMJaEmgfC8uW5GHnaMwTCaks1bOeFLfLoRxAtqevZnxUVH2e
	 RAKZwZRvXmJN3Mn0rsj0Jh96tgp1AbPjxUnfyeErZHmC9vsZPmLHblZzO5/S5omkX+g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E07271F000DB;
	Fri, 18 Dec 2026 19:19:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621582;
	bh=lG+/RhNchGcFK0yPi+H70LzklzeoDovya0JLwPovzUw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Cij2N0ENyH3fA45EqSg52lZuajaJ2o5WchkVYZfZmUpgztxf+kzUW3zoNKv58JdT+
	 WZbWPKZTRoYp8dTjH/NfYBJ3kyp1/BToeluNTr+H1fu7ZJ40/FECpv2LqcuYal0uMp
	 U6C1sa2KYfpjl/nVZODZN/r/NQyb2aTSkOg09WhjyfSkPX7HORz9Zx5O0mgszccx65
	 7eRzmvwOvDcP8KNG5Q+tzskrZA+S9fdUA1QS1wt2yabSvaMAJRrbLmzXbBEFbW4Br7
	 D6UuzXYCo9h77JhrD1wN5Qvb7tJCBK+CgnLP/qhd//zeoLB/m7wZX/05wO/fZp3Msg
	 RkuIx67vMYv3w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7082E55493;
	Fri, 18 Dec 2026 19:19:40 +0000 (UTC)
From: Ackerley Tng via B4 Relay <devnull+ackerleytng.google.com@kernel.org>
Date: Fri, 18 Dec 2026 11:19:28 -0800
Subject: [PATCH 1/5] selftests/mm: use uint64_t and PRIx64 for protection
 key u64 types
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-mm-selftest-cleanup-v1-1-cbd99a2afcaa@google.com>
References: <20261218-mm-selftest-cleanup-v1-0-cbd99a2afcaa@google.com>
In-Reply-To: <20261218-mm-selftest-cleanup-v1-0-cbd99a2afcaa@google.com>
To: Andrew Morton <akpm@linux-foundation.org>, 
 David Hildenbrand <david@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Shuah Khan <shuah@kernel.org>, Jason Gunthorpe <jgg@ziepe.ca>, 
 John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>, 
 Miaohe Lin <linmiaohe@huawei.com>, 
 Naoya Horiguchi <nao.horiguchi@gmail.com>
Cc: linux-mm@kvack.org, linux-kselftest@vger.kernel.org, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Lisa Wang <wyihan@google.com>, 
 Ackerley Tng <ackerleytng@google.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797621579; l=13391;
 i=ackerleytng@google.com; s=20260225; h=from:subject:message-id;
 bh=w7OKHgFk3CqH3VFVtDtNJjlGn8Sm5t0U5WZ9WMj+d7s=;
 b=wesTDuQB7Yhe1X//OMgjcZNv0/4CJkul7WrZrky5lNPF3I8cNUS1JnAc5QhtLh1ULLQNyB1Wx
 eC3mYGBP628C/3DPNVoxxHwAD1EfdsNh66uGJc0nv0ni/OrU7WyDxgI
X-Developer-Key: i=ackerleytng@google.com; a=ed25519;
 pk=sAZDYXdm6Iz8FHitpHeFlCMXwabodTm7p8/3/8xUxuU=
X-Endpoint-Received: by B4 Relay for ackerleytng@google.com/20260225 with
 auth_id=649
X-Original-From: Ackerley Tng <ackerleytng@google.com>
Reply-To: ackerleytng@google.com
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 21D45C0009
X-Rspam-User:
X-Stat-Signature: c3qymsgrwffce64msqwwoin5p8qrsnbh
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797621582-291073
X-HE-Meta: U2FsdGVkX1+QBv5sYpROhvr/ALg4lb9NgbQUl7h88twMrVa29OgRi0mZm1CsLo3mEL+3kGKh/fxS2u8KfYxQRvF/wvLxQh+TvWt03a0AndZCdQ5OkSFG6y17yY9PvI1rt+4Z2Dx3b3LTTUr9G7sJknkG8tMPhWzKg4fHFdQ73R49C56+sYK9fGRcFmZfqVQ1ePRyqGMv4FcNVLS07wHgEv4INuSDoM6s1pYU1CHe0yj2dp+wnR5aYlJ5NFDv+c4YhXVGBMEcpRxZZvF2r3JIt3jLrzx4S8Q0ifiGy5YhPQMDZ8q+sWyvuKUmxNzN1hxC8siEz8+iMMMqY6uDdm/FfBZDU5C84fXJzwpZUhJVPbIFqy53wIvKlUqN2aX3Jx0LrRxGjuY3non1Gc08Gm08FbrIfcTc6djyAvw7hBI5J5Aktv6ayEPD1DdHS9t6KjJ/o4LEhlVt8ppBWjmlK9JicOVo7EFQfEC+jyScIUv53ufJMFWdt2afT7RUtmVwXftCue6gYNK96RprgCIZivg9Cx6bCGZEMbw5WDtyDimtPtpkwMdjCZ8s8S6fWQT+EPpany8nynzX56TlCWKw/N/Gj6KV/hZSixXh/DrPvcR7Fx+uQsxyrjRpd0eYBVsNOgP6V8aKEVVJJlfYvbDX3jyzKJQHYtcKPCijp0kcjZ0ExcefismKlVf3dWyuNNpOpgCAebr5vgTlBd70eCkmgEvNBUlfLugfyVAMBc73K9md6SPi+KkuzPrJxukZGjJ6JcNFYPX0f2lICQGfDZtRWteEkC2JYLU5k5j9wxXpj+yhwqXIkTzOtaNs38CG4gOm4nUF7Dbz/ACgyDMEMhjc+0SK5RyYJcKDDLZZjlcrFu/SANLOzvtZWnwKugqyV36qoJNN0fAyU5aBI8S1aRiTeLNzLRkGzioVT3CkbGp2e52Ab2gpuo/CKA0d4bfgVwVu9yXoOdW4XVN2v0hBhPxAagx
 n85yozkG
 UvkIuk8fRDcXxi6qaBrm0KiIHY5bpCSujsorrwDHu3/2fQ2iSg41w1nR5EbnH7D5+970oYUhVqiMdmoZE4Rnr4X70jvJeFhveqNCjfvxnZcX75TPEK8gtsIbTbH9Y4/3q2qTnQRqit4L+c/hkjJYlGMBIfUmBhSICF6R5C/cQVnOCkxreMiz/5iNl1z6vEz2SLJZg0H0DrwSiE3KoywktvRMi6/fESCIIve5OZGi3hn5cUeb70gShW5h1/M9PCRkwppDzudmE+cGeSct0r8uqsYTSpCZpt+eqgdGXkAPRCeoRDt0JpPey0AEEnflHc2Toy3bYgzEiXtf3/sq4Vy0ThiL94uu0ZbddfiX660nuz57XrljXcofLiWMYJ67B99Y1jtuHoMkszRvgYXg4DtQR0tsV86JP2fD82t2sCY4dxPpQ5lZvEG/3Z1CvpOAkVNgy6iBw0PF/2HC7VBlKpa3sWNpqh2mr1hnOthXlGM5v/eQuFfsUCwZPL2QCoXPq3UkI424ylET7gNVAix0R/hrkzrR+1rYCHquHWJthcORNM61PME++MGxOJtPz584lzxUt0BX2qdMskTTASz/2YjRCwyKKF6a/FNvYYC24tv4HJHvwSNYEQuk8v2hUXWf2t82F3OYTYagIbvTjCCFho6bpcpOVO+XkYUqGVY7Ruc40ElqfmoPbWUPHPHgj+7V5R6hv08KACs2dzw6g2hJbq5CgtGXdVhzBnn3cmB1cce8mS92a4kpgF+cma1IUE5LKmsJXm7o/rcFE5tTCr9ADG/dYn0m5MekDBC7w8FU1uz0JWVwvfckOIkMX7puuNCevN+GikotnzogNtmd0BXc=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Lisa Wang <wyihan@google.com>

Define the local 64-bit unsigned integer type for protection key helpers
as uint64_t instead of __u64, and switch 64-bit hexadecimal format
specifiers to PRIx64 so both 32-bit and 64-bit builds compile cleanly.

This aligns the protection key helpers with the shared tools types header
in preparation for adding the shared tools headers to the build include
path.

No functional change intended.

Signed-off-by: Lisa Wang <wyihan@google.com>
Co-developed-by: Ackerley Tng <ackerleytng@google.com>
Signed-off-by: Ackerley Tng <ackerleytng@google.com>
---
 tools/testing/selftests/mm/pkey-arm64.h      |  4 +-
 tools/testing/selftests/mm/pkey-helpers.h    | 11 ++---
 tools/testing/selftests/mm/pkey-powerpc.h    |  4 +-
 tools/testing/selftests/mm/pkey-x86.h        |  2 +-
 tools/testing/selftests/mm/protection_keys.c | 64 ++++++++++++++--------------
 5 files changed, 43 insertions(+), 42 deletions(-)

diff --git a/tools/testing/selftests/mm/pkey-arm64.h b/tools/testing/selftests/mm/pkey-arm64.h
index c5a78a2f211d5..d875ed901c859 100644
--- a/tools/testing/selftests/mm/pkey-arm64.h
+++ b/tools/testing/selftests/mm/pkey-arm64.h
@@ -55,13 +55,13 @@ static inline void __write_pkey_reg(u64 pkey_reg)
 {
 	u64 por = pkey_reg;
 
-	dprintf4("%s() changing %016llx to %016llx\n",
+	dprintf4("%s() changing %016" PRIx64 " to %016" PRIx64 "\n",
 			 __func__, __read_pkey_reg(), pkey_reg);
 
 	// POR_EL0
 	asm volatile("msr S3_3_c10_c2_4, %0\nisb" :: "r" (por) :);
 
-	dprintf4("%s() pkey register after changing %016llx to %016llx\n",
+	dprintf4("%s() pkey register after changing %016" PRIx64 " to %016" PRIx64 "\n",
 			__func__, __read_pkey_reg(), pkey_reg);
 }
 
diff --git a/tools/testing/selftests/mm/pkey-helpers.h b/tools/testing/selftests/mm/pkey-helpers.h
index 9b949951743dd..1531e1364b6d4 100644
--- a/tools/testing/selftests/mm/pkey-helpers.h
+++ b/tools/testing/selftests/mm/pkey-helpers.h
@@ -5,6 +5,7 @@
 #include <string.h>
 #include <stdarg.h>
 #include <stdio.h>
+#include <inttypes.h>
 #include <stdint.h>
 #include <stdbool.h>
 #include <signal.h>
@@ -22,7 +23,7 @@
 typedef __u8	u8;
 typedef __u16	u16;
 typedef __u32	u32;
-typedef __u64	u64;
+typedef uint64_t u64;
 
 #define PTR_ERR_ENOTSUP ((void *)-ENOTSUP)
 
@@ -144,8 +145,8 @@ static inline u64 _read_pkey_reg(int line)
 {
 	u64 pkey_reg = __read_pkey_reg();
 
-	dprintf4("read_pkey_reg(line=%d) pkey_reg: %016llx"
-			" shadow: %016llx\n",
+	dprintf4("read_pkey_reg(line=%d) pkey_reg: %016" PRIx64 ""
+			" shadow: %016" PRIx64 "\n",
 			line, pkey_reg, shadow_pkey_reg);
 	assert(pkey_reg == shadow_pkey_reg);
 
@@ -156,13 +157,13 @@ static inline u64 _read_pkey_reg(int line)
 
 static inline void write_pkey_reg(u64 pkey_reg)
 {
-	dprintf4("%s() changing %016llx to %016llx\n", __func__,
+	dprintf4("%s() changing %016" PRIx64 " to %016" PRIx64 "\n", __func__,
 			__read_pkey_reg(), pkey_reg);
 	/* will do the shadow check for us: */
 	read_pkey_reg();
 	__write_pkey_reg(pkey_reg);
 	shadow_pkey_reg = pkey_reg;
-	dprintf4("%s(%016llx) pkey_reg: %016llx\n", __func__,
+	dprintf4("%s(%016" PRIx64 ") pkey_reg: %016" PRIx64 "\n", __func__,
 			pkey_reg, __read_pkey_reg());
 }
 
diff --git a/tools/testing/selftests/mm/pkey-powerpc.h b/tools/testing/selftests/mm/pkey-powerpc.h
index 2ce85580b4048..7711cc95ad59c 100644
--- a/tools/testing/selftests/mm/pkey-powerpc.h
+++ b/tools/testing/selftests/mm/pkey-powerpc.h
@@ -54,13 +54,13 @@ static inline void __write_pkey_reg(u64 pkey_reg)
 {
 	u64 amr = pkey_reg;
 
-	dprintf4("%s() changing %016llx to %016llx\n",
+	dprintf4("%s() changing %016" PRIx64 " to %016" PRIx64 "\n",
 			 __func__, __read_pkey_reg(), pkey_reg);
 
 	asm volatile("isync; mtspr 0xd, %0; isync"
 		     : : "r" ((unsigned long)(amr)) : "memory");
 
-	dprintf4("%s() pkey register after changing %016llx to %016llx\n",
+	dprintf4("%s() pkey register after changing %016" PRIx64 " to %016" PRIx64 "\n",
 			__func__, __read_pkey_reg(), pkey_reg);
 }
 
diff --git a/tools/testing/selftests/mm/pkey-x86.h b/tools/testing/selftests/mm/pkey-x86.h
index f7ecd335df1e6..bc5d1878515b3 100644
--- a/tools/testing/selftests/mm/pkey-x86.h
+++ b/tools/testing/selftests/mm/pkey-x86.h
@@ -61,7 +61,7 @@ static inline void __write_pkey_reg(u64 pkey_reg)
 	unsigned int ecx = 0;
 	unsigned int edx = 0;
 
-	dprintf4("%s() changing %016llx to %016llx\n", __func__,
+	dprintf4("%s() changing %016" PRIx64 " to %016" PRIx64 "\n", __func__,
 			__read_pkey_reg(), pkey_reg);
 	asm volatile(".byte 0x0f,0x01,0xef\n\t"
 		     : : "a" (eax), "c" (ecx), "d" (edx));
diff --git a/tools/testing/selftests/mm/protection_keys.c b/tools/testing/selftests/mm/protection_keys.c
index b7882ab97683f..42675ab6f4ea0 100644
--- a/tools/testing/selftests/mm/protection_keys.c
+++ b/tools/testing/selftests/mm/protection_keys.c
@@ -92,7 +92,7 @@ static void dump_mem(void *dumpme, int len_bytes)
 
 	for (i = 0; i < len_bytes; i += sizeof(u64)) {
 		u64 *ptr = (u64 *)(c + i);
-		dprintf1("dump[%03d][@%p]: %016llx\n", i, ptr, *ptr);
+		dprintf1("dump[%03d][@%p]: %016" PRIx64 "\n", i, ptr, *ptr);
 	}
 }
 
@@ -102,7 +102,7 @@ static u32 hw_pkey_get(int pkey, unsigned long flags)
 
 	dprintf1("%s(pkey=%d, flags=%lx) = %x / %d\n",
 			__func__, pkey, flags, 0, 0);
-	dprintf2("%s() raw pkey_reg: %016llx\n", __func__, pkey_reg);
+	dprintf2("%s() raw pkey_reg: %016" PRIx64 "\n", __func__, pkey_reg);
 
 	return (u32) get_pkey_bits(pkey_reg, pkey);
 }
@@ -122,7 +122,7 @@ static int hw_pkey_set(int pkey, unsigned long rights, unsigned long flags)
 	__write_pkey_reg(new_pkey_reg);
 
 	dprintf3("%s(pkey=%d, rights=%lx, flags=%lx) = %x"
-		" pkey_reg now: %016llx old_pkey_reg: %016llx\n",
+		" pkey_reg now: %016" PRIx64 " old_pkey_reg: %016" PRIx64 "\n",
 		__func__, pkey, rights, flags, 0, __read_pkey_reg(),
 		old_pkey_reg);
 	return 0;
@@ -151,7 +151,7 @@ static void pkey_disable_set(int pkey, int flags)
 	assert(!ret);
 	/* pkey_reg and flags have the same format */
 	shadow_pkey_reg = set_pkey_bits(shadow_pkey_reg, pkey, pkey_rights);
-	dprintf1("%s(%d) shadow: 0x%016llx\n",
+	dprintf1("%s(%d) shadow: 0x%016" PRIx64 "\n",
 		__func__, pkey, shadow_pkey_reg);
 
 	pkey_assert(ret >= 0);
@@ -160,7 +160,7 @@ static void pkey_disable_set(int pkey, int flags)
 	dprintf1("%s(%d) hw_pkey_get(%d): %x\n", __func__,
 			pkey, pkey, pkey_rights);
 
-	dprintf1("%s(%d) pkey_reg: 0x%016llx\n",
+	dprintf1("%s(%d) pkey_reg: 0x%016" PRIx64 "\n",
 		__func__, pkey, read_pkey_reg());
 	dprintf1("END<---%s(%d, 0x%x)\n", __func__,
 		pkey, flags);
@@ -188,7 +188,7 @@ static void pkey_disable_clear(int pkey, int flags)
 	dprintf1("%s(%d) hw_pkey_get(%d): %x\n", __func__,
 			pkey, pkey, pkey_rights);
 
-	dprintf1("%s(%d) pkey_reg: 0x%016llx\n", __func__,
+	dprintf1("%s(%d) pkey_reg: 0x%016" PRIx64 "\n", __func__,
 			pkey, read_pkey_reg());
 }
 
@@ -241,7 +241,7 @@ static void signal_handler(int signum, siginfo_t *si, void *vucontext)
 
 	dprint_in_signal = 1;
 	dprintf1(">>>>===============SIGSEGV============================\n");
-	dprintf1("%s()::%d, pkey_reg: 0x%016llx shadow: %016llx\n",
+	dprintf1("%s()::%d, pkey_reg: 0x%016" PRIx64 " shadow: %016" PRIx64 "\n",
 			__func__, __LINE__,
 			__read_pkey_reg(), shadow_pkey_reg);
 
@@ -300,9 +300,9 @@ static void signal_handler(int signum, siginfo_t *si, void *vucontext)
 	 * need __read_pkey_reg() version so we do not do shadow_pkey_reg
 	 * checking
 	 */
-	dprintf1("signal pkey_reg from  pkey_reg: %016llx\n",
+	dprintf1("signal pkey_reg from  pkey_reg: %016" PRIx64 "\n",
 			__read_pkey_reg());
-	dprintf1("pkey from siginfo: %016llx\n", siginfo_pkey);
+	dprintf1("pkey from siginfo: %016" PRIx64 "\n", siginfo_pkey);
 #if defined(__i386__) || defined(__x86_64__) /* arch */
 	dprintf1("signal pkey_reg from xsave: %08x\n", *pkey_reg_ptr);
 	*(u64 *)pkey_reg_ptr = 0x00000000;
@@ -380,23 +380,23 @@ static int alloc_pkey(void)
 	int ret;
 	unsigned long init_val = PKEY_UNRESTRICTED;
 
-	dprintf1("%s()::%d, pkey_reg: 0x%016llx shadow: %016llx\n",
+	dprintf1("%s()::%d, pkey_reg: 0x%016" PRIx64 " shadow: %016" PRIx64 "\n",
 			__func__, __LINE__, __read_pkey_reg(), shadow_pkey_reg);
 	ret = sys_pkey_alloc(0, init_val);
 	/*
 	 * pkey_alloc() sets PKEY register, so we need to reflect it in
 	 * shadow_pkey_reg:
 	 */
-	dprintf4("%s()::%d, ret: %d pkey_reg: 0x%016llx"
-			" shadow: 0x%016llx\n",
+	dprintf4("%s()::%d, ret: %d pkey_reg: 0x%016" PRIx64 ""
+			" shadow: 0x%016" PRIx64 "\n",
 			__func__, __LINE__, ret, __read_pkey_reg(),
 			shadow_pkey_reg);
 	if (ret > 0) {
 		/* clear both the bits: */
 		shadow_pkey_reg = set_pkey_bits(shadow_pkey_reg, ret,
 						~PKEY_MASK);
-		dprintf4("%s()::%d, ret: %d pkey_reg: 0x%016llx"
-				" shadow: 0x%016llx\n",
+		dprintf4("%s()::%d, ret: %d pkey_reg: 0x%016" PRIx64 ""
+				" shadow: 0x%016" PRIx64 "\n",
 				__func__,
 				__LINE__, ret, __read_pkey_reg(),
 				shadow_pkey_reg);
@@ -407,15 +407,15 @@ static int alloc_pkey(void)
 		shadow_pkey_reg = set_pkey_bits(shadow_pkey_reg, ret,
 						init_val);
 	}
-	dprintf4("%s()::%d, ret: %d pkey_reg: 0x%016llx"
-			" shadow: 0x%016llx\n",
+	dprintf4("%s()::%d, ret: %d pkey_reg: 0x%016" PRIx64 ""
+			" shadow: 0x%016" PRIx64 "\n",
 			__func__, __LINE__, ret, __read_pkey_reg(),
 			shadow_pkey_reg);
 	dprintf1("%s()::%d errno: %d\n", __func__, __LINE__, errno);
 	/* for shadow checking: */
 	read_pkey_reg();
-	dprintf4("%s()::%d, ret: %d pkey_reg: 0x%016llx"
-		 " shadow: 0x%016llx\n",
+	dprintf4("%s()::%d, ret: %d pkey_reg: 0x%016" PRIx64 ""
+		 " shadow: 0x%016" PRIx64 "\n",
 		__func__, __LINE__, ret, __read_pkey_reg(),
 		shadow_pkey_reg);
 	return ret;
@@ -460,8 +460,8 @@ static int alloc_random_pkey(void)
 		free_ret = sys_pkey_free(alloced_pkeys[i]);
 		pkey_assert(!free_ret);
 	}
-	dprintf1("%s()::%d, ret: %d pkey_reg: 0x%016llx"
-			 " shadow: 0x%016llx\n", __func__,
+	dprintf1("%s()::%d, ret: %d pkey_reg: 0x%016" PRIx64 ""
+			 " shadow: 0x%016" PRIx64 "\n", __func__,
 			__LINE__, ret, __read_pkey_reg(), shadow_pkey_reg);
 	return ret;
 }
@@ -478,13 +478,13 @@ int mprotect_pkey(void *ptr, size_t size, unsigned long orig_prot,
 		dprintf1("sys_mprotect_pkey(%p, %zx, prot=0x%lx, pkey=%ld) ret: %d\n",
 				ptr, size, orig_prot, pkey, ret);
 
-		dprintf1("%s()::%d, ret: %d pkey_reg: 0x%016llx"
-			" shadow: 0x%016llx\n",
+		dprintf1("%s()::%d, ret: %d pkey_reg: 0x%016" PRIx64 ""
+			" shadow: 0x%016" PRIx64 "\n",
 			__func__, __LINE__, ret, __read_pkey_reg(),
 			shadow_pkey_reg);
 		sys_pkey_free(rpkey);
-		dprintf1("%s()::%d, ret: %d pkey_reg: 0x%016llx"
-			" shadow: 0x%016llx\n",
+		dprintf1("%s()::%d, ret: %d pkey_reg: 0x%016" PRIx64 ""
+			" shadow: 0x%016" PRIx64 "\n",
 			__func__, __LINE__, ret, __read_pkey_reg(),
 			shadow_pkey_reg);
 	}
@@ -494,8 +494,8 @@ int mprotect_pkey(void *ptr, size_t size, unsigned long orig_prot,
 	dprintf1("mprotect_pkey(%p, %zx, prot=0x%lx, pkey=%ld) ret: %d\n",
 			ptr, size, orig_prot, pkey, ret);
 	pkey_assert(!ret);
-	dprintf1("%s()::%d, ret: %d pkey_reg: 0x%016llx"
-			" shadow: 0x%016llx\n", __func__,
+	dprintf1("%s()::%d, ret: %d pkey_reg: 0x%016" PRIx64 ""
+			" shadow: 0x%016" PRIx64 "\n", __func__,
 			__LINE__, ret, __read_pkey_reg(), shadow_pkey_reg);
 	return ret;
 }
@@ -740,7 +740,7 @@ void expected_pkey_fault(int pkey)
 		pkey_assert(0);
 
 	__write_pkey_reg(shadow_pkey_reg);
-	dprintf1("%s() set pkey_reg=%016llx to restore state after signal "
+	dprintf1("%s() set pkey_reg=%016" PRIx64 " to restore state after signal "
 		       "nuked it\n", __func__, shadow_pkey_reg);
 	last_pkey_faults = pkey_faults;
 	last_si_pkey = -1;
@@ -1036,8 +1036,8 @@ static void test_pkey_alloc_exhaust(int *ptr, u16 pkey)
 		int new_pkey;
 		dprintf1("%s() alloc loop: %d\n", __func__, i);
 		new_pkey = alloc_pkey();
-		dprintf4("%s()::%d, err: %d pkey_reg: 0x%016llx"
-				" shadow: 0x%016llx\n",
+		dprintf4("%s()::%d, err: %d pkey_reg: 0x%016" PRIx64 ""
+				" shadow: 0x%016" PRIx64 "\n",
 				__func__, __LINE__, err, __read_pkey_reg(),
 				shadow_pkey_reg);
 		read_pkey_reg(); /* for shadow checking */
@@ -1307,7 +1307,7 @@ static void test_executing_on_unreadable_memory(int *ptr, u16 pkey)
 	pkey_assert(!ret);
 	pkey_access_deny(pkey);
 
-	dprintf2("pkey_reg: %016llx\n", read_pkey_reg());
+	dprintf2("pkey_reg: %016" PRIx64 "\n", read_pkey_reg());
 
 	/*
 	 * Make sure this is an *instruction* fault
@@ -1348,7 +1348,7 @@ static void test_implicit_mprotect_exec_only_memory(int *ptr, u16 pkey)
 	 */
 	shadow_pkey_reg = __read_pkey_reg();
 
-	dprintf2("pkey_reg: %016llx\n", read_pkey_reg());
+	dprintf2("pkey_reg: %016" PRIx64 "\n", read_pkey_reg());
 
 	/* Make sure this is an *instruction* fault */
 	madvise(p1, PAGE_SIZE, MADV_DONTNEED);
@@ -1687,7 +1687,7 @@ int main(void)
 	ksft_set_plan(ARRAY_SIZE(pkey_tests) * nr_iterations);
 
 	pkey_setup_shadow();
-	ksft_print_msg("startup pkey_reg: %016llx\n", read_pkey_reg());
+	ksft_print_msg("startup pkey_reg: %016" PRIx64 "\n", read_pkey_reg());
 	setup_hugetlbfs();
 
 	while (nr_iterations-- > 0)

-- 
2.98.0.rc2.307.g244b56dba8-goog



