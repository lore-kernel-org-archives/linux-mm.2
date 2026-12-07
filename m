Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 07D5F606A322
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 14:20:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D+R3tw63
Received: by kanga.kvack.org (Postfix)
	id 48D586B05B7; Mon,  7 Dec 2026 09:19:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 43E4C6B05B9; Mon,  7 Dec 2026 09:19:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 354C06B05BA; Mon,  7 Dec 2026 09:19:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 04B0D6B05B7
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 09:19:52 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 7F4EF809C8
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 14:19:52 +0000 (UTC)
X-FDA: 85517395824.02.B2CBCC9
Received: from mail-oo1-f45.google.com (mail-oo1-f45.google.com [209.85.161.45])
	by imf23.hostedemail.com (Postfix) with ESMTP id A85F8140002
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 14:19:50 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=D+R3tw63;
	spf=pass (imf23.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.161.45 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796653190;
	b=7nt3tY7S2yqrRYX0pzUMV2q2Eys5g8r9xsKL9iDOexosp14ObKeOnDq4oElHew/abXW/al
	PzD7bbqs9Q4KcAYJ4X6T46yhc3w+25GEbwImN30RS25BL86fsz+gjqQMvqTNAUO2fv4g/Y
	t6+LLnjOwX7pgWACtvrws5+45n21+YY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796653190;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Z5mjB8NR/wDvuh6sunr+XSnBjAtB3Jt76+jm6RJ3QOk=;
	b=lYmlLqTncYNvg/kbyJ27oYU3V+Q3nPZ2KZ0HfWieRBRoZSXLLYpodJrcP9wreSckNiPnQw
	/cnPaIkh4aZREw1ehVeiCSNnSoYHSJHAIslJnzeaZC1dZD3AAD2uOSqRp9+bCV7NBFWW2v
	rwl2wsxmc313Paqs0uIZ5jdkYcE7rLw=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=D+R3tw63;
	spf=pass (imf23.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.161.45 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-oo1-f45.google.com with SMTP id 006d021491bc7-70b875f6f1fso2968273eaf.2
        for <linux-mm@kvack.org>; Mon, 07 Dec 2026 06:19:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796653190; x=1797257990; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Z5mjB8NR/wDvuh6sunr+XSnBjAtB3Jt76+jm6RJ3QOk=;
        b=D+R3tw63+9rrG65KSnFaLeFYm9zfdzr20J5HiL/tZ/LoXgA0iDwkfHPRc1FFeKpUxv
         tKrjvMcMk6OW75ux2aBv34qMK5zyigFHh6CGsJy2pHqkPSsdr1XUk5iXnOYP85BN14VO
         JOXcL2U2KpK9I3JiH6Rii7yfEul1Mn3FglGqYw0TIVxr6jK9x9bkxXoPXiEzdrhdSBq3
         UZN/TRS5M6wxq9iDMjhKXq2VJDmLPkIo+QHnEXjNRRrXn4yw6C5GASR5Rmf8VYBfv00j
         fomHoQa2MTXLxySelf8EA9xvfU8CP59f15JLu/YEWTyH7DLOeeBT9AEvsnlHNLKKcSIz
         H9nQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796653190; x=1797257990;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Z5mjB8NR/wDvuh6sunr+XSnBjAtB3Jt76+jm6RJ3QOk=;
        b=pjzCf8zWMJrUPekI6fm5sIs1FnG/uMVvTIV7W0BCQ6vyvgzihph1HHWpkyI427tiwl
         8eaILBAEv/stbrLyAFuKn5tA6IrP3lOpM6/CJG4KjWGEiAAnDmj9+OL1Gm5o8xeTq8lr
         1ThLbhFaVexabCayZvclfTgMoyJqmoL1Kqnxlm0JOHeoAvuZjbVhlZsIBgTstgVvoVKn
         TCobgUrLo5nOuM3d6woocQ2RjQz35tkF4d0fxuQKovl0TQuHTAnaf5Y5YEYbcRe8Nye0
         49+SGu+sTwmZTmf12zbGU+fl6U+xCt3RRPz2ItTXij6EGTQUz80yoHO4+icEuWf3+7rO
         iD7Q==
X-Forwarded-Encrypted: i=1; AL+hErGnjmjRXCzeoZvJTXbuH2ei+gCRsruwArxwG0lmpG15usriSotZZUbgoKrqDOtPr7Nz6T8nQP85BA==@kvack.org
X-Gm-Message-State: APuU4Z9NJ654v4UscLtQcvAjd8cOSxhU5stcJq/Fk+1kKxtUjpUUMuT2
	u8JtZivOMvSLziz9FENp7R5NQ5QS5XaWyYLS6OxrjM2cnhRXgopyb6+pWYXkL5Yp
X-Gm-Gg: AZFdTZcvJItCay8FAbZBgh+VljeGK6QS1U9JgPeefiFau1T7K37loH1tfdcknepdTLN
	drVw8FziCWUqXi0aDUUrpUtT17qeHkxmdYiHawcnWBfiXtfYaPT6FIYDvTG69uDqLxQScMKS4Hc
	ziIMOEBVGKSCgwG8xeR3q6SGdjKHDU6kBLDwLUTu9G9UeG1Z6Iql9HnT8EETdeQcnXAId1BkYdT
	p8KXmzm5JetAoEFEvp2gFJiJc7gXIYMuWyDoNZ2jI4K9a6xxYtKpKX6TExHovfoOJVA/isCFasW
	yUvxDpRbBIr9GmxBOc9J25zqIF+Zh9led/xJraIU0sQzcfHs6/W/9rUcJsjYvn9/KRMkwy4kloI
	MtJ2RcJ3Z/R4fcVa1k0UCoqhY+/iqMpLkTf+26VEaxmpbPg49crlDkn8+6yqrRdAQX5JtGD7KUR
	7i1bpuDtI1oITw60+8BOVCD3UfFlhSUFd85CL9AX7iXRlM/Yrm3bqq33zzr7/lkUBOCoeTu1TgW
	bj4Tuy3yxalxq6IGsve2RPmXeGria7P6P/vbSK1+Mo0fEM6T3dvh3CA2/MdnfzmuILDT2jeV6vj
	5PJpnDLzH947qlys+FYvs0htPyxH4fx+Cc9FgZKvQzRGNuuwat73APhS+3A=
X-Received: by 2002:a05:6820:c7ce:b0:71a:f121:3f7b with SMTP id 006d021491bc7-71bf208f59cmr5981214eaf.68.1796653189714;
        Mon, 07 Dec 2026 06:19:49 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:c::])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71bef137524sm10128672eaf.11.2026.12.07.06.19.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 06:19:49 -0800 (PST)
