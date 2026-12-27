Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 28A58606A31F
	for <linux-mm@archiver.kernel.org>; Sun, 27 Dec 2026 19:24:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YH39O0BM
Received: by kanga.kvack.org (Postfix)
	id DACE36B05B4; Sun, 27 Dec 2026 14:24:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D5D876B05B5; Sun, 27 Dec 2026 14:24:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BFDC86B05B6; Sun, 27 Dec 2026 14:24:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 526966B05B4
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 14:24:21 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id A91D41404A7
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 19:24:20 +0000 (UTC)
X-FDA: 85590739080.27.B49B46A
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by imf21.hostedemail.com (Postfix) with ESMTP id EA4EB1C000D
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 19:24:18 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=YH39O0BM;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf21.hostedemail.com: domain of 34WUxawYKCNIGIF2Bz4CC492.0CA96BIL-AA8Jy08.CF4@flex--surenb.bounces.google.com designates 74.125.82.197 as permitted sender) smtp.mailfrom=34WUxawYKCNIGIF2Bz4CC492.0CA96BIL-AA8Jy08.CF4@flex--surenb.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798399459;
	b=KIpY0jit6CDqu0KdBhFdNEXNxDLdYhAf4R6nicwB98i2tLh7VbwD/WdRrMIaUtaA/WvM9R
	2WQqXj3zx/23GY2Ftf4wBTj4wqsxayaEq/acdtL/4GIQiIFSw16giT2C6fUcBs9zUCjRFD
	2SSRi5oXwJzbwYvMLTFEnoHBVhcZb50=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798399459;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=P2WcA8iue0+g6MH1gMtgRCUjps13pErWo1FxEnkyslE=;
	b=ABvseEexzc3CCoJ9NLaLAdlSXZ8XZrJNi2GjhlfR99NRCOe+S5jVOYle6ahKqQBUrNgABP
	UlC1MbkT8iP0FiSs4ih+hZHlflsDBdqsN1gdrZXkbotfaol873ey4gmSpqW5OEhallaiWT
	binq/wC4iC0ilIYQtSn0qotQWvkgvSY=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=YH39O0BM;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf21.hostedemail.com: domain of 34WUxawYKCNIGIF2Bz4CC492.0CA96BIL-AA8Jy08.CF4@flex--surenb.bounces.google.com designates 74.125.82.197 as permitted sender) smtp.mailfrom=34WUxawYKCNIGIF2Bz4CC492.0CA96BIL-AA8Jy08.CF4@flex--surenb.bounces.google.com
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-33c35f5ca6cso6613460eec.1
        for <linux-mm@kvack.org>; Sun, 27 Dec 2026 11:24:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798399458; x=1799004258; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=P2WcA8iue0+g6MH1gMtgRCUjps13pErWo1FxEnkyslE=;
        b=YH39O0BMlDUjoAKGYP9e8f2E312Pc0/eBJM52zoc1Atp36Msr67sAsvHdFh/aAmipF
         HrI5Wsmr8FUPAi2JOJisbzu1L6/t+RtajO1wwisOC8GP36cAR4zUPbQTeFeQrKSkFALc
         OuLeYCi8DhBZnEwvo8/O7iXGS4/mO4GATj6fkuSUjaUd88rTdk2HNmwPoKV9vH3OXrYG
         mzdd76S9sANulyk9aP5zidF1cbcYweGhQoylbN/P8uwI2K4EOHGZiKeRM3ezXXEIOnJQ
         VEhdc4wAwVr2n8XAKlkXa7P13JSbtUHee5CZ036Ss/UGhdfKpWGYVYG8zb0xXIzZFkS0
         YZNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798399458; x=1799004258;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=P2WcA8iue0+g6MH1gMtgRCUjps13pErWo1FxEnkyslE=;
        b=oX6E/PksbVf5KbCD0fy+lCody0Mdr5NRdZHDBwWWEp+aqKDfykikzPTI3SzEy23S5k
         M/x6w1UEDGRV1HMIlELlE0bhdUpLsmWa5WTUtKw5w53Dr1Fxsz1JPTiZgJPIi3qiIc8i
         BYtjyhlq3smKtpUTLI2JRmRI5Nz6UNsA17XYBeP8LMta9HlnwME12n0+NYx/gcCQm/4K
         YtpyJeIj1XQAhgteF3k8yjqzkCTyJ8orDCq6ZjE72mP7GBcAeKbRazEvHMv37toZHfQ3
         vYG10/xDOOqVfNX7ukaxSlDJ9dIGNJJi/0+WMkmgG21Ozy4wdJCl5OHf+k3MtBDMaYB0
         Y29Q==
