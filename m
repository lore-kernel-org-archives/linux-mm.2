Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A6AE3606A332
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 11:56:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=RCpq35Ya
Received: by kanga.kvack.org (Postfix)
	id 0EC406B05B8; Mon, 21 Dec 2026 06:56:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0C3536B05BB; Mon, 21 Dec 2026 06:56:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EF7456B05B8; Mon, 21 Dec 2026 06:56:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 815B66B05B8
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 06:56:14 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 106CDC1503
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 11:56:14 +0000 (UTC)
X-FDA: 85567837068.15.A435145
Received: from pdx-out-002.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-002.esa.us-west-2.outbound.mail-perimeter.amazon.com [44.246.1.125])
	by imf13.hostedemail.com (Postfix) with ESMTP id BE80120017
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 11:56:11 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=amazon.de header.s=amazoncorp2 header.b=RCpq35Ya;
	spf=pass (imf13.hostedemail.com: domain of "prvs=808759899=doebel@amazon.de" designates 44.246.1.125 as permitted sender) smtp.mailfrom="prvs=808759899=doebel@amazon.de";
	dmarc=pass (policy=quarantine) header.from=amazon.de
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797854172;
	b=xQPlsqwTTO4Wtcnphbk9PvDmQ6XNbGXgU8HjRfVFsXzLFqb2HF+Va/KegyphKACsC2TU0S
	Q2THG2rgbrvqsSW4Be5NZvMtw6c8d3tcj/sKfx6zy9nSCxxKZ8p3Isbj2izLPdyum1VWVq
	jVdWs0ToDNaRmyV09n8geY+8uZC0gTU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797854172;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=h2krvFLCepAm7OFJx9qxmQhJPBaWbWw4+L5aumlamSQ=;
	b=yfN2lxklnL5cxOgnhz0wbxmdNsZW8CAOneY0g5mVVtfcVS4KXIWUGoVFQJaNJZeK9s7u+F
	nFfFJbjC3HEoQwXzY55pxR+P0fCXtZi4556culEac6BfbaGaZs/pYE8UgwMNZ4i7pefmCQ
	1KPRWODWN1CIPfXrQDy0kNo5wMwXnqE=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=amazon.de header.s=amazoncorp2 header.b=RCpq35Ya;
	spf=pass (imf13.hostedemail.com: domain of "prvs=808759899=doebel@amazon.de" designates 44.246.1.125 as permitted sender) smtp.mailfrom="prvs=808759899=doebel@amazon.de";
	dmarc=pass (policy=quarantine) header.from=amazon.de
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.de; i=@amazon.de; q=dns/txt; s=amazoncorp2;
  t=1797854171; x=1829390171;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=h2krvFLCepAm7OFJx9qxmQhJPBaWbWw4+L5aumlamSQ=;
  b=RCpq35Ya2urLUoDRvt/D4t9zeSWxgBQxEtP3j5U5ayW2m9x6yXxe2FMC
   jVUwdPgrdS4RrwVHUb+SYBcMlbZyjB5FjiZt4OYeQ3wwEtIMh5WjCr4kY
   AevISofE1VsDOIXFOWtFNIbEmr8fEc3x2aQGKrnTNN6sZY1OojtLkRVcT
   cJ3AI55pLAALEmXjc60CMIlC6DWomhHcwlo69+kHwROnBDHB9r6Mooxf8
   q5QNN5sEgqevwlQ73Dp7XfKKGPqJHSnItqsOvxCwpzXFAn27V8WqTqTPW
   GDChYX06Z4ETf8ln7nx9bxFlEhlpwfjudSre7T/ozvI+uGfEEWkIyFvkf
   Q==;
X-CSE-ConnectionGUID: Q+8XbXjLSfGCKvOdwaF7vA==
X-CSE-MsgGUID: MWqFB+96T5uNFa6B8AIi+w==
X-IronPort-AV: E=Sophos;i="6.29,118,1794873600"; 
   d="scan'208";a="37573205"
