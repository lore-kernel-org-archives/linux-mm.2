Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1B636606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 02:58:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FmgGlG7r
Received: by kanga.kvack.org (Postfix)
	id 0FB956B05C3; Sun, 13 Dec 2026 21:56:27 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0A5246B05C6; Sun, 13 Dec 2026 21:56:27 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EAF1A6B05C7; Sun, 13 Dec 2026 21:56:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id A2C936B05C3
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 21:56:26 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 05E111C3FD6
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 02:56:26 +0000 (UTC)
X-FDA: 85541075172.04.A22DD02
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf22.hostedemail.com (Postfix) with ESMTP id EBDAFC0007
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 02:56:23 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=FmgGlG7r;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf22.hostedemail.com: domain of devnull+ackerleytng.google.com@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+ackerleytng.google.com@kernel.org
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797216984;
	b=DUPfp/vLImMJ51sLtvnrFuxYEHPZFgWPO0qRl3mzz5ZNrb9270/0HqjieNlzAzNtqTsVic
	qhUOGAf8fX17GYVxdD5Azo7JIE33GgoeF1cVnFe3fEKMZCHTVlrlC7IQRfBPB5ltJB3i9W
	TvAGIggTw97s+epqjVINe9Esy3hW13k=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797216984;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=GblxVRkDAU6UgM5mjOzlg++0O+N9nTAXzv7g0L1zThM=;
	b=LXFtGyBj3X9Wg75MxWE0cU1wWjyaComSj5YXjav0Av+Lj+L5giEHMVtPEkz+2SZjNuGPWB
	8OoHjD4Zyx/KFsTVp9hU0sYxNvxNVo6M/gBxmXGq3eeCdFnjDI5Jk+ZNWZ7skv0ZQ5qMj/
	OGcR0i5aPXjUvAAvN1ccCA5Cfe0XDAU=
ARC-Authentication-Results: i=2;
	imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=FmgGlG7r;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf22.hostedemail.com: domain of devnull+ackerleytng.google.com@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+ackerleytng.google.com@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A744E61CD0;
	Mon, 14 Dec 2026 02:56:23 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797216983;
	b=KcaC6HPs5H+ylgSuresmJJQwyg5cI01zfNN7863RJSMovAWTv6s3MY4n+cpu/nNwf59f
	 Y4nHlj/34f7o9SF8cFxO1fR4zgOtn7pCaCAwQ3DmTkJMPJBXq3c5T0rjSW1LyCb3+EJ3Z
	 lXXbI4VsPKeGRtbRPj6xgzKoGUlCHh3tyN1IuL98p+k6f2qVFDWKHbVk8rLpvwfAmJV6b
	 DMcoQO7GjRAgPUHCeuxUe1nT4C4EvW48JYnG27eTo+/BOHhdCZ03KVif3kOwSc+9Tt3k6
	 OnfidfYfpFwkxnxNLAVX16Sc7fQklnMluNz+UWWMtPoDdSQEGRn7LShNs7LPWNfO5mQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797216983;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=GblxVRkDAU6UgM5mjOzlg++0O+N9nTAXzv7g0L1zThM=;
	b=Y/76IvGOUVr1Y+3ejnhEUVsyUXDmDbC8jN2VR3m8WEEgked1bL+CSE4gXWkH2lI46U05
	 xHgNtSaeaNMhhOIEteXisrmygUhZrC++NQzOOQKHG9tK6UaXCP3zYHcHmCKoAVqzX61YU
	 neA97G7aTI1yGatnZmCyz7D3YVkyAJ9dZI8GkIzP+PfbOWlvdG5eVIn3M5TU9LJVylHvf
	 RqHLPxf3U7e9hz0QwRbJwtUAmTioMMCjwksTAPgQ6kbDZ4fLFbIwaygSNbP8h0vmsyxOp
	 1ChvVTI2F0/k3F2fE8dVDFeAXhLHkXhQ/YxZi/53CzYtGZXavJ+O28K73NkD6ZTjqYg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B07F01F01570;
	Mon, 14 Dec 2026 02:56:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797216983;
	bh=GblxVRkDAU6UgM5mjOzlg++0O+N9nTAXzv7g0L1zThM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=FmgGlG7rQ1lorowl09U0HzYejmyUAzMFX84RXDyQNaJJT/iGeCVC8GtUwQPnegtkX
	 SZJheXx1iHxBRExISQo6Wv1t5UGzVX2fuzxQUzOR2OFz9AK+ElwrLvIQBu9qaAHMfX
	 lPcVi1SXdn4KxyB1Upy4l5efUVexFNfuvtrOPCGc89XZgryw5EZbP2tdnRCYZgZ7g1
	 kGwpcldnUZSv69CkviOjN7qKh7i5MG8BcAbvjyskjzmIoxZ0Fvh4AAhNmgVBc3jVL1
	 R+KAhNeYnHYEMz6jTjR7eoAw5vnSSbGsbxCanpOrNX6ybXZcdDqfiaX6HSgo9NaYqm
	 vh1M8Jxrrqhcw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9F17B538C2;
	Mon, 14 Dec 2026 02:56:14 +0000 (UTC)