X-Forwarded-Encrypted: i=1; AL+hErGac8/2yqwj88t+W0QX7M9hUA7gwsBEmv0m7SJnXsE5usCqWTPnOVWOdvLxNlS3tk6o7nAfG041xA==@kvack.org
X-Gm-Message-State: AB4q+uFFjqH0Nm57ykGO5/zdraBQBzR7GKPsbisuhD7Kg9DzWjGqO1MP
	Uco8yGdd4I6mLw64vmqPrGNSEGQGfCkEpMFXqGgplUZNz6PsK5u5Co2Soa7WAM+NOPm3wKV4bSY
	sImw6UA==
X-Received: from dybpk22.prod.google.com ([2002:a05:7301:4296:b0:385:6092:b1e0])
 (user=surenb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:30c7:b0:387:2fe5:907b
 with SMTP id 5a478bee46e88-38b2783196amr26137300eec.21.1798399457370; Sun, 27
 Dec 2026 11:24:17 -0800 (PST)
Date: Sun, 27 Dec 2026 11:24:08 -0800
In-Reply-To: <20261227192409.3379080-1-surenb@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261227192409.3379080-1-surenb@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261227192409.3379080-3-surenb@google.com>
Subject: [PATCH v2 2/3] mm/percpu: allocate obj_exts only if memory profiling
 is supported
From: Suren Baghdasaryan <surenb@google.com>
To: akpm@linux-foundation.org
Cc: david@kernel.org, hao.ge@linux.dev, vbabka@kernel.org, dennis@kernel.org, 
	abhishekbapat@google.com, souravpanda@google.com, tatashin@google.com, 
	surenb@google.com, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	SJ Park <sj@kernel.org>
Content-Type: text/plain; charset="UTF-8"
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: EA4EB1C000D
X-Stat-Signature: ox44ttftdoks5k5imyi8zw7j3ykdnybc
X-Spam-Status: No, score=-27.0 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798399458-512382
X-HE-Meta: U2FsdGVkX194A+/wa8JgzdPgH4XrzPRbs9XbTf5M8yN6NFkWqkRIYMidOYEQ9+XC4ayaBRTW91D2pEsJCuy2c451+HWkZ5r8oYUH/yx6DkIbf1gw2mCLBZdm+Uc5c9nedtaX5FHSDBMp7KmdCxNm7ol+zYp/MEcnw0T8mxM53HTAOs8OWnpTR+JHhSkRocJtRKYYvVZ4+wZ046vBGgnCdSkuNDjNGvVTIijX1z5bTQ1loHRL1HygAV03vn3QFcr2EUqxxsNl++w5qsbqfggnRsJBCrdZYI3K6rEoiS64h19SmFnceQSne1DMWL771gw5z0qwrs39tBI0rz3Ku8xM69zkfsQ04jVuMsEiG+0fzd2EnDefnxBSUwRcMGWCzuS4v4worcqp/4mIZWYEWkZoqlFzOwJSApIP6XCh6/7QFXY1UJk60SDGEwjUjmBqp9NbuGv5EWNgUfAYpPOfBtqEcjwYRq9kDDi3e5teryzM0M95hWuGGVM0Tw4/R5WTO/DwoyYq/oqBa8Vpk9uVweBr35lxJK1OKf2wdXnfMhuvF1r2TJQJBxgjWssBA7k6tfUbLL9GWZr3arHU+O2UbW4I8mDZLpDe+JE53kU/tjwnYB7OhXj8ZQEWUjYQO5P7KpkEt0prC+zKvBhfrzR9KfRBFp4bdwhqyOT9AQ35KoNyfhnpPGUBZI7YEO+abqAjZIgJyPOBoHznoMzjL1NKcP0r0gGVI/W1Qv6wCUOVUtpAyrRHFLc3ZcNi6GdFNfFFjUS2LurGt+z6G++6LyAGpSUFE42jonvD5wlwxcmRTvI9bBrkw5VfPQcfYNwV6m9OrwbobdXpvLc4+wYaiKlNMrqhyqqoIl6tdNBDgMeqChtt/309T/wxcKDGG6LVGqS+bLf7+v0pusEirn6fZLZcNW5Ju9uxk8D52tABoLd91sPKeF1QbTywA/x6o9dLj3nTy+wSX6Ebkt2qE7cuKHPnPPR
 Wo7BYi9K
 B+ICzTfvDY3rHmrD/jZTTZN165viDg0TOogw/Tw9npSOon+T3XGkcB1UagfhA33cUvCArZpBN6d5sfz3P8Qy6jLrpyMKw52jsO/qQNqq4OGtuF6Im+dXmGZHKHw2FOHjFfrTGnJDY5ni3Cpy3BmhOFMjzw51rlev6wqyg10KU174qdHC2N+/Av6JwI9dKhc/DYlS9rmXd488wZfQLiN8eZ0o9HaqIPdjkKkB6nU/geXn7zOO9QlXyNFt/3gT7CLcRFkskjjbRRJW3Eq9SEpr+Is9H4XBkpAwjUFLFZib5Z23PwNiUB/4+h//9plvd3ASjgzmWZ0JGxlKExjXSyN36PwELz1Blh1xj3kPSDPaZWDYrRRIzjAmYrjsOQeVn8a6JGSq8YQaZcp8FYUZPgiXIasIVCbHrtRItofgOeTBVoBGsAWi6WpEOVJI71yEBbq56gm4qX5INDjS3/QDOIvuY7xwS90uLKYGzz2WEWX2j48BLxDvf9TfpkNfyacBPO6cJQS1OWY9dHtcBn/bG5A8kdPdVnpcjXbKtCoo9W24zwE8Ero2Dk4lCR+qJleek/SHBnFiuFF/PrV5G2IdFwlvrHfFe7+xbXQamT/wKlrZ6Zo7IlxFU3fJPClrwYs7bpeh63zGp8ACFs+WmqkaN303DeBYCpjYrs9C1b/7RBE0VXoiAh+5sfl5rMPR7INbH+KEbnY+k5iT9HefIAv9vdBCmdoXvnEJuIQTBQtVny38HALGcjjXbycpA2lbiYmkaVIGcPsjzaiU8O2CsYf8sISWnjj25Btao+6zanas0Lo1b4Z6cOHETXocKvsEX486ws1kVGWddEvTcDQUw27s=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

need_pcpuobj_ext() returns true whenever CONFIG_MEM_ALLOC_PROFILING is
enabled, so every percpu chunk gets an obj_exts vector even when memory
allocation profiling cannot be used at runtime. This includes:
- when it was disabled with sysctl.vm.mem_profiling=never;
- when it is not enabled by default and was not requested on the kernel
  command line;
- when it was shut down due to an initialization failure.

If kmem accounting is disabled as well, this vector is never used and
its memory is wasted.

Use !mem_alloc_profiling_permanently_disabled() in need_pcpuobj_ext()
instead of the compile-time check. The early parameter is parsed before
the first chunk is allocated with pcpu_alloc_chunk(), and support can't
be turned back on after boot, so profiling can never get enabled for a
chunk that was allocated without obj_exts. If support is shut down later,
chunks allocated afterwards have no obj_exts, which percpu allocation
and free hooks already handle by checking chunk->obj_exts.

Signed-off-by: Suren Baghdasaryan <surenb@google.com>
Reviewed-by: SJ Park <sj@kernel.org>
Reviewed-by: Hao Ge <hao.ge@linux.dev>
---
 mm/alloc_tag.c | 6 +++---
 mm/percpu.c    | 3 ++-
 2 files changed, 5 insertions(+), 4 deletions(-)

diff --git a/mm/alloc_tag.c b/mm/alloc_tag.c
index 2aa860c2fa6b..730ffdfab79c 100644
--- a/mm/alloc_tag.c
+++ b/mm/alloc_tag.c
@@ -43,7 +43,7 @@ static bool mem_profiling_support;
  */
 bool mem_alloc_profiling_permanently_disabled(void)
 {
-	return !mem_profiling_support;
+	return !READ_ONCE(mem_profiling_support);
 }
 
 static struct codetag_type *alloc_tag_cttype;
@@ -784,7 +784,7 @@ static void shutdown_mem_profiling(bool remove_file)
 
 	if (remove_file)
 		remove_proc_entry(ALLOCINFO_FILE_NAME, NULL);
-	mem_profiling_support = false;
+	WRITE_ONCE(mem_profiling_support, false);
 }
 
 void __init alloc_tag_sec_init(void)
