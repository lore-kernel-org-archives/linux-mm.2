Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7BAFF606A6B0
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 16:40:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PsfmFXvk
Received: by kanga.kvack.org (Postfix)
	id AF4906B0616; Fri, 11 Dec 2026 11:40:05 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AA8E46B0617; Fri, 11 Dec 2026 11:40:05 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 96DA36B0618; Fri, 11 Dec 2026 11:40:05 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 71C8E6B0616
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 11:40:05 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 0137EA8875
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 16:40:04 +0000 (UTC)
X-FDA: 85532264370.10.ECB6E5F
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf02.hostedemail.com (Postfix) with ESMTP id 4516D80015
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 16:40:03 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=PsfmFXvk;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf02.hostedemail.com: domain of yosry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=yosry@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797007203;
	b=VBjRdDEDu8rUj3LPXr3PzHDHqYzuoY6vxKfqx+mRqNw3HWizDq+qHraS7NndiS4GBP3EYv
	kuVDcGAiCAzMo7eFCmGJtnxw842xjXOVxGq6qaFrW7gnsbMUouxsihDnd6rn8183LId+04
	N5JHzDmnFdtpWOwDJMd8LhfZ9H6UcHQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797007203;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=P/PqCs2tLZQyBtAHwogV80EeII0hO+fBk+YELMgxvVw=;
	b=FBbYqFAtQbV6Mg1bMKshc3NPNXXkrgXBE8B2HwnMFBJVx+DXrYoYc4gtoYhWV69c/WcI/y
	oFZcMKxIklCWObCFYUzBE3/keDpwUhCHxaBzUEBJr8mOqJIhPGU1EiLP1enOaoljj76Otw
	jVouWDhDeo4Bb3R2kJpB5OVfJHQIh+c=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=PsfmFXvk;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf02.hostedemail.com: domain of yosry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=yosry@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 939C643B49;
	Fri, 11 Dec 2026 16:40:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0AA6F1F01564;
	Fri, 11 Dec 2026 16:40:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797007202;
	bh=P/PqCs2tLZQyBtAHwogV80EeII0hO+fBk+YELMgxvVw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PsfmFXvkSt6vYNLzMfx3VXh/Y3ARWFZJE397yjbipC/Wca5YAo+iYXYf2/69SityI
	 il2QHjRKehGD5vZJLQhv/DLDWrp+acyye8UH8bMC15YchXajqCE7/TH16VqPZJkcC0
	 nQX+ap0Pz6aXv7TDgB8DS3tZn5tbclgPZ2e04TaVxCR7Byz8ax7OK+p51Ox0QUbw4Z
	 8tXvO3GfHIkPPY7i9i9wfgAdw3rZB/U+LhcyifojOvb3wHuYLyAUr/Mmlg1NcuRtcy
	 xqZCJxokVUNlt3Gn8JCLgIv6kq5F0s3aA+dxHv9d4Y7ZqyHIMp7m7bq4ySDA4iitc1
	 g3/17jVA9Y7PA==
From: Yosry Ahmed <yosry@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>,
	Nhat Pham <nphamcs@gmail.com>,
	Minchan Kim <minchan@kernel.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Hongfeng Chen <hongfengchen@xiaomi.com>,
	Hongfeng Chen <chenhongfeng0212@gmail.com>,
	Barry Song <baohua@kernel.org>,
	Chengming Zhou <chengming.zhou@linux.dev>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Yosry Ahmed <yosry@kernel.org>