From: Ackerley Tng via B4 Relay <devnull+ackerleytng.google.com@kernel.org>
Date: Sun, 13 Dec 2026 18:56:18 -0800
Subject: [PATCH RFC 17/21] selftests/mm: add page pinning outliving unmount
 HugeTLB test
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261213-hugetlb-accounting-v1-17-643564f4f9c6@google.com>
References: <20261213-hugetlb-accounting-v1-0-643564f4f9c6@google.com>
In-Reply-To: <20261213-hugetlb-accounting-v1-0-643564f4f9c6@google.com>
To: Andrew Morton <akpm@linux-foundation.org>, 
 David Hildenbrand <david@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Shuah Khan <shuah@kernel.org>, Muchun Song <muchun.song@linux.dev>, 
 Oscar Salvador <osalvador@suse.de>
Cc: linux-mm@kvack.org, linux-kselftest@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Aveline Noir <jm5905938@gmail.com>, 
 Chris Mason <mason@kernel.org>, David Carlier <devnexen@gmail.com>, 
 Gregory Price <gourry@gourry.net>, Hanxiang Xu <xuhx@hust.edu.cn>, 
 Hongfu Li <lihongfu@kylinos.cn>, Jianyue Wu <wujianyue000@gmail.com>, 
 Jinmeng Zhou <zhoujinmeng@bytedance.com>, 
 "Jose A. Perez de Azpillaga" <azpijr@gmail.com>, 
 Josef Bacik <josef@toxicpanda.com>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
 Kaitao Cheng <kaitao.cheng@linux.dev>, 
 Karl Mehltretter <kmehltretter@gmail.com>, 
 Lance Yang <lance.yang@linux.dev>, Lisa Wang <wyihan@google.com>, 
 Usama Arif <usama.arif@linux.dev>, Wupeng Ma <mawupeng1@huawei.com>, 
 Zhao Li <enderaoelyther@gmail.com>, Ackerley Tng <ackerleytng@google.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797216969; l=8035;
 i=ackerleytng@google.com; s=20260225; h=from:subject:message-id;
 bh=LbN0UuvKyG4+llktI5sqELB6OtBPD90xScn3RUsJNSs=;
 b=Ct239gzQmO3iUH4V5aDT2Sz8i7qo42cjE4nofIuIzTe8qO4UJ0jkLB1RLalZJ6tbTfFdTNBWC
 slnjQalcMMjCxg1QygeflXBJRieGGj88JUEtgT91BHtc9LYktGz2eFs
X-Developer-Key: i=ackerleytng@google.com; a=ed25519;
 pk=sAZDYXdm6Iz8FHitpHeFlCMXwabodTm7p8/3/8xUxuU=
X-Endpoint-Received: by B4 Relay for ackerleytng@google.com/20260225 with
 auth_id=649
