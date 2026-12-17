Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3E849606A332
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 21:00:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CZSJNQRF
Received: by kanga.kvack.org (Postfix)
	id 1EA986B0627; Thu, 17 Dec 2026 16:00:12 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 172976B0629; Thu, 17 Dec 2026 16:00:12 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 088F36B062C; Thu, 17 Dec 2026 16:00:12 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 5600D6B0627
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 16:00:11 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id B82601A0489
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 21:00:10 +0000 (UTC)
X-FDA: 85554692580.30.6257AD6
Received: from mail-yx2-f3.google.com (mail-yx2-f3.google.com [74.125.224.131])
	by imf05.hostedemail.com (Postfix) with ESMTP id B4735100009
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 21:00:08 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=CZSJNQRF;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf05.hostedemail.com: domain of ravis.opensrc@gmail.com designates 74.125.224.131 as permitted sender) smtp.mailfrom=ravis.opensrc@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797541208;
	b=RZG4/4NC7GAXTpUbze9EhdzSEi4hyNCQm2Vdd/E+WCsVpY9wRESxTHNeH1Ir6sqAia/fFs
	JL3ia0eCm+MDYn5+U8Hy1Q54DQ/afFVC0VEDA1QC5/mS4Y1mVs0noDKms0EEaf4UJ0i9MU
	Ol1Tv8NalGLBAneHukIKhraPUWkfHYg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797541208;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=1+ED/hKuyH9WmDJODHCVVTyH1d4MmwZCkZ6TzSBzNB0=;
	b=X83t10/AakOXt7dBOQ7QHgzLCcaPEVgxppsD0yUK4p8doUz3sgBZd54j3CMHuVqyKr0YZA
	mYWsyl8rTJ6WLTOAwiKsvMrf1pJdhMPQN8c58h6qn4Mj+LCjRZZxmu7dKAJL5wQqPQfpCa
	gTGjUT4HKvFdOgNI6dpr2cpPiAa/uLw=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=CZSJNQRF;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf05.hostedemail.com: domain of ravis.opensrc@gmail.com designates 74.125.224.131 as permitted sender) smtp.mailfrom=ravis.opensrc@gmail.com
Received: by mail-yx2-f3.google.com with SMTP id 00721157ae682-8b7d2817e9cso4024647b3.1
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 13:00:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797541207; x=1798146007; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1+ED/hKuyH9WmDJODHCVVTyH1d4MmwZCkZ6TzSBzNB0=;
        b=CZSJNQRFagxyKZbA6SACoJsI0iBwl+gnFen7MDWUXKob6/toQi6hVpSL5UKDyXruL0
         AmnLRmv+EJmkYTUW+ZoJcj9LoLoTtxehVtalg85AiyxyYcLm230VG0J4FIEGDpq7P8CW
         AKthspNCYWNH7axNudBjU1FB+XI8Tcpa0p737Q7e5JTN6ovYNmjqPiuc+9nFN2CC0AeF
         yUzqEir4j8GLmwinuYHPDjmm/PbhrgvcTpztS7Ex/MlLu1dB/cNwOsoxf0oVm0M9gFYY
         98kiVM//NtJ3BthGjjN6vM8DpE+0WvVX5hhz+IlBiVO78J0o5EOyb/L92ZGULKbU2BLL
         7/Tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797541207; x=1798146007;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1+ED/hKuyH9WmDJODHCVVTyH1d4MmwZCkZ6TzSBzNB0=;
        b=HDUNsDnWdVsNEHxfyyihYox0WOmhk4P9u67e/BaComAbEHvotdKjRuyZodCTfCBA26
         D7nE63YutMLHeNk2AKdo4R8bDlrgONb5ad0ILKJjEZMw8Gz19DmhB5gtg2vPIlLXlXkc
         7TGGkmKBr/iJ8ilKEHzwyaJTpg+yNf+VXUot93ITrdXu1+oMGVk3fFpXu6Of4Ryl/sBq
         XISEz/AThILwP0pWUHRNinTizq6SE7YO8nuM8PW/v3a+/uu1CHhK+AJHI84EEpzPAZU1
         88lemndG4S/yru2woV3G7x0ptsv8mB2kLZ1K5WSrCkuAla5MUCyth6ktKasktGNkArcH
         HUtw==
