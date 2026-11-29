Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A601A606A334
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 15:16:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q29tv8SG
Received: by kanga.kvack.org (Postfix)
	id A7B926B05B1; Sun, 29 Nov 2026 10:16:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A2AFC6B05C7; Sun, 29 Nov 2026 10:16:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 940CA6B05C9; Sun, 29 Nov 2026 10:16:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 61EDF6B05B1
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 10:16:47 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id DE0301605CB
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 15:16:46 +0000 (UTC)
X-FDA: 85488508812.24.5423D72
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf01.hostedemail.com (Postfix) with ESMTP id 2BA534000E
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 15:16:45 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Q29tv8SG;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf01.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795965405;
	b=CmUtlWhbPdSGOCFaAEfrRINJvIEcxp1nrBHHlc3nCdCmC8PK0DNSXp7On4rzD4A3e/sCMP
	eBxIrvgROC32jEJBJD4dwZiUvK4SUiANArlx2qaqSqPq+R7tzu4Kp14ZBfQfrgdMfyPl4B
	JdaSM0AijegDyYxBdeBXu0hd8BOsxbo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795965405;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=ndI7e0acTT7xz5FM0pWl9p76l70nfkR2GolhsDGz//0=;
	b=JMQeHJKQNTwRHf9LOlVoNPLyb9CkXhp/AVyGRZcaQvZCVOyaKBJKG5fxzMENEOxLdqYFXy
	8cajErDMYErVmOAAeQiY1EBZWlF6jjNzUZ2kq1BOjj/KRHafpawZ3BVcbgr2qArwlFA6c/
	BO+51W+a3wLrmMs7uKtTEYdfHwTX0MM=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Q29tv8SG;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf01.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 635D84419D;
	Sun, 29 Nov 2026 15:16:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 06BFD1F00896;
	Sun, 29 Nov 2026 15:16:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795965404;
	bh=ndI7e0acTT7xz5FM0pWl9p76l70nfkR2GolhsDGz//0=;
	h=From:Date:Subject:To:Cc;
	b=Q29tv8SGSemMZC+y9bxftrKg2zb+ZWN5gfM1cpZdmA9vm+ka0uIMBok3iEX2UzoiK
	 12jn4z1RdbWI/JW5HiJKthzewz5/uJQFImqtpmsfEhavvqHbUy4+AMHqgnEXHyVsN1
	 bf9bFhcmzMNJOVwq9JvUzjCXpqSO12+EdV6GbyIP1ZngzVnGa/DpooWQTKqt4coPy5
	 h+n41hhlKMb8nnNvJfIL0wq9jx+BqOgOyL5wpIMLjomp34GIRsQIeNsKIAjHssjyxh
	 T7946zD+xNXm0wwwKdRWbnRgg7BsFgRVQktg21FHvQ2L6YOW8yB2L8xo7kgV4Lu2EX
	 yWw8NqRSmyf8Q==
From: Mike Rapoport <rppt@kernel.org>
Date: Sun, 29 Nov 2026 17:16:40 +0200
Subject: [PATCH] mm/execmem: make sure freed memory is removed from
 busy_areas
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261129-fixes-execmem-cache-free-v1-1-66a4c9c99272@kernel.org>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMSw6CQBAFr0JmbUeHxA9exbjoaR/QJgymGw0J4
 e4OuqyXqrcEhyk8XKslGD7qOuYCcVcF6Tl3IH0UDvWhPsVYN9TqDCfMkAEDCUsPag2gy5lTG5s
 jEkso+cvwc0t9u//Z3+kJmba/zUjsoGScpd+m0bTTvB/YJ1hY1y9slCmYnAAAAA==
X-Change-ID: 20261129-fixes-execmem-cache-free-87abf195ebac
To: Andrew Morton <akpm@linux-foundation.org>, 
 David Hildenbrand <david@kernel.org>
Cc: Chris Mason <mason@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
 linux-mm@kvack.org
