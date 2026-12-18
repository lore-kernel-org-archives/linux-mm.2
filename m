Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4AC8A606A32D
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 07:59:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ogHePE+H
Received: by kanga.kvack.org (Postfix)
	id 1C5036B06DE; Fri, 18 Dec 2026 02:59:49 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 177626B06DF; Fri, 18 Dec 2026 02:59:49 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 052C76B06E0; Fri, 18 Dec 2026 02:59:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 8D2A46B06DD
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 02:59:48 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 5DE16120611
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 07:59:46 +0000 (UTC)
X-FDA: 85556354772.08.9E96467
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	by imf29.hostedemail.com (Postfix) with ESMTP id 5E4BC120005
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 07:59:44 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=ogHePE+H;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf29.hostedemail.com: domain of xavier.qyxia@gmail.com designates 209.85.216.45 as permitted sender) smtp.mailfrom=xavier.qyxia@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797580784;
	b=xcZu5+OPa0wO/x2lk9tRzDaLoc604y4jWhcxGZ1FEMUYDXkDfsKb4y5OUpwYazXbchXjxy
	OQjm2aT3m5Et8rMaP1v/DFSxTmCyq4L5Z5j2IJjQH0DkV0q4bQatOWKguQGsNV/rB7U3Vj
	DxHUze4o+iuGWF747kvbbJHf1cAvLcc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797580784;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=ALAbBDB508H6gG7W+UtpZWMoe9etJXeeaIeeXabHhiA=;
	b=tR7L21Ovlan6b3f1Ftl4s+dD4/UlCKHdNSoG5RcWoI+FnpEgK3XnzzwLn/bhGc7GUbDQpg
	rXlvKyxhk/EzWW/N9gk+QgaXI+kXi+xi8b3yJ1b3Dfnslc9H5XxnZ59QYW7MK7bNQLqtLf
	oU59/W6XDSoW3j3cRNbZA7+V+7WNX9k=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=ogHePE+H;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf29.hostedemail.com: domain of xavier.qyxia@gmail.com designates 209.85.216.45 as permitted sender) smtp.mailfrom=xavier.qyxia@gmail.com
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b9515fb1b8so972221a91.3
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 23:59:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797580783; x=1798185583; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ALAbBDB508H6gG7W+UtpZWMoe9etJXeeaIeeXabHhiA=;
        b=ogHePE+HS5N+mB4A41vqEnpQfE/6MYqucJgn6BP2ao9ZHMITCkzzjJdtyJLTxv6w+n
         tYAB7IWNdARpOYUxbRcEA4o/hyLdvMM3PLg01q8UWOZCwjT6kzFSiSwk6EvJP3+WScQQ
         8minQ8kYV7iK8Xcuea8Y5gLDoM7dea/tBsHwpyUITOlWVwKx8GtLckLRnSH+PO9bvBhL
         8AQWlEGGiDFsnVIPT6Jc18zBqRG29m9XMz/1qFaE8TGHL72vcWtSspn9Fc1qOPUB/BvZ
         vC10XS0SFpMYAzbzRCGoqjbflzDdcdLGPAP6t04jJudpFYMmlAVjt/4odzYGaVOLZnKg
         y7Zg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797580783; x=1798185583;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ALAbBDB508H6gG7W+UtpZWMoe9etJXeeaIeeXabHhiA=;
        b=k/4DiSvMajFeIbW5diehNnAh2RscMQSptSbBO2KByQwjYTxQFjfTLnR9pussrLMjrU
         TQMRHw+E6/uSsWQ1t4mgL5f4uypRXfMFMV4xfgh1zx+xjR78cAuGROnAk3xXMIo3EEKI
         RI+0ThftfsMpEQB4OtZj7HqxBHnGhoyapjGKsjyMZ27qcDp3NuMRwhj3Y5YcME4JtIWj
         JaGNHGfKoUI2mff3bQtT9RNqoM1mKsnXGJ+Hmg7cCwIo29EpjONzi2NyaxsSOJ6ahxfk
         3fq7fmNLMERBWkOJB5Bp9EAoww9QE/STTovEFq7nZdzA/8dmhA1spv5Fp0ZKiOBrlhe+
         GtcQ==