From: Joshua Hahn <joshua.hahnjy@gmail.com>
To: Johannes Weiner <hannes@cmpxchg.org>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Michal Hocko <mhocko@kernel.org>,
	=?UTF-8?q?Michal=20Koutn=C3=BD?= <mkoutny@suse.com>
Cc: Roman Gushchin <roman.gushchin@linux.dev>,
	Muchun Song <muchun.song@linux.dev>,
	Andrew Morton <akpm@linux-foundation.org>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Harry Yoo <harry@kernel.org>,
	David Hildenbrand <david@kernel.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Maarten Lankhorst <dev@lankhorst.se>,
	Maxime Ripard <mripard@kernel.org>,
	Natalie Vock <nat@pixelcluster.dev>,
	Tejun Heo <tj@kernel.org>,
	Oscar Salvador <osalvador@suse.de>,
	Balbir Singh <balbirs@nvidia.com>,
	cgroups@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	kernel-team@meta.com
Subject: [PATCH v9 RESEND 4/7] mm/memcontrol: check PF_MEMALLOC after trying the limits
Date: Mon,  7 Dec 2026 06:19:37 -0800
Message-ID: <20261207141943.3506310-5-joshua.hahnjy@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261207141943.3506310-1-joshua.hahnjy@gmail.com>
References: <20261207141943.3506310-1-joshua.hahnjy@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: A85F8140002
X-Rspam-User:
X-Stat-Signature: tb4cjcgjkrfb4waxtm6yazy9jxbnion9
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796653190-270942
X-HE-Meta: U2FsdGVkX18BQ5MsVm6NYvLzQivf9o4g59bmrT6bGuem+rrEIXykZyVkcghB8ii8KhCRz2lODs59GHN6l/6kVo9hVrAjSg48tCattaCL0nfSlSf1SRyyQt3tnY67c/D/CPl5Z3ERoV1D2muDmzMgPR996mvzKfekpDwIeQd5ZhZooedh09X6dBRETAVQuooL92dEfsncaHQV417mfqW2KqniqApXvZe3RGlSgvgpGtrsFewi/f0ig7z2xCAOurTFexL8rTU4Kh9vuByocMb3BxJ/WO6x29G3LXvYQEoYvW+L47MJUCOEyOrbRq9d1aQqrQJy6EIOq9sWBy0Jn52pe19d13f9ekPoVWAfL/N/iYYr541iOFpZSl4RSTVRJwGMvQrkANhMuXnEC5DIftzjr91wUgye+8mEYrNExOd6YwRv7k22y3L9kFlX8PYIDqkRh5Zj4l1hgr6R49ST6/TGsMg46amUtJzQh1P6Qnzbcxq7inz9V02p8qb6WFENRRCl+BllLWXV7N6CS3wVD6XxXF/1HS3lc2lctRMTz/xuGgpVn5GWE+wP2fvebmqLLeG8Z+IQHHSZI/KgFu3zD4ZdhnoytKJT57SXoCsuFrn6Tk/2aCfnrZ9MOHUEnk9waVTR2Nyxmj9IjHgNmUj1F2jAs7lt6aQ9pbT5gmKkdOH2DLBMrYVewwPca4Dtu9S+StwWTYPHh28HRy8XDvRRbpl6au83aTLrN2HF/Vxee4NpTcgb2JR3dIwLD6eyOFjn8iZMUzhKfG0ymygI24zHMgwzUIFnjo57RT6sD1cAWW8+2XekHgJmltIm3R2RHRgMKRDcr7z/wZwIwk2/OeM8ZFvOillw5UO97/if3NHkGyZn55vopuuIwGupBbpzRGbLBqYhrQrr2Sl2TBOIvCoo5/uTB0hI6JWGsFxkb9TfevHVi6kaAcL8dHaB/c81JYd16v4sddwnt2QfM64lU2yMY9n
 qIFZXL2s
 74DkLg/862FqUWs/h1FXhlrRov8O9L/Ugxyn5eQK1rtvla4gvZQUGeHbXaxaQTdSV6SfY93vDo1cyQ/9+8Tl/ax6zMltev9GDs9RATIhiK99qbRmduovrF9h5wIIxSr2/iRstVbN6MN0nzP4tatUeq0RuInw/HoETHoHLTg4bhZfJrCByf2xnL5ZtqaSAHZFBJsS818fbI9DBm0Bh2WIdNbffHdCgtYWKRuPBD/ae6CReXUtxxYop3tDVyMYKMTNecn5xbr8wdruCIzt2dXDLd35MnLu6sZzyNws6FD65IkjxEiJvT3ktmcQ6rHx94CkQtF1L7ySXY/0qiUEV+qQLDum6/MljLWR1rSwRnFc1tuVADYFvPBB1PwR8jBvlqWiL1Voe1Z7Q8/txwr4QAjC843PknBRD+9C7OYTr9s3v7QbGh871yuhrKQIJWhbX2zsDmLHtm0bM2vajAgmzN9l80WYbuC7Ctb9FMHnQwF419l19VrduDlksk8Qzvnc+pPRDmTY4OaevXqY4jI+cLT4y7sMd9rN9YD8oxxRZvIF5ip9vPgeH6fwHFBCea4xFvdmiFh7uuGKOAuXpUiQN6abxsrLl+Px9dlqd3arWhgmxFohu4O3tRW51Oq++cDsHryXn14llRy4SJC28Oghb3AMdLMQ8cH2rIRwyul9vI0Ak0B/amLVod9c5Js579Kwu9LZQSVx6LHt0p9OTXRGAb1+nDGbLM352uJvUEA9/QNZCcRaUPVmZ7RYpfJM8Y6xmbIUG8HteOBp3No+/oWQZ5AGvp27kDa2Hq6YxDEG6a4k3913ScrBx0n/VKkxcIg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

