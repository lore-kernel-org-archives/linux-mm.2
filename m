Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E50BE606A337
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 22:31:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=mW+3dPxg
Received: by kanga.kvack.org (Postfix)
	id 158266B05F2; Thu, 17 Dec 2026 17:31:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 130B46B05F4; Thu, 17 Dec 2026 17:31:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0468B6B05F5; Thu, 17 Dec 2026 17:31:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 54CA66B05F2
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 17:31:41 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id D92B1A801F
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 22:31:40 +0000 (UTC)
X-FDA: 85554923160.05.8BE1BF7
Received: from mail-qv1-f45.google.com (mail-qv1-f45.google.com [209.85.219.45])
	by imf26.hostedemail.com (Postfix) with ESMTP id E7D39140016
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 22:31:38 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=mW+3dPxg;
	dmarc=none;
	spf=pass (imf26.hostedemail.com: domain of gourry@gourry.net designates 209.85.219.45 as permitted sender) smtp.mailfrom=gourry@gourry.net
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797546699;
	b=Y82J+AHtbkSCMxAZCdNB2AmAHQMYXMjpPdrSLvdHWVQU5vhiibwT+BiLWVbawx3jQs50rI
	MeXVLR4bEMN6MH0mA93X7xYOs/rUZ0M6bipGT9YM70OM+qnj2rdiF7bR/Ed6a9t3z6v5O7
	qcEE1DMHMZjyKkAKJcGES2IeMTNLc48=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797546699;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=LLiuMi7aEuyLDoko3zy+ntGcp0Z7aE0BFDkonqNsYF0=;
	b=7q06QijLueEKaY1rlKLfwXHZQRnVnxjHB7k32Xj1/3xl5rgXf0lv4mSHQwXJrrMbvFA22P
	HT/g7NF94kPCrmdsAN1DoppW5gXX2i+nbnVbV5xCJsiqYIRF1X6q1PSKDpnacQXnPmxHp5
	e9dORSaUu0bJgYdr8i+H/PKjuist5dY=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=mW+3dPxg;
	dmarc=none;
	spf=pass (imf26.hostedemail.com: domain of gourry@gourry.net designates 209.85.219.45 as permitted sender) smtp.mailfrom=gourry@gourry.net
Received: by mail-qv1-f45.google.com with SMTP id 6a1803df08f44-923d573f6cbso8981056d6.3
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 14:31:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797546698; x=1798151498; darn=kvack.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LLiuMi7aEuyLDoko3zy+ntGcp0Z7aE0BFDkonqNsYF0=;
        b=mW+3dPxgwEfLhlNiNA2n9buunxFg6C+n+0RKAxg8b2v00KuGV+r1k7xnqYNhsulU1U
         6BfLhYDOhfp6a7Bb6HXRH3M9Q9iLjhhJ1a8U1jFjJAekSmysYsMHyAWEsGgLYllRmkPz
         Gvtq0irHpjljL0AkwzF7x0NwbhdEnLQhLRs6jn8YSr+VQ7kVw3KAv9M3fzTMXnT9IaZd
         8VuFNPIfX1o9NFJKUY4vQJBqH5/ed5L3IuCRYyUm3yjJfbaKa78UL1Olfx1l9u942mYe
         5SqYXGeQ4ij7qozKq8B+wS95UKp5osJ+P1eFQ1pUtvZWA4iuSsgwtbXbNDFTY7twVb2g
         sejQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797546698; x=1798151498;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LLiuMi7aEuyLDoko3zy+ntGcp0Z7aE0BFDkonqNsYF0=;
        b=wpg3x9rgWKgnJEHDnYiRt/TuEI1dMXhmddoPE/CGOyRrJ45p5TND0kZKrS0A0gFSmB
         ch7H94f1SCtNVp/K/dBlE/Hjwt3EDt7xVtyHfd8NOU9rCXmSEeirbwGyx1J+Fy5NBmbk
         slfXzgm9vA1BVUXruAKJeJFi3KcmE47ZayVokn8RR4fbLFclGatgTEHLORBxxtfqb7qT
         jWenuo99BiX4nO2MBOwOrVpkFDYqxO180xDX4IMC5BGK9249uoOqFHGPqCsDPDZIOVxL
         uHfSy91SNopXw9Ejw2VcGsvUR5J+HF6T4MBljfPyCH6zC0xTS9/RNdmeZsZFm8htFJ2Y
         dJ7w==
X-Forwarded-Encrypted: i=1; AL+hErFo6EPRoSxSdb5QTibQtXZzKKqHdYRjNPqbzdTFoyT8yO+eio+BVqhFk9OfF7OeEuAgJVyEkxAUsg==@kvack.org
X-Gm-Message-State: AB4q+uFLgnwowK+S1NVgd/xmQiOdev6pVkhGgjXNxxnSXFAJsECf0hY9
	oZqiDT5/UBjzAJzLICNnq/k7R5JKhkVZSL74G14Uw7oq7GhIa7zFgGrBelQV7OiQwcY=
