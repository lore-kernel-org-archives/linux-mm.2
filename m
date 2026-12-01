Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7A3B8606A320
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 01:52:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UMpdW0sO
Received: by kanga.kvack.org (Postfix)
	id 15CC06B05B3; Mon, 30 Nov 2026 20:52:55 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0BF8C6B05B4; Mon, 30 Nov 2026 20:52:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E7B826B05B5; Mon, 30 Nov 2026 20:52:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id BF4C66B05B3
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 20:52:54 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 57106A8B9F
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 01:52:54 +0000 (UTC)
X-FDA: 85493740668.26.A034C8D
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	by imf22.hostedemail.com (Postfix) with ESMTP id 873ACC0007
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 01:52:52 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=UMpdW0sO;
	spf=pass (imf22.hostedemail.com: domain of ericcurtin17@gmail.com designates 209.85.128.47 as permitted sender) smtp.mailfrom=ericcurtin17@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796089972;
	b=ZdxJhIM6EIos+z+0oXOgwzv6LYg07vSb0OoVq5YnKwTLvGHE1+AxuHpkHMh7StrjmOuXYS
	wKnJg6U6jufmBm2zLPCV3arad4RX4QGNzvzCGAKGJu0s8Jl9wg8qbvvl2dQtniC9I6/Fjs
	EISNkdAniUOFPIqAb9qoqkMrqvq7UgQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796089972;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=T4muj96OKxoDyynstZlFtabHzduGJkU9819DzpNMkSA=;
	b=1r38mGcvpGTaJEiZNx7RJ/F0EgOLtMzUPZVr+jksqPrNPtwK2AJp1cOEYsYjG/vvgwH+bA
	dVOKSGUpCydZX9htQTHUqF7MiCYu8FiGQtQuBKyykEvqABsDHN97QTOs+tIoqkeFSaG0eK
	lE3GK19gTEDVYf2fQ3HLia3iBf0ETNI=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=UMpdW0sO;
	spf=pass (imf22.hostedemail.com: domain of ericcurtin17@gmail.com designates 209.85.128.47 as permitted sender) smtp.mailfrom=ericcurtin17@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4a207b02a2cso80083845e9.1
        for <linux-mm@kvack.org>; Mon, 30 Nov 2026 17:52:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796089971; x=1796694771; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T4muj96OKxoDyynstZlFtabHzduGJkU9819DzpNMkSA=;
        b=UMpdW0sO7Y4UdKCybihYdCob7oiVlNyJSBA286sFJIAkz+yzg7cHgxr+/oXKLC+h6r
         6bUocizwchH5jea9nmkfkSI4Rt5MycRmLQaH91nM4PM5frBMVKMjNT0ucl3k5qBKGaYI
         ZQV8+uoT72xgkhmjUfaWOCdJgv6dXV5Hv0pLAW1BVznTIQ7xIF59fcYLD8RD2IQK0lhi
         mTa5TRl/j4LrAYnGnX2x427ulPPP+YIvytdBH+ijbiMxxm1y7k0/PT1L4wCN4XSQr1f3
         MvqDoZtSWNeTDWl3HEVXPviAqaRPbN4DBWXopEmP8Xvq1QWTc4GGKYasV42rSwmFuu9N
         Rwdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796089971; x=1796694771;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=T4muj96OKxoDyynstZlFtabHzduGJkU9819DzpNMkSA=;
        b=YpGnTdXywz95iia9YtCgtgR4AsgusuIi7LlBWjmhdFcG5svuGKF81iCO8nUxfcCkBM
         ChdDRBoaRi/RTlzHHVWfDbkkJJySyzaXvgITHGN5SZd3HJWiXQIFZ5x5s9lWhxRh9X83
         28cqfRVpLB6zpDqc+sVJQALJsOynkAPWSCbe81tx8f4wzZqxIpgkUpigKQ4nrM4uFTeP
         4GeZTy6VDmdKWyxvUhl0kAREg3ZIuoaq2NYAoOohSSQwXYx2S964aDtp2nsu6//VM1Re
         /aph+7zmsUixymHFOQhTPTE/2VbQlseeZrVatI9pry1SS+GA+EQFlvZgNfWwXepkT/+H
         eg8g==