X-Mailer: b4 0.16.1-dev
X-Rspamd-Queue-Id: 2BA534000E
X-Stat-Signature: jfcwpwi5e4mapqyoftt59ef8gw9sce3t
X-Rspam-User:
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam04
X-HE-Tag: 1795965405-974992
X-HE-Meta: U2FsdGVkX1+EaYpJY20Kw7w7/M4N8pQnGnktDo1kQp4hDuxT5vepZJhxAIo6q1YY1+vPvhzMRd6rbvk0zi5DH0svEHRG1ZSrlNim0lK+SCRK0bnp9gopqMzgPxBSNjDmQ9PTWe1w9f6zL3You5jp2bEP6v5AJjeajlcT5NWfCf6ig8Bl4OBWwmc64b3igSUlYMp4n0g32py14CK9hskDBCiPlZIsgjC+XvvmpTXnGJxeQFvk12Z+U/WgilHyhdhY9g5VImAH5MD1feDNth9z00vk5kasE5jTUoRtzXu0sg8j2K7lxyKDcUjkU2EVANp5Oe1HQMjHWKTxPMKxwQRODwm+R5rMXJoCkf+Ikiuhvviiv2JvKjM+MrcZKx+W1mjQingIWiNYb00Y3MDs0yeKf/8dv5Injk0P9VDPwV3Js70TK+ylR30Yefewb2DPB50k9umzuAf/0wqfTNnW85t1PXeW01UjkV+2d1HNS5HCu76VL69ThpxJDoOvxmzwFGyPQAm5Q+WkOZ8mFxGK0FD9NohCakboroj39e62O2N9pC9nsy7zWpgUjU9ZJly9K+g3UDi+MJDZHhbmzH2KXsyPVi0IJLHRPN8c5lNXTWl4iiCerluVy630aEFRAgueYICIHtRnBC5Fte70n5ZRsbWIXAfmHB5IvGNIYnGGBE2PWJPPScj4rW3QUe749Tty8dCFIA86ORPa/JGj+84mf1WmAtng1bDUUHLAP1giEuuszJ7gnfanaA3kv2Y6M418oEIyq3oaBk/KXmweGjShkzNouIRBjANsT7BKXT/q0185WjG4UffGeRZrO3EYy1i71Fe8AYalU8+HMf7VC840iVX5olc7UafpTDmINkahfjN430KJY3pTsnkc/uboepBB7dDf47MgWuHhCehlDmTOyLKonwTMyU/yF8/oraNBYHw5J6pXNHzaKITc5Ydpzay6fl/oSGyJa3fhcjE5GyY6D5B
 Pk7c83Sp
 u+AD1lBOYOFbl+UvKazLR5EzXhO3Pi4k+Khfb/oEMKzg7KE39p5HQehdr/z8tOlNk8nGlNQt8054oYQbRl2rhgqZsPPuPpAFf2C6asqimEpr1P0pdQb98/T4yxu5it/ERo+Mij1OLn1Gg75mgmYkXrG0l2pwbLYJ9LfmsV6VQXwSrwfoaXDrTMMO5MTZsDEvUc8HGfivyOaWvDf+Q5PHDezhMBqyhKYo10jigL7l7bSn/fXkGue1gKja8hzPgdtRa7aAdPCQBgt6bO0ggzKXIkKYQh9vvfv3eubZqeY3zJDgoyT5cbWN75qY7a4h7xRQBOO1g7mnnUfJC367uoZxb5plx+NogXgxYGX8dAYqkNLbhhdA8oTPO+H6E02bHjszajSotfTVSuqogt6tpx8FEnXN0f3J8EFDHmQtSwUZ83ieGKj1C+1k+pSR3U14V3cPS9xUMaPbfEmyTPsdrYIOQ04ZMCmpdAeHW3DtiyTDna/hlG7JvGv8hz3CIGrSjpAHqoshAKpcPXS+sff0=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chris Mason <mason@kernel.org>

