Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3288B606A31D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 19:59:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=bitltblA
Received: by kanga.kvack.org (Postfix)
	id 2B2CD6B05B5; Mon,  7 Dec 2026 14:59:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 289A26B05B7; Mon,  7 Dec 2026 14:59:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1C6C36B05B8; Mon,  7 Dec 2026 14:59:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id EE9686B05B5
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 14:59:09 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 6D79A16027C
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 19:59:09 +0000 (UTC)
X-FDA: 85518250818.10.6D7BA71
Received: from mta0.migadu.com (out-129.mta0.migadu.com [91.218.175.129])
	by imf22.hostedemail.com (Postfix) with ESMTP id 5F27DC000B
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 19:59:07 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=bitltblA;
	spf=pass (imf22.hostedemail.com: domain of usama.arif@linux.dev designates 91.218.175.129 as permitted sender) smtp.mailfrom=usama.arif@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796673547;
	b=Y62l0BBOmT7v3UPELG7J+T278zwVpm/+vukqYSGq978OJcKyxwVF8ZpBNJlmfDQ5/KIZGT
	cpRscnVvgfaJehwGF9oCCaTGrYoDKuhW1q3fDXiSIsdw7l86cL4/fwLR4IzWs780rXcItv
	i7TkPk2A8gOVOORfUiroheIJqYoavVw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796673547;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=mQbUnypSeDoCV+1QZVWRecc9tOJc7lBmRLxNFzPIEFE=;
	b=PrHgn0KwRowTwStEA+1ziwyLeSnSJSIAuIQsMVW2we35SgU4sxuGuc4IsIWe6CNnk2zQ+k
	9rKVFWmm42DOiMfeRSox9/f8M5xC65Anx4Ugu+Xt3geekrNLZ6AIy7CneV+j/q36iub/q+
	14NJxGQs9wIpl5jQ4IveEqY0pFGpRuk=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=bitltblA;
	spf=pass (imf22.hostedemail.com: domain of usama.arif@linux.dev designates 91.218.175.129 as permitted sender) smtp.mailfrom=usama.arif@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=WFQNFzJHuWenIjWxqbcwJ3i8g5V9kbZkubwLlmtl9o8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796673546; v=1; x=1797278346;
 b=bitltblAPzu+tbfUaSXDIFl8UPgwnalIvtvw/KqHPR1PYkdAZH1lHwhnsXVjeQyEYSGYXYXU
 4sCaeI1WEIaCEYvC5qvRgeyctzHHvmB/t+mBCUfnIPs1Fho0o3/7B7fyZ6rxF6yhVV6kj/Ohl1k
 Ff0BmXIdkDjYeJ/uiRxC8IrQ=
X-Envelope-To: linux-mm@kvack.org
Received: by mta10.migadu.com with ESMTPS id d82b1291d4691f18;
	Mon, 07 Dec 2026 19:59:05 +0000
X-Mizu-Trace-ID: d82b1291d4691f18
X-Migadu-Flow: FLOW_OUT
From: Usama Arif <usama.arif@linux.dev>
To: Andrew Morton <akpm@linux-foundation.org>,
	willy@infradead.org,
	jack@suse.cz,
	david@kernel.org,
	axboe@kernel.dk,
	Christoph Hellwig <hch@lst.de>,
	hannes@cmpxchg.org,
	jlayton@kernel.org,
	brauner@kernel.org,
	tz2294@columbia.edu,
	ritesh.list@gmail.com,
	chentaotao@didiglobal.com,
	ziy@nvidia.com,
	bigeasy@linutronix.de,
	liam@infradead.org,
	vbabka@kernel.org,
	rppt@kernel.org,
	mhocko@suse.com,
	apopple@nvidia.com,
	byungchul@sk.com,
	gourry@gourry.net,
	joshua.hahnjy@gmail.com,
	matthew.brost@intel.com,
	ying.huang@linux.alibaba.com,
	clrkwllms@kernel.org,
	rostedt@goodmis.org,
	linux-mm@kvack.org,
	linux-fsdevel@vger.kernel.org,
	linux-rt-devel@lists.linux.dev,
	kas@kernel.org,
	riel@surriel.com,
	shakeel.butt@linux.dev,
	kernel-team@meta.com
Cc: Usama Arif <usama.arif@linux.dev>,
	stable@vger.kernel.org
