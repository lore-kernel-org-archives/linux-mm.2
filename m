Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7CB04606A335
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 11:57:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=Jk0MVspx
Received: by kanga.kvack.org (Postfix)
	id 7CD5D6B05BF; Mon, 21 Dec 2026 06:57:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7A4556B05C0; Mon, 21 Dec 2026 06:57:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6BA406B05C1; Mon, 21 Dec 2026 06:57:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 46FA26B05BF
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 06:57:39 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id BC91E414CD
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 11:57:38 +0000 (UTC)
X-FDA: 85567840596.14.E16610C
Received: from pdx-out-011.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-011.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.35.192.45])
	by imf19.hostedemail.com (Postfix) with ESMTP id B410B1A0017
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 11:57:36 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=amazon.de header.s=amazoncorp2 header.b=Jk0MVspx;
	dmarc=pass (policy=quarantine) header.from=amazon.de;
	spf=pass (imf19.hostedemail.com: domain of "prvs=808759899=doebel@amazon.de" designates 52.35.192.45 as permitted sender) smtp.mailfrom="prvs=808759899=doebel@amazon.de"
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797854257;
	b=N0BdpR6VnqYvBy5/rohbiXQbog3cCUgg2IubPVuGU2z3YE9nMv4TuIqD6JLHCkUwBq4PTQ
	AZRE8OYrpicySFibYgbwYvgXQkZxSlKroRcXymDY139wsqHlaDQjrnwaq3A0VgB57/0xss
	010G6fWsFB8aisbKjbZc4TlfU/i2YHI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797854257;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=gNIRKjnw684aT6j2mRVP/UCLnSHIKnKhBAK0WI0JkDM=;
	b=38QMmqMkosSo0df70g0MB3Ztx3u4RcfvrL/d46BRly9VW/f93qn/1mK/xmrY3BBbjyyNcO
	5BSXorzUdfCI2dycbaxhVRXNLluHYbYDBfPH2+xtBs1b8LeRLV+ooQvq667xIiLNWaoM/n
	T9dyaHNBzDBHVyXrPgdz5hFFnnsw8x8=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=amazon.de header.s=amazoncorp2 header.b=Jk0MVspx;
	dmarc=pass (policy=quarantine) header.from=amazon.de;
	spf=pass (imf19.hostedemail.com: domain of "prvs=808759899=doebel@amazon.de" designates 52.35.192.45 as permitted sender) smtp.mailfrom="prvs=808759899=doebel@amazon.de"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.de; i=@amazon.de; q=dns/txt; s=amazoncorp2;
  t=1797854256; x=1829390256;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=gNIRKjnw684aT6j2mRVP/UCLnSHIKnKhBAK0WI0JkDM=;
  b=Jk0MVspxcGpshhYtOrumbfdL3M28kKCEQUrrfpzox6W1LWMEMDvqGCyj
   ronm6LLvgb01qNqVa7ZQzkOFp1QCHNfl/saY8+eMa4xyxIKvwbg3AkIP9
   4he09LJ32B4LG1nvGKpX5TQLLDleVkafAVpgIM8o6qr2TUN2sIeFmYo3R
   mYCwZQUIj0Z6HVrJUtot7dvr3C9PSgLAEllZ5EVpeHttYLYdg9O6oSDHz
   kV+++KomFp48t0Puof8s72ADjQvSahvsTMJ69BxwcNumeJAwDzrNJOjAB
   +jHLeCMkU8f1Fzqj+1/Q9j/3Q34uokxVIYvNzfOT3ewxs3LFb0ZnMemKv
   A==;
X-CSE-ConnectionGUID: fcwsXM4ETV6cHIWuuRQxsQ==
X-CSE-MsgGUID: l02Kako1S36FyvYfM9mDCw==
X-IronPort-AV: E=Sophos;i="6.29,118,1794873600"; 
   d="scan'208";a="37305001"
Received: from ip-10-5-9-48.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.9.48])
  by internal-pdx-out-011.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 11:57:33 +0000
Received: from EX19MTAUWC001.ant.amazon.com [205.251.233.53:21726]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.62.218:2525] with esmtp (Farcaster)
 id 4b08ee47-a118-468e-bb6b-b98a7730ef70; Mon, 21 Dec 2026 11:57:33 +0000 (UTC)
