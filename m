Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 11512606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 18:34:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2w1YH0fW
Received: by kanga.kvack.org (Postfix)
	id 9F4AE6B05C7; Wed,  9 Dec 2026 13:33:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 97CCB6B05CA; Wed,  9 Dec 2026 13:33:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 893696B05C9; Wed,  9 Dec 2026 13:33:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 139E66B05C6
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 13:33:18 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 8D2D9A04EE
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 18:33:17 +0000 (UTC)
X-FDA: 85525292034.18.9BD9CFA
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	by imf27.hostedemail.com (Postfix) with ESMTP id E707D40014
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 18:33:15 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=2w1YH0fW;
	dmarc=pass (policy=none) header.from=infradead.org;
	spf=pass (imf27.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796841196;
	b=UVwKUZPbSu5fINFV7HDP9So4eTvhsue9+aNZVAQrVYYcrAYO+YDulz89H/yySQKobv1DLc
	aEsp57l2muX/AQnf9rRdtlf1dZlEVy9NF5Rg/+Krp3ipTUmbqVcqAag+YeEyR7kjDs4NJh
	J7HVzhhnTvuN7oBKvXYlYQyJPMyob3M=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796841196;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=SAr+5tuJh7U/rn2jFaY8lagHBvGGuaqTWR+DPAAUGUU=;
	b=eLzqMwTQFchHHZiA4fcuG0T7ijNb8GSX9ae4V2thpgopO1WqPQDHk67sT71lPVC4+qH0ve
	IGqJ993jJjrco+aDx2BXG/LPAhW6Mwfi2xiYc+HHogGqGafYeAI5UgsOPoJ8ji9HOlpqfX
	RUiviTd9ZLGspZxHT26PIICKIzeAAqg=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=2w1YH0fW;
	dmarc=pass (policy=none) header.from=infradead.org;
	spf=pass (imf27.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender
	:Reply-To:Content-Type:Content-ID:Content-Description;
	bh=SAr+5tuJh7U/rn2jFaY8lagHBvGGuaqTWR+DPAAUGUU=; b=2w1YH0fWwC770ZSv0R5Kr+o90x
	lEvuYY2d+FD2n7zTDW1DbMx/GZ0pnkCmmutREunT76kTHqh/px1SmvrkGxHHRvBTn4CZzqZb6UrnL
	LnlAscl9NxB+XX1sVgYKZ5uPlPsP7NQyI5y/HLhinsYxfz/kYmOGiXYaVCPHGduhWDyCx2RBBXI/t
	GOrhQTrLF5ze22OHhcMyRQfJtcTGl7qTWvEH+FSZZ9k6ynOhmV3XBcIZ1yUC9kUYubOuUvmqRGXHq
	NjgyH6fMxicG9yn0H+xyssCGUTbHp8wxai04CpVdLa+suafSddO23E8dTs6026JL2PeVRnmmkQN2T
	ASWzp5ug==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbMTX-0000000CyNo-0cVs;
	Wed, 09 Dec 2026 18:33:11 +0000
From: "Liam R. Howlett (Google)" <liam@infradead.org>
To: Hirotaka Yamagata <hiro@pisnp.net>
Cc: ljs@kernel.org,
	david@kernel.org,
	akpm@linux-foundation.org,
	linux-api@vger.kernel.org,
	chrisl@kernel.org,
	kasong@tencent.com,
	rostedt@goodmis.org,
	mhiramat@kernel.org,
	arnd@arndb.de,
	hannes@cmpxchg.org,
	mhocko@kernel.org,
	roman.gushchin@linux.dev,
	shakeel.butt@linux.dev,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-fsdevel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	linux-arch@vger.kernel.org,
	cgroups@vger.kernel.org,
	jstultz@google.com,
	minchan@kernel.org,
	raging@google.com,
	ishitatsuyuki@google.com,
	"Liam R. Howlett (Google)" <liam@infradead.org>
Subject: [RFC PATCH 5/5] mm/madvise: skip the folio lock for exclusive folios in MADV_FREE
Date: Wed,  9 Dec 2026 13:32:28 -0500
Message-ID: <20261209183228.1312235-6-liam@infradead.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261209183228.1312235-1-liam@infradead.org>
References: <m2rlaymsgsd4klnonfg323szdnpfmfrj5ljpdre2pab4lhfhaa@xgxxltxmpy4w>
 <20261209183228.1312235-1-liam@infradead.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: E707D40014
X-Stat-Signature: tmpzqfqdkn3cstcj7cae8i7sui3pmeos
X-Rspam-User:
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796841195-102866
X-HE-Meta: U2FsdGVkX1/JRF+9mCLVMVAG3fgRlgllQtr9myihxORveLhwkW5ohvuywRz3rMOZg9SDwc8BfDH2j1XD0xo/7wcSMIUIPId/rmJMp44GOwOLj/o5KX6wLm3QzM1LXXmtCbdUd64INDuctIOy9BggWZ+n0Hp/Jj4tQjCgEBPzz4A8CVbwDr4PzH5ZrOHD4JG77zyghEuT9ncOa7znc7xM0fhIakaN5FTRj8tQLxQkOhnkiNjjTJ3U0RSCmAJoYyB9XnmKj4looiYaOBkNRTdmJ7aolz9zf3d5wFWpH6P15T8xDKo8nguGMsFeBeo3avnfVrT07QvbZjCaRE1OkKjIU+r+ksusTZve1oPPlTrFMvHmiyH5Idba1pvXTj5CWJjufXYSmRr3KoqRrch1szKv7YpkViwxejxipKlSJ5PVokNXnM7QT7cYKI/OLigqUoLYz1XpCVEUnB4f2PL3ACZQutZ91orjj8zOW8MQUz23Oia/0DEQR8d7Jn849g9Z+iUVmzEbGMvMx1ELbroCXh6owldkHI/2oZ+Mk4Di54UQyPJ1kD6/INZLOEj8Ud30OoEUc2doBQ+nIMDLdWAepeMHEcLpkVjsDHRNWELGjQWCHAYrgGgibE1oTlxtJWucn5uiDyMBfjaU7/AnfadBbjRLPqZfEZNiMgvZ7rvNSy/FmTvRdLNazEUJ6/M1wBl9U7b2j/v2LjCQApfxTGTV9qyBHXehgpcntSVFRl1wJlZ+o3ObwVt5veZDuqelngTSwBqzv0f/fgbNmLSsyS9emw04wnhi1tVv3NOamEPYKELQgapQwRikN8scGyBQ9uPt1Pv1FGRsHIoTROhPJHVdHEbqIKjUAMlHMMrmnkIm1kvVWe30HL8bgbN7jDkdWIMCMEIeNeVl0QW1zNPernVAQ1TPIe3LkH+m6D9u64CuzWhgCfPn+wNgNOLnuOl3S/BiggNOZSpU4AHzZhLoyitvbmk
 0eZn/Go9
 X8FPBFpo3XphJusg40vm0zrC8u6DwmlMteeqEOA3Q/TBTJBB39F0MJBAjooK2dnb6pfUyJ42P3rhwOhejBEhVoC/HY/mhdtdlk87n4TpLwCa24vtFo0h/unUECE9YDleU6a4+OFlf030e73QIZhExZobmOfCMvmRTVsUSIGpQJ0ndMpuVuNkP9I+IZdbv2GY4eBkHNAgzs9eev1X9cmbPASZhc/gzEeHeMgtu3VIKx81/gUWkMGGyymcsSCOnO1fT9b2OIRuzPIdBAjVciNVCZAa0IJA9X7BFaoXYZ9Wb/Cw1S4VCAOt3OxQE9qlYvDPKaSjRx7e9y5xMG1XX/E1qejuMTC834ud0EsozBwdl3Yo9WnXdDRk4Bw/78CLX9ud96nDnhWsxO+4IyeJOT/NfxdqXHNxXDv5YKpl1aROCn7OK2kjsl9DbaPLSRG1E5m1ygnHtF3EFmPuiT2p8l8iwpYUw58Lz3m1x6QNam6quwVW/MLhGUyV2y5cDSwLl3KgB8aA8QsWNS2nrMdIHzwb/AII3zo3RWAKZ21HL2vP6dWhe7z2vIkJlli4gQMC2TbIe4KuL
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

MADV_FREE takes the folio lock to clear the dirty flag.  Skip the lock
when the folio is exclusive, not in the swap cache and fully mapped
under the page table lock that is held.  Check the swap cache again
after clearing the flag since reclaim may be adding the folio.

MADV_FREE + MADV_UNFREE on 16M of 4K pages takes 61us instead of 99us.

Signed-off-by: Liam R. Howlett (Google) <liam@infradead.org>
---
 mm/madvise.c | 44 +++++++++++++++++++++++++++++++++++++++++++-
 1 file changed, 43 insertions(+), 1 deletion(-)

diff --git a/mm/madvise.c b/mm/madvise.c
index 0940f28db71e1..b8b90c97434b9 100644
--- a/mm/madvise.c
+++ b/mm/madvise.c
@@ -661,12 +661,54 @@ static long madvise_pageout(struct madvise_behavior *madv_behavior)
 	return 0;
 }
 
+/*
+ * madvise_free_clear_dirty_nolock() - Clear the dirty flag of an exclusive
+ * anonymous folio without the folio lock.
+ * @folio: The folio
+ * @nr_mappings: The number of mappings of the folio under the page table lock
+ *
+ * The page table lock covering every mapping of the folio must be held.
+ * Reclaim may add the folio to the swap cache and then mark it dirty, so check
+ * the swap cache again after clearing the flag.
+ *
+ * Return: true if the flag was cleared, false if the folio lock is needed.
+ */
+static bool madvise_free_clear_dirty_nolock(struct folio *folio,
+		int nr_mappings)
+{
+	struct page *page = folio_page(folio, 0);
+	int i;
+
+	if (!folio_test_anon(folio) || folio_test_swapcache(folio))
+		return false;
+
+	/* KSM and forked folios are never exclusive */
+	for (i = 0; i < nr_mappings; i++) {
+		if (!PageAnonExclusive(page + i))
+			return false;
+	}
+
+	folio_clear_dirty(folio);
+	if (unlikely(folio_test_swapcache(folio))) {
+		folio_set_dirty(folio);
+		return false;
+	}
+
+	return true;
+}
+
 bool madvise_free_try_prepare_folio(struct folio *folio, int nr_mappings)
 {
 	if (!folio_test_swapcache(folio) && !folio_test_dirty(folio))
 		return true;
 
-	if (folio_mapcount(folio) != nr_mappings || !folio_trylock(folio))
+	if (folio_mapcount(folio) != nr_mappings)
+		return false;
+
+	if (madvise_free_clear_dirty_nolock(folio, nr_mappings))
+		return true;
+
+	if (!folio_trylock(folio))
 		return false;
 
 	/*
-- 
2.47.3


