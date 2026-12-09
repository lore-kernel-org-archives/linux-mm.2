Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1F70C606A327
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 20:20:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VvzrvFM9
Received: by kanga.kvack.org (Postfix)
	id 2D0AF6B05B2; Wed,  9 Dec 2026 15:20:45 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 280BF6B05B3; Wed,  9 Dec 2026 15:20:45 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 197196B05B4; Wed,  9 Dec 2026 15:20:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id E66746B05B2
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 15:20:44 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 7A69F1A03F8
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 20:20:44 +0000 (UTC)
X-FDA: 85525562808.25.A545A68
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf03.hostedemail.com (Postfix) with ESMTP id ADB4A20003
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 20:20:42 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=VvzrvFM9;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf03.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796847642;
	b=eZApw5aSEztbA227xL3xX1xoNiwUaWPPc0bGrlHy/lUDrmemXL91O2Wtq7U6RVT3HlYr+W
	YS/Nmz5ph1zW9/yoFUe/UjxKCNtimtctQ2pY7F0YOx8qXjOKd7haRa3WK5vlKtD1GUgDOn
	VbBJjWjO410j5qAoJ6+Qq7MoMiU5BGc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796847642;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=BDMZgOgHe0A0HAvRv01Y9K12Xd/K/aAFVws3U5J3VNE=;
	b=VibOcruaZ/HbDNZS+MVR2Gq1H0Qi1GbUhdqI8ily7XzLC8eW7oQxMmhMNIMfMZFF4gv1aN
	OQoilKPSxngVD9IbhAGybl4twE3P4Z2lYnQKPjKdANwTCLjHwSES1Jh0r11ltDBSOgX/qH
	ZAmmxHlUAWlSBDfK2QQ4hBrB9gnIvg0=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=VvzrvFM9;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf03.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B945E61339;
	Wed,  9 Dec 2026 20:20:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 477B71F0092B;
	Wed,  9 Dec 2026 20:20:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796847640;
	bh=BDMZgOgHe0A0HAvRv01Y9K12Xd/K/aAFVws3U5J3VNE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=VvzrvFM9db76ItubG8JOWsRb3xYMjF7W6LjAdiICanGEgqH0t+b3wrstOukVZXg08
	 4Gru4aqTC4hrMO0bCOjCoQyH4gqOnExTfqfLO8HgZjC+1dFfa/sj/XWHHjyIlU7Yvm
	 gGIyemgpYS57vicxdOQkekY/zA2kZoL0E9HEApZvyspzRbAQTl5bd9/OtHh+Azz8ZC
	 /mXFxw6tA7DoA5LvR0KF1F8jQwFVd7IQm33ulIm+RvXzrOcrDWo2c31pPer6nQdsxp
	 YNMKeaukT56fcHR7wuw8x28iORMi//4VlaVaLVO4bTu/dSCoIJ114ZRKlxln4Y1SfH
	 KTXFKB4XI0KTg==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Wed, 09 Dec 2026 21:20:09 +0100
Subject: [PATCH 2/4] mm/compaction: call set_page_refcounted() after
 preparing the new page
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-set_page_refcounted-v1-2-9608eebc4f7d@kernel.org>
References: <20261209-set_page_refcounted-v1-0-9608eebc4f7d@kernel.org>
In-Reply-To: <20261209-set_page_refcounted-v1-0-9608eebc4f7d@kernel.org>
To: Lorenzo Stoakes <ljs@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>, 
 Michal Hocko <mhocko@suse.com>, Andrew Morton <akpm@linux-foundation.org>, 
 Jan Kara <jack@suse.cz>, Kiryl Shutsemau <kas@kernel.org>, 
 John Hubbard <jhubbard@nvidia.com>, Johannes Weiner <hannes@cmpxchg.org>, 
 Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Oscar Salvador <osalvador@suse.de>
