Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AB670606A335
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 11:57:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=gKaDKlRh
Received: by kanga.kvack.org (Postfix)
	id AB1F26B05BE; Mon, 21 Dec 2026 06:57:29 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A897A6B05BF; Mon, 21 Dec 2026 06:57:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 978946B05C0; Mon, 21 Dec 2026 06:57:29 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 70F506B05BE
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 06:57:29 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id D73EDC1508
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 11:57:28 +0000 (UTC)
X-FDA: 85567840176.06.4160A27
Received: from pdx-out-004.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-004.esa.us-west-2.outbound.mail-perimeter.amazon.com [44.246.77.92])
	by imf08.hostedemail.com (Postfix) with ESMTP id B1C55160004
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 11:57:26 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=amazon.de header.s=amazoncorp2 header.b=gKaDKlRh;
	dmarc=pass (policy=quarantine) header.from=amazon.de;
	spf=pass (imf08.hostedemail.com: domain of "prvs=808759899=doebel@amazon.de" designates 44.246.77.92 as permitted sender) smtp.mailfrom="prvs=808759899=doebel@amazon.de"
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797854247;
	b=R133x9BOYkWbkckPixh0zT2qQudxix7r2y+Bu9DuOEDoX3qNmldfx0lxBYVz2WnCfZO2Uf
	KQS1EvKlmCDLbucLxOwVpoJt1Pet0K4ZD34qedffG+gSEOM4/VCdOT5ixFtvwITvU9N8j4
	K3+iWfj9ioAVsWQqPo0UB4p0hCPIBZs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797854247;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=qhlaIbMF90S0WaY0VztSbmRRjkAgUfnyRrWxkV2ElPI=;
	b=Q/rQCL0wd3E5ZfT+gofqjibjt+52VTe8h07tnF0xk3swWizX6Kvg9L/G5KWtfVzZP3QKes
	9SQwIwCCqyRogGf2S5hOpzkuhUMTzSn+LqZEmXFRnxbSFyLbwr7vydVmk54XSSw8/MRPpi
	0wN4gdGLaiIDi+6Hez4ZyBDYqxzQtl0=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=amazon.de header.s=amazoncorp2 header.b=gKaDKlRh;
	dmarc=pass (policy=quarantine) header.from=amazon.de;
	spf=pass (imf08.hostedemail.com: domain of "prvs=808759899=doebel@amazon.de" designates 44.246.77.92 as permitted sender) smtp.mailfrom="prvs=808759899=doebel@amazon.de"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.de; i=@amazon.de; q=dns/txt; s=amazoncorp2;
  t=1797854246; x=1829390246;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=qhlaIbMF90S0WaY0VztSbmRRjkAgUfnyRrWxkV2ElPI=;
  b=gKaDKlRhBZJr6VKMOkyUK1RrManwWpBzaKG8MtCxOuyOPkv17ua36fe2
   h7U1hOl7Xf4TK6893th5/BSWAZZNsevJnBcbX9xA7WflMZ33ZHSDHmqXc
   1DWWN+HEDI+UJmuiqbt4EXYFXg3OaEAh8zGANulym9Ap35gNe8aYwu8+W
   hA7GP6mUCzTRjSQrGOrj+vcnBM+gal+xotB3a3nGW+LhkNKfYiF46XNxu
   cA11PBYcVgqD6kyya6+gIU48k2JrM9ZLdGvatWhZIPTwf0IYNEiARhoUf
   818iMwf90B/j4mNtj9QP5zVCXIX+7BSzPPJHz3gs8kqHN2OIRrMrr5Gun
   g==;
X-CSE-ConnectionGUID: r3YUvRQER2K/ao/HexfYiA==
X-CSE-MsgGUID: /1VJUrI2Q5S+WAI5GBFliw==
X-IronPort-AV: E=Sophos;i="6.29,118,1794873600"; 
   d="scan'208";a="37546612"
Received: from ip-10-5-6-203.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.6.203])
  by internal-pdx-out-004.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 11:57:11 +0000
