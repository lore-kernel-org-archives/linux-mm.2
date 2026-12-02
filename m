Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DECB9606A331
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 14:26:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=OSq3cJO+
Received: by kanga.kvack.org (Postfix)
	id 0D8466B05B6; Wed,  2 Dec 2026 09:25:55 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 08F716B05B7; Wed,  2 Dec 2026 09:25:55 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EBA5F6B0644; Wed,  2 Dec 2026 09:25:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id CE95A6B05B6
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:25:54 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 7230FA7D20
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 14:25:54 +0000 (UTC)
X-FDA: 85499267028.20.28108A6
Received: from mta0.migadu.com (out-60.mta0.migadu.com [91.218.175.60])
	by imf19.hostedemail.com (Postfix) with ESMTP id 919DE1A0014
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 14:25:52 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=OSq3cJO+;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf19.hostedemail.com: domain of usama.arif@linux.dev designates 91.218.175.60 as permitted sender) smtp.mailfrom=usama.arif@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796221552;
	b=A/XZMW7wpMpiaG3S64grN+SgV3RnwIV9Zn8iaOyH7DLhjGPvj6Jc2pFSAzsdSlRXv9IRRd
	eHkPVCRWWnKVYx45w8YIm4EFbp9P9nDXpXMh20FSnilxyWmqOXRHEW9j/kYvmJjws/ylg/
	0yYGct9WD/5bWJaPzb8sg5iHxOUD3ZQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796221552;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=fMkJYWI/wqtpQP/XiBhObjpDipgoOhKIZtj1mmYC2hw=;
	b=cwllzsm6HIBL7KeOG7ZmrYcxK7vHBtIwkv0Ux+tHZsn+EajDr6bIK7/BsisnqTXFZ4lh9B
	uTeOgdNiZZKqOkjJVhzppjIurGolglP9YJgp60WvTfYaOkoaAYjEGFiQKZef7eAbnNN1+P
	QvLFoD1gYFBw04qHccc2EtA8ZfXTRRU=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=OSq3cJO+;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf19.hostedemail.com: domain of usama.arif@linux.dev designates 91.218.175.60 as permitted sender) smtp.mailfrom=usama.arif@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=2S6Y7RWoz8RSdQ4diYnHuQodgCKx7+pHR8YjCIEb0S4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796221551; v=1; x=1796826351;
 b=OSq3cJO+//kAklKuwYgilfTKZeeKbCeHtNZIxXh5lA09vPfiiZuj9mCXJ6U/pAJl8bzsPWNy
 TRjYzwKV6I3aKNNXQPExv58os4IxRN7VSChkCLiBYNhJHHYAGpGprpOjbMgpH4BjzPFyYrbkvFf
 WiRYMRP4O4hSKr+2HFhCwz6o=
X-Envelope-To: linux-mm@kvack.org
Received: by mta12.migadu.com with ESMTPS id 34be4ec6d8f8db3a;
	Wed, 02 Dec 2026 14:25:44 +0000
