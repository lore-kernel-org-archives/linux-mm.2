Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5043B606A333
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 02:52:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xcxIdhM4
Received: by kanga.kvack.org (Postfix)
	id F02116B05C4; Mon, 21 Dec 2026 21:51:58 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E18DB6B05C5; Mon, 21 Dec 2026 21:51:58 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D2EAC6B05C6; Mon, 21 Dec 2026 21:51:58 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 7D4256B05C4
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 21:51:58 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id CC96241772
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 02:51:57 +0000 (UTC)
X-FDA: 85570094274.10.B259BBB
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	by imf20.hostedemail.com (Postfix) with ESMTP id 07E291C0009
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 02:51:55 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=xcxIdhM4;
	spf=pass (imf20.hostedemail.com: domain of lianux.mm@gmail.com designates 209.85.210.180 as permitted sender) smtp.mailfrom=lianux.mm@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797907916;
	b=c0aTqdc9G7OmlRXpT7k7yUEB7qBgCCbE0xptwttBDtDch8csl/KVkqaZr+jnwtUfFolL0H
	BSeG4oJrKP+4O+1wW4BpOkV9AVhINJNzG4vQqs4540mUP7Wd0lbZvQPcVjJ2hkyMOIm8HJ
	r9E8g4GLVgFti1/bYg8yRJxcd6kwyqg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797907916;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ZZYXw8NbJ3rIItTTm3q+ScbbMMKbh6IyjFZPAN5tSEc=;
	b=bvorlxF1mQeTVLeoJjoWLglOiB6TEQU1jcSMJ3/7CXlbLIsEMhmWfhjSUnLkFi8BmlgCUJ
	GBkLXnxAmgFNoFqpvjrkkgbN6g3yRxNQ0Qtzu27HjW3gA/hyjOjqh5KBdcLEf7heNZUka2
	zysRCxLmqKlMyb/tqtZxhCXXQov2OhM=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=xcxIdhM4;
	spf=pass (imf20.hostedemail.com: domain of lianux.mm@gmail.com designates 209.85.210.180 as permitted sender) smtp.mailfrom=lianux.mm@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8f24950ad78so181585b3a.0
        for <linux-mm@kvack.org>; Mon, 21 Dec 2026 18:51:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797907915; x=1798512715; darn=kvack.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZZYXw8NbJ3rIItTTm3q+ScbbMMKbh6IyjFZPAN5tSEc=;
        b=xcxIdhM4JZsa63fnQ3wH6+31o3IVhATXr3N9kPxkQrflMpYgdsCKR746Gs/vyioafU
         QbM8HZG6czYfECqi3UV5bbK4av8wdBvSJRmeQFnwA+Z1UO7eOaSAyVxXpFjHI5R2Wubd
         lgPp8pm7gMC+J/V/O4Sg1jcLN2z2sqaeqsBfdQxFp35pncnctTCNaCZlCmp+hIXA09zn
         Agt0sM3/JDcj/sBUP+mlGyan/6mPea+MAsrpFiQJYnskreAvaSpktVqN/3QClMHCj+LU
         vnYJ/JOT3oIZellp9Qs6nNRs52SY2dp85KYykfNXKl08QFS2o5fL3RzA/lH6qU//K6Ar
         FqJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797907915; x=1798512715;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZZYXw8NbJ3rIItTTm3q+ScbbMMKbh6IyjFZPAN5tSEc=;
        b=r2GQXJ+sK76AdcgLd+SGLQ8ScmZR3TtOrl6BdolUd9jOttRNr8b6lxzvz5bweuRxrl
         nWMT/TlaOuvTEj/pwNgCF+QO9ma6hIeC0ys0aPI9GN3V2NsagK0Fbbm0H2hQb5HwnzJ3
         /NFJ3E4ELogKocuNu+64QsNXr/pReMx/gwYGbq736sVhkUDE2sximsDywUqwZn+EW0R9
         y4Wh9JMqVTvrqukvqxkcUtlx6v8abEz+mWZAGxYJ3TCIInp9mvSaO1Mps0/Q7H64ohZV
         rPza+E4PCL9mE5bbbGd852vDWbAB9cZ8mmmDCDkyFnMPdKA9jG76Wh5jLkzTS4ApvTGD
         QZTg==
X-Gm-Message-State: AB4q+uF1bk38hR9OEa1KATNlGqMvQFdIOBgFHH1+yMf/cNoxemIU0HmD
	+ydQ7fdZSxjYilgyF3wphgIRWaVLQNVYCF0bLPu9mGDJBU6+18nVaRWWq94JH0zfc/U=