X-Farcaster-Flow-ID: 4b08ee47-a118-468e-bb6b-b98a7730ef70
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWC001.ant.amazon.com (10.250.64.174) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Mon, 21 Dec 2026 11:57:33 +0000
Received: from dev-dsk-doebel-1a-7b355d76.us-east-1.amazon.com (10.169.119.5)
 by EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Mon, 21 Dec 2026 11:57:31 +0000
From: Bjoern Doebel <doebel@amazon.de>
To: <stable@vger.kernel.org>
CC: David Hildenbrand <david@kernel.org>, Andrew Morton
	<akpm@linux-foundation.org>, Eric Dumazet <edumazet@google.com>, "Jakub
 Kicinski" <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, "Greg
 Kroah-Hartman" <gregkh@linuxfoundation.org>, Sasha Levin <sashal@kernel.org>,
	<linux-mm@kvack.org>, <netdev@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, Pedro Falcato <pfalcato@suse.de>, "Willem de
 Bruijn" <willemb@google.com>, Bjoern Doebel <doebel@amazon.de>
Subject: [PATCH 6.6.y 6/6] net: skbuff: limit folio refcount when rearranging skb frags
Date: Mon, 21 Dec 2026 11:57:22 +0000
Message-ID: <20261221115722.3251064-1-doebel@amazon.de>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWC003.ant.amazon.com (10.13.139.252) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)
X-Stat-Signature: hjgbej89boyna7shnhtdcdzx4wogio6f
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: B410B1A0017
X-Rspamd-Server: rspam07
X-HE-Tag: 1797854256-236071
X-HE-Meta: U2FsdGVkX18dChC3NFM9XEnrAdS7v7M0EfPWtoTn2j7hndXTu3WU+SZJrq5vY+Mfh85pSfcep0P4kZfPTjGtdCorwywq1wwuzZ2NcOCx72QlxGfGBGvcNSrvEEkQ3GmxBSBwCw8ee0sCQVUJ1xk9vhppZ2W1YYrgpUUpcY/ZrA1PQNROp9dDPOnQsMCdCSN7yBiiw1GstgTCaZppvU06nUEZNlfQq6kwfqqOm5QrExeAyyE2OGgeHUDHkB6K3Ik9UcH+eZEcaXuOHM8twx4NZdjADG912CvbTT/tkvxxXVH91RDwm6ks9baHHpztw6lVprcYw/degMS6VBSM3pfGCT/lXRVpUstPMAaagGET1EDGoydN53QmuAkanNKMMw1tXiuB8wm9dVbisZPcfhuLsqvHLae9z2zKum/iitL3SAbkgKfUiOdi1idmMD0V2+oOF/AHbyF3Y/6c5yWjGrnUjtRiMnc3hCSgT7lVE7wef2goAi8qoG6Del43tdVsJPf7XAwsl8E8NPAMgfSQli5mZTP4cq6YgHhcLcgCkm+fVW+zWSRyvGIgqw0NHvvbyozpyAjAKwHKb1yf8Z24j8uSjZAhrrO8gNazLw8pwvSPUYHDUDNsEhf++xveZyAsy7mjGXW4e1h6UvWtScJY6hxsgTB5jpgwDt79Ay5sfhTLXL9cIApMZPIRh3NrAjALQd7r6IKAnV0ZxpYy2fhqHRpYALEyAoTDmqgI4LvE6Q1tBY/IrwltkcPdjMSW9XGRql3zjAMd8PHW7bvXak8ZBi6+/b5tKh9uHsCkMm9SKMxmIMNl01Pvfhtlv14n6hodFDWiTE5fEyfhI2KltMpkwDYnkhZ/bE/vBq/bH+nIGdKwKDN77VT+JkU/gSR4dmAXqobkKcVK5TvCOCOgkacp8lAYyWVQOvCXtVEpIj1jJb7CkUAb9mTbT5QZc4V89kuw76EC0C+Dq7i6WVxoSb8KB0S
 hIiRISTt
 FvPj8oHyWkTNUnOBhPivBtMLEsM7h4ZnQ8r0BBbdHSFL4Ce+NSNoZfXIbt4z6D4r9GRM911d/PnndHW9qRzU8RcTMH9u5MEtrW7Rsf0XXSUGN+X34TK1Mxg4jOv/4zXIloX53mCv4+M/PV/amyIhtPzgQcBfci4y85wiU59sMo5dmCQuwQywCSNpOzPWzeoER2MaI+PI0YIYpLHyoWAYIzvVhV0jD1NL7pmRXlmYFu0AM1eQEKEPdZM62ATlcWT8S5/1BvR1sfLx9kyiW5V9hykuwaSOZkKs/k7terNJt/Uw9znkrimfKUFkhUb1liXWaK/9ykdh3DQq8ob1iZeQQQzmStkGjTsX/mA/8vGkaDqtwkEbJim1TGKJmakmzxhPhvf70OrmLOPfcYSBgcNy8sy1pX7R9K2pzZ/9iHxrRdZqy12dzlwIFpL7L2B61FnRrBLE+ICiY53QUgUhmBpGPLv5oJbitWNlJtyB6MaBarJc2ueVdb5gbWT7AMun6o3EyJ16EV2nd7a5Jl3k/I7O9yfV5CEkykZVpFrvCrI7zjFDyXRpPB/xTbQgZ9YMxyEgNM6KoTEC60q/aHNBDzPIOUfpPL02mSuTH4Qws5CNV58rqRfEjw3k+ZJSRXYccnbCYEiQz8J6XJGrOLB9f9pyLqLSbmGF3ZIERoIrACI/8St6wr62YlFZE4bFD97qt9sXwkRvoNkuHEocDIVL0OLv3vrjFK2P6F/7foqq+BSu2FGCcSTL0c6bB4+bkooZXPgUNwVggWnhAJWgIbmiUl882Vv2v+7ch9g+VnXQYQlHtDD2NN0J5uTXkWMaypg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: "David Hildenbrand (Arm)" <david@kernel.org>