X-Original-From: Ackerley Tng <ackerleytng@google.com>
Reply-To: ackerleytng@google.com
Content-Transfer-Encoding: 7bit
X-Rspamd-Queue-Id: EBDAFC0007
X-Stat-Signature: scox15qbb86y7xx1ei4aoddbo7h6c7d6
X-Rspam-User:
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797216983-36849
X-HE-Meta: U2FsdGVkX1/GypVFWUWbWI5yjNJDl4zIkYJBh8r5cYdY/kMlROLRBaQUUcfOzYAq534jlS0cmcZhqkruxzIC+km8m1lcJFCYmX3PPYs1Va/SykrYMUwA+tgaxTRVEto1OJDhDKR6zX+mZbXYfTNbiOAtNQu9bSFwRVKP7JGO+zieKCT68YkhneZkX5udmTeYZcS8K8Rxb/1qlq0ZA+tSB3V5zhpHiBF7nCxwJ+dj2DqxFsdkpMqamBOSDQ4sRlQJgvXiYRXRVAbwKvmODloY2Qzzs+jcdc+Qb7jnQwlY0klm/wv9dx2Jw9/d/khX1tmt+kYlkSKsrpGtzTpubzV4txQO2sWkaDkC483ucNnQG6mCZpH871JQ1OGNLa0RvpWjCUEpIUdWQsgfB1M5fEr8lktXBtu+69wS+YRJzemDH2pHxC+xCl2wpfeZEUzghKhU4qmllScQJPmK3zoa8Hz5c0Jqdk7hyK/k8ilXYqdGRj8C6eXfoQc0NPcsAFf5jhVyjkfx1SCoXxKJT/iejDVzVbs8T27MhGf70bHL1jkByHqy95oU9QkflnJj1beTMgKE6Xlxa4LjaoINobaRm1ymC08wBBIWB6UeJXNilOabhLqyCzIi1wOmLcZ405NgiEVGieZk1lnzxywDXnHt9RjolZV7Dz3GIMZpRfsnjXLyxkh+w8+hdBrOHoA1FeZnVTBao4ttB3QzhhjpepgfWzk1HmIDfF397qOOU2yYRFFnwndVop7i/Hq0L5/fGbwMTAVfqR1wjy0hyI3N6YFsI2bs3KEKEKEWRMIbrk1Q+jJApYkPZt6YU3yLiTngO6ekgiPcjbA4exDHjZ1E6ZIqPd/uYY0dxHBjXn+/zX3oFvqhFF3QQo72TvZYweBQ6G4rrpxCILXjJjXTBJaAhAyJXcbZpx+1f1IljqFdwypovxUW7kBDIHD+sldqFOVVHZXGYVtUPZ8qJ8TRtuKhaRB8WjZ
 xgzrsfz9
 bBEztyudy/D/yeHDoKtbeL4Ff3sgwppEDUz+Hyek4bim8/8me8oiFtX62JhPmaZeU+mHPaCD4HYXUw9gm+YryVM3/kowz5spcsGlGWuXxPFxfF6qOE0PkYFZSowe4d3wz7SKj/M4AIcjz8ZP3m/bkha+7bv9YM4/oaMZiX/6fsDpmeGzQu1Vnl2gnvJ1LowKQElF8G7FEkt++KN+yAyBa3L2J4dLC9l/B6ffFXLyGNa6/YyaC5tyypoNrmuQBJFFRLD7T6N6hVfCvmNydO3xpCJdd4lXFzqK8y94BmB7YE74yfcR9gK7FlmAiHf498hiWMm38MBbx7CH7+l352Ota/bmGU7wS5IFmWC9TIWXffvZOkJkm6mZx+AptUOMnBrTxprasrLwfXLC9GqD0jMkA3VoyOCJlRCFzhumUHtzl9kKR0aoAGjNDAKf5Ma2Mt9iq7mjFN1ooe+OhC1bVlyYiKSEDBqpu060gaAxY09Xr/eUrs8DnlGPMo0cfzBD6ijlPvLPCwYODivM/SG5BGtmjvNlKfWfJXAAj28f/RqOQVzgq/Y6ArWGUT7SLY1dja0pR3RKaTB4Px8Uiy50sa7ypDE8YyPafreBBq8Ld/6Y9QdL8Wpt5ff9k9lbQ2eKP/IzNg5O7ejG+5/K9NICs9qq6EMP1P2mc73DUa4aEcPxTdX9T08rsdsL0JFrnQXpB6pWzGC1kA3rwBEigY/59/0NotyxCJ2YPuZtvQu7jYX5nXZ0Pef+qffgCYtPFlFI8N6hapfPbTV56V95m6gi9eJ7GUrcW+tgelfugDOb9EiDseQ5Bfeg=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ackerley Tng <ackerleytng@google.com>

Track subpool mount lifetimes in the reference model and kernel helpers
so an unmounted subpool retains its minimum reserves and defers both
reserve release and teardown until its final detached pinned folio is
freed.

Add a test across all five subpool variants that pins a faulted page,
tears down the mapping and unmounts the filesystem while the folio
remains pinned, and finally releases the detached pin.

Suggested-by: Aveline Noir <jm5905938@gmail.com>
Suggested-by: Hanxiang Xu <xuhx@hust.edu.cn>
Signed-off-by: Ackerley Tng <ackerleytng@google.com>
Cc: Joshua Hahn <joshua.hahnjy@gmail.com>
Cc: Karl Mehltretter <kmehltretter@gmail.com>
Link: https://lore.kernel.org/all/20261125-hugetlb-subpool-release-v1-1-7398c24d09b0@gmail.com/
Link: https://lore.kernel.org/all/566ddeb4.2ad04.1a202302fe1.Coremail.xuhx@hust.edu.cn/
---
 .../selftests/mm/hugetlb_accounting_kernel.c       | 20 ++++++++--
 .../selftests/mm/hugetlb_accounting_model.h        | 40 ++++++++++++++-----
 .../testing/selftests/mm/hugetlb_accounting_test.c | 46 ++++++++++++++++++++++
 3 files changed, 93 insertions(+), 13 deletions(-)

