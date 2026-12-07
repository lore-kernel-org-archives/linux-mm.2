Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A7A50606A688
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 18:24:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AcvBxisi
Received: by kanga.kvack.org (Postfix)
	id CAAA76B05B5; Mon,  7 Dec 2026 13:24:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C5B4C6B05B7; Mon,  7 Dec 2026 13:24:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B49CA6B05B8; Mon,  7 Dec 2026 13:24:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 8D87F6B05B5
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 13:24:53 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 230EDA8851
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 18:24:53 +0000 (UTC)
X-FDA: 85518013266.09.B073598
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf12.hostedemail.com (Postfix) with ESMTP id 4924440009
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 18:24:51 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=AcvBxisi;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf12.hostedemail.com: domain of kas@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=kas@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796667891;
	b=Bx+m725F4WBlAswpYiSJZ9uv3eP+AVybMi5MaOrAxWqfD2IYtYYW48F9GHcRl0WULmtaDg
	uSW5M+hrkvnp43AAVmg3/R1v4g4s2QqPQn41sMOkpsxTFBGx3B22BrIIGP5qS0NiVdyIWi
	NzDN5KRf+MLLbU98WRy44OdND0Qjd1w=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796667891;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=5tyNLFz1+xuEAaqvAgYqtqvPXiaYIdgJ83NTy3mC0gE=;
	b=Z6wURFtyjBaifiK2h6nBgwreeB99194Ps95a+OOTjXLc0Pm6sOJXCdcD0Ft2JXHJZEOicy
	6iIyyuSWmkDWbFcCyRmz5so82TpwCb9mX8/MgnL3m0jSHU/cF6a1oSHq6NjcgxhTHoKxxr
	w7Xw+9ZQC8Msrpo7cig3R+3Cj7soBeU=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=AcvBxisi;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf12.hostedemail.com: domain of kas@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=kas@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 34B7662383;
	Mon,  7 Dec 2026 18:24:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 468B51F00A07;
	Mon,  7 Dec 2026 18:24:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796667889;
	bh=5tyNLFz1+xuEAaqvAgYqtqvPXiaYIdgJ83NTy3mC0gE=;
	h=From:To:Cc:Subject:Date;
	b=AcvBxisisyHGrGYotuc5kje+NXJRbZAsEVkmOj2w0GEuUab6cY0hmW1be/7ZqxJ+A
	 NJqC1J7alpw15qT5HKlNw0L2hlQ1MOpDXomtgfFWLv99wgLk8YLKLRVzi2Cdib5/IG
	 yfG5s9FpKlp3qUEv4C7dRXsv5G4CdSkED4IMVEBJf4XOdhDwLK36l8noAqT7RAAbX/
	 OnaEIK54ReOqZJBOBcevf2IabJcnlJzAkdM8zrbFalWWt+ojasdetZsWMi2weRMbDZ
	 hoBqtnKmxu1yWJIpRAtHAYBNnK2M9VwvOIWPEvsTiHNgaRRJ+eh6/m70Elh95Azww3
	 BYwWht7kJNhLQ==
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfauth.ams.internal (Postfix) with ESMTP id 0B45D198004A;
	Mon,  7 Dec 2026 13:24:44 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-04.internal (MEProxy); Mon, 07 Dec 2026 13:24:46 -0500
X-ME-Sender: <xms:7PkWa5V2ko6vI9FRh1nCnPyOeuquR7yA-SCyogzSC4kdvNyOnaQVzA>
    <xme:7PkWa42T-PaJwSE-KHUBItYPkHX3v-tmwDpVi4QDc_6GGTn2ihmc5L9uB56KgtErG
    umgI5N6YnedxDg-YP-XHb8g7V7UARMO_8vtY_cLAc75DD8HcPOr-FvZ>