X-Forwarded-Encrypted: i=1; AL+hErHr7gfx2R6nr5CAuv0iYrFJTbkaS3deqh4BYGG90hHNCn3NWUXdT6m/W/aP2xz1+9/bQriYpwMCGA==@kvack.org
X-Gm-Message-State: AB4q+uFAU1I97C8cELMxpfT8bdOYUErCkmdo+L2gRT4lDlloJ27OZKGG
	JPX4dP/WgjEHSfLY2uKgJAIGJhxhwJW4Mx+1k+KfOIOfHlbJF4r3XvM=
X-Gm-Gg: AZFdTZcpG7QZPG6UhDWHQ9sxtxkEpXVm1RiHNXCeEYhx8Y1/27sTvIdq8JwjWJlMhps
	hCBcDwQIKi7bwzlm8T4x58q00RftQvfq726xPuGugHoMHpRGdZTjvp02yJuA/jJ/MkG5dsVijBl
	TDGa/xvZlXNf//E/XCeXNvi8g1Px8j52y2CvhMny23r8umjgYczepG+M8pr5wfaIrBmXKZ977JG
	Vfv1Yf28Gi0rrA3nVqF1NZTvdc6hvlfDvH1E5gYgRJga8siH8g1e/rrO6UONCd5lJy93LZ+W6Ai
	nUC058ba66QzO3bnxK6gbxmTFLEq+/o3BVx8GYzOXhMBnicmOi9QyCmDFnAnHw+MH9eKrkKG7PU
	mJ+B6cTLfesrGwc/st11gy1dE4FShzg2uDndXDfnGzt3XPXXzZt8dM+CFpiv00QOx/RvExklvps
	+YMM+5dMcwMWOcgcFQIJ6e1G4P1bUPF+ubKCN5lwzQXJEnEIjCmsrI+YOldc6yxbsmISScShMIS
	tmAjZwcAqcprRzC5BX5DFCmk2WAlAcG54RrZzvNz6fZepZ/5BHx0cvsERrcPQlVgGYlBJZweBDd
	Ye+7B1awhdNjsp/RrdOY6ydIPwNC78WJgcCjZdPsMzoavl+3TYb1zKvt2Tp7MONE9VMneXB6IWO
	wtSjxk0xgooAi7BIXqA==
X-Received: by 2002:a05:690c:c148:b0:8b2:e4cf:c399 with SMTP id 00721157ae682-8b7d89ceb0bmr9669717b3.18.1797541207639;
        Thu, 17 Dec 2026 13:00:07 -0800 (PST)
Received: from localhost.localdomain ([2600:1700:4577:1050:24ea:629f:b005:f95b])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7a8430aaasm44253857b3.9.2026.12.17.13.00.05
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 13:00:07 -0800 (PST)
From: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
To: sj@kernel.org,
	akpm@linux-foundation.org,
	dave@stgolabs.net
Cc: damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	gourry@gourry.net,
	rientjes@google.com,
	weixugc@google.com,
	corbet@lwn.net,
	bijan311@gmail.com,
	ajayjoshi@micron.com,
	honggyu.kim@sk.com,
	yunjeong.mun@sk.com,
	akinobu.mita@gmail.com,
	lianux.mm@gmail.com,
	kunwu.chan@gmail.com,
	jic23@kernel.org,
	Ravi Jonnalagadda <ravis.opensrc@gmail.com>