PF_MEMALLOC charges are currently forced right after consume_stock(),
before trying the limits, so that they skip memory.high and the
high_work worker can't queue itself from its own reclaim.

A later patch in this series moves the memory stock into the page
counter, so that the stock is consumed inside page_counter_try_charge().
That leaves no place between consuming the stock and trying the limits
for the PF_MEMALLOC check.

Prepare for this by checking PF_MEMALLOC on both outcomes of the page
counter charge instead: skip memory.high on success, and force the
charge on failure. These charges still do not batch, so the resulting
usage is the same. The differences are that a PF_MEMALLOC charge that
hits a limit is counted in the cgroup-v1 failcnt again, and its
MEMCG_MAX event goes to the cgroup whose counter failed, as for any
other charge.

Suggested-by: Shakeel Butt <shakeel.butt@linux.dev>
Signed-off-by: Joshua Hahn <joshua.hahnjy@gmail.com>
---
 mm/memcontrol.c | 37 ++++++++++++++++++-------------------
 1 file changed, 18 insertions(+), 19 deletions(-)

diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index 49a379f04eaa1..692349f70bb66 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -2839,23 +2839,8 @@ static int try_charge_memcg(struct mem_cgroup *memcg, gfp_t gfp_mask,
 	if (consume_stock(memcg, nr_pages))
 		return ret;
 
-	/*
-	 * Reclaim may need memory to free memory. Let it go over the
-	 * limits for a while rather than fail or OOM kill. Doing this
-	 * before trying the limits also skips memory.high, so the
-	 * high_work worker can't queue itself from its own reclaim.
-	 */
-	if (unlikely(current->flags & PF_MEMALLOC)) {
-		/* Find the cgroup this charge puts over its limit, if any. */
-		for (mem_over_limit = memcg; mem_over_limit;
-		     mem_over_limit = parent_mem_cgroup(mem_over_limit))
-			if (mem_cgroup_margin(mem_over_limit) < nr_pages)
-				break;
-		goto force;
-	}
-
-	if (!allow_spinning)
-		/* Avoid the refill and flush of the older stock */
+	/* Charges from reclaim or non-spinning contexts don't batch. */
+	if (!allow_spinning || (current->flags & PF_MEMALLOC))
 		batch = nr_pages;
 
 	reclaim_options = MEMCG_RECLAIM_MAY_SWAP;
@@ -2880,6 +2865,13 @@ static int try_charge_memcg(struct mem_cgroup *memcg, gfp_t gfp_mask,
 		goto retry;
 	}
 
+	/*
+	 * Reclaim may need memory to free memory. Let it go over the
+	 * limits for a while rather than fail or OOM kill.
+	 */
+	if (unlikely(current->flags & PF_MEMALLOC))
+		goto force;
+
 	if (unlikely(task_in_memcg_oom(current)))
 		goto nomem;
 
@@ -2975,9 +2967,9 @@ static int try_charge_memcg(struct mem_cgroup *memcg, gfp_t gfp_mask,
 out:
 	/*
 	 * Don't forget to raise a MEMCG_MAX event for forced or rejected
-	 * requests. mem_over_limit is NULL if a PF_MEMALLOC charge fits.
+	 * requests.
 	 */
-	if (!raised_max_event && mem_over_limit)
+	if (!raised_max_event)
 		__memcg_memory_event(mem_over_limit, MEMCG_MAX, allow_spinning);
 
 	return ret;
@@ -2986,6 +2978,13 @@ static int try_charge_memcg(struct mem_cgroup *memcg, gfp_t gfp_mask,
 	if (batch > nr_pages)
 		refill_stock(memcg, batch - nr_pages);
 
+	/*
+	 * Skip memory.high for charges from reclaim, so the high_work
+	 * worker can't queue itself from its own reclaim.
+	 */
+	if (unlikely(current->flags & PF_MEMALLOC))
+		return ret;
+
 	memcg_enforce_high(memcg, batch, gfp_mask);
 	return ret;
 }
-- 
2.53.1-Meta