Received: from ip-10-5-6-203.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.6.203])
  by internal-pdx-out-002.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 11:56:10 +0000
Received: from EX19MTAUWC002.ant.amazon.com [205.251.233.51:2636]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.33.65:2525] with esmtp (Farcaster)
 id f4cbcf2c-d83a-4508-8480-1b12869a7c1d; Mon, 21 Dec 2026 11:56:10 +0000 (UTC)
X-Farcaster-Flow-ID: f4cbcf2c-d83a-4508-8480-1b12869a7c1d
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWC002.ant.amazon.com (10.250.64.143) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Mon, 21 Dec 2026 11:56:10 +0000
Received: from dev-dsk-doebel-1a-7b355d76.us-east-1.amazon.com (10.169.119.5)
 by EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Mon, 21 Dec 2026 11:56:09 +0000
From: Bjoern Doebel <doebel@amazon.de>
To: <stable@vger.kernel.org>
CC: David Hildenbrand <david@kernel.org>, Andrew Morton
	<akpm@linux-foundation.org>, Eric Dumazet <edumazet@google.com>, "Jakub
 Kicinski" <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, "Greg
 Kroah-Hartman" <gregkh@linuxfoundation.org>, Sasha Levin <sashal@kernel.org>,
	<linux-mm@kvack.org>, <netdev@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, "Jose A. Perez de Azpillaga"
	<azpijr@gmail.com>, Pedro Falcato <pfalcato@suse.de>, Bjoern Doebel
	<doebel@amazon.de>
Subject: [PATCH 6.6.y 4/6] mm/gup: limit pagecache folio refcount when grabbing references
Date: Mon, 21 Dec 2026 11:55:42 +0000
Message-ID: <20261221115544.3245732-5-doebel@amazon.de>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261221115544.3245732-1-doebel@amazon.de>
References: <20261221115544.3245732-1-doebel@amazon.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWA003.ant.amazon.com (10.13.139.47) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: BE80120017
X-Rspam-User:
X-Stat-Signature: mrcrfwdn7c1kojt81qk7s8ii8tyf6833
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797854171-447217
X-HE-Meta: U2FsdGVkX18kYwALa/JzJH/xNY2UnG2gD7VIADTF2MUOvp+nZY8xoEixUVEX8+WoxHo0miDxicMeGmlD0ByfGgtuyMQYmeYvwfiDmWeAYkhQSdJiyXyNr1UTkrngwkCoeXmNT5p/dFQkVrqEajrbZDIAF8WWlMSyVxF/R1bgvz2R3qjpAVXOCOoh6mVLYIedyJ2XGC0ay8HLzyUPdyh67VX2+XizAlHyKvdeC/lAj49cJfNGhqUJBafs18pfiPZv35EfoccnSWigI2W74OupV9LSCGOShHZSDiBSsqggcBS32ZEHqcRy8pPlSi+vpZiKFa/gfZ8+r8FKy8vzHa+xYAB/ii6adJQQuc7zWz1IigMt0GsAAWTvjJvgsITFkYHihO1suZ4WgNhxAuPmkQ0uz+muR5Ela8KPa/to2QJZAwNyrWdVyPnGX0B8ER53HumvUHpEzMW/xHJmsA5/rCi/rr8H/KpwrjrpcqKXBpPyWuSVPkOfbQlBxl0L32z8+hlUrkboC8hONf0qU8jzpFQW9rjnRlkj//RYbs1oppx3cQnruBtG3gbV7AVR4uHBzDsGv9BnwzkJSUH2jQ7YktQWLGx6ctxNxmMcVkQx6pmQskp9pacv0xK6ZXpxyKBAeDEkB27AyTbBAnRtqwi0YrYvd+nrSaDVDyU+d85zXSiayKfh5olWtipaGLUc8dvbdDCoIqng58yWA8VgX6wKWmOXlWyC5jR89o4ohdY+ckZ1y6awD0yTwGCUjB0H+PEn9v0bN5+PR3+VoXDause10M9ohU9aEmEw8VBQUuaAUZCKBjQH8GWO6vWMwut9jM4o7cbPjKUVbp2AF3DMSD3eJObNFkhG/+jE0oEduC0TmKdH0nUVHSqj2RBalLFstWwgNVNyMyKrUchk9L8+ethLFCg9XVWaVNALSf4oVvX9TpdaI6VEnOuf2YbV6ZR+TLcGzCgeC+y0AUZWqpMtUDpNo98
 MzWhVQfL
 cz87W488cklWg8QkJjPPCYQkCV7PY47VJJ7VGqTmNXtScWPHmbv5/2zAh8s4QZRYsmx1mwpgbiOTCkvkC9XzcGHh1Mf1rDeNP9v3c88HjLUcwfMumizdmxxRAapJjxGhAXmugcv4cEjQvfPX7hCXF4LA6/sT/z3zYgyPv6NR4o94nMdCXrls1O83r87CAvRd4cC94fpYK4Y/WQ64rIEN3bXqyjNcJ5dOsIhceKDtB8mtcJu5ipnLHCiejC94hFF3ab7rHDc/P15HBSrGacTFqSFG/MXwdBHAZ2Ord0v1LysEx6acvT1TJbmgsNgApjtTnQ/QvTnOMphdOSC8i7T/v7Wf3Yx2+yf8f1l9LfEWgo85OGvbyfx8lrgi8mDs1cn3IOvwk+Cb6tTGiO2++6T74gljTVD770sxqPNMkhH+sjjgYQR3n8gbirHQi1aFUt+1+AXJWaiSktpf5F6LIlYPL6EjTe+9QQsxKXNSOM2sAx3eZhrhsrNfgTiYLrPm/dPO57OkTCVf6oHuIrrrTD3vYg/idnYdR61vG+IVw7EYP4bDZH9qIvI+fNG15nUltbxZ3ZTVpWBkFqrBjru7qtLwraYd7VIF3hfEo4pXd+8+ZFQZgmt9MijSChXVrkMCUsLdRdBHKJbpQz/rSD9tX41a8b3EqirsJT9sqwc+wmHSa33wfPea0IdhnbWFFsUuF6oF2eG0c6pUzXn3LcMWeqD09LBTrP60d9m3VP0FoKoA3MyEal9jM7CIcOdxFGmUTdtyidFPd8LYjtlIjVFlab4uAsOA3CPVjZ5MqsX3Wg7UZJosc9dWO+JPIFkh8vw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: "David Hildenbrand (Arm)" <david@kernel.org>