Cc: linux-mm@kvack.org, linux-cxl@vger.kernel.org, 
 "David Hildenbrand (Arm)" <david@kernel.org>, 
 Chris Mason <mason@kernel.org>, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1628; i=david@kernel.org;
 h=from:subject:message-id; bh=a8PhFcaQ+218YEvvs+cEnnz8TMeGbGTOphIPXEAJWcI=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLIldzCb3PqsYbcnz8LBP2xTTZJihJFIzFRX/dpUmSXMi
 5Y5pdR2lLIwiHEwyIopsgQF3zd4+XJdbbUbHzPMHFYmkCEMXJwCMJEjagz/Pa8u2fQ9XPzSrtwl
 /EpHH1b6PuqpNzuz5Z1rpTeLVr7kTEaG577bfO+Zpnxj7L+QszVB4Irkgvzqkl2GfEd/lb1p69z
 PAAA=
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: 39xe6w4s7koaxx3ci5i11m3t713cqitd
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: ADB4A20003
X-HE-Tag: 1796847642-68775
X-HE-Meta: U2FsdGVkX198Xcnd6mAHYY28ZpFyzhOqRo0QOJbvfRx5wPqlFisujWSlUZhxaJxa/yuc3qlryFo9++FvQcemMCWpOphcet1XCloiTaC3FQaxkQmhyKxEpBM9br05Trzxhakbc3RDcZ176e1QavPek+KoAelrheDkWBZDud0N1tGF13JQwtTdwQ7tMqEBAO4k/udofXEkRPFQc7mwkUqRFNzW0TYKh2PzFPxCUzEvW2zchE5dnPzyB8jw1pOd9x0azIzfo5Fsbnl6Ri4oZf1Rndznd6+20f4sWHxJnqhcHLnAG9WCWHu1PdkvAlpvbI72vvUD5Us5ZMfwgYom3gCMScIXHEMUlTT657pnm1Mb3wERIK06RyFtaaL6TQ7M/D+L5hS6vlKoN3bXmjL3Ub/dHIPG9G6pb3hBTN2FdYqBIpOyo2De2rTgWwBvutPYNZECPED/dAVONX1WvwlPCyOTF/LB822r1U9YCVc8A10flnvgcBwZwSblA7THUZK5k5LU1nMx+X9o0BfaPumtVQhZQiNeisA/bhck5k8LjcXgDcXAiXeIcIEojQlFmU8T5ZxiKgb+k0XrAvM7ejANEj6KMBXta+FkQ4E2mX2C8zD9eHfeXXyrO9b8fh+iyJB4aAoTHZh9Aa6cCW1a+sYnwaOK7dzgaMIFxZMiUlaSYHXA/biO6YCPuHRhpzQ/yZ2mEoJcOMjBvvoD+9k0G5GnvBEwW/KDPiNwzGC+80qSTacKUAd2D4R7Q3o1icViFXUwUEfCXap6QT9vSaKnyaBOIXF0aPe8StJ4hmxjs68CFTSdojHsTBZa0TV/F4eH52W51KLHjhUEk2ZMP3rJdaOZA0w5W3+DFjFRyguxz78/VUvWHO6cIbFH5W1Jzv856Y14I9dRtQSo6eMWKW/rz+N6bzzpZBtb8TW/yq9AotDM2h833AgF9FjUsHo94ofcjxBrHpUG/PGRVFUoSIviuXBnl+E
 ZT7DtFtY
 QRfplU3Uud4b3lrdqIs8R+bksVOxZu8VlWKkmCf/D0C6tGlFagKbQqEKltw74hL34EU4vL8hw4wXYM9ACMnlf5ieWDUCEnRFVAz2aD8CmYPhlDJgph8KYNDX+WooBtjutZOyutz9Al75cTX22R5NkunKNhkJ0jbMxtUSnkM2naZDdEswR71oLOFh4XC21cJi+y2iCnhFCmqAZbA76OJMx+GWsUK9UB7+Uf0LtbGqTQww2toZRY4W4u6zAzUUMcCSjeOoB9c29Ya65WqCZ4XegtfLr/9d4KUgPNgriiTPYkb5qK9q3Ax7QHW6r1sV2OyiTwIG27M5d/Q3b5aFSalAcQcclbwuAZuh3/0Rw29fQpPFjIyI2bqEfVgC/v7ujLjickt4fl0YL6oGyLJRn0nWWeKlDPPhqfYRP7qXOvdSkm+Bg0Ejv7pTiCWoDwaFQX4GR8MGDrlJC12ltAzCVbyZrEScb+oLFdfjBV0pYy9tbUCb40U5hJMdpORjOcFvPWVkR0gZpXt3Pehnz4EA=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chris Mason <mason@kernel.org>

Speculative references, such as GUP-fast through a stale PTE, must not
succeed on a page that is not fully prepared yet. For this reason,
we changed the buddy to set the refcount to 1 (unfreeze) after
prep_compound_page().

compaction_alloc_noprof() still sets the refcount before
prep_compound_page(). Consequently, GUP-fast can pin a large folio while
compaction is still preparing it, which can corrupt the _pincount and
leak folio references.

Let's fix it by similarly unfreezing the folio through
set_page_refcounted() after prep_compound_page().

This has low urgency, as the race window is tiny. Still CC stable, as it
is rather unpleasant if hit.

Fixes: 733aea0b3a7b ("mm/compaction: add support for >0 order folio memory compaction.")
Cc: stable@vger.kernel.org # v6.14+
Signed-off-by: Chris Mason <mason@kernel.org>
[ david: simplify description ]
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/compaction.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/mm/compaction.c b/mm/compaction.c
index 0c068579e6db7..b4031348a7e61 100644
--- a/mm/compaction.c
+++ b/mm/compaction.c
@@ -1888,9 +1888,9 @@ static struct folio *compaction_alloc_noprof(struct folio *src, unsigned long da
 	dst = (struct folio *)freepage;
 
 	post_alloc_hook(&dst->page, order, __GFP_MOVABLE, ALLOC_DEFAULT);
-	set_page_refcounted(&dst->page);
 	if (order)
 		prep_compound_page(&dst->page, order);
+	set_page_refcounted(&dst->page);
 	cc->nr_freepages -= 1 << order;
 	cc->nr_migratepages -= 1 << order;
 	return page_rmappable_folio(&dst->page);

-- 
2.56.1


