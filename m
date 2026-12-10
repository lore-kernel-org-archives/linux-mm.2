Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5AB4D606A33B
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 02:28:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=rpux38xq
Received: by kanga.kvack.org (Postfix)
	id 14F536B062D; Wed,  9 Dec 2026 21:28:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 103096B062F; Wed,  9 Dec 2026 21:28:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id F09FC6B0630; Wed,  9 Dec 2026 21:28:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 7E7986B062D
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 21:28:22 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 058A5C0641
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 02:28:22 +0000 (UTC)
X-FDA: 85526489244.23.0A860B9
Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
	by imf22.hostedemail.com (Postfix) with ESMTP id 4757CC0008
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 02:28:20 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=rpux38xq;
	dmarc=none;
	spf=pass (imf22.hostedemail.com: domain of gourry@gourry.net designates 209.85.222.170 as permitted sender) smtp.mailfrom=gourry@gourry.net
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796869700;
	b=7s9xxsVk0xeFeSdRlVyUeFCu5p8iuuop7d6v4VLATe24q5tUjzFZwI318cgeRvKwAUTpY6
	haiLgsuHcznkndwOtLnmwYx9iOlH+B/fcKktKyzN/O5+R/BYLh4C/Vbsmb5UVamDlB5Qx4
	wvBIXO4cNDPuzbnbaagEgn5Lh9hD9kk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796869700;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=N++3u5O6MneBFBlRBpDZPp4WqsKPeqamGm0u4MnIdYU=;
	b=4NVmU5uobxIPLrj5P9lcGQRUNhrg1Y54iqGspN2mKegondDPcCMLRgoN+Yzm/M5ShXfi3a
	fDaclVNz6jajNmhzb2fxZzdFJzHnzUlQ8wIrt6czaxYuAwAzZIqN/SDS1ZdqWt/b8mXobQ
	jnVSHFhkYzj6UhnA0G1VMhXP863juF8=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=rpux38xq;
	dmarc=none;
	spf=pass (imf22.hostedemail.com: domain of gourry@gourry.net designates 209.85.222.170 as permitted sender) smtp.mailfrom=gourry@gourry.net
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-9497a167a6aso54519685a.1
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 18:28:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796869699; x=1797474499; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N++3u5O6MneBFBlRBpDZPp4WqsKPeqamGm0u4MnIdYU=;
        b=rpux38xqoouK54JWxbrDwARFSSkdWWGGvYZzPKgnt7U7oUfClniDhemqHvQQxIpme4
         +Yu4Y+amucarLfLB4IeswSKALzZvf9Bdul8vxpaIZy9pgZbGAtfwtjL+vj/WC1KiKspa
         JDZPtqRU2DZrcJME1FbiEQ5lxjocZf4wOjA1CKnCNZh40jSUR3nt7+mR1ywXkA/npw36
         UE75CtaiOBOBuEr0DnWPX9mkvu8wgiKEjM4fY6wWDUcMf1L0pbKinhCeFNoLW1+sVAY8
         OVk2Fx4BoF09fMQkOFxjRxB607LFV8aOzs/nEWJjXB1V+BdfGPgnFtH2rRD1gSJq0fmq
         4yOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796869699; x=1797474499;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=N++3u5O6MneBFBlRBpDZPp4WqsKPeqamGm0u4MnIdYU=;
        b=WAyaP75q1lAyRuj3qHilfyodEE0rkKWSeUEnHiX+yLkJryhHqa+a3Czn8KAZ6eb7OR
         jQlW77zEAXmmfxLnp9GodDw8326eYz6wyOc+qwLsRa3W7D8hsJNIwTXjZXQ80zr9eXQ4
         yLI+Air/RAEkSKv4eEs+T54lXfLe4drsASqdb404DuDo5GlK0HuBxXT5LqrJzYgtM4TW
         Zl4nORTLs+I5/nqY7p2naim8LysPyewndCzfaceRpckuK466cTtl0ZHJSxp4iE2lL9T3
         MlBscGtZYNg/ImfEJt3SXZ4XPuz5AEFhzwDqEiflEzA0SwBWRmIsZC85IAAJ73N7Dp9s
         GpQg==