X-ME-Received: <xmr:7PkWa4N1wuLDULC4El4ayaZoHNfuap5jbfVxj5BJOHv9uCohEkBlrgxwtxk>
X-ME-Proxy-Cause: dmFkZTEF+lOazBWB5qjU5CHvcilJ9Hr3jFjWQygJ7aeU3tU4rzpscJcKAOxydNfT1/ifC7
    PkHg/8wnV7AsMg2pXHNB95qMigfjK8o0eG4eX1DlfFfcR/aql+wZr7aS9+biWyG0b7HWzz
    kCSetCI4aOq/jrv58xTXxiaFziSAWCiR/wwLolMjWUIersCEnZD9MGaApE/SXvmSAHT/u/
    0CnhE15d9HsM3X7YOe5cUTsXMZgFjreruDwuST7Q3RbaSFZNe/TmBADWOOeZ46e1EZdAPk
    soWr/Lus9NHLLrprLILnd6QtWtGZLnTc3cwDWClheKzd7GCXPTTtXazJO94U6Wd6QYjDUk
    Hv6hWVmDzLm6get+a9thVGNndBjiIb+PLSaFMa1A1lVOrbkqrB/UUocDm73JwAl50CHNjp
    wPcBIag3+kOak+ZicRLJ2lzjKt6FGO+QXs2ImhyvIQ+PxiMNTc9bBrenxmoNMHix0iBlW7
    OmEdDsnzp4GySMXIAs17XxvZL57p/jyPmp3VlODn3usHSxZy+M3dpJTMB9GnF/ZGtbSkqo
    SFDUy0LT27oPoxPDYBocn4cDS9LyxB0gsz4wc3cLmibpkOrefqyBlUCtmZBZoM7lk38gsT
    /yVBPI8mZEDMLfxQKGGkddkKeH1zDqea0fFr1107K0p4O10cc8OGbr/AVfzg
X-ME-Proxy: <xmx:7PkWaz2S9a32hR8pwkWkHhNsKYhNVcc-YtoloiEYhvSwZbU2OOeQeA>
    <xmx:7PkWa31aepwXtNXGmi95f6WJJYgUZ4s0kZGEi-tt8MKXTN0p6pujmg>
    <xmx:7PkWax8kpDpWuSoTE2kb_RgOv8WrVvtcVoyRN7_BLxWQI26xY5lUqQ>
    <xmx:7PkWazYi_6eOD891pwABHagbzhMwRZiWRBH7a4rRBAaR3N75DKZlBA>
    <xmx:7PkWawz_mHGjW6PnlgXeCCQo_7EoMa9mQI7AaAfS6wd7nbcNElw_0BuJ>
Feedback-ID: i10464835:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 7 Dec 2026 13:24:43 -0500 (EST)
From: "Kiryl Shutsemau (Meta)" <kas@kernel.org>
To: Vlastimil Babka <vbabka@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Zi Yan <ziy@nvidia.com>,
	Dev Jain <dev.jain@arm.com>,
	Rik van Riel <riel@surriel.com>,
	Qi Wu <shijing.wuqi@linux.alibaba.com>,
	Harry Yoo <harry@kernel.org>
Cc: "Kiryl Shutsemau (Meta)" <kas@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Brendan Jackman <brendan.jackman@linux.dev>,
	Mel Gorman <mgorman@techsingularity.net>,
	David Hildenbrand <david@kernel.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Mike Rapoport <rppt@kernel.org>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	kernel-team@meta.com