X-Forwarded-Encrypted: i=1; AL+hErEXz4Hc1uEoUKlo+SIaOeU+lLL1UXS+iPhm/ZKUa7iKcddd+PuVMc9xcbKceCtIJDF6lQEm2dMmTg==@kvack.org
X-Gm-Message-State: AB4q+uFIo1RIyXZhOwzx7jTnffKV69BwNS0ftx9+FqQkVZyOPPHd+WvH
	cYAJahdL1Dp4W89WLHuG4OoRaYhoyzH8mnB0IznTDaq8AZARt0vemwH/
X-Gm-Gg: AZFdTZeU1Kt6NkAdkQ2IMvQHzyJGmCbC2te/+BN30XrC62alU1oJ0bZu9/gHWQL9n49
	jY1U/dEpj8yTcc3SnqM+h5y3dcGzNUjlZSooMggr53rxCAFVKWnu8InEcy9CWbwM6VKIoLTOD1+
	WdZ/fb9ddKfiZgFyJxzOgjiMWE4NZ5Zpw19Lqk+CAoDrHKv4wDKpHNaSP5Ii0inomexytfJ7vzP
	a2MFzmzIJx1m9yqtr3Cx1nJmJ/nyV4fOitbPbMiuAluJZ77+IQZmOwwJXDdWnMMdwYF/FQBzTN2
	j8ZMFcNROc2HY9mHZ3AWh1EIeri7clLrkhWeUF/ryhaXcL0f8743cPEBVcGb4N+uHBvfpX0MfBv
	9NfdJ7i5ARRpbPfXNR0rHoC61SND1nmlTEqLz/QFLaHNQbjbcIAsOWqFR+DDRn6IOjVuOTUopsJ
	i54wGHHE7xW8ivbIhdAyfr8piVPYWKnwykoh2A+RWrEJ3/aV+KwzwhnnvL2Cxe879UHbYr7IaTG
	PdY4yKfCq8i5q4gW8/il5xVN1E+/SBCFPeLgrjHrhz1AuX+ftPcT+QC0sQQHJY11ekE2GqWhwsC
	+PNHtZ74L0EIrlJYhdAsNeIb/RUhi3jntmqlh8WXMzQI7VzxCE6Elej17TeROzHxdvuAcgfiB0R
	YHuOoUM9SUr0=
X-Received: by 2002:a17:90a:1189:b0:3b9:86c9:3997 with SMTP id 98e67ed59e1d1-3b986c939f0mr1545858a91.19.1797580783052;
        Thu, 17 Dec 2026 23:59:43 -0800 (PST)
Received: from szth-acg-baixin10897724.szth.baidu.com ([120.72.52.144])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b957a58032sm12381806a91.14.2026.12.17.23.59.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 23:59:42 -0800 (PST)
From: Xavier Xia <xavier.qyxia@gmail.com>
To: akpm@linux-foundation.org,
	vbabka@kernel.org,
	hannes@cmpxchg.org,
	linux-mm@kvack.org
Cc: alexander.h.duyck@linux.intel.com,
	mgorman@techsingularity.net,
	mst@redhat.com,
	david@kernel.org,
	Xavier Xia <xavier.qyxia@gmail.com>