@@ -1500,7 +1500,7 @@ static int proc_mem_profiling_handler(const struct ctl_table *table, int write,
 		/* User can't toggle profiling while debugging */
 		return -EACCES;
 #endif
-		if (!mem_profiling_support)
+		if (!READ_ONCE(mem_profiling_support))
 			return -EINVAL;
 	}
 
diff --git a/mm/percpu.c b/mm/percpu.c
index 3a42265a79bf..60439d34040a 100644
--- a/mm/percpu.c
+++ b/mm/percpu.c
@@ -68,6 +68,7 @@
 
 #define pr_fmt(fmt) KBUILD_MODNAME ": " fmt
 
+#include <linux/alloc_tag.h>
 #include <linux/bitmap.h>
 #include <linux/cpumask.h>
 #include <linux/memblock.h>
@@ -1304,7 +1305,7 @@ static void pcpu_init_md_blocks(struct pcpu_chunk *chunk)
 #ifdef NEED_PCPUOBJ_EXT
 static inline bool need_pcpuobj_ext(void)
 {
-	if (IS_ENABLED(CONFIG_MEM_ALLOC_PROFILING))
+	if (!mem_alloc_profiling_permanently_disabled())
 		return true;
 	if (!mem_cgroup_kmem_disabled())
 		return true;
-- 
2.98.0.rc2.307.g244b56dba8-goog