X-Gm-Gg: AZFdTZc/2R4pNAVr03w5W/LpCvRmlpmF5gEO1t+xmLX4Z52M3s0HOEBYoHtgZ+2dbmx
	ys3jUmeHpb+Se/KaoAg2W0WK2m4Zq5O0nA5OeYn4AvG0YM/5H/obpSktBlkHGum587Tz4uwOoCh
	PL/P5U+/fNLlvnIhb5E8YkJLBNNVfMEm0pzwX7IqRPC3txL8Km73X3fxoRnBHPdVocgVir88GnC
	AhE624TjZ7e6mMmt2C1aCt4shMna3ZpItQO9GyJQAevwDViTDio+k5DL3sAJFz1jXAqGxwYyxMQ
	h8R2Y2bwgZrQozAWreEfqxme9Imq+UJVlFbJvIZh2Cf2XS7ZdePalxPl+ojUC6duoMPXUIF+C1I
	fXhgyVre0m3vjmkRM9/SfTv3Gl+dwBv6GkymiBH0wtuZPKp8o4aRIRJ6rjrA+B2Xeuit6DwumvW
	AZYON3RZZU4pwu1cqxVVwtBH8XO+sIF2rQCTwhx/jO3JCu1TWRD+/UR4eQy1wswLkLZ+jk5WU6S
	7dm4HhbFo/0nmegxU2qqfOgxv9e6bnnocsyaKE7YJqY65MAhIBM+pzt2ZURKtqFNfwZcK0TDYRg
	FFIY5IuHun4PaMgXLTQRfk/OeXWQmYFMckoF+wTXmTK19az6Qinlbq1rajvBesWPltgEb7TmEO+
	X8akHRNE=
X-Received: by 2002:a05:6a00:21ca:b0:8f2:3b31:7617 with SMTP id d2e1a72fcca58-8f274bc832cmr520873b3a.4.1797907914740;
        Mon, 21 Dec 2026 18:51:54 -0800 (PST)
Received: from HFGF46V04Q.bytedance.net ([203.208.189.14])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626d04dsm7006605b3a.37.2026.12.21.18.51.49
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 21 Dec 2026 18:51:54 -0800 (PST)
From: Lian Wang <lianux.mm@gmail.com>
To: linux-mm@kvack.org
Cc: linux-kernel@vger.kernel.org,
	Andrew Morton <akpm@linux-foundation.org>,
	Chris Li <chrisl@kernel.org>,
	Nhat Pham <nphamcs@gmail.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Barry Song <baohua@kernel.org>,
	Youngjun Park <youngjun.park@lge.com>,
	Kairui Song <kasong@tencent.com>,
	Jihan LIN <linjh22s@gmail.com>,
	Kunwu Chan <kunwu.chan@linux.dev>,
	Kees Cook <kees@kernel.org>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>,
	linux-hardening@vger.kernel.org