Received: from EX19MTAUWA001.ant.amazon.com [205.251.233.182:7556]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.4.99:2525] with esmtp (Farcaster)
 id e61b900b-dcec-4ac9-9736-e0f45003e388; Mon, 21 Dec 2026 11:57:11 +0000 (UTC)
X-Farcaster-Flow-ID: e61b900b-dcec-4ac9-9736-e0f45003e388
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWA001.ant.amazon.com (10.250.64.204) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Mon, 21 Dec 2026 11:57:11 +0000
Received: from dev-dsk-doebel-1a-7b355d76.us-east-1.amazon.com (10.169.119.5)
 by EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Mon, 21 Dec 2026 11:57:09 +0000
From: Bjoern Doebel <doebel@amazon.de>
To: <stable@vger.kernel.org>
CC: David Hildenbrand <david@kernel.org>, Andrew Morton
	<akpm@linux-foundation.org>, Eric Dumazet <edumazet@google.com>, "Jakub
 Kicinski" <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, "Greg
 Kroah-Hartman" <gregkh@linuxfoundation.org>, Sasha Levin <sashal@kernel.org>,
	<linux-mm@kvack.org>, <netdev@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, Pedro Falcato <pfalcato@suse.de>, "Willem de
 Bruijn" <willemb@google.com>, Bjoern Doebel <doebel@amazon.de>
Subject: [PATCH 6.6.y 5/6] net: skbuff: limit folio refcount when copying skb frag references
Date: Mon, 21 Dec 2026 11:57:01 +0000
Message-ID: <20261221115701.3249444-1-doebel@amazon.de>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWC004.ant.amazon.com (10.13.139.246) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)
X-Rspamd-Queue-Id: B1C55160004
X-Stat-Signature: t5zc13od1s7asw4q5antkrhz1sfg7hap
X-Rspam-User:
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797854246-900313
X-HE-Meta: U2FsdGVkX1/mR+hIP+S2rUVVO15igAPF0zw88yF8OcAtOFC4Nh3oSDwxhzQUEBwpFl8wu7jsF9KN4gT6dhYpqf21K1CStbopzye1ESp/n+7k5vHNT/cGXozAgylKMI2TCkzx7NxK462p9y0eqm2SLsufE1g0UxVZakaaQvjTV7aVcTCHnZX6I1ni0d7hbKrGL39JYsJQX+PVHpQtMAFsxhWXWgWDu5xIPEQKVR2Zs8D17hCtAT/c1+b65RE/HJ+wvowXT7UycGTgV7c5zrc4EPyxmUOwZHPayfomAptnWw+T7qL+m0Z3vh+U6xlNJ757EMXOBDN082v/yQZh1TWSSvh4SQrW5QBbWls22CMjOCyr4rBOJk32uladZ4aRFy6yqKVbPlsk3so1Sy7y4Y4lTjY+6QapJH08BjbeJjw00pAqupvM3CjPP6C7Fdi0DJZxWGlwO/eVFJO1FH78EVt54Z/wl3bDzlH4AzKnGJtUonKniSD4IRa5l6SyVUUwHe92fF+FKGiLPuy0czf3xn0JrfvfrLYFmdTE+SSlzjGgYBkqQ2LG/RCznsOkDK2ijn5+zQIxR+anoqsXSoRxClNDSGni2pKw/lwOe11S0JIqHE00MZjaM93+c22G8BYPYHXGNj5wb6+5HA5Qs6O0v55AyyTrdlzPZP6d0/VmVBlSBpwiSQvXbdpA6NwiOYIAB1NM7+xy5RV7+y5UtWGTW8QUT5gvFnvWipz0lahYy8qHNNWBpUznZA9722cY8XycuAKBicB6C4dKpSi3jpkh7u6S/MY7pwXIjtax1/zrJ2o1u3nF518RVKnq1O4MKgSRsG2/tzBwM1AQg/oRE5ufiiJnYrEDC8TH4ipnuxgwtqr1BfZ3Rvsq4nzXvUeOoXuTys0ASGA7L16oQxwihPDH1pXE2HvuRctmvPJ6w9COOoLpkqcMwozdhpjGOwE5/4oI0P2Pm/cdHhkkTwC5t//MvW3
 O+Ui28Kv
 SxdUidEkBEQfxowiKkyr6RT4ctjv+2dwNLSJPaT4RKkri65vqEVmZs25QGAnwN7N4+ymIOOrHlyhg0ooj1dm0ZrQ3X6YNRpSXORttFaDlonNysX9EDVLw9ITukwxV+9MQQWFS83LfYRnQR7+mnrIXOoehQ2g16e+/JUs3yxFOcqitLgnW+UuYEGafdFtjFEK5+lrVPzbPlC3u3au1cjoIdgujWmeFw3t04qBTUMOXS2qfHYJBygb9A1/NN1o6P0xvj4hvB5r3xunhm0aNofFR8OiLKvclpK4sIs+sOOkv2abbO7a8EoEjqrq94i6cYfEGKDp3XdgZqo5VSzi4qQz/LcX6NcTSPS1CkligLtEZ57j42YNuMDkz/BXs1PZmB2XUGGOuIyfS56Sg7w+SjiB0jqbsah1sJhdg4gBd0Djvj901D9yAUdktjo0vXJF0+nxNnR9DYrfZu8nqeVl8G/QlIHGuHNThY5xbfR0+FlKxHiG5J+zgKUUsAxpIA9kKLsa2BGQgrfE2gmV5uE9WbxGySRvfSLx/6ApVY8E1Kc4sa73Fx5q6XaWTtQijEY5Ypz4nxBk9q5jEdisHESmOHsGZq9sWdaCKHsAg6pIPXIGkm8NVdcl8v1tNYvbEe+GCxANAEwTDipif1yHudLArcamYlQbZYIvwMkBNkZSz2IPCkn+pIgq4TGA8GYm8YJYG90/Kc4BpuyTQcf0oIDDpl/QtAAmgchA+KYbu7SoLoC83z9E0GLsnCyGzwcoB4TlVocHWW+Sqtc1jHFUgziBI1mwLke6myRqjQJsIrSCguAskLe6gbck1ji06ehBq4a/UOFLfPrn71ru6OgacS67Lv5Q/stFwLcNZkTWJ/Z4kk2+s0Oqberuds62EImXLPjIsE28UQXG1
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: "David Hildenbrand (Arm)" <david@kernel.org>