diff --git a/tools/testing/selftests/mm/hugetlb_accounting_kernel.c b/tools/testing/selftests/mm/hugetlb_accounting_kernel.c
index 96fc8685925d8..ec57a9fae0733 100644
--- a/tools/testing/selftests/mm/hugetlb_accounting_kernel.c
+++ b/tools/testing/selftests/mm/hugetlb_accounting_kernel.c
@@ -101,6 +101,17 @@ static void close_pin_pipes(int pipes[MAX_PIN_PAGES][2], long *count,
 	*count -= nr_pages;
 }
 
+static void maybe_free_kernel_subpool(struct kernel_system_state *ksys,
+				      struct kernel_subpool *spool)
+{
+	if (!spool || spool->mounted || spool->detached_pinned > 0)
+		return;
+
+	if (ksys->spool == spool)
+		ksys->spool = NULL;
+	free(spool);
+}
+
 void kernel_cleanup_system_state(struct kernel_system_state *ksys)
 {
 	if (ksys->rm) {
@@ -109,12 +120,13 @@ void kernel_cleanup_system_state(struct kernel_system_state *ksys)
 		kernel_destroy_resv_map(ksys);
 	}
 	if (ksys->spool) {
-		if (ksys->spool->detached_pinned > 0) {
+		if (ksys->spool->mounted)
+			kernel_umount_subpool(ksys);
+		if (ksys->spool && ksys->spool->detached_pinned > 0) {
 			long nr = ksys->spool->detached_pinned;
 
 			kernel_unpin_detached_pages(ksys, nr);
 		}
-		kernel_umount_subpool(ksys);
 	}
 	if (ksys->h && ksys->h->detached_pinned > 0)
 		kernel_unpin_detached_pages(ksys, ksys->h->detached_pinned);
@@ -182,8 +194,7 @@ int kernel_umount_subpool(struct kernel_system_state *ksys)
 		spool->mounted = false;
 	}
 
-	ksys->spool = NULL;
-	free(spool);
+	maybe_free_kernel_subpool(ksys, spool);
 	return 0;
 }
 
@@ -469,6 +480,7 @@ int kernel_unpin_detached_pages(struct kernel_system_state *ksys, long nr_pages)
 			return -EINVAL;
 		close_pin_pipes(ksys->spool->detached_pin_pipes,
 				&ksys->spool->detached_pinned, nr_pages);
+		maybe_free_kernel_subpool(ksys, ksys->spool);
 	} else if (ksys->h) {
 		if (nr_pages > ksys->h->detached_pinned)
 			return -EINVAL;
diff --git a/tools/testing/selftests/mm/hugetlb_accounting_model.h b/tools/testing/selftests/mm/hugetlb_accounting_model.h
index ce0be310af920..58bbdea76d014 100644
--- a/tools/testing/selftests/mm/hugetlb_accounting_model.h
+++ b/tools/testing/selftests/mm/hugetlb_accounting_model.h
@@ -43,6 +43,8 @@ struct model_subpool {
 	long allocated;
 	/* Pinned folios detached from closed/unlinked files on this subpool. */
 	long detached_pinned;
+	/* True while the hugetlbfs superblock is mounted. */
+	bool mounted;
 };
 
 struct model_resv_map {
@@ -248,28 +250,46 @@ static inline int action_create_subpool(struct model_system_state *sys,
 		.min_hpages = min_hpages,
 		.max_hpages = max_hpages,
 		.available = floor,
+		.mounted = true,
 	};
 	sys->spool = spool;
 
 	return 0;
 }
 
-/* Mirrors unmounting. */
+static inline void maybe_free_subpool(struct model_system_state *sys,
+				      struct model_subpool *spool)
+{
+	long release;
+
+	if (!spool || spool->mounted)
+		return;
+	if (spool->used > 0 || spool->detached_pinned > 0)
+		return;
+
+	release = spool->available;
+	spool->available = 0;
+	hstate_return_availability(sys->h, release);
+
+	if (sys->spool == spool)
+		sys->spool = NULL;
+	free(spool);
+}
+
+/* Mirrors unmounting (hugetlbfs_put_super -> hugepage_put_subpool). */
 static inline int action_remove_subpool(struct model_system_state *sys)
 {
 	struct model_subpool *spool = sys->spool;
-	long release;
 
 	if (!spool)
 		return 0;
-
-	if (spool->used > 0)
+	if (!spool->mounted)
+		return -EINVAL;
+	if (sys->rm)
 		return -EBUSY;
 
-	sys->spool = NULL;
-	release = spool->available;
-	free(spool);
-	hstate_return_availability(sys->h, release);
+	spool->mounted = false;
+	maybe_free_subpool(sys, spool);
 
 	return 0;
 }
@@ -319,6 +339,7 @@ static inline int action_destroy_resv_map(struct model_system_state *sys)
 
 	subpool_return_availability(sys->h, spool,
 				    unconsumed_resv + unpinned_alloc);
+	maybe_free_subpool(sys, spool);
 
 	return 0;
 }