X-Mizu-Trace-ID: 34be4ec6d8f8db3a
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
Subject: [PATCH 3/4] mm/filemap: don't drop dropbehind folios with interrupts disabled
Date: Wed,  2 Dec 2026 06:24:38 -0800
Message-ID: <20261202142513.2951661-4-usama.arif@linux.dev>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261202142513.2951661-1-usama.arif@linux.dev>
References: <20261202142513.2951661-1-usama.arif@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: wocmygb7ft7b6jjjma6oua1drbgihx7r
X-Rspamd-Queue-Id: 919DE1A0014
X-Rspam-User:
X-Rspamd-Server: rspam05
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796221552-859788
X-HE-Meta: U2FsdGVkX1+EqVVexPuOL80K/U4qc1T+60hTUICWA5/hfDtzlhXlVu+Tg3Zs/yB3KfLnN4gLEWtZxK0Jxn6ZqjwRfCXCZI4pvLOjWK/uihx1WhqOTtgPAeOHlRv002jxel9c7EXLmwNF/u2RNHdH26gyv2ntFKMqqaXYp42hnWjPDIewf9XRQGZ9ivtNl3PNTru5UR+urx5aAsmAGH0ub/qdzIGxN6+YFQ9ZPZiO1+MtV3Bo1/sHb4BOyCIpGjUYBLHbvlASfVP1rX2sCOaOgmSQVrWSi2r3ZEozoBiFFcElmMgo77MoaiALHhuBfusMBrZO4g6+Lzzj0wWVR88/5SPeZ7keWHpW0zwCWxWlDUAZpsX86MH7LeOWQjmAxIYbg0ef/c2PKOO/GDXeDxEA/jbg2RZyhc5tYHCsP5ungkepUS7paekYLRPaASqYMqPGwn4EQFJ3Y8dPpT9gNVlsPMtsyE1xrcDTSWSl782/L9m5auabQ03KratdMe4EJ0GuieN6MsNdptHAFx+gsY0rov26ac5yNggBQ/FCr9D8ZUp94DCrwCuxcXnhklHuSec2kmVhH3DHhfU7InnQpgn3v4VnusW85c2O/uFipNkZ2X/16/j2OOhG6oG+uE2STvD/B1bm0YeNARLi32cUJdrA7i31qoX05Sqil4nDay2HuoLpNO1itVjB+DNeaiwM4ArwDAfB5mgYI0GjHigScbptPxDSbYGcmHBm2ikAbSyPggid9cozFE5ws5biqrTSIan9GHmMKRgLqRxjqsCTwYY76lUza2OSxfzPU0Yz7PmlUG4wQmEQrf6sTkcdcrGbBhuY2x9ESmueNn0R2te5xC+cex28SZAwOgNdTfYx6WdrAJKDShMzFxWBu3XxG9aMHrpQ6eoLjAwH1awbtkWd27bIPliYCEXfrL+1uH6we16kquDqQ3u2ucf1wbKnKgAvomyXT7MNHnN4LRw8y/J3odf
 bgE4OrXe
 dJO707mBzrZ28zl9MumZEuuf6fUE7vcfZEtrYe4lw26BNXMwtQZWccbJe5PAHuwlgCd+j1isWIPl2yOUAw83CdHg5JN+sBww7ulrXeWXuOP9Bx1La7oBPEnbSMyz3xWKIyDv3y98uyIQAzQvO0XAW4I5Lf3mQlI+ZnyaWcR6mL/BR/F8jXsbWoVOta+RGwJt/lZz1cy+yZImuRuc45Yoxon5hj/L57rfx0JqTg55c/bA6FPYIsMRJ0kKJ7hRCzga3hdVmFbZpUPsnkVAP3VJljP4hroGhzvWYHsU9huAtGpeXprJsz+6b3hP7MZdllanft8Xn7INn8aXNGXWUBHsk2KM+EAixXJbhqZ7dLpI5lQ/mQ8U9dTK/rRhz6L6wOD5AKJbKYnpUrzo96OhfaaC6kWDsKqGSvUTUUxevYy46FmElzZ9BLhBOOFhurDVd9sFBLShtbgsh0CnXRuf1bZ97DpWTawTJF11SYYJTNeFc3VM+jbvvoj64HNab+JUKGZn7+OLfOR552IoVSaf/sqsCLg0vJDENT6nyqCZQ
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Forced-threaded interrupt handlers pass the in_task() check in
folio_end_dropbehind() but run with interrupts disabled on !PREEMPT_RT,
and invalidating the folio turns them back on. ext4 RWF_DONTCACHE
overwrites hit this with threadirqs until commit 7d7c9c83c822 ("ext4:
complete dropbehind writeback in task context"), and folios marked
dropbehind after their writeback was submitted still can.

Skip the drop when interrupts are disabled. The folio stays cached, as
it does when the completion runs in hardirq context.

Fixes: ae21c0c0ac56 ("ext4: support uncached buffered I/O")
Cc: stable@vger.kernel.org
Signed-off-by: Usama Arif <usama.arif@linux.dev>
---
 mm/filemap.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/mm/filemap.c b/mm/filemap.c
index a49cca600f8c3e..6674c4ef8fe036 100644
--- a/mm/filemap.c
+++ b/mm/filemap.c
@@ -1663,9 +1663,10 @@ void folio_end_dropbehind(struct folio *folio)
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