X-Gm-Gg: AZFdTZfDL8wyBKBKnhNRyQIPPbGjAhPC7PCh+qN3Yl2E17OUcBaXjO5entkTzs8THOr
	Y17t0sLyK89nhMAC3pwzhCCcg2IFR+lex1y7/XdMvxubBjatkXlGkR/2k05aP7g2yWlsujAkC+n
	26BecChSLuJwMhjHqOm0w8ZjEpCowOO1dCpDAlK+b3bXRt0B2yGxCm9eb8tpmwiibfjcUE3EVQr
	CoNvuHp9umNIx6KAL7IwVTPzKxAUNcu8cwnRtJY7l1LzEA50pQqL2a7EZi1IQypWpina6hpD3OX
	OXWDR6TOZ9LVBFiA62cD3NQmObDtJ8CWCXhiNXvszjkzAxGt9OI/fOQuS3zTPG1DOnj1HGBSJSX
	SSFNMHYHiS13j0V5zRMzwuQ3u9oq08RGj34W7Tc7XKEZCrJxvQ3VowVchg7c7mijhsoLKSoaQot
	+aVIkS3kmuKv+rGuRj/9WuZdr+PYc++6I+U6BQ3qzSNEV0kjt7sCR+y/5F/5DyvYBm5e0wctPQE
	+mpTKunFjOx2No8i2skEG0eBvlGipw+FrF62i1Vvtu2YHgatd3gLdOpOxDdH0pI2PnolRX+gqJh
	Rge/RmFlzYlro7tD7gLmm4LJzk49AVAnkvfC54mdXuuf3BbVxpLfi6v66F9ZBn24Ato1r1TrjH1
	zMeXjgQWrIWyWwEOrflZS/WvtH1Lm/3hTuyTB4YgJ2Jnau3Ee
X-Received: by 2002:a05:6214:19c3:b0:924:2f0c:fc7c with SMTP id 6a1803df08f44-924533acedemr67950746d6.34.1797546698012;
        Thu, 17 Dec 2026 14:31:38 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924357d38e0sm55189036d6.15.2026.12.17.14.31.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 14:31:37 -0800 (PST)
From: "Gregory Price (Meta)" <gourry@gourry.net>
Date: Thu, 17 Dec 2026 17:31:19 -0500
Subject: [PATCH v7 4/9] sched/numa: record VMA scan completion when the
 budget ends with the VMA
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-sched-numa-stop-vma-scan-filters-from-ga-v7-4-73f0f321026d@gourry.net>
References: <20261217-sched-numa-stop-vma-scan-filters-from-ga-v7-0-73f0f321026d@gourry.net>
In-Reply-To: <20261217-sched-numa-stop-vma-scan-filters-from-ga-v7-0-73f0f321026d@gourry.net>
To: David Hildenbrand <david@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>, 
 Juri Lelli <juri.lelli@redhat.com>, 
 Vincent Guittot <vincent.guittot@linaro.org>, 
 Dietmar Eggemann <dietmar.eggemann@arm.com>, 
 Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, 
 Mel Gorman <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>, 
 K Prateek Nayak <kprateek.nayak@amd.com>, Zi Yan <ziy@nvidia.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, 
 Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>, 
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
 Kiryl Shutsemau <kas@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
 Gregory Price <gourry@gourry.net>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
 Rakie Kim <rakie.kim@sk.com>, Ying Huang <ying.huang@linux.alibaba.com>, 
 Lorenzo Stoakes <ljs@kernel.org>, Suren Baghdasaryan <surenb@google.com>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
 Jann Horn <jannh@google.com>, Yang Shi <shy828301@gmail.com>, 
 Johannes Weiner <hannes@cmpxchg.org>, 
 Matthew Brost <matthew.brost@intel.com>, Byungchul Park <byungchul@sk.com>, 
 Alistair Popple <apopple@nvidia.com>, Yujie Liu <yujie.liu@intel.com>, 
 Chen Yu <yu.c.chen@intel.com>, Raghavendra K T <raghavendra.kt@amd.com>