X-Gm-Message-State: APuU4Z/qOTR3YaFG7+UD3gqZ/KlwplMJoVXku7QP7MgQecm/OwoqdSmv
	NYYfmekZlr/aypYddS52gM67MVfZu6BZNwT5sZXio0dkzMGtD/lbrasT7anyGitbdJcjXnyXDXY
	Mxj8W
X-Gm-Gg: AZFdTZfWXEQvuUJDktq01OyLAXq9NuAOONeuARWezNuN15psj9eBVhD8+GKrWb0E6CV
	O0EG37fim5pAuIfhdZ2WhSCAAkjGBBWTV2zQQPWfaVS0rtFA8fY8kgBfpR8KMZAtlraTMm0ceiw
	x0Mn95p7g6wnxkENnezVllCrdDpZ88S9gUcfI8sAKJdcxsI7Mki3nTUcrddngnxc6Gs8pHeXoo2
	Ytwciin9xhMRJ/3VWa1E4pMDOrBWLbtbeTiSu7hiGpR9Ej7nUweBENw2dr/Ei3T6JEWRykD/9NO
	CP9qis4K9ErIU10yNiOu16HowFtigcyEqd4i/xZGwYO7vzVLhDZvnzWPRHRRc4AWsCfMiSrZKLr
	yK66C4xG1cb6tjPSEhIRgSa7GRqo47cz+vixg736+uSut9BmHDC0hCLQM/d3IaHhW9RXbCKDtjG
	MeEExQYLmq4qH99WOufRCT0K0n2A3x7ugxuetv2GGnXlpRk5uzEDLEAxjLSPTeXru8Ku+xAWiUI
	dh0LITiLutg4/8yVoxcUz8gaJQAoxgWU8uXdNYV4kReiWOV0xaWC2PYrIaXpTm1MwiDU0OjK5UY
	JNPVAUrC9Lw6eG+1aWROkPqtrLXywJ31Hz6xjwV/Z47zG/r8AwfQyh2BlpKdhkD+C0tGnC6X6sa
	4muGG4DEXfLyma54LUOnNe1o14zyD
X-Received: by 2002:a05:620a:1a12:b0:946:1dc:a276 with SMTP id af79cd13be357-94ad2dffaa9mr247424485a.18.1796869699318;
        Wed, 09 Dec 2026 18:28:19 -0800 (PST)
