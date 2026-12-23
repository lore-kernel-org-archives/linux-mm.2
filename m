Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6B21E606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 16:35:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CW0KnDps
Received: by kanga.kvack.org (Postfix)
	id E04936B05B4; Wed, 23 Dec 2026 11:35:12 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DB4FB6B05B5; Wed, 23 Dec 2026 11:35:12 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CCB1E6B05B6; Wed, 23 Dec 2026 11:35:12 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 98A6C6B05B4
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 11:35:12 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id DBE251607DF
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 16:35:11 +0000 (UTC)
X-FDA: 85575797622.13.1CEB039
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by imf08.hostedemail.com (Postfix) with ESMTP id 4DBC71601B1
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 16:34:15 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=CW0KnDps;
	spf=pass (imf08.hostedemail.com: domain of 3BvgrawkKCAclhnslzoh3nvvnsl.jvtspu14-ttr2hjr.vyn@flex--eagleshaw.bounces.google.com designates 209.85.160.200 as permitted sender) smtp.mailfrom=3BvgrawkKCAclhnslzoh3nvvnsl.jvtspu14-ttr2hjr.vyn@flex--eagleshaw.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798043658;
	b=8mY9JEn5Xu6vEW8SRMh/FzpC+7snHn5rpiqmLhpyWkBwEj1VB4xXjmafBJ5CCVMRme078/
	e/9JOigGfTwFGCl6YTvT94PbEZJY6qiZbIUyY8M6bZlRBg8rvh+eGd478+3EfwBrreZxwM
	xulZpofl5LbrdzA2zOkYVf/gTuMQx2k=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798043658;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=GiyUwvmu41T+VnxY9Y4fkDPUFNXHFYi1YqvjEIkuqtM=;
	b=jMR0MGO5wFqiEBXSF/vw0/659+2gEgQJ7P6rubtSqjDCDTeARzr2eluKt50Mt63/VS6kVW
	orVMUISlBQwwpFGPSx9D5p2rg1DfPL2ZdH3H49s4EydlOoiuqoBb80h6qPgo7kKhI4+9cB
	HZv3ykrDB3hF3rkrzVJwqBRijGYW01U=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=CW0KnDps;
	spf=pass (imf08.hostedemail.com: domain of 3BvgrawkKCAclhnslzoh3nvvnsl.jvtspu14-ttr2hjr.vyn@flex--eagleshaw.bounces.google.com designates 209.85.160.200 as permitted sender) smtp.mailfrom=3BvgrawkKCAclhnslzoh3nvvnsl.jvtspu14-ttr2hjr.vyn@flex--eagleshaw.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55f803d850aso33821021cf.2
        for <linux-mm@kvack.org>; Wed, 23 Dec 2026 08:34:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798043654; x=1798648454; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GiyUwvmu41T+VnxY9Y4fkDPUFNXHFYi1YqvjEIkuqtM=;
        b=CW0KnDpsFi7pmEH1E07y2HZMJqETdXz0j4hQgzVvWFuAdIKDgyG0RUmIeEDPUTbcUa
         QhMmdSBge3Ae9vw3BN9Yl9DGEvwXtzXMs8v7MWCbppJyz8CFKMUhKCuhIJ2JL0JYIMMm
         rOLdhDdHQ0PLGsmethZj27Jva0Yzy+kJq8KEGsLp/rBoclXoK/F9/4oqkiLWvpsC5ZmR
         2qNUAUloGpxA3GAkHKVtJq5s3tMQJStRWmFudoUlSlu3lGNqlYJNw67R3Y2UmliQG1JX
         j4/55x6wd11wk0fSiKSv7V/HgxMz8rvXwDgdWGO/E6/kniWrbsqLPp0bC+A2RCtlSexU
         Chfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798043654; x=1798648454;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GiyUwvmu41T+VnxY9Y4fkDPUFNXHFYi1YqvjEIkuqtM=;
        b=L4ym1RULW3Jue0+h1F/1wp4+cFLQgNEpgu+XNHmgGha8RZ+3kdb9NztqvuZkYhrC62
         JzPWLTmBokjjEavWEHRFvw9LB8ADqv1xtd2nX1a+gDdPckpSXoNGHF7pU2yfBZ2mYUGQ
         O8adsmFtqvt/CTu4BFCPkFRifqyC1QPMk3R5Huo9T9b3qHe8jgJHJJS64oitw/I2WCPX
         wiR5zxQJ2RBOxWXE4EE7Edo5Zo+ad6q8VhIJmSRQgBqtKX3cv5dSgm0KYHdgArLKFHC7
         +H89qmo76a5+RDutmPQqjNquiNo7HOLqn5UEmT3Mxr5ZEB7QywCCsNwiwlVRbDSv7J85
         8Wxw==