[ Upstream commit ee5c8fcd02634e5a694f7fdcd352a0b0eb90de6a ]

Various networking features copy frag references of an skb, for example
when unsharing a cloned skb (AF_PACKET trimming a clone), when copying an
skb (nft dup) or when building NFQUEUE messages. This is an effective
way for multiplying folio references held by an skb, allowing for
exceeding folio refcount limits.

This is not specific to large pagecache folios, but with them it is a
lot easier to reach the refcount limit, as page table mappings can cheaply
create many references.

Let's introduce skb_frag_try_ref() and skb_frags_try_ref(), which use
try_get_page(), and use them in pskb_expand_head(), __pskb_copy_fclone(),
skb_zerocopy() and pskb_carve_inside_*(). All of these can already fail,
and their callers handle that.

Fixes: 800d8c63b2e9 ("shmem: add huge pages support")
Fixes: 99cb0dbd47a1 ("mm,thp: add read-only THP support for (non-shmem) FS")
Fixes: 793917d997df ("mm/readahead: Add large folio readahead")
Cc: stable@vger.kernel.org
Acked-by: Pedro Falcato <pfalcato@suse.de>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
Link: https://patch.msgid.link/20261126-skb_refcount_overflow-v2-1-a6f600a5634a@kernel.org
Reviewed-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Willem de Bruijn <willemb@google.com>

[ Backport to 6.6.y: adapted to 6.6, which predates the netmem
  refcounting (no skbuff_ref.h, frags are plain struct page, no net_iov):

  - the helpers live in include/linux/skbuff.h;
    skb_frag_try_ref() takes plain page references via
    try_get_page(skb_frag_page()) - there is no net_iov branch, as
    devmem TCP does not exist in 6.6.
  - like the stable backports to pre-netmem trees, the rollback paths
    release the acquired references as plain page references
    (__skb_frag_unref(..., false)): the extra references do not own
    page-pool recycling, so they must not be released through the
    pp_recycle path even for page-pool backed skbs.
  - pskb_expand_head() and the pskb_carve_inside_*() paths free the
    new head with 6.6's skb_kfree_head();
  - skb_frags_try_ref() guards with DEBUG_NET_WARN_ON_ONCE() like
    upstream. ]