Subject: [PATCH v6 08/15] mm/swap: consolidate swap inuse accounting helpers
Date: Tue, 22 Dec 2026 10:50:48 +0800
Message-ID: <20261222102026.16f384397572-9-lianux.mm@gmail.com>
In-Reply-To: <20261222102026.16f384397572-1-lianux.mm@gmail.com>
References: <20261222102026.16f384397572-1-lianux.mm@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: aenkoay561fni7m4ei9quxpk933ymcm7
X-Rspam-User:
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 07E291C0009
X-Rspamd-Server: rspam01
X-HE-Tag: 1797907915-10318
X-HE-Meta: U2FsdGVkX1/wNOtEpl2u/hwaiKglW6KAh2mu7MZhFtZJtcOcHtNgirrWbTdhiHvo3aDdgji4vQCKyFCVUPIvn2n7p87r8jn0r4CXN1luEjszm9LL1dNKhBtsjCJCoAifvJnh7/nIjL6kjcTa+/zcD23jtCZciozfeKYRvrTyq7lTr1nY/iOa1qJNiJuPewDEebxS9s/CBpw22Hf9CS7Z0t2pjV/Ol8zPS1KJ1ZhWbr8vvFF4vju63Zif/iFNABtmUr++hgVgwxY8Cl9cX6h1M2JeDxww3a4B1qgLN0a7MaGx+cWkem+PjH/0YNf6NHsnKGhc+65pwUZVqqwFPASwijKXFbCTT4ngySKLY1pkzO/2NrotcTexCDdfTwNjba6rMBqUnlA5HBfOsj6Di4lorAS3swg7pCfGamvmcUM+4UHVRwR1f06uuYQXFS0IxcYCMva9N1HYlA8V7oycznyNU3tN9v+nA6AoZR7rQn0YYkSNg/kxBChut8qVQsg4p9l9W4FdXQgFalYFU2p3xtSb0f9iwAWv74SdywVoPVAirzp/Y3fnulokdE2yZNAa9C9UBblaffH6DhLMbmTQpSCVkYqG+F8vBz2xi5M3aXr7E+xNZ8IaTmnylbgs6DNVT1rfqgPTTd15YHTpLUwB85Fp2OTBVq2mQ/fGDsSRf+c7r0QDuUNfU6uRsI88/agFLFpG+6ffcdiJh5B6/hJ0Spyv5wqtXT49VZEdtDQt4rnxBHtR5xZSfUNPHgHrtpo+SNssXISWX66rDtTODsfvW1BERn90RtZ3Z3Rw/LYWQPNXP4ETGMq/2MWqwHGJ8/nlA60NsshILSwgLoFAIt+93D8DOfafMswziyed0l/c8LrmAMJ2WV4A0LM1bdEwbB5qVui0DXVkY4DemiONCGoTlBhrJvDHrtHWcIVXZfxXzNOHz/g/f9rK09VvqO0LPiCZpxxDH32pOgfHWK52B4WCIA3
 S+QkjUy0
 6cYK4TWX4SZcoPV5v/yaVQLSXrytlO6PgwHuV2RI4jlVhVqdFMaFBmpr59y6lNlsmZbOd0pICzTwrD73+320fQD4F4OLmFoPakN55mIP7rLHiq3yUn09kw9aNaPlX5bLSqFpLGSiXRsgKWiXjpR2IzlTLGTvmLE0t77cAOxp/bRdXuKdWiLEM36QBgJxaa8L0IX6mVaeAE5XsTNvtXsN5xoZ8lhJrApGaxT5/HThmKhn2HBqvfa3i01SNlkJhb1Q43BR5qbl83pKnPCWcJSt2cylC36I9q5VwMBvZ6fzmDV3XZbbzsHlaJG7QAljGlM1mquvlGGBlqtjVpSm8EIzbdCgDAuyAj0+xBiEZDF6Z7ouhcnSBc73BiEUqf6RGoEFAUtJeuSXtaQb86uEZcmbndyFMS/NKlMv4jWInIWpjivqdG+wKazDlMHhUVIh67HjG0E69XDvfd+rDHL7XhW+Y/D7fY2h70u3AVuFvG2AoXoZkLF3Vk4bMXL6MN3n4a5aBruMCediyQuDq7v22wIghxVcrzUwDYnnlkEC6UnvAuvlidFj5mWk6BMJVqJDIVtR45PwPTHqTBh8mqaTJBUxeqdit/ru04b0Zo2uRiNh6Ei2dsDi5WPIkv5inclD/qXmhn7PYzhErogH7XGErfP6EteDI4YNJJLxyAr6E2mJ4b8YfrKb0FghOMZvrk4+7MLeDmBisvpMCKesc2OLo7+kMtGtm328NtY80T21DOoj0wVsBmlM=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Kairui Song <kasong@tencent.com>

Inline swap_usage_add() and swap_usage_sub() into their only callers
and rename the callers to swap_device_inuse_add() and
swap_device_inuse_sub() to reflect that they track per-device
inuse page counts.

Keep the existing ordering of availability updates, reclaim work
scheduling, slot-free notifications and zswap invalidation.

No functional change intended.

Signed-off-by: Kairui Song <kasong@tencent.com>
Reviewed-by: Kunwu Chan <kunwu.chan@gmail.com>
Signed-off-by: Lian Wang <lianux.mm@gmail.com>
---
 mm/swapfile.c | 60 +++++++++++++++++++++------------------------------
 1 file changed, 24 insertions(+), 36 deletions(-)

diff --git a/mm/swapfile.c b/mm/swapfile.c
index 538e073509ca..d1992a2456f7 100644
--- a/mm/swapfile.c
+++ b/mm/swapfile.c
@@ -49,8 +49,8 @@
 #include "internal.h"
 #include "swap.h"
 