X-Forwarded-Encrypted: i=1; AL+hErGijvupAD2KG4QcGNf7eIf6kwCi3hT1lEUcUeCj9nunpYhyStypc1Yj2mZpn3IwuM0b5LHKDc5+Mg==@kvack.org
X-Gm-Message-State: AB4q+uH0/x+gsjI5wfG5D5qSmH/j5dbhvZqdYUtRmLomsZZsoVkRaUtO
	czkuA6wfnjLGhcpo6ud4bjIeZZCLHYvaTbEJAyXPnYz8E71VBJByUASqUiAVndMGTdSjzQZG6oN
	9Z+Kyo+WZceVQVrL3Xw==
X-Received: from qvre2.prod.google.com ([2002:ad4:42a2:0:b0:924:8347:35f3])
 (user=eagleshaw job=prod-delivery.src-stubby-dispatcher) by
 2002:ac8:6545:0:b0:560:8bda:5b8 with SMTP id d75a77b69052e-5608f48d6e8mr106786011cf.54.1798043654311;
 Wed, 23 Dec 2026 08:34:14 -0800 (PST)
Date: Wed, 23 Dec 2026 16:34:12 +0000
In-Reply-To: <20261117155431.1654298-1-eagleshaw@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261117155431.1654298-1-eagleshaw@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261223163412.2131173-1-eagleshaw@google.com>
Subject: [PATCH v2] dma-buf: heaps: system: zero pages after set_memory_decrypted()
From: Ying Xiao <eagleshaw@google.com>
To: Sumit Semwal <sumit.semwal@linaro.org>, 
	"=?UTF-8?q?Christian=20K=C3=B6nig?=" <christian.koenig@amd.com>, Philipp Stanner <phasta@kernel.org>
Cc: dri-devel@lists.freedesktop.org, linux-mm@kvack.org, 
	linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org, 
	linux-kernel@vger.kernel.org, "T . J . Mercier" <tjmercier@google.com>, 
	John Stultz <jstultz@google.com>, Benjamin Gaignard <benjamin.gaignard@collabora.com>, 
	Brian Starkey <Brian.Starkey@arm.com>, Marek Szyprowski <m.szyprowski@samsung.com>, 
	Jiri Pirko <jiri@nvidia.com>, Jason Gunthorpe <jgg@nvidia.com>, Jacob Moroni <jmoroni@google.com>, 
	Xuehao Hu <xuehaohu@google.com>, Ying Xiao <eagleshaw@google.com>
Content-Type: text/plain; charset="UTF-8"
X-Rspam-User:
X-Rspamd-Queue-Id: 4DBC71601B1
X-Rspamd-Server: rspam03
X-Stat-Signature: dyhwrwobqd5uqgo94g3juknunuihtcui
X-Spam-Status: No, score=-27.0 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798043655-634387
X-HE-Meta: U2FsdGVkX1/XLpvfG/hhEUWg5GVWDqOd9xO4Pbs0pM0HNc399tYBLPoTpS/RGd/LL1rEdOFd2+N2VdqxkGGp6GT46G+dgy9fpbl1d6sbWhseUwlBt0iTkV+5mB5gh5axkikVdPqv1VUmu+qDgAEYt3McYNaZEkMd7ncduWi5AfdyLHKxiayAo85Y7mVbuRul9iyVnonFYTz0V02MPkMRICU1TIBhFjekuTT5chT6n2pbCESUOaX5gNSS0yZo8HCLX6gEv/sbZVeGhDgdRrHCCBk1Gwf7YidYNy2r/76tpN6dbZ/RDhCXabLJJ4z+TfnJXH1M3z9WHnA6MDXxmbbRZ9wYC0TaecNNeI3Ix3Ouc4Q5Ix/qRkL2geTC22jjXkKyyalWo4ObG+OhUqEq0shLSkpxIZpX6ZpCfvG4ql5HviNR69bvrekjJ2fl4R00lkOhWYnmlXEjOzDBifAq1EL+NNqArAVGDULQrVK6RxK48sIJNTF0Om0Ik1dQon2k+sgI6fH5zYzSnR0+AI7Eory6qfouJptwRij6jfRC2RtbGa6vGXO5phV+cj/5X3wFr0iGmPPZwWjUGVcKZSNhHdLNQO2vt06HNMbFTw7G+cevFLzLuGlVsymbqDZ8wxGlZqkaVqIwKrBFleSy+n36Iw7O1YuSCXQjBJTIXd8PLQXzcw6jWhx9Kf+76C+GQWmHElyZ1b/7wVGi8wbNShRYIXKJSO0LWb0yYiRQ3MfTcl51YxvIQi9ef6D0Xrn05AaMJczOpXjPxqJNyXWTnNFRyLRha2e2IGs1lSaem7qbndSLQ9eIzWRplj9EZPOTKeq5XzF69KDL9UUzsD+RzSmxVFmbAi0Kp5p4tOGFsotEQsemI+7Lt3wMUt3tfsQSEDU8OinUr3Uxyn6WXuCoNUopHn/wQufUqtEHoOsZTixHgv4oQc740u7QOIFCHiedxmJRT3bRxCYmejbvMVk6X74nzC4
 a5FwfCdY
 5sha0jexMfwM47hWz83xDGW28xet1itrIjqEQbp/Q/icnVlSFrJmk5WQfCzpMLWucYU4qjbPVfTm9ZL7tNSu5QN+CvP2VEKHovTvXOTKyoaf/bNBH959TKcRgg3ZuZJKkDau7/r0Ec+aPOgXdAEs9Iw41yrgBAIli1Hqljmxg5ajRKhXd13iKg22UxCeLSca8VXsquxb37d9U48EXCG2NjxMYUan2nneQMPYcaXiroJZ52wLaCBPdWq0MhPgXFGV3EWABu8cgykld3vvc/yIK0z8I6Laqhm2Dc7qJ6By/S+BswXKukgzuCsJCIqhorG6ZLXPF0XyOMyR0aDmez+ekVfBxj74Va+xZp1DvoMBmkMse8h/qfnvZ/tZnTn9Bmrl6GHRNTTJt/+MH6+dC0qI2np9rprSnnerA4eOQVJM/3v8MiO/JBaefLGZE6okjVsB81hApR/owIGY+pLIGHZJbmtDFkHVWAvA/gO7+5kzyoH1XUCewmQ8Aa8O203x8mIysjsbgiGRJAUjiLyQ1uz0vdAHB1GEQ0exOLJDq46FF0szZe+HdfT1XX+wSUUl7/kogq3I/xzJHPMt4YDv5c9EPqG0sVgwZkRLKaVMVuApua8yq8MfiUEu8RMkeJex/bxruSxWhQzZ3jNdfgpagHq1cl6iywOsvlOcS6+FqMXrsQ7IO5arWKtFFHD+dBNYVVQVKZ+lqSgUOWzsbxHpx497zKfCxznDBJaP/rfz5HXshgleswYNRVTe6JEb9z2iJSxkJvQwtz2NyYrQhH/hoVdZjWDWSkyIP4YX9aqPsNA6E3CWkdg2OA2TtFmXan9BRDnKubUkBVdnigKjp7wzhoGkWA2qJ6CDQGBZ2Ui9REQnZjPYQGz8=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