Subject: [PATCH 0/4] mm: page_alloc: compaction_capture() fixes
Date: Mon,  7 Dec 2026 10:24:35 -0800
Message-ID: <20261207182441.2810512-1-kas@kernel.org>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 4924440009
X-Stat-Signature: 7ozhdkp1x4nt54j5wotio3gtwk6aq6qc
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796667891-164640
X-HE-Meta: U2FsdGVkX193D4zbWwwforNNL9MdeU1bLpY06Lzn3vMmYCjbWx7CfTdEMMQ8oxmWcR77m5vTpe//y+ucPfNgUXc8voCjV1VLQKUQD0S0ABeJSH3/U2NGR/63/PViHNr1KPTa36mRm1kS/RCxNbUXkTeRFuUnv3FSN9ZaRdrq8qpbV4mArHvTVaxBPfihj+BCFy00XR5UfKK4LYqca2Ln+aQr7mimeglUdAhqA8ieiKzJqh5dVj7KQTrNrjyiiYodWQtz2SFxkgjLy1UutvmW0eSP/7JexZFt1YKmqqgw7ahp4Sv7u9KkpVaw6FrQzKA87v6Cki9dm6QHkO0mbtMrEp/M/ITigAaDuVj2eFiDuH+YF1yySH3w5XzXY7TVkAZlrvD/urxRSW8hk75OU3sbAko2CadnS1P8GYqm8BwmLop0McxLE3coGcydVh/2Csgh7MoCIg3Zd07BLWEl7Pr1zU9vzhBW2c/hc6BT4r2FPAQUZfytte+WdqxJO10PxS5/wet82WtvSuZGYOyj8ThOoKL2hootILHEXwMC19Xa/vtL0nXYh1NmMn3Ya8W5iiED2862Uu3RQ6UO5VaL/CFWyId1k22J9/lCQieUrWGzNuePV2/U6YhoQFtfUTiygBU9zJEAwVW6UwE0UCNdFWLv3w+UYPLJvp9dC9KpFyJWPQW65EF+Og/TJ5N3EMVLj27iMv2KWKpV4k+Sq4CY0doQ8vKefpcwMAOWkBpxJCgnPvUwX8ApfekkQAsuuCXYTkaPoA+TsplMiip+qNBfNfcXpIhS398wL8AkCNrvqavShHEHTRA8IY88+fPaQwmYGePd54oKemDB8rf4P0zyhkqnfEXzew6nUqeGSZkIqUM2B9ztZx2+vXKHfoR7y5Zuis3xOvuPpgWd9bJ2H8FdrPzM/BGFCGrtYDG8VaApGV9eirAplOAJtDtG9I/dxgwQn+eYpRtuLLdGNdhomD8ctI1
 lYF7hjfu
 EX3eofsVxJLxHNOUJhJJ+gJlidHp/3hVYLZCKIJ+yESmfjdh4ArbENQd3wP8Dp1OJDxyRMMI5G4ntlL70YTjGtZcsxnAtDrCDtQEKQVmxzblXvvrMT+8W3XrvhyRm+kFYevCWkqNKPohTsYuwKX2WMARcBbVlDyLny+zi+uR9aO1z5cNee0tel6av/rLLWvjufDcVmO9+6pXqvTS2JDbNEHX3L9NnQNHChpVymvXEIj2vnMlxfTK8mORlWe3GBjEUL46AqYa3wctIvZO8Kq/2S/7O43s4GBCwIdBuGuph0j7yYt1ctGUVZVaF1yawVd1oxA0XEkv7HkEkJ1ppnPowdcByNt3vY38pEDa7uHycRKjfs18pqzHe/z16eqY+M2PU9eha8ZqIrriRdOLvTwaJF4/5+U+Zx/G664w11jrit0SqkXmP3CRS1vjTyjBD4rPogBo0c61f2kWThRYsg/6ZdJus2lJG58neVFWL2pdiPGkumiWIEFkSXKbp1nToQPiAcOFFcpLJNNSFntQpkRY1PLR4PffOhPMkKuR/IHYX1xMRe/CtBAc1MziiosGAGkt5F2epkBkeTwfpJjXXUDbl79xXUt4TqSrYT+tq1LBXY5LXPmQ=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

compaction_capture() gives a page that compaction frees straight to the
compacting task.  It skips some of the rules the freelists apply to the
same request:

  1. It hands out HIGHATOMIC pages.  This is Qi Wu's patch as posted [1],
     with Dev's Reviewed-by and Qi's reproduction in the changelog.
  2. Under defrag_mode it ignores ALLOC_NOFRAGMENT, and gives an unmovable
     request a page from a reclaimable block and the other way around.
  3. Move change_pageblock_range() up, no functional change.
  4. It does not convert a whole block it gives to another migratetype,
     as try_to_claim_block() does.

Patch 1 stands on its own and carries Cc: stable.  Patch 4 depends on it:
without it, a HIGHATOMIC block would be converted.

Rik, patch 4 also covers what your RFC 5/5 [2] does: a non-movable
request taking a whole movable block.

Based on page_alloc/for-next (3a3f1990c9a4).

[1] https://lore.kernel.org/all/20261129142350.123923-1-shijing.wuqi@linux.alibaba.com/
[2] https://lore.kernel.org/all/20261007021250.1665929-6-riel@surriel.com/

Kiryl Shutsemau (Meta) (3):
  mm: page_alloc: make compaction_capture() honour ALLOC_NOFRAGMENT
  mm: page_alloc: move change_pageblock_range() up
  mm: page_alloc: convert a whole block taken by compaction_capture()

Qi Wu (1):
  mm: page_alloc: do not capture HIGHATOMIC pages

 mm/internal.h   |  1 +
 mm/page_alloc.c | 44 +++++++++++++++++++++++++++++++++-----------
 2 files changed, 34 insertions(+), 11 deletions(-)


base-commit: 3a3f1990c9a48692390417564353039996709381
-- 
2.54.0