X-Forwarded-Encrypted: i=1; AL+hErF94L7Bq5hjfSKlLXnsl0pNU5MR0fA4eHIf0xnKt9yMF3o+ww02/JVTSqtqfCiA3vzqmTjVlSi/OQ==@kvack.org
X-Gm-Message-State: APuU4Z+LQS7BG617qbvLOC5qx+p7K4MS73d4ePzYNTzsqeSKNu+bferR
	IEx2DhmV6KMIiOvWYesD6lbrZZdqswDwBakeDQHOhPLKMS7qR2/oWKDM
X-Gm-Gg: AZFdTZftrSGVz/0sPFEvgZORiowKMpXH2Iu1gsUvzwK6zO91R5coYW2MqFOIOwB8LFl
	jkfch6ygYLN1uk3iSbOpHVKn8seTpcmmaoHKmXFD7A5mk7n+vC8kHDE7DJ79DDIB0XLmMYRJg0p
	2xXJ1RFq9N+vI362JloGFW8uNF+tDh2+So4ijL4cr90l7Kzlox/TNcMD9eAbKknqcNzp2F9gf2C
	+riA5Lweh03kqX3oiYYbU9gI+iBtrncsEk/9QiGHxC4ldbiv4FGou5ZHf3YiX6ZIJNMEGb9LWez
	sd9Qv8j/O8jgs2SegckwVQejmg2BPZT1BCXRhatKV3VURU2YF/m7uV72fh9tClBpLq0O3J+dp/Y
	3v3K75077JMiGd7a6fClGa3ol9KE6MyIcEJIUzMeCa38KgoYZ97gCgqZHiqB3YZyG2RHYR40O0p
	oxdeU1AJm+tdvRMfKSlhM1mk3nJ9mVX/XbEBFtfzvA2zcTBXUPlZmbFuUZXcoef9NVLZJo3b7z0
	azXIIeDgU32q2AN9TRCCYe4QX0tOdb3g+f5c1UYgxqITsXpBoy36diXCiFazU156QboIAoSpLCD
	2r+AcKd31XCenuN6WUU3oKLW7hb7TvYeXnntxg==
X-Received: by 2002:a05:600c:3113:b0:4a2:267:25b3 with SMTP id 5b1f17b1804b1-4bb8882a4b9mr748148515e9.35.1796089971194;
        Mon, 30 Nov 2026 17:52:51 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884911e3sm1199037055e9.6.2026.11.30.17.52.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 17:52:50 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-arm-kernel@lists.infradead.org
Cc: Eric Curtin <eric.curtin@docker.com>,
	Vlastimil Babka <vbabka@suse.cz>,
	David Hildenbrand <david@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Brendan Jackman <brendan.jackman@linux.dev>,
	Zi Yan <ziy@nvidia.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	linux-mm@kvack.org