Subject: [PATCH] mm: page_reporting: report pending pages when isolation fails
Date: Fri, 18 Dec 2026 15:56:39 +0800
Message-ID: <20261218075639.940070-1-xavier.qyxia@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 5E4BC120005
X-Stat-Signature: wqwxn9d9dykfhhzgxwqx7tz4uoi9geas
X-Rspam-User:
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797580784-468169
X-HE-Meta: U2FsdGVkX19sPWZ1FgMpPd1SDizDNzJciLWHLp1AQYembWlF98BC4F2kbro45Ru3zJS2p49QGtGTr91aB/HMSMSwy/yeLRWokyFhBYGn+bbSwsHjDjareZn9QUcPESbdDaxpETM5s5dHCSwkbs62/L5CCW5z+sXj2tfLGeTnu1RR4hJar86DyaaARS8G7qFd0hurOQJHdy7ZVRjWiNIO/OzVXt65M8oSUZ1tLKuWBpQEhTpbMjLVm+fQJm5yJMwAWTkHb1Mbvx21OFd20BHLfD6Hx8Yu0okLzVC4dxkKgNSa2BIIGPEBM1FPTmGwJ4rfK4Yxg0T1yfJsvJIyh3hT5zsNVyvJ3K0vS9KHbT8HfDfHu3W6c8SPyfrvakkgxntT1Cm1hAswF+y2tVOgNraqcVRisN9RlWFgcqRyG8Hi+Lq6y/Ss0Kp/b9pErlZfysCsJXgjgW0AlRK0KBiLMr+le7j+gf6/FucBg1rwTkcEVNCgwc2ybATEKyk7z8/PYud2MqW+yd/D4YSyzipkGG/vfDcGhbfeM7gEKlhlp7p7TeiOAhzurd3QlIww/hRYImoqpdewgctm8j/Astv5JaRVZc6fYc3xn6C44Mr4Q/mPF9nmpL5l2jkwlbE24PIZMuJwCvPrRgQY8dLhgR/ECUOBFpU/vjfuSBh1txY+QbJN0vAdaA+bdCZzfgEsA8pdKbAejEf9u3pd9DRYqNyUIbPsVACqpRPtfyi3JdGpU4SQ90pAWOeRRlS9qjlz4Nioq7MR/hqG0RJXiK+R4iSqqAGLd/McjjX+okhAwL8OixjjnmN9IKwT7brQE7D7+dHtLAJu+daWOjstHnRQ/LMPPWi0DLorKb5m4CUnQdIero68GkJWyJQfukHp/MA2h84a2KyLgJUQXcr/LlUHxoJGIvFWDJvlSRCmB5OlbKIOyJpo96AwewZm6lg63gYjclZUij81PQOn2fR3NPWpJkIpoAY
 vqG/BLb7
 GMIFd8EVh91z7Tn2ngyEX9Dwa4c9rwoWrg25CRzEYq7Ifak6vQO//IveUnMHTeTC72TWvyAJZHFjFavgU20hdWJ/awQpxdaOyd9MhxYk+KhN2Fvj7RG+vT2Ybtt7govnLnKUO4pzf/m48nGekG8yeV7tkTDSnBANBYNZg2ebtI56X0RRLNHnY3zWCftaCaIEfz+uXsAaJEZHr/2foKrkcpxKwpgKzbMeig2EQqN828BSicjq1LVbp3pV0s7C5caSo0xlOmXXbyUTl2WM/OnO3jzTWSHEbBRT3nVw7QDTsDBKeuAfzfE/SIy3OJw9/U3Oiywa/qf5M2SmT0MJ7B+f+gQPSVeY1AyivQusmcI1mO5CltuURHgVvrNfr/0+eNuqLLfsjSeXJOa8T51yGuKozqHd5jqIq9q2IPyVWT/7gWUFH9Mz3Iy+pBqbo8Y0+F+e4AjnHavcUKLobVR2KSh4w3XxFUZvjwm7Fbn05nrR0SnHY4g2ntfz9/QOeYI/GaS+0nle7AJACZrqbR+8j884rAUJ7TTIAuDHS54F35bCadsGa7mrfcLbheGbWdF5MO6gG+JkLTkFcylRAIhxr2GVEGwNhXd1ktDP3dKxZWoSoHnTRQ2mJKJKuHlDLkjKut/a30Y0Hwe0V21Q7kWHDGWLUkAQOV1jVq0Pd6y7+jRQeLggHRyYMoKkHMbTOQuz7E11JWHPMQmX949UL2ISJm8ucCRTrUXrr5r/gRKcwbu0ke4cXdPSNAiY3OssCmQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

page_reporting_cycle() collects free blocks in a scatterlist before
handing them to the device. Before taking a block, __isolate_free_page()
checks the zone watermarks against NR_FREE_PAGES, and the blocks
already taken in this pass have been subtracted from that counter.
Once most of a zone's free memory is waiting in the scatterlist,
taking the next large block fails that check, and the cycle stops on
that list without asking for another pass. The remaining blocks stay
unreported until an unrelated free happens to trigger one.