Subject: [RFC PATCH v5 1/6] mm/damon/core: publish report queue slot before advancing tail
Date: Thu, 17 Dec 2026 12:59:57 -0800
Message-ID: <20261217210002.42911-2-ravis.opensrc@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261217210002.42911-1-ravis.opensrc@gmail.com>
References: <20261217210002.42911-1-ravis.opensrc@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: B4735100009
X-Stat-Signature: gphbkhbzzm4rx8oaihj6kophuwfwiajh
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797541208-801658
X-HE-Meta: U2FsdGVkX1/7Kfdbutp14WK4uBbSY6F5K3jJ9A4HbIq8HmMiCXOP89VSQjpWc596ir60tLb7TnHLQMm0dLXOjbyG79Wz80BBtqmbEWuQVhZXeecDVYiT/5CuDVOuO6CcGnhQGCjV5OEUs3jvgjowvSuIBNSHEmTOr3wuQ6Hmps0lenil8Ao36exRQFAdn3YO/AAjXw+p+/uzbKES6QAGKLXS4jOfF5YaG+x0HKKe2xEVRdQOWeZAfConDknROo2zA8fzt/GWrZ52ZR4ipCElIkzXsOeqzD7H6bZNq7NlJtXRYy01S9KfACj9m3fqBWiZKPIPzKLc9cUuAH+2cOPtJgQC/lqA7ij+bE0lRoRtCyZ9wrzQfwIBWsCf/MYCENK1DWRWSItFRGoKafsQKlM8YP/yDJ01SreSCg9PZfF9zJsFBE0pTsNgLfzQiDTzNAEXJOyAf2a8K5genEVnZIOJD1KipwkVgrbNXMciFioGgmTd79WcemOlS7RON0gv6CSxyx2uArT8eJ+vtKpoQwp/EvEvUcsWqFxlx4eqYcSbvcSehxVQ5thPIoV6WffTW1c/OpMRsjNW1rEcBQGQ29qqBvxcY8p1B+gMsRGszNT4PmPjf8P+r5/JcsVVD0G/CGYcP1abl1cb9rJeATdC5D8vSPi8k30q2nSklllEOXBnrD3RJM567DzBcmfwm8Q82IjDogHh49J1G9R0LH+Ncrxlz+MXYEnGg0E6MrU58n+qPOnLKuQ2MY/oi6xk7eIg3leoNDWYb1Yd5d+DDwpcD0iOea9hIpxArzmWUHW+tK3fO/gLhpDTa8jwekTsvn9W7Ghc9iIw4wytwQ6UhTvCCY27MoLZwBl0r3hm/DkBph2Eb5wIapYpUuw1rB0Y8uRHGksBbdOmJufJfInZSEkcjz9uvh7xsR3H4D+t7sLz8S4iyWSEfXFl0rNUcSCWEtIX0SSMANuON94rVWZE87e5Xbk
 IU81zC+j
 6P/rTEcOyx46RbN8lG+5daMkoosCzbKr+KS3HGBAHbg2ekz3woIldF9aTlVPKGUF2+4R933kVTW20ytFBNnGorq66oJbUewDeSZT1LsVlUaP7PFrc/gKApATvIVN5spKtE3HAHyxWdkFOw4WDNG302dWipjJhv6Wmt3Jo5Uan4BPfyRIlXECuDXwTwmfPMFLsQAvducXUhLWLsJtSy8QcKCoFVHgsxWEpcGlxoNSuK3oYSkUPC+PJGbUn9lkpYl0zX6XVEFXxkPYKOXZSFFGOUrhyHuv7HjbeCuuL+y/Xj7BDU9DwvM9RQEhNCXJZhykWXoILh7bMK943oMx5qzfxwurolmMMajpf5uKn7khSMeA2x01Q3/RlZU3HXjmT6YJzEb3zcz0zN4ZgoV0hUcKl0CHOg8OQG0Cmb5zXiNq0LTXEMk2Fsba1OA6sPoa/GvSRrqbw5yuT7GcusRx0xnToihguPEbZj9pahzMNYOVyhxr0oTOFWpVmN4N9LdHGOUOeDv6jdNzj0NFPYuOz894Iu4ig4TbxZz2cyftuysAUbmGN1YIPmM0DI52qHcC4OQnUlkZJtAOkE1I+VsO3/Sz73QleDMsmLt6AJE7p1H3VDEK8sk1To0Hz5T7qlevAZfy9DT+rn9tOsi9MS2jvdB7ATDxq/IRD5flU9n/7gpEh6X8Blw22xcdAswTXVmxkRvrFS+NHtYFFBB0rTkLmEZ6pjuzDAg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

damon_submit_report() stamps report->jiffies before acquiring
queue->lock and increments queue->tail before writing the slot, while
damon_report_exist() walks backwards without a lock and reads the slot
fields after read_seqcount_retry().  Once the ring wraps, a concurrent
reader can start on the oldest slot being overwritten and stop early on
the stale timestamp, or observe torn fields if the slot is recycled.