Subject: [RFC PATCH 02/10] mm: zswap: batch entry freeing on invalidation
Date: Fri, 11 Dec 2026 16:39:46 +0000
Message-ID: <20261211163954.2782889-3-yosry@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261211163954.2782889-1-yosry@kernel.org>
References: <20261211163954.2782889-1-yosry@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: kmue81g9shzd6o7q87mjqor169knmgfy
X-Spam-Status: No, score=-24.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 4516D80015
X-HE-Tag: 1797007203-523446
X-HE-Meta: U2FsdGVkX19v24HIs1knXkE4DNTmP/7jMSAQDml2fNGdg34CgsmothDkayv2oUSy8aD/2FtAAgLidNZJb9VKwxDtEotwkqsBtvs9ubtW8rkTFrajXQB3VGCLQXJ72AUbjYdehOBDeBWl++qkVvsK4yB2FJudmBWzBH8cQMSDMRZtrIcgEqL3VuCdmF86/EZikR6VgV/EJaS9Y1KeJQ1RK4G2rerdt3+YKiGz12d49oVrxtvmkMbvQDiriaWlHChVwRY5uPFLeYqYZbZCLKDCi4I5rhfx9DFtxZ3vsUAv3yzwiaEY0qjfZyyQvDKHdvFiRPQSgjTpO9SS6P/LrANJ7BaUJD7kt+SZzBcSXDmjS5WL/d7FujCGwqvtcwSh/8L3bD+QSvsB5T/efGFgQDf6wlVP+Wss/GUUMtTTtHjJd7kLBfD3QAiIhmEcVCupP+jp7Qe96mBHWsm0dgVa4aPlfUkb0MMtxFAotjUPQCAsOfb5lx39WOMTmP0Q95W6s5opQwnog5aCDViyvHf1mGDC5Px0QngmVRl67iHC+3qo/5YjJkr46WSInyE2SYDh9ihga0muLoDR7PjBYGieBB87o7cnfRgcAKaY+EzDyI3qV5SRdXyWWan0soTFsREnm/AMG46LibJmkMKkYkoMnmsq6B37JGsfCchdUj5FmFFwCZd15LzFWgvhFK8GvPbzo/7fvW+rpROG0EEDhYhJQRbDslxKHIC+TgprwI+I2AHa74uF5r8+dLY/u7R3vnFCOh8vQXJq1poUhojI8sdhr1xDFY8ehpwYChpu6x+I+L5t+uxUVNA+VpQySQ7M2xf9EeVORYT2Vt5Tq6xN1IkqC43l7QFHIOuPYIFevrMsmRAwC8Y0XrgsHhb3E6RpdNYovSZQV8S9U5Zeko989SXFAl9fVpuaX3VVC12JXd/naLhGVKOxkMzY+A2qfbJgpsO7HmbcG5FtYF3FcJlrC57L/rt
 msdCcsoR
 6MhfgeZzKl5DFviWw4JirUeL2eBrQmei+9YpJ5Cw2L1/zxcYVLo0QbmCiM5KaNNw85jbulP3QC8QElvmMRhapKzbQW2kyhNN7u1gzy/hwxbcA/4pdHNBD6HkSfJHZgdVgbMujxMi3Tsv6om/1EU+UVQGXmjyZ5vJI51LAkZFyu6md7Z3RsoWc1WxeDuy0Q0PBrzGRFcIQvu5Yz+tuXxeDptY7YwphfUuTyholoKKAKQhj1DskHHkIlLhGkUNaBX/Qe9b0rRaYnQlZTINLOwMys+DnFKE3iY+mEBjbciXagYbxn4LAnWe2YagNm/mEbWKCN82KR3JvaOPqVjyHQGPt1xsUgGo9fI7bBiebrW8+nszqoFhwCsCy+2w2MLSvMmtzHKQ8mLtwAXWrX032NwnxhyocBFGzYy3ASyl2YbcjUl3qfbPTaxJhVVf7nMT4s0rpPez1Z55QkXayi8amGbZaiesaxStec+5hP9ZPIh3thUZcEgMaI0dQtBAPlxwWcmA86D9e
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

zswap_invalidate() can be called for ranges of contiguous swap slots
(e.g. during munmap, exit, or swapoff), but currently frees each erased
zswap_entry individually via zswap_entry_free().

Factor out __zswap_invalidate() to erase a range of swap slots from the
xarray and free contiguous entries belonging to the same zswap_pool in
batches via __zswap_entry_free().

When freeing a single entry, call __zswap_invalidate() directly with a
single handle slot. Otherwise, process chunks of SWAP_CLUSTER_MAX
(matching the typical batched swap slot freeing size while bounding
stack usage) via a new helper, zswap_invalidate_many(). Mark
zswap_invalidate_many() noinline so the batch array is kept off the
single-entry stack frame, avoiding unnecessary stack usage and
single-entry regressions from zero-initializing the array (e.g. under
CONFIG_INIT_STACK_ALL_ZERO).

Measured on a 48-vCPU Sapphire Rapids VM (2 MiB THP, zstd):