Received: from gourry-fedora-PF4VCD3F.home.arpa (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923c3126023sm31384066d6.12.2026.12.09.18.28.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 18:28:18 -0800 (PST)
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: linux-mm@kvack.org
Cc: linux-kernel@vger.kernel.org,
	kernel-team@meta.com,
	david@kernel.org,
	liam@infradead.org,
	vbabka@kernel.org,
	rppt@kernel.org,
	mhocko@suse.com,
	mingo@redhat.com,
	peterz@infradead.org,
	juri.lelli@redhat.com,
	vincent.guittot@linaro.org,
	dietmar.eggemann@arm.com,
	rostedt@goodmis.org,
	bsegall@google.com,
	mgorman@suse.de,
	vschneid@redhat.com,
	kprateek.nayak@amd.com,
	ziy@nvidia.com,
	baolin.wang@linux.alibaba.com,
	nico.pache@linux.dev,
	ryan.roberts@arm.com,
	dev.jain@arm.com,
	baohua@kernel.org,
	lance.yang@linux.dev,
	usama.arif@linux.dev,
	kas@kernel.org,
	akpm@linux-foundation.org,
	gourry@gourry.net,
	joshua.hahnjy@gmail.com,
	rakie.kim@sk.com,
	ying.huang@linux.alibaba.com,
	matthew.brost@intel.com,
	byungchul@sk.com,
	apopple@nvidia.com,
	ljs@kernel.org,
	surenb@google.com,
	shakeel.butt@linux.dev,
	pfalcato@suse.de,
	jannh@google.com,
	shy828301@gmail.com,
	hannes@cmpxchg.org,
	yu.c.chen@intel.com,
	yujie.liu@intel.com,
	raghavendra.kt@amd.com,
	stable@vger.kernel.org
Subject: [PATCH v6 4/8] sched/numa: record VMA scan completion when the budget ends with the VMA
Date: Wed,  9 Dec 2026 21:28:01 -0500
Message-ID: <20261210022805.3519876-5-gourry@gourry.net>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210022805.3519876-1-gourry@gourry.net>
References: <20261210022805.3519876-1-gourry@gourry.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 3qwkge9mmwm1pix4enywgq9wnon657qd
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 4757CC0008
X-HE-Tag: 1796869700-149671
X-HE-Meta: U2FsdGVkX1/hv1+CKeTrsUyh3CfPDKcf5MRTlKqw5NvGwF+e+WlrdZWaUASKfTVcsSiRf3yncgLr2wIC8RaxPZlwhPMfCy+nomZ4o9O915wyxCZ8wZNQ2WKF1h+jp+e09ZPFqD3q5nXRfhrNoe81QSPs0DXZSWhYBSO9cSMJRZ3sQOkkagD/S4L38UUUk/hulru9FL1dbODVbMPnyXqs/Q/nImN7Y0VxwMWCIaRQs9ug5jA/2boiE2sg5bK01hQgO3mBIdnRbv39xnUR6hb9a8PIGRS33Ll5+17h6Fgk0I2J4QmpJhRGc6AJ84yippFcyCSpdxhAaFIjD1wKvKAMf0CEhLmlTBzOnsCd7Z2N7k1ln/85K+0tfg3U4M8SekUL4I+rRAC/fyabARct78Wf1PjNJlC6XxL2C81fnLbraQed+CNFZkA86GNwCQwFX+7cJHYJ9S12YKgkce9kjDU6bw6IUVKNHC+zRV1h54h9s9FHjAw6L+0K9Ft2fmK5z6RxVnEjqdUJkpgdPzgS23TxJWPUhx4OJFA3/N5N07/u+eg5jSdAyK9E4kysodspxKI5/ouQ0rMopCnVljy+esa/3dz3WKnSBAwPZ5zBhSsvUGzxAIXVXK93z6IQ4GCCTg3zVl+tgQSYQ4lrdxXJ0KEU2ahfQocCq3JhgSTd8C+RJx8Bxx27+87TdB6evAKq+yj9tHrbJPQNyhXjA6c8q+02xtNswj6Csru93qKqTWIL8kMojYMaT5UKgMKOl6zuVM61UxQsYsJl2N2361OML2UJ60viESEq9N60ZzjP/Gw3ejlMhYohSIll/YPZPhfECQR0gXCMqKHymxMUYsDHh8tZr7+XnYAJuKOjqHjF+zN2bg6GF6QGcUCJyoOgHrQyg7qqPQXhHgyXmWsrUxZOFdXxkGHx0zBnk6/tqkYTwqMtFZOIRlTMmbH2M12O03EFOTfXFCXcs+oU56vQzkqE1kp
 tPbvijzf
 4Z/U0X1DK9eSnDB0iac0LTULrZqFdXgmgoMiTzlsCp0/d4LyW3Cxn7zxl3KaHQM7NSRtIXlkAzkcRBXXdH/YwGc187noWeoVneot9SOG4ZiK1e4zPXZmTd5XhJOgGwLW0phRryU6jUzoKUuvt+Ncla6qtNRKQs9S1W+QaGRbLXHAZJeTseY5Jjg8spLrACCpOAjaNLHIjL6eQIaJU5NimX6e0Ba4Dq8UScGpgt8BIgnVLPfVE1K99qLP4aKZoxgQS7lEVJzvmQpQ+lBdbFYLNGVAUVLt54NhCIOqEcxFXZ6IrF/S1l4ut7dekpbbgV65NijWGt4qclBYTpT9airN184yKaiajovhLdckeTUF3hKp48eSWUv7jg333IgxlC0U+WmHKQ6/XaP8+r95DEPMJYKAc27WkJgHMN7GyDiwjBpSurr/Iw5CCyc7DtNd/bpmmJJf46sM502LIb+VoDkqMSDThlRpKS90vxWx9Lii5IjpiySfxuvp7+aZ/saYjzDX84WY9mR8jDas8Fj1Igo4lP1gU1ksbIURl9SMsnUGDMJ+xkGxMScVcldC8LwpcVcBP1+Mpveo/rCyHYmg=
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
Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 kernel/sched/fair.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index 18b77a31c1be..45c1e5990420 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -4502,11 +4502,15 @@ static void task_numa_work(struct callback_head *work)
 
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
 
@@ -4516,6 +4520,10 @@ static void task_numa_work(struct callback_head *work)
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