Subject: [RFC PATCH v2 04/43] mm: page_frag: Add _MIN/_MAX variants of PAGE_FRAG_CACHE_MAX_SIZE
Date: Tue,  1 Dec 2026 01:51:36 +0000
Message-ID: <20261201015240.1017259-5-ericcurtin17@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201015240.1017259-1-ericcurtin17@gmail.com>
References: <20261201015240.1017259-1-ericcurtin17@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 873ACC0007
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: 7fehibhkjac9aidtiq16cbsonrb3b4cb
X-HE-Tag: 1796089972-125140
X-HE-Meta: U2FsdGVkX18KiDN7J8kKi7i+SNJyRqa3ZTrlcUw+mJ59ziCsKbyiqEBGSwqcygDf7qKoAbFRM0j1SYbLvMZ4QJAy1iOhQrSraKrDUy22dykogmTf7KrdkTTbAHqO0Bj3ND2gxFUNQ/NFc8X6YizHPcd1aVs6VZt0ivJ9wrkYkWFQfnQueSlsBili5A2trSH8nDk7GMk/A7SykcXrrx2k1pd9bkUQUzeAsAKRTGzDBe6OKhCzf/qjf49u997GQ/zI2BjXOdJFjO0JWlFvsuFxdqCJLwi0vteAAJA98RYTMBcUpWAxHmZD+/NfaqI8G977sCEGLSfH+aQPlfetS3fXgongvHh1AGA4ffUZc8O5j5iFVUOCIALOQICDJ9xnv2nmaO2FRP0dycm60Rct4LJrDAExn3pGRXd7kslSowMVWbrEMSWMD9w2dRCSj0GNdZ0A3Nz84fiFVoymNhEzS1NfdnraZrQUK9iSzpAZ1YGQajPpe8oo+onQPZmStksQOGAFSPJXeS7O5/GVojByaLnDmz32wZDr+cK8hqCdw3pRQ1xi+3309H9aFvgx03Bs9fEqsZyKg8h7oipjvkVSCEBO7FJNjultNzlMFKZD04Y4Ku2DgaIL4kMNB2oN8xnT8Khd7dVMCFE6v/2i/mo7YVWz7jZ75/6KZvlgcP+u33m/gE79V4mcvWbPYEyGwsV6PILFIr/kvIt+HRcpwzvGtwDzp+p2Nekrs+ElEUX1ofq/7xM7iBmo/Mx58VBmAYwpQCOk5TzXkctEXvZN62rcIzYnT91clR9yyOVsxIgrK0VYC2N1R9v0jrisBXmnJrS8/1EAzuxEbqkIcXcgiiaMZtBnS3pWXufk3v57a0aTBYuRiXFpM7nvnGQfs9zgLhk3J3wv9XJpFDO8Xol490tnt2ocGS4gf0AdST6BeSS9BU9VHR6ziUI4y/jZ4tTkWPcQkK0EvE+Vp8364H5v3XJzsSz
 z1wgs1qm
 C0wCnwgtAQphXvEWk53pD9NQJCcCVxqotddu3qergMsCUZH9jnb3ja45Htk7AGHYgUW5vSGmL5VZ+Yp9Qc5GqOTvlIXK5wSXK3V7xGzI/nlriqxAxR/SIWK77eT78roEYmFfxrtN+A6hFPrKLNcTCqrX1v3RNF/UtgQJ/djXy3b4er5cuGyA34jdEblDUwyM6Uy3dvEV3Yrmue2c3RlRMfsDdz0kDkZv0AADVH7xevHIfEcz11IfcusnZZ2zyFxxqxXlkFBFdo41yq2lNFckiVWE1SW4qtn1kI8f09A2NiSVdpvsIwzFddl8rhobJM0ZJmZwNsQJyPjsUArnTS04QylFSJvX826E42bPcnvesF9vqpXYbXwy0TVRBetZ/Uny3Wtw/56mTqczjeAiwLqjCCDUnt/LIKyX4VpbD28bnqSpfBbtE5r9ejR7EOJhqAvhiEYO7v3Ea2kzM6MKF113llEvkXaEkuioZtLvX7PWtDcLrOnX3jdXFqU0pS4GrRG2j1ummoVHexu/UC218obh9eHeo6LckFLaxQZogwuUA3ag2/+1xjAcYgBjwa79M6HhxDLSfQ2Uwn5kN98/Dx4/rDOtRyxmQFORxCehfj03hxQlDdhDiFHzCPxB/7wblcZcUBwL8Kdw+ucOonFO3stic1dEuGWSHpMTRELtIJybPc5h2f1nXgQ+gjvv8e6pLBNpSXD2Rwa5Bn578+m+yUbi/NINPri/vLmV0lWq9GaehDurcVWCnCw5HnO5K2xrK6wnTZwO6gfkYIF+u2wVIH56StK9qF6sGIku85GeO
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Eric Curtin <eric.curtin@docker.com>

PAGE_FRAG_CACHE_MAX_SIZE is derived from PAGE_MASK and, with boot-time
page size selection, is not a compile-time constant. It is needed both
where a constant is required (struct layout, preprocessor conditionals,
BUILD_BUG_ON()) and to compute the allocation order at run time.

Make PAGE_FRAG_CACHE_MAX_SIZE, and hence PAGE_FRAG_CACHE_MAX_ORDER,
follow the runtime PAGE_MASK, and add PAGE_FRAG_CACHE_MAX_SIZE_MIN and
PAGE_FRAG_CACHE_MAX_SIZE_MAX, computed from PAGE_MASK_MIN and
PAGE_MASK_MAX. Use the _MAX variant for the struct page_frag_cache
layout and the _MIN variant for PAGE_FRAG_CACHE_ORDER_MASK and the
encoded_page_create() order check.