When memory is freed to the ROX cache, __execmem_cache_free() adds it to
free_areas and then removes it from busy_areas by storing NULL over its
entry.

Even though this replaces a single existing entry, the maple tree may need
to allocate new nodes, e.g. when the entry is the last one in its leaf. If
that allocation fails, the error is ignored and the memory ends up in both
trees.

When the entire chunk is free, execmem_cache_clean() vfree()s it, but the
stale entry remains in busy_areas. If an allocation outside the cache later
gets an address in that range, execmem_free() mistakes it for cache memory.
Usually this leaks the allocation and causes endless CPA warnings because
the delayed work keeps trying to free it.

It is worse if new text was allocated at the start of the stale range. What
is left of the stale entry still points there, so the new text becomes
non-executable.

For example:

	p0 = execmem_alloc(EXECMEM_BPF, SZ_4M);

	/*
	 * p0 is in both free_areas and busy_areas,
	 * execmem_cache_clean() frees the chunk
	 */
	execmem_free(p0);

	/* new 2M chunk at the same address, p1 == p0 */
	p1 = execmem_alloc(EXECMEM_MODULE_TEXT, SZ_64K);

	/* plain vmalloc() between p0 + 2M and p0 + 4M */
	p2 = execmem_alloc(EXECMEM_MODULE_DATA, SZ_64K);

	/*
	 * finds the stale entry at [p0 + 64K, p0 + 4M) that still points
	 * to p0, makes p1 non-executable and leaks p2
	 */
	execmem_free(p2);

The allocation can only fail when the system is nearly out of memory, so
this is unlikely to happen in practice.

Preallocate the maple tree nodes before adding the memory to free_areas. If
this fails, let the delayed work free the memory later, just like for any
other error.

Fixes: 2e45474ab14f ("execmem: add support for cache of large ROX pages")
Signed-off-by: Chris Mason <mason@kernel.org>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
[rppt: rewrote the changelog and the comment, used goto for error handling]
Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
---
This is very unlikely to happen in practice, so it does not seem urgent
to me.
---
 mm/execmem.c | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

diff --git a/mm/execmem.c b/mm/execmem.c
index 349cadd87486..8ea9daa5e02d 100644
--- a/mm/execmem.c
+++ b/mm/execmem.c
@@ -343,6 +343,11 @@ static inline void *pending_free_clear(void *ptr)
 
 static int __execmem_cache_free(struct ma_state *mas, void *ptr, gfp_t gfp_mask)
 {
+	/*
+	 * Use a separate maple state because mas_preallocate() may modify it
+	 * and the callers need mas intact if freeing fails.
+	 */
+	MA_STATE(mas_busy, mas->tree, mas->index, mas->last);
 	size_t size = mas_range_len(mas);
 	int err;
 
@@ -353,12 +358,21 @@ static int __execmem_cache_free(struct ma_state *mas, void *ptr, gfp_t gfp_mask)
 	execmem_fill_trapping_insns(ptr, size);
 	execmem_restore_rox(ptr, size);
 
-	err = execmem_cache_add_locked(ptr, size, gfp_mask);
+	err = mas_preallocate(&mas_busy, NULL, gfp_mask);
 	if (err)
 		return err;
 
-	mas_store_gfp(mas, NULL, gfp_mask);
+	err = execmem_cache_add_locked(ptr, size, gfp_mask);
+	if (err)
+		goto err_destroy_mas_busy;
+
+	mas_store_prealloc(&mas_busy, NULL);
+	mas_pause(mas);
 	return 0;
+
+err_destroy_mas_busy:
+	mas_destroy(&mas_busy);
+	return err;
 }
 
 static void execmem_cache_free_slow(struct work_struct *work);

---
base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
change-id: 20261129-fixes-execmem-cache-free-87abf195ebac

--
Sincerely yours,
Mike.