[ Upstream commit 2d9bcd380585abc436f055fbb618b34f98882004 ]

Let's add __folio_ref_count_over_limit() checks in fast and slow GUP
before acquiring additional references or pins.

Keep it simple and use the check for all folio types.

Also propagate try_grab_folio() errors when grabbing additional
references in __get_user_pages() and in memfd_pin_folios(), so hitting
the limit returns -ENOMEM instead of -EFAULT and -EINVAL, respectively.

Keep the existing invalid-refcount warnings.

Fixes: 800d8c63b2e9 ("shmem: add huge pages support")
Fixes: 99cb0dbd47a1 ("mm,thp: add read-only THP support for (non-shmem) FS")
Fixes: 793917d997df ("mm/readahead: Add large folio readahead")
Cc: stable@vger.kernel.org
Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
Reviewed-by: Pedro Falcato <pfalcato@suse.de>
Link: https://patch.msgid.link/20261112-refcount_overflow_stable-v4-5-ad3deef0bd23@kernel.org
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

[ Backport to 6.6.y: adapted to 6.6:

  - __get_user_pages() keeps 6.6's foll_flags local naming in the
    try_grab_folio() error propagation.
  - The memfd_pin_folios() propagation hunk is dropped: the function
    does not exist in 6.6. ]
Signed-off-by: Bjoern Doebel <doebel@amazon.de>
---
 include/linux/mm.h | 11 +++++------
 mm/gup.c           | 28 +++++++++++++++++++---------
 2 files changed, 24 insertions(+), 15 deletions(-)