Signed-off-by: Bjoern Doebel <doebel@amazon.de>
---
 include/linux/skbuff.h | 43 ++++++++++++++++++++++++++++++++++++++++++
 net/core/skbuff.c      | 38 +++++++++++++++++++++++++------------
 2 files changed, 69 insertions(+), 12 deletions(-)

diff --git a/include/linux/skbuff.h b/include/linux/skbuff.h
index 28c87acecd72e..6e49c8a05369e 100644
--- a/include/linux/skbuff.h
+++ b/include/linux/skbuff.h
@@ -3532,6 +3532,22 @@ static inline void skb_frag_ref(struct sk_buff *skb, int f)
 	__skb_frag_ref(&skb_shinfo(skb)->frags[f]);
 }
 
+/**
+ * skb_frag_try_ref - try to acquire a reference on a paged fragment of an skb
+ * @skb: the buffer
+ * @f: the fragment offset
+ *
+ * Like skb_frag_ref(), but acquires page references using try_get_page(),
+ * refusing additional references to a page whose refcount is at its limit.
+ *
+ * Return: True if a reference was acquired, otherwise false.
+ */
+static inline __must_check bool skb_frag_try_ref(struct sk_buff *skb,
+						 int f)
+{
+	return try_get_page(skb_frag_page(&skb_shinfo(skb)->frags[f]));
+}
+
 bool napi_pp_put_page(struct page *page, bool napi_safe);
 
 static inline void
@@ -3584,6 +3600,33 @@ static inline void skb_frag_unref(struct sk_buff *skb, int f)
 		__skb_frag_unref(&shinfo->frags[f], skb->pp_recycle);
 }
 
+/**
+ * skb_frags_try_ref - try to acquire references on all paged fragments
+ * @skb: the buffer
+ *
+ * Try to acquire a reference on each paged fragment of @skb using
+ * skb_frag_try_ref(). On failure, acquired references are dropped.
+ *
+ * Must not be used on skbs with managed frag references.
+ *
+ * Return: True if all references were acquired, otherwise false.
+ */
+static inline __must_check bool skb_frags_try_ref(struct sk_buff *skb)
+{
+	int i;
+
+	DEBUG_NET_WARN_ON_ONCE(skb_zcopy_managed(skb));
+	for (i = 0; i < skb_shinfo(skb)->nr_frags; i++) {
+		if (unlikely(!skb_frag_try_ref(skb, i))) {
+			/* The extra references do not own page-pool recycling. */
+			while (i--)
+				__skb_frag_unref(&skb_shinfo(skb)->frags[i], false);
+			return false;
+		}
+	}
+	return true;
+}
+
 /**
  * skb_frag_address - gets the address of the data contained in a paged fragment
  * @frag: the paged fragment buffer
diff --git a/net/core/skbuff.c b/net/core/skbuff.c
index 457485cdaff07..6d2210d13b43b 100644
--- a/net/core/skbuff.c
+++ b/net/core/skbuff.c
@@ -2061,7 +2061,13 @@ struct sk_buff *__pskb_copy_fclone(struct sk_buff *skb, int headroom,
 		}
 		for (i = 0; i < skb_shinfo(skb)->nr_frags; i++) {
 			skb_shinfo(n)->frags[i] = skb_shinfo(skb)->frags[i];
-			skb_frag_ref(skb, i);
+			if (!skb_frag_try_ref(skb, i)) {
+				/* Drop the references acquired so far. */
+				skb_shinfo(n)->nr_frags = i;
+				kfree_skb(n);
+				n = NULL;
+				goto out;
+			}
 		}
 		skb_shinfo(n)->nr_frags = i;
 		skb_shinfo(n)->flags |= skb_shinfo(skb)->flags & SKBFL_SHARED_FRAG;