On arm64 with 64 KiB pages the largest free block is 512 MiB, and the
first pass after boot failed on one of them in every boot I observed.
Without the fix, a 2 GiB first-touch workload got all 8192 pages of
that block unreported in 4 of 6 boots.

When an isolation fails and pages are already waiting, report those
pages, which puts them back on the free lists, and resume from the
head of the list so that the block that failed goes through the
watermark check again. The partial batch takes the same path as a
full one and counts against the per-list budget. If nothing is
waiting, or the check fails again, the zone is below the watermark
and the list is left alone as before.

This reports memory that used to stay unreported, at some cost. In
the test above a pass made three device calls instead of two, and
pages returned to the host have to be faulted back in when the guest
next uses them, so the first-touch workload ran slower with the fix
(3.9%, 95% confidence interval 0.5% to 5.2%).

Tested on an arm64 KVM guest with 4 GiB, 16 vCPUs and 64 KiB pages
using virtio-balloon, on 7.4-rc3 and on current mainline, with KASAN
and lockdep enabled and with injected device errors.

Fixes: 36e66c554b5c ("mm: introduce Reported pages")
Signed-off-by: Xavier Xia <xavier.qyxia@gmail.com>

---
This patch was developed with assistance from Claude.

 mm/page_reporting.c |   36 +++++++++++++++++++++++-------------
 1 file changed, 23 insertions(+), 13 deletions(-)

--- a/mm/page_reporting.c
+++ b/mm/page_reporting.c
@@ -149,9 +149,9 @@
 }
 
 /*
- * The page reporting cycle consists of 4 stages, fill, report, drain, and
- * idle. We will cycle through the first 3 stages until we cannot obtain a
- * full scatterlist of pages, in that case we will switch to idle.
+ * The page reporting cycle consists of 4 stages, fill, report, drain,
+ * and idle. Repeat the first 3 stages until no more pages can be
+ * collected.
  */
 static int
 page_reporting_cycle(struct page_reporting_dev_info *prdev, struct zone *zone,
@@ -162,6 +162,7 @@
 	struct list_head *list = &area->free_list[mt];
 	unsigned int page_len = PAGE_SIZE << order;
 	struct page *page, *next;
+	unsigned int nents;
 	long budget;
 	int err = 0;
 
@@ -206,16 +207,22 @@
 
 		/* Attempt to pull page from list and place in scatterlist */
 		if (*offset) {
-			if (!__isolate_free_page(page, order)) {
+			if (__isolate_free_page(page, order)) {
+				/* Add page to scatter list */
+				--(*offset);
+				sg_set_page(&sgl[*offset], page, page_len, 0);
+
+				continue;
+			}
+
+			/*
+			 * Pending pages may cause the watermark check to fail.
+			 * Report them before retrying.
+			 */
+			if (*offset == prdev->capacity) {
 				next = page;
 				break;
 			}
-
-			/* Add page to scatter list */
-			--(*offset);
-			sg_set_page(&sgl[*offset], page, page_len, 0);
-
-			continue;
 		}
 
 		/*
@@ -229,10 +236,12 @@
 		/* release lock before waiting on report processing */
 		spin_unlock_irq(&zone->lock);
 
+		nents = prdev->capacity - *offset;
+
 		/* begin processing pages in local list */
-		err = prdev->report(prdev, sgl, prdev->capacity);
+		err = prdev->report(prdev, &sgl[*offset], nents);
 
-		/* reset offset since the full list was reported */
+		/* reset offset since the pending pages were reported */
 		*offset = prdev->capacity;
 
 		/* update budget to reflect call to report function */
@@ -242,7 +251,8 @@
 		spin_lock_irq(&zone->lock);
 
 		/* flush reported pages from the sg list */
-		page_reporting_drain(prdev, sgl, prdev->capacity, !err);
+		page_reporting_drain(prdev, &sgl[prdev->capacity - nents], nents,
+				     !err);
 
 		/*
 		 * Reset next to first entry, the old next isn't valid