[ Upstream commit c4c0e59c6b75b620af0bbfd09417c4b314cf658f ]

Various networking features take additional references to frag pages
that are still referenced elsewhere when rearranging skb frags, for
example software GSO segmentation, TCP receive coalescing of clones, SACK
shifting and MTU probing. This is an effective way for multiplying folio
references held by an skb, allowing for exceeding folio refcount limits.

This is not specific to large pagecache folios, but with them it is a
lot easier to reach the refcount limit, as page table mappings can cheaply
create many references.

Let's use skb_frag_try_ref() and skb_frags_try_ref() in skb_segment(),
skb_try_coalesce(), skb_shift() and tcp_clone_payload(). All of these can
already fail, and their callers handle that.

skb_split() can still add one reference when splitting a frag. But each
split also allocates a new skb that is charged to the socket, reaching
the refcount limit that way would require a lot of socket memory, and the
references go away once the data was acked, so it's not that relevant in
practice. Making skb_split() fail is more involved, so let's leave it alone
for now.

Fixes: 800d8c63b2e9 ("shmem: add huge pages support")
Fixes: 99cb0dbd47a1 ("mm,thp: add read-only THP support for (non-shmem) FS")
Fixes: 793917d997df ("mm/readahead: Add large folio readahead")
Cc: stable@vger.kernel.org
Acked-by: Pedro Falcato <pfalcato@suse.de>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
Link: https://patch.msgid.link/20261126-skb_refcount_overflow-v2-2-a6f600a5634a@kernel.org
Reviewed-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Willem de Bruijn <willemb@google.com>

[ Backport to 6.6.y: adapted to 6.6, which predates the netmem
  refcounting (no skbuff_ref.h, frags are plain struct page):

  - skb_shift() refs the source frag before it is copied to @tgt here;
  - skb_try_coalesce() has no page-pool-aware reference split on 6.6
    (skb_frag_ref() is a plain get_page()), so cloned frags go through
    skb_frags_try_ref() as upstream, whose rollback releases the
    acquired references as plain page references
    (__skb_frag_unref(..., false)): the extra references do not own
    page-pool recycling;
  - tcp_clone_payload() carries the hunk as upstream. ]
Signed-off-by: Bjoern Doebel <doebel@amazon.de>
---
 net/core/skbuff.c     | 32 +++++++++++++++++++++-----------
 net/ipv4/tcp_output.c |  8 +++++---
 2 files changed, 26 insertions(+), 14 deletions(-)