Cc: Oscar Salvador <osalvador@suse.de>, linux-mm@kvack.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 Chris Down <chris@chrisdown.name>
X-Mailer: b4 0.17-dev
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: 6ef9iyfb3j3163tz1xyzgahfeba1skpe
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: E7D39140016
X-HE-Tag: 1797546698-983796
X-HE-Meta: U2FsdGVkX19nmISz3FGQ1jqnVBMXGyT4xddYYyzcvFxVBK32kXg9JMdXqUKQTynQm8TMTjbrlcKV93QS8jalZ1kqOSE4/frdvRQYqit0PNUuW8lXKBqhHU73Y4ThzHSIXF7N/ocL3dUBy6XDZ/cahiXCUxr+x3MaG0495LuGw3LqeycSks5eFMI1Nn2JjXO6tI1PdU4zLwXwD++U/VDei4BRPdAuo13E8ZcaSOS9+MZWcFvyilVdn9pyn1nfommzd3ADNNLZ0mCyzwpWVKryEztuvV0geYG+Q5H+NwPzR4XFktShVXJL+G4zLwqUhheensi3UoPgzJFRAaCqUP7zErXGqbCZPV4ZN6YYyL4/ueOnY8WM/ZmkZKGMTrtI6/wKxh/vOsjYl9sxjr8DhA6QLEGTRIHKAPf8Nka2oR3B0dJQPukFl7CD8ctw+7Uwox3YM1DM4p9AB1QI9XQ/a7jeLl4zRa2/DjHuHPm949My2bYbCi4Gg957jCh/++jckGKXTOsuockLRvnGCkJFznAVJ8SKxcSXisgo8fumHVSN4XPCJPNPnIqvnk62YA48MPbjk1o51MJ7HckakT0l2e5zhIFNzSh/qwnxHcVocjLFISSHAATcYab6FezRrEdZ28d+skHMhZwlPzXWyXZK8OLqUlYmr/sDqKCqCiUA/7rxzbxo3LpoOcWleumKsvsARe3FHcAQkLBDBwRh/gkgjZd6KvSr/9z/79ujshOsLiOBsCZq1A1rHFoXcg/RedhMrL05pTp0l/UuW8obMzJtHCShGqfubPqpkWWG9R83F+m3C9s3M8OLGn3y6+y6CKVTJMsesFtTMMwGXQlZGNl2bgVr3aVdgHcpPV5tukzSRhi8Vpa9i1xX6EHX1T6SGJFQ4Z0CT+8nxfyrRlIJr4MyKGtHN0A1ZEh/zRl+NZDpOJgwfjFe1IeCruORYWJYm1ZiKge6SK5llj5CAtX5BlibNCn
 DqHUNQxx
 nuQYptCnWxO1vz7MVznB7l+7on9OOZbuJi3x8/lHI2eynON6uvunKf1iwn88Nl/eQJgZTEuJCTRdlNTE7uJBw+61bxJ/7UdcdR3yYMuJvoOIOabDUNb81DIYBt/5TKSZekZUIym7DsfnsWuQ2ZrMqWx/M/y37fsRVr/iNZ42MHkbkUyhLoBP3fLnijbkKAGoyL5MI93H0SksBJ2Bx241V8xsva1onPKmTWDaGlERiSmEBtRY328Mu1w9OzEXgD1d6y+flfqj0+GAxnM+hiYQK02QPjg4FElrJJbm8yQ0hEHbsiV/u5ta9udiQGpwqAkkXKEHGMEkAm+PQKYm4PKMCFjiAoEHaEChNwNYAdHgcVmoKNpUnA5HHSVim9BLUm15bjaFIY94/+8E9FlDoXtirOh6CYPW1KQcr1WLSszYT5nLzYDfi8odr5Cn2pyshDM0qxX4DGZw7YL9m9VWMUQFdGPPjEUYciidGKkgNp5QE/BaUa2S6KYlNaGZ+PtjRQvzBxugbFvaZu4BzjnZDC9xdpnO8anWgWXtsP+RoR37cbOerkqRNXz5o5OkiifweP5tMPVqLMUKBB+yL/nK3bzahhQeEGg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

task_numa_work() skips updating `prev_scan_seq` when the scan budget
is used up - but if that chunk of work was the last chunk of the VMA
then this skip is incorrect (we completed the scan of the VMA).

vma_is_accessed() forces a scan of a VMA without recent PID activity
once mm->numa_scan_seq exceeds prev_scan_seq + get_nr_threads().

With a stale prev_scan_seq that check keeps passing, so the PID filter
stops skipping the VMA.  This is a bunch of wasted work.

Leave the chunk loop with break, jump to out only when the budget ran
out before vm_end, and check the budget again after the completion
update. The next pass still resumes at vma->vm_end.

Tested a 64MB VMA w/ 64mb scan size that no task hint faults on.
We would expect this VMA to be skipped aggressively because no one
ever faults on it.

Before: scanned 66 times and only skipped as pid_inactive 4 times.
After: scanned 98 times and skipped 96 times.

Fixes: f22cde4371f3 ("sched/numa: Fix the vma scan starving issue")
Cc: stable@vger.kernel.org
Reviewed-by: Chris Down <chris@chrisdown.name>
Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 kernel/sched/fair.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index b031361527c1..cd16e2b07a98 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -4513,11 +4513,15 @@ static void task_numa_work(struct callback_head *work)
 
 			start = end;
 			if (pages <= 0 || virtpages <= 0)
-				goto out;
+				break;
 
 			cond_resched();
 		} while (end != vma->vm_end);
 
+		/* The scan budget ran out part way through the VMA. */
+		if (end != vma->vm_end)
+			goto out;
+
 		/* VMA scan is complete, do not scan until next sequence. */
 		vma->numab_state->prev_scan_seq = mm->numa_scan_seq;
 
@@ -4527,6 +4531,10 @@ static void task_numa_work(struct callback_head *work)
 		 */
 		if (vma_pids_forced)
 			break;
+
+		/* The scan budget ran out on the last chunk of the VMA. */
+		if (pages <= 0 || virtpages <= 0)
+			goto out;
 	}
 
 	/*

-- 
2.56.1