system_heap_allocate() allocates pages via order_flags[] with __GFP_ZERO
while the direct map still has the memory encryption bit set. For the
system_cc_shared heap, set_memory_decrypted() subsequently clears the
encryption bit without re-zeroing, leaving ciphertext in DRAM on
confidential computing (CoCo) guests instead of plaintext zeros.

Keep __GFP_ZERO during alloc_pages() so private guest memory is zeroed
before becoming visible to the host on platforms whose
set_memory_decrypted() preserves page contents (e.g. arm64 pKVM and
s390), and zero the pages in system_heap_set_page_decrypted() after
set_memory_decrypted() succeeds.

Fixes: 78b30c50a7ac ("dma-buf: heaps: system: add system_cc_shared heap for explicitly shared memory")
Signed-off-by: Ying Xiao <eagleshaw@google.com>
---
Changes in v2:
- Drop the `flags &= ~__GFP_ZERO` optimization in alloc_largest_available()
  that skipped encrypted-side zeroing for cc_shared pages; on platforms
  whose set_memory_decrypted() preserves page contents without pre-zeroing
  (arm64 pKVM and s390), skipping __GFP_ZERO exposes unzeroed private guest
  pages to the host between set_memory_decrypted() and memset().
- Drop v1 Reviewed-by/Acked-by tags due to the allocation change.
- Link to v1: https://lore.kernel.org/all/20261117155431.1654298-1-eagleshaw@google.com/

 drivers/dma-buf/heaps/system_heap.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/drivers/dma-buf/heaps/system_heap.c b/drivers/dma-buf/heaps/system_heap.c
index c8959eadc71d..08881bf76e74 100644
--- a/drivers/dma-buf/heaps/system_heap.c
+++ b/drivers/dma-buf/heaps/system_heap.c
@@ -72,11 +72,19 @@ static int system_heap_set_page_decrypted(struct page *page)
 	int ret;
 
 	ret = set_memory_decrypted(addr, nr_pages);
-	if (ret)
+	if (ret) {
 		pr_warn_ratelimited("dma-buf system heap: failed to decrypt page at %p\n",
 				    page_address(page));
+		return ret;
+	}
 
-	return ret;
+	/*
+	 * Clearing the encryption bit does not clear DRAM, leaving ciphertext
+	 * from when the page was encrypted. Zero it now that it is decrypted.
+	 */
+	memset((void *)addr, 0, (size_t)nr_pages << PAGE_SHIFT);
+
+	return 0;
 }
 
 static int system_heap_set_page_encrypted(struct page *page)

base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
-- 
2.98.0.rc2.307.g244b56dba8-goog