Subject: [PATCH v2 2/3] mm/filemap: don't drop dropbehind folios with interrupts disabled
Date: Mon,  7 Dec 2026 11:58:06 -0800
Message-ID: <20261207195856.2262491-3-usama.arif@linux.dev>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261207195856.2262491-1-usama.arif@linux.dev>
References: <20261207195856.2262491-1-usama.arif@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: gjiy19g345btgnroxq1tfggzod3c98ho
X-Rspam-User:
X-Rspamd-Queue-Id: 5F27DC000B
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796673547-137127
X-HE-Meta: U2FsdGVkX18/KlYE69C7OqbyEdDWMuPcq5SEEx9cQ3D3NCBbSHtBaomqeEXteVliLHbkh98XLK/aoCQtQl5xmWzsMaVTIqeYt9fwNzqQuwCG9RSto0IernwUS/N2K6RO1vvhMktB/ZAs2qKVsgbuiKMm24cA6sKIt1E2yl/dKVOwpj5oc3pVeT/umlbGWAng/TTM96SndSSj5ox3Wj5aozcESzIwPln/DngrDCnaFYgF3J7PSah9HCRLLNg5BStTnulpQSSFcUbWNfFGMPPZ3qJ6kZN2GpOePjL05sj0ZiOC+2whRD2wGBJ70gD0arm54Uj3W1nZbDh8uycVAF7FitogC6AkMwbBwkkW5HUg6Lvl5X39dMy+QK2ge3gjEF9g69bozBcLGVpCkm4eueJLqKl8E1hnnnI5t+u9qhiznZJrCCMIqEMqs9j4FViLF3bk2qaM/yBnYXIzUDECs2ViJrDCyEAfD8uv/GhLr++DHUbNoFIRe576j3hKmsjaVEBpsBzi1l9UIhJREEt7s+PuN9WfliOQAag4Qil+QBK5iXcBcQ4M3G4n2D4ecPOoe3sLo/fQdHJmfKsO2NCWzBqD+JB/l5fPAbTk9j2Qv3uxuiyHDvm2YkEtg2dEllHMlLmHo0yBUUZ449go8mGN9VCQxNtwcyoVjRUA0Pw0o09jq9DMb6TjFsKfRYFxd6S4luegSbHzLIRuZ4hjUYHN0k5JleLvbGzYbz43tZkI1fMYhxE3TO1NUpPktpeYfNpMJTPNxGN90dRukU99CyjZIQ8wI2M9W6pp7reN6MwTGTzl/f4mV3fZ05wBn77EZzJEBzeB0jI98EGDEVsOe9cudwflApyUa1nb+Gz/xJHBz2aZM6GNIlMBb3bG/qYDSypJj3wvc7fm0QNPZKuFsp4HN6oclufYcQHCDZdxFFJMMchpEqIK/P8lBaST7+4mdXL5cS5+tBu8/kaig46O9T1SVwE
 +zUW/Wg3
 PCMzb8+O9GDXShBnmCBA0BxdhWplh9GyU1L5KI6/+uL8xy0cDZH7vdabIlwKI4NBdWJVaRQl4z5k6DpDFjEll5sG4nauAIS4pFbXONBwbiJsxso6ABG/YYGBFquxiejvjjwwSRcUTlxsOFSbWQod+p8csWdibh7Euogj4thme6xsiVRIL1SaLMOKOSnsJYTnn/Mublv0CBPHgAqzGocSG3ho/fAkkvWxroQAbzCdWL2VRxmB2bWqx/GhV8u/rdPOFFzIxDKmCkVkPAh5iejg3/Kr6YEEzepWHBxIgYe8LkWXLoD98e13rL8zF8uHETq6z2khpFaq3ccZMyL8vzp5rWe0IyGHougpZnRirFtVXZfjBGMOnSGnk34tkKpiF9Tj5T75bK5zDQ9L0xcKOCv1VCBPFb2FCf2kG1U8ijbMXyjc3Pnq6l72gtyW3bB//3XIukhYdH/LwbSbKlndm2PYZPMN+EOb0ODfaemFjh6w1ZtTsqh/Tm0oFvyj/JiyFSCdiL5oXjdG2EgJuLq52W2qQF6or83+dwA7SnsRX
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Forced-threaded interrupt handlers pass the in_task() check in
folio_end_dropbehind() but run with interrupts disabled on !PREEMPT_RT,
and invalidating the folio turns them back on. RWF_DONTCACHE overwrites
hit this with threadirqs on XFS until commit 34ecde3c5606 ("iomap: don't
lose folio dropbehind state for overwrites") and on ext4 until commit
7d7c9c83c822 ("ext4: complete dropbehind writeback in task context"). A
folio marked dropbehind after its bio was submitted would hit it too, as
that bio is not set up to complete in task context.

Skip the drop when interrupts are disabled. The folio stays cached, as
it does when the completion runs in hardirq context.

Fixes: fb7d3bc41493 ("mm/filemap: drop streaming/uncached pages when writeback completes")
Cc: stable@vger.kernel.org
Signed-off-by: Usama Arif <usama.arif@linux.dev>
Reviewed-by: Jan Kara <jack@suse.cz>
Reviewed-by: Jeff Layton <jlayton@kernel.org>
---
 mm/filemap.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/mm/filemap.c b/mm/filemap.c
index 2e8ad06bb271fd..fc97c41ed98afe 100644
--- a/mm/filemap.c
+++ b/mm/filemap.c
@@ -1702,9 +1702,10 @@ void folio_end_dropbehind(struct folio *folio)
 	 * but can happen if normal writeback just happens to find dirty folios
 	 * that were created as part of uncached writeback, and that writeback
 	 * would otherwise not need non-IRQ handling. Just skip the
-	 * invalidation in that case.
+	 * invalidation in that case, and also when interrupts are disabled,
+	 * as they are in forced-threaded interrupt handlers.
 	 */
-	if (in_task() && folio_trylock(folio)) {
+	if (in_task() && !irqs_disabled() && folio_trylock(folio)) {
 		filemap_end_dropbehind(folio);
 		folio_unlock(folio);
 	}
-- 
2.53.1-Meta