@@ -2101,7 +2107,6 @@ int pskb_expand_head(struct sk_buff *skb, int nhead, int ntail,
 	unsigned int size = osize + nhead + ntail;
 	long off;
 	u8 *data;
-	int i;
 
 	BUG_ON(nhead < 0);
 
@@ -2132,12 +2137,10 @@ int pskb_expand_head(struct sk_buff *skb, int nhead, int ntail,
 	 * be since all we did is relocate the values
 	 */
 	if (skb_cloned(skb)) {
-		if (skb_orphan_frags(skb, gfp_mask))
+		if (skb_orphan_frags(skb, gfp_mask) || !skb_frags_try_ref(skb))
 			goto nofrags;
 		if (skb_zcopy(skb))
 			refcount_inc(&skb_uarg(skb)->refcnt);
-		for (i = 0; i < skb_shinfo(skb)->nr_frags; i++)
-			skb_frag_ref(skb, i);
 
 		if (skb_has_frag_list(skb))
 			skb_clone_fraglist(skb);
@@ -3603,7 +3606,8 @@ EXPORT_SYMBOL_GPL(skb_zerocopy_headlen);
  *
  *	Return value:
  *	0: everything is OK
- *	-ENOMEM: couldn't orphan frags of @from due to lack of memory
+ *	-ENOMEM: couldn't orphan frags of @from due to lack of memory, or
+ *	couldn't take additional references to the frags of @from
  *	-EFAULT: skb_copy_bits() found some problem with skb geometry
  */
 int
@@ -3655,7 +3659,11 @@ skb_zerocopy(struct sk_buff *to, struct sk_buff *from, int len, int hlen)
 					len);
 		skb_frag_size_set(&skb_shinfo(to)->frags[j], size);
 		len -= size;
-		skb_frag_ref(to, j);
+		if (!skb_frag_try_ref(to, j)) {
+			/* The caller frees @to, dropping the acquired refs. */
+			skb_shinfo(to)->nr_frags = j;
+			return -ENOMEM;
+		}
 		j++;
 	}
 	skb_shinfo(to)->nr_frags = j;
@@ -6460,7 +6468,6 @@ EXPORT_SYMBOL(alloc_skb_with_frags);
 static int pskb_carve_inside_header(struct sk_buff *skb, const u32 off,
 				    const int headlen, gfp_t gfp_mask)
 {
-	int i;
 	unsigned int size = skb_end_offset(skb);
 	int new_hlen = headlen - off;
 	u8 *data;
@@ -6488,14 +6495,12 @@ static int pskb_carve_inside_header(struct sk_buff *skb, const u32 off,
 			frags[skb_shinfo(skb)->nr_frags]));
 	if (skb_cloned(skb)) {
 		/* drop the old head gracefully */
-		if (skb_orphan_frags(skb, gfp_mask)) {
+		if (skb_orphan_frags(skb, gfp_mask) || !skb_frags_try_ref(skb)) {
 			skb_kfree_head(data, size);
 			return -ENOMEM;
 		}
 		if (skb_zcopy(skb))
 			net_zcopy_get(skb_zcopy(skb));
-		for (i = 0; i < skb_shinfo(skb)->nr_frags; i++)
-			skb_frag_ref(skb, i);
 		if (skb_has_frag_list(skb))
 			skb_clone_fraglist(skb);
 		skb_release_data(skb, SKB_CONSUMED, false);
@@ -6626,7 +6631,16 @@ static int pskb_carve_inside_nonlinear(struct sk_buff *skb, const u32 off,
 				skb_frag_off_add(&shinfo->frags[0], off - pos);
 				skb_frag_size_sub(&shinfo->frags[0], off - pos);
 			}
-			skb_frag_ref(skb, i);
+			if (!skb_frag_try_ref(skb, i)) {
+				/* We referenced frags i - k ... i - 1 so far.
+				 * The extra references do not own page-pool
+				 * recycling.
+				 */
+				while (k--)
+					__skb_frag_unref(&skb_shinfo(skb)->frags[--i], false);
+				skb_kfree_head(data, size);
+				return -ENOMEM;
+			}
 			k++;
 		}
 		pos += fsize;
-- 
2.50.1