diff --git a/include/linux/mm.h b/include/linux/mm.h
index 5e55c39c8e8e5..1eca81045ed20 100644
--- a/include/linux/mm.h
+++ b/include/linux/mm.h
@@ -1456,6 +1456,9 @@ bool folio_ref_count_over_limit_slowpath(struct folio *folio,
  * to pagecache folios (!hugetlb), either before acquiring references or
  * afterwards with rollback if the operation is refused.
  *
+ * Also required when pinning folios without a dedicated pincount that use
+ * GUP_PIN_COUNTING_BIAS.
+ *
  * Checking other folios does no harm.
  *
  * This check is an approximation; we leave some headroom such that concurrent
@@ -2001,12 +2004,8 @@ static inline bool folio_maybe_dma_pinned(struct folio *folio)
 		return atomic_read(&folio->_pincount) > 0;
 
 	/*
-	 * folio_ref_count() is signed. If that refcount overflows, then
-	 * folio_ref_count() returns a negative value, and callers will avoid
-	 * further incrementing the refcount.
-	 *
-	 * Here, for that overflow case, use the sign bit to count a little
-	 * bit higher via unsigned math, and thus still get an accurate result.
+	 * Use unsigned math so even an unexpected negative refcount is
+	 * treated as possibly pinned.
 	 */
 	return ((unsigned int)folio_ref_count(folio)) >=
 		GUP_PIN_COUNTING_BIAS;
diff --git a/mm/gup.c b/mm/gup.c
index 05b0a06623dac..0267be23e8bd1 100644
--- a/mm/gup.c
+++ b/mm/gup.c
@@ -71,10 +71,14 @@ static inline void sanity_check_pinned_pages(struct page **pages,
 static inline struct folio *try_get_folio(struct page *page, int refs)
 {
 	struct folio *folio;
+	int ref_count;
 
 retry:
 	folio = page_folio(page);
-	if (WARN_ON_ONCE(folio_ref_count(folio) < 0))
+	ref_count = folio_ref_count(folio);
+	if (WARN_ON_ONCE(ref_count < 0))
+		return NULL;
+	if (unlikely(__folio_ref_count_over_limit(folio, ref_count)))
 		return NULL;
 	if (unlikely(!folio_ref_try_add(folio, refs)))
 		return NULL;
@@ -139,7 +143,13 @@ static void gup_put_folio(struct folio *folio, int refs, unsigned int flags)
 int __must_check try_grab_folio(struct folio *folio, int refs,
 				unsigned int flags)
 {
-	if (WARN_ON_ONCE(folio_ref_count(folio) <= 0))
+	const int ref_count = folio_ref_count(folio);
+
+	if (WARN_ON_ONCE(ref_count <= 0))
+		return -ENOMEM;
+
+	if ((flags & (FOLL_GET | FOLL_PIN)) &&
+	    unlikely(__folio_ref_count_over_limit(folio, ref_count)))
 		return -ENOMEM;
 
 	if (unlikely(!(flags & FOLL_PCI_P2PDMA) && is_pci_p2pdma_page(&folio->page)))
@@ -1217,18 +1227,18 @@ static long __get_user_pages(struct mm_struct *mm,
 				struct folio *folio = page_folio(page);
 
 				/*
-				 * Since we already hold refcount on the
-				 * large folio, this should never fail.
+				 * Grabbing more references can fail once we
+				 * hit folio refcount limits.
 				 */
-				if (try_grab_folio(folio, page_increm - 1,
-						       foll_flags)) {
+				ret = try_grab_folio(folio, page_increm - 1,
+						       foll_flags);
+				if (ret) {
 					/*
-					 * Release the 1st page ref if the
-					 * folio is problematic, fail hard.
+					 * Release the folio reference we
+					 * already took.
 					 */
 					gup_put_folio(folio, 1,
 						      foll_flags);
-					ret = -EFAULT;
 					goto out;
 				}
 			}
-- 
2.50.1