diff --git a/net/core/skbuff.c b/net/core/skbuff.c
index 6d2210d13b43b..4c28a818a506d 100644
--- a/net/core/skbuff.c
+++ b/net/core/skbuff.c
@@ -4004,7 +4004,8 @@ static int skb_prepare_for_shift(struct sk_buff *skb)
  * the length of the skb, from skb to tgt. Returns number bytes shifted.
  * It's up to caller to free skb if everything was shifted.
  *
- * If @tgt runs out of frags, the whole operation is aborted.
+ * If @tgt runs out of frags, or we cannot take an additional frag reference,
+ * the whole operation is aborted.
  *
  * Skb cannot include anything else but paged data while tgt is allowed
  * to have non-paged data as well.
@@ -4081,7 +4082,9 @@ int skb_shift(struct sk_buff *tgt, struct sk_buff *skb, int shiftlen)
 			to++;
 
 		} else {
-			__skb_frag_ref(fragfrom);
+			/* Nothing has been committed yet. */
+			if (!skb_frag_try_ref(skb, from))
+				return 0;
 			skb_frag_page_copy(fragto, fragfrom);
 			skb_frag_off_copy(fragto, fragfrom);
 			skb_frag_size_set(fragto, todo);
@@ -4747,7 +4750,10 @@ struct sk_buff *skb_segment(struct sk_buff *head_skb,
 			}
 
 			*nskb_frag = (i < 0) ? skb_head_frag_to_page_desc(frag_skb) : *frag;
-			__skb_frag_ref(nskb_frag);
+			if (!skb_frag_try_ref(nskb, skb_shinfo(nskb)->nr_frags)) {
+				err = -ENOMEM;
+				goto err;
+			}
 			size = skb_frag_size(nskb_frag);
 
 			if (pos < offset) {
@@ -5821,7 +5827,8 @@ bool skb_try_coalesce(struct sk_buff *to, struct sk_buff *from,
 		      bool *fragstolen, int *delta_truesize)
 {
 	struct skb_shared_info *to_shinfo, *from_shinfo;
-	int i, delta, len = from->len;
+	int delta, len = from->len;
+	bool cloned;
 
 	*fragstolen = false;
 
@@ -5885,6 +5892,15 @@ bool skb_try_coalesce(struct sk_buff *to, struct sk_buff *from,
 
 	WARN_ON_ONCE(delta < len);
 
+	/*
+	 * A clone keeps referencing its frags, so we need our own references.
+	 * Nothing was added to @to yet: we only steal the head of @from above
+	 * if it is not locked, and the head of a clone is always locked.
+	 */
+	cloned = skb_cloned(from);
+	if (cloned && !skb_frags_try_ref(from))
+		return false;
+
 	memcpy(to_shinfo->frags + to_shinfo->nr_frags,
 	       from_shinfo->frags,
 	       from_shinfo->nr_frags * sizeof(skb_frag_t));
@@ -5892,15 +5908,9 @@ bool skb_try_coalesce(struct sk_buff *to, struct sk_buff *from,
 	if (from_shinfo->nr_frags)
 		to_shinfo->flags |= from_shinfo->flags & SKBFL_SHARED_FRAG;
 
-	if (!skb_cloned(from))
+	if (!cloned)
 		from_shinfo->nr_frags = 0;
 
-	/* if the skb is not cloned this does nothing
-	 * since we set nr_frags to 0.
-	 */
-	for (i = 0; i < from_shinfo->nr_frags; i++)
-		__skb_frag_ref(&from_shinfo->frags[i]);
-
 	to->truesize += delta;
 	to->len += len;
 	to->data_len += len;
diff --git a/net/ipv4/tcp_output.c b/net/ipv4/tcp_output.c
index 097deef185e58..5095a1910f059 100644
--- a/net/ipv4/tcp_output.c
+++ b/net/ipv4/tcp_output.c
@@ -2385,10 +2385,12 @@ static int tcp_clone_payload(struct sock *sk, struct sk_buff *to,
 	}
 commit:
 	WARN_ON_ONCE(len != probe_size);
-	for (i = 0; i < nr_frags; i++)
-		skb_frag_ref(to, i);
-
 	skb_shinfo(to)->nr_frags = nr_frags;
+	if (!skb_frags_try_ref(to)) {
+		skb_shinfo(to)->nr_frags = 0;
+		return -ENOMEM;
+	}
+
 	to->truesize += probe_size;
 	to->len += probe_size;
 	to->data_len += probe_size;
-- 
2.50.1