@@ -495,7 +516,7 @@ static inline int action_unpin_pages(struct model_system_state *sys,
 	return 0;
 }
 
-/* Mirrors unpinning detached folios after close/unlink. */
+/* Mirrors unpinning detached folios after close/unlink (and possibly umount). */
 static inline int action_unpin_detached_pages(struct model_system_state *sys,
 					      long nr_pages)
 {
@@ -520,6 +541,7 @@ static inline int action_unpin_detached_pages(struct model_system_state *sys,
 	sys->h->allocated -= nr_pages;
 
 	subpool_return_availability(sys->h, spool, nr_pages);
+	maybe_free_subpool(sys, spool);
 
 	return 0;
 }
diff --git a/tools/testing/selftests/mm/hugetlb_accounting_test.c b/tools/testing/selftests/mm/hugetlb_accounting_test.c
index aa05d2073ab19..5e5cf51ac4d75 100644
--- a/tools/testing/selftests/mm/hugetlb_accounting_test.c
+++ b/tools/testing/selftests/mm/hugetlb_accounting_test.c
@@ -812,4 +812,50 @@ TEST_F(accounting, shared_pin_outlives_file)
 	ASSERT_KERNEL_MATCHES_MODEL();
 }
 
+/*
+ * Test pinned shared folio outliving close, unlink, and umount. Unmounting
+ * immediately releases remaining subpool minimum reserves while the subpool
+ * object stays alive until the final pinned folio is released.
+ */
+TEST_F(accounting, shared_pin_outlives_umount)
+{
+	ASSERT_EQ(kernel_mount_subpool(&self->ksys, variant->min_hpages,
+				       variant->max_hpages), 0);
+	ASSERT_EQ(action_create_subpool(&self->sys, variant->min_hpages,
+					variant->max_hpages), 0);
+	ASSERT_KERNEL_MATCHES_MODEL();
+
+	ASSERT_EQ(kernel_create_resv_map(&self->ksys), 0);
+	ASSERT_EQ(action_create_resv_map(&self->sys), 0);
+	ASSERT_KERNEL_MATCHES_MODEL();
+
+	/* Reserve, fault, and pin 1 page. */
+	ASSERT_EQ(kernel_reserve_pages(&self->ksys, 1), 0);
+	ASSERT_EQ(action_reserve_pages(&self->sys, 1), 0);
+	ASSERT_KERNEL_MATCHES_MODEL();
+
+	ASSERT_EQ(kernel_allocate_reserved_pages(&self->ksys, 1), 0);
+	ASSERT_EQ(action_allocate_reserved_pages(&self->sys, 1), 0);
+	ASSERT_KERNEL_MATCHES_MODEL();
+
+	ASSERT_EQ(kernel_pin_pages(&self->ksys, 1), 0);
+	ASSERT_EQ(action_pin_pages(&self->sys, 1), 0);
+	ASSERT_KERNEL_MATCHES_MODEL();
+
+	/* Close + unlink: page 0 survives as detached pin in pipe. */
+	ASSERT_EQ(kernel_destroy_resv_map(&self->ksys), 0);
+	ASSERT_EQ(action_destroy_resv_map(&self->sys), 0);
+	ASSERT_KERNEL_MATCHES_MODEL();
+
+	/* Unmount defers releasing subpool reserves while a pin remains. */
+	ASSERT_EQ(kernel_umount_subpool(&self->ksys), 0);
+	ASSERT_EQ(action_remove_subpool(&self->sys), 0);
+	ASSERT_KERNEL_MATCHES_MODEL();
+
+	/* Unpin releases the folio, subpool reserves, and final subpool ref. */
+	ASSERT_EQ(kernel_unpin_detached_pages(&self->ksys, 1), 0);
+	ASSERT_EQ(action_unpin_detached_pages(&self->sys, 1), 0);
+	ASSERT_KERNEL_MATCHES_MODEL();
+}
+
 TEST_HARNESS_MAIN

-- 
2.56.1.987.g2ec0ab4260-goog