Stamp report->jiffies inside the queue->lock critical section, write the
slot inside raw_write_seqcount_begin/end(), and advance queue->tail
with atomic_set_release() after the write completes.  In
damon_report_exist(), read queue->tail with atomic_read_acquire() and
snapshot the slot fields into locals before read_seqcount_retry().

Also return early when queue->size is zero so callers cannot divide by
zero before queue initialization.

Signed-off-by: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
---
 mm/damon/core.c | 45 +++++++++++++++++++++++++++++++++------------
 1 file changed, 33 insertions(+), 12 deletions(-)

diff --git a/mm/damon/core.c b/mm/damon/core.c
index f0506aa22b28..911d7737c7b5 100644
--- a/mm/damon/core.c
+++ b/mm/damon/core.c
@@ -2710,21 +2710,34 @@ int damon_submit_report(struct damon_report *report)
 	struct damon_report_queue *queue;
 	struct damon_report *dst_report;
 	int lock_old_val;
-	unsigned int tail;
+	unsigned int slot, next_tail;
 
 	queue = &damon_report_queue;
-	report->jiffies = jiffies;
+	if (!queue->size)
+		return -EINVAL;
+
 	lock_old_val = atomic_cmpxchg(&queue->lock, 0, 1);
 	if (lock_old_val)
 		return -EBUSY;
 
-	tail = atomic_fetch_inc(&queue->tail) % queue->size;
-	dst_report = &queue->reports[tail];
+	/*
+	 * Stamp jiffies inside the serialized section so timestamps follow
+	 * publication order, and publish tail only after the slot is complete.
+	 */
+	report->jiffies = jiffies;
+	slot = (unsigned int)atomic_read(&queue->tail);
+	if (slot >= queue->size)
+		slot = 0;
+	next_tail = slot + 1;
+	if (next_tail >= queue->size)
+		next_tail = 0;
+	dst_report = &queue->reports[slot];
 	raw_write_seqcount_begin(&dst_report->seq);
 	dst_report->type = report->type;
 	dst_report->addr_range = report->addr_range;
 	dst_report->jiffies = report->jiffies;
 	raw_write_seqcount_end(&dst_report->seq);
+	atomic_set_release(&queue->tail, (int)next_tail);
 	/* cmpxchg is known to be faster than xchg */
 	atomic_cmpxchg(&queue->lock, 1, 0);
 	return 0;
@@ -2744,12 +2757,18 @@ bool damon_report_exist(enum damon_report_type report_type,
 {
 	struct damon_report_queue *queue;
 	unsigned int idx, nr_read, seq;
-	struct damon_report *report;
 	bool found = false;
 
 	queue = &damon_report_queue;
-	idx = atomic_read(&queue->tail) % queue->size;
+	if (!queue->size)
+		return false;
+
+	idx = (unsigned int)atomic_read_acquire(&queue->tail) % queue->size;
 	for (nr_read = 0; nr_read < queue->size; nr_read++) {
+		enum damon_report_type r_type;
+		struct damon_addr_range r_range;
+		unsigned long r_jiffies;
+
 		if (idx)
 			idx--;
 		else
@@ -2757,18 +2776,20 @@ bool damon_report_exist(enum damon_report_type report_type,
 
 		if (!raw_seqcount_try_begin(&queue->reports[idx].seq, seq))
 			continue;
-		report = &queue->reports[idx];
+		r_type = queue->reports[idx].type;
+		r_range = queue->reports[idx].addr_range;
+		r_jiffies = queue->reports[idx].jiffies;
 		if (read_seqcount_retry(&queue->reports[idx].seq, seq))
 			continue;
 
-		if (report->type == DAMON_REPORT_TYPE_NONE)
+		if (r_type == DAMON_REPORT_TYPE_NONE)
 			continue;
-		if (time_before(report->jiffies, jiffies_old))
+		if (time_before(r_jiffies, jiffies_old))
 			break;
-		if (report->type != report_type)
+		if (r_type != report_type)
 			continue;
-		if (addr_range->end <= report->addr_range.start ||
-				report->addr_range.end <= addr_range->start)
+		if (addr_range->end <= r_range.start ||
+				r_range.end <= addr_range->start)
 			continue;
 		found = true;
 		break;
-- 
2.54.0 (Apple Git-157)