-static void swap_range_alloc(struct swap_info_struct *si,
-			     unsigned int nr_entries);
+static void swap_device_inuse_add(struct swap_info_struct *si,
+				  unsigned int nr_entries);
 static bool folio_swapcache_freeable(struct folio *folio);
 static void move_cluster(struct swap_info_struct *si,
 			 struct swap_cluster_info *ci, struct list_head *list,
@@ -1048,7 +1048,7 @@ static bool __swap_cluster_alloc_entries(struct swap_info_struct *si,
 	if (cluster_is_empty(ci))
 		ci->order = order;
 	ci->count += nr_pages;
-	swap_range_alloc(si, nr_pages);
+	swap_device_inuse_add(si, nr_pages);
 
 	return true;
 }
@@ -1372,53 +1372,34 @@ static void add_to_avail_list(struct swap_info_struct *si)
 }
 
 /*
- * swap_usage_add / swap_usage_sub of each slot are serialized by ci->lock
- * within each cluster, so the total contribution to the global counter should
- * always be positive and cannot exceed the total number of usable slots.
+ * Updates within a cluster are serialized by ci->lock.
+ * Different clusters update si->inuse_pages atomically.
  */
-static bool swap_usage_add(struct swap_info_struct *si, unsigned int nr_entries)
+static void swap_device_inuse_add(struct swap_info_struct *si,
+				  unsigned int nr_entries)
 {
-	long val = atomic_long_add_return_relaxed(nr_entries, &si->inuse_pages);
+	long inuse_pages;
 
 	/*
 	 * If device is full, and SWAP_USAGE_OFFLIST_BIT is not set,
 	 * remove it from the plist.
 	 */
-	if (unlikely(val == si->pages)) {
+	inuse_pages = atomic_long_add_return_relaxed(nr_entries, &si->inuse_pages);
+	if (unlikely(inuse_pages == si->pages)) {
 		del_from_avail_list(si, false);
-		return true;
-	}
-
-	return false;
-}
-
-static void swap_usage_sub(struct swap_info_struct *si, unsigned int nr_entries)
-{
-	long val = atomic_long_sub_return_relaxed(nr_entries, &si->inuse_pages);
-
-	/*
-	 * If device is not full, and SWAP_USAGE_OFFLIST_BIT is set,
-	 * add it to the plist.
-	 */
-	if (unlikely(val & SWAP_USAGE_OFFLIST_BIT))
-		add_to_avail_list(si);
-}
-
-static void swap_range_alloc(struct swap_info_struct *si,
-			     unsigned int nr_entries)
-{
-	if (swap_usage_add(si, nr_entries)) {
 		if (vm_swap_full())
 			schedule_work(&si->reclaim_work);
 	}
+
 	atomic_long_sub(nr_entries, &nr_swap_pages);
 }
 
-static void swap_range_free(struct swap_info_struct *si, unsigned long offset,
-			    unsigned int nr_entries)
+static void swap_device_inuse_sub(struct swap_info_struct *si, unsigned long offset,
+				  unsigned int nr_entries)
 {
 	unsigned long end = offset + nr_entries - 1;
 	void (*swap_slot_free_notify)(struct block_device *, unsigned long);
+	long inuse_pages;
 
 	zswap_invalidate(si->type, offset, nr_entries);
 
@@ -1440,7 +1421,14 @@ static void swap_range_free(struct swap_info_struct *si, unsigned long offset,
 	 */
 	smp_wmb();
 	atomic_long_add(nr_entries, &nr_swap_pages);
-	swap_usage_sub(si, nr_entries);
+
+	/*
+	 * If device is not full, and SWAP_USAGE_OFFLIST_BIT is set,
+	 * add it back to the plist.
+	 */
+	inuse_pages = atomic_long_sub_return_relaxed(nr_entries, &si->inuse_pages);
+	if (unlikely(inuse_pages & SWAP_USAGE_OFFLIST_BIT))
+		add_to_avail_list(si);
 }
 
 static bool get_swap_device_info(struct swap_info_struct *si)
@@ -2062,7 +2050,7 @@ void __swap_cluster_free_entries(struct swap_info_struct *si,
 	if (batch_id)
 		mem_cgroup_uncharge_swap(batch_id, ci_off - batch_off);
 
-	swap_range_free(si, ci_head + ci_start, nr_pages);
+	swap_device_inuse_sub(si, ci_head + ci_start, nr_pages);
 	swap_cluster_assert_empty(ci, ci_start, nr_pages, false);
 
 	if (!ci->count)
@@ -3002,7 +2990,7 @@ static int try_to_unuse(unsigned int type)
 success:
 	/*
 	 * Make sure that further cleanups after try_to_unuse() returns happen
-	 * after swap_range_free() reduces si->inuse_pages to 0.
+	 * after swap_device_inuse_sub() reduces si->inuse_pages to 0.
 	 */
 	smp_mb();
 	return 0;