No functional change for compile-time page sizes.

Signed-off-by: Ryan Roberts <ryan.roberts@arm.com>
Acked-by: Vlastimil Babka <vbabka@suse.cz>
Signed-off-by: Eric Curtin <eric.curtin@docker.com>
(cherry picked from commit ef68b4f691a7bb68097fb285c111ac88caeb107c)
---
 include/linux/mm_types_task.h   | 6 ++++--
 include/linux/page_frag_cache.h | 2 +-
 mm/page_frag_cache.c            | 2 +-
 3 files changed, 6 insertions(+), 4 deletions(-)

diff --git a/include/linux/mm_types_task.h b/include/linux/mm_types_task.h
index 704c3c31d11d..2f760f472e19 100644
--- a/include/linux/mm_types_task.h
+++ b/include/linux/mm_types_task.h
@@ -44,7 +44,9 @@ struct page_frag {
 #endif
 };
 
-#define PAGE_FRAG_CACHE_MAX_SIZE	__ALIGN_MASK(32768, ~PAGE_MASK_MIN)
+#define PAGE_FRAG_CACHE_MAX_SIZE	__ALIGN_MASK(32768, ~PAGE_MASK)
+#define PAGE_FRAG_CACHE_MAX_SIZE_MIN	__ALIGN_MASK(32768, ~PAGE_MASK_MIN)
+#define PAGE_FRAG_CACHE_MAX_SIZE_MAX	__ALIGN_MASK(32768, ~PAGE_MASK_MAX)
 #define PAGE_FRAG_CACHE_MAX_ORDER	get_order(PAGE_FRAG_CACHE_MAX_SIZE)
 struct page_frag_cache {
 	/* encoded_page consists of the virtual address, pfmemalloc bit and
@@ -55,7 +57,7 @@ struct page_frag_cache {
 	/* we maintain a pagecount bias, so that we dont dirty cache line
 	 * containing page->_refcount every time we allocate a fragment.
 	 */
-#if (PAGE_SIZE_MAX < PAGE_FRAG_CACHE_MAX_SIZE) && (BITS_PER_LONG <= 32)
+#if (PAGE_SIZE_MAX < PAGE_FRAG_CACHE_MAX_SIZE_MAX) && (BITS_PER_LONG <= 32)
 	__u16 offset;
 	__u16 pagecnt_bias;
 #else
diff --git a/include/linux/page_frag_cache.h b/include/linux/page_frag_cache.h
index 49a0b0b51446..5ce206c892f7 100644
--- a/include/linux/page_frag_cache.h
+++ b/include/linux/page_frag_cache.h
@@ -8,7 +8,7 @@
 #include <linux/mm_types_task.h>
 #include <linux/types.h>
 
-#if (PAGE_SIZE_MIN < PAGE_FRAG_CACHE_MAX_SIZE)
+#if (PAGE_SIZE_MIN < PAGE_FRAG_CACHE_MAX_SIZE_MIN)
 /* Use a full byte here to enable assembler optimization as the shift
  * operation is usually expecting a byte.
  */
diff --git a/mm/page_frag_cache.c b/mm/page_frag_cache.c
index d4419caa0c06..7f1eca0b9955 100644
--- a/mm/page_frag_cache.c
+++ b/mm/page_frag_cache.c
@@ -23,7 +23,7 @@
 static unsigned long encoded_page_create(struct page *page, unsigned int order,
 					 bool pfmemalloc)
 {
-	BUILD_BUG_ON(order_base_2(PAGE_FRAG_CACHE_MAX_SIZE >> PAGE_SHIFT_MIN) >
+	BUILD_BUG_ON(order_base_2(PAGE_FRAG_CACHE_MAX_SIZE_MIN >> PAGE_SHIFT_MIN) >
 		     PAGE_FRAG_CACHE_ORDER_MASK);
 	BUILD_BUG_ON(PAGE_FRAG_CACHE_PFMEMALLOC_BIT >= PAGE_SIZE_MIN);
 