- 16-class munmap microbenchmark [1] (48 procs x 256 MiB), plus a
  modified variant placing each process in a separate memcg:
  - shared memcg:
    - wall time: -12.4% (1427.1 -> 1249.9 ms)
    - sys time: -13.3% (66.01 -> 57.21 s)
  - per-process memcgs:
    - wall time: -35.7% (354.8 -> 228.1 ms)
    - sys time: -36.6% (15.74 -> 9.98 s)

- vm-scalability usemem with the Silesia corpus [2] (shared memcg):
  - free time: -11.6% (7.51 -> 6.64 s)
  - sys time: -3.8% (652.3 -> 627.7 s)
  - wall time: -2.2% (34.76 -> 33.99 s)

- 30-process vm-scalability usemem [3] (10 GiB/proc, shared memcg):
  - free time: -7.8% (23.63 -> 21.80 s)
  - sys time: -3.7% (1742.5 -> 1678.3 s)
  - wall time: -2.9% (71.99 -> 69.87 s)

Write throughput in both usemem variants is unchanged (usemem only
measures throughput during the write phase, before munmap).

[1] https://lore.kernel.org/linux-mm/20261016120927.3191690-1-hongfengchen@xiaomi.com/
[2] https://lore.kernel.org/linux-mm/CACpmpofN-JfCgJtW9D0wNu0_pL1pRWGfNphUQnE9Bse-P5tHpQ@mail.gmail.com/
[3] https://git.kernel.org/pub/scm/linux/kernel/git/wfg/vm-scalability.git

Signed-off-by: Yosry Ahmed <yosry@kernel.org>
---
 mm/zswap.c | 56 +++++++++++++++++++++++++++++++++++++++++++++++-------
 1 file changed, 49 insertions(+), 7 deletions(-)

diff --git a/mm/zswap.c b/mm/zswap.c
index 18d159be92c5e..e7394232ac774 100644
--- a/mm/zswap.c
+++ b/mm/zswap.c
@@ -1821,27 +1821,69 @@ int zswap_load(struct folio *folio)
 	return 0;
 }
 
-void zswap_invalidate(int type, pgoff_t offset, unsigned long nr_entries)
+static __always_inline void __zswap_invalidate(int type, pgoff_t offset,
+					       unsigned long nr_entries,
+					       struct zs_handle **handles)
 {
+	struct zswap_pool *current_pool = NULL, *pool;
 	struct zswap_entry *entry;
 	struct xarray *tree;
+	unsigned int nr = 0;
 	unsigned long i;
 
-	if (zswap_never_enabled())
-		return;
-
 	for (i = 0; i < nr_entries; i++) {
 		tree = zswap_tree(type, offset + i);
-
 		if (xa_empty(tree))
 			continue;
 
 		entry = xa_erase(tree, offset + i);
-		if (entry)
-			zswap_entry_free(entry);
+		if (!entry)
+			continue;
+
+		pool = zswap_entry_pool(entry);
+		if (nr && pool != current_pool) {
+			__zswap_entry_free(current_pool, handles, nr);
+			nr = 0;
+		}
+
+		current_pool = pool;
+		handles[nr++] = &entry->handle;
+	}
+
+	if (nr)
+		__zswap_entry_free(current_pool, handles, nr);
+}
+
+/* Keep noinline to keep handles[] off the single-entry stack frame. */
+static noinline void zswap_invalidate_many(int type, pgoff_t offset,
+					   unsigned long nr_entries)
+{
+	struct zs_handle *handles[SWAP_CLUSTER_MAX];
+	unsigned long chunk;
+
+	while (nr_entries) {
+		chunk = min_t(unsigned long, nr_entries, ARRAY_SIZE(handles));
+
+		__zswap_invalidate(type, offset, chunk, handles);
+		offset += chunk;
+		nr_entries -= chunk;
 	}
 }
 
+void zswap_invalidate(int type, pgoff_t offset, unsigned long nr_entries)
+{
+	struct zs_handle *handle;
+
+	if (zswap_never_enabled())
+		return;
+
+	/* Avoid the stack batch buffer in the single-entry path. */
+	if (nr_entries > 1)
+		zswap_invalidate_many(type, offset, nr_entries);
+	else if (nr_entries == 1)
+		__zswap_invalidate(type, offset, 1, &handle);
+}
+
 int zswap_swapon(int type, unsigned long nr_pages)
 {
 	struct xarray *trees, *tree;
-- 
2.56.1.987.g2ec0ab4260-goog


