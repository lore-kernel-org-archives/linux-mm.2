Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 75B56606A696
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 09:43:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=ZlCUgUeq
Received: by kanga.kvack.org (Postfix)
	id 927E46B06A5; Fri, 11 Dec 2026 04:43:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8D9536B06A7; Fri, 11 Dec 2026 04:43:40 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7E96E6B06A8; Fri, 11 Dec 2026 04:43:40 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 45F486B06A5
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 04:43:40 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id B769CC098A
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 09:43:39 +0000 (UTC)
X-FDA: 85531214958.08.6987E2A
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	by imf07.hostedemail.com (Postfix) with ESMTP id 9CAFA4000E
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 09:43:37 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=ZlCUgUeq;
	spf=pass (imf07.hostedemail.com: domain of songmuchun@bytedance.com designates 209.85.216.44 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com;
	dmarc=pass (policy=quarantine) header.from=bytedance.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796982217;
	b=c30sDepqjofpM6NlhvVh+dIMgCoPe+G+a3s23Hn9pTuK6AK6Q6EWOuwY/Sk4eI/bU/NK6V
	kKnY5wPk0DnR52n5330r/hKptzjGktzkOPtNDUkdb2UTb0KNdKsj8i0nxEZDrQzkAW07G8
	7cIfV41gav9DDzNBWx3zHfdSCSgkqyE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796982217;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Jz46VG+44CIUikUIuRFBX1gUgIyrVSbqBNuftujiGOY=;
	b=lQu8kFrNvouVlvrTMTnOjgdoZYjUeRlV51Sr8I7VAqJvpubgLmdbBS7dT0rI1aeeV8wOzo
	u2mEfUuLeFnhdNUk0+iXKjIw0w3EASi50ygqBLI3TUQs08AdCetjdJilTnI/2nNdAi48lH
	FjPkxhtc3rTnvA8AjCE4oANKcqgh/eM=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=ZlCUgUeq;
	spf=pass (imf07.hostedemail.com: domain of songmuchun@bytedance.com designates 209.85.216.44 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com;
	dmarc=pass (policy=quarantine) header.from=bytedance.com
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b564fe29cfso380401a91.3
        for <linux-mm@kvack.org>; Fri, 11 Dec 2026 01:43:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796982216; x=1797587016; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Jz46VG+44CIUikUIuRFBX1gUgIyrVSbqBNuftujiGOY=;
        b=ZlCUgUeqkdgOwuOlRcmkZinxPMSm8UHN9Rcwn3J3JXmWDFGcJTPkh0HQKqjMU3RWGN
         KSlWmg9VNUU1KjJIO6kf9ZxWDP2CtTg1dFy9NEbULGY3L2RSEgPR4NwaTLL+k17gRejD
         LcMSy4ACB/JOSpbXYGLnt4BclMpA37mXrYhM1lHHsyzhdey4jYJXzADaf9GYskT0wea+
         IrlxoqiVUllbza3mZZOIQ3AQVr7SSJXuOVPYSgI0b0iz49XlpdBsagF7UrzCeBy+q9ve
         5TzQronB3TH2H1CVuR6LGw/vUG6tFRMbtBKA/wh5UOwIzpX/puca6HciP1tQZ7sfK6U+
         6yRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796982216; x=1797587016;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Jz46VG+44CIUikUIuRFBX1gUgIyrVSbqBNuftujiGOY=;
        b=EEyqrq5BGYKX7m5iGc7ol+Laf2hdwuW9hIbM5QOVapn8godgtfqa3qkzxgmdyJ28bA
         kG969Z+Y7s52FULJ5dP9073O+IwyQ94fY5OhQzRbT4hiX7NjwN7fjoNAUIRuyIceXwAJ
         SVgu4EUFpfX9JYvBT/+k568rOsn9cK0ZL0DpKedLNaVnJKuTaArchWJZwbUe9ly0xULX
         7ZFg+db+sgjD/Y36azduj8DbGT/TTzgX0QxlNwL1u33reUX2J07P6RDlkJXp1gkvwuQR
         QEOqZXvaDrGsavDsFVyS+YTpkepYA9TXHvwlbN73AbOMbU9oT8aIF8ZQ+eo2uGR0pJAx
         RyOA==
X-Forwarded-Encrypted: i=1; AL+hErFPf0pkGbZ4q34aNjjZR1a4mXuwFHN/Nb7bPZqF69sBB5EwU+DknOxQgFqhAMEqCGRP3n2A0HV22g==@kvack.org
X-Gm-Message-State: AB4q+uFq1oHMvjgtqOARhSKqGJC3896A/z2vGYJYfLkVMzeIYuUz1+JD
	Tmgd2tX0iL+jnAJypVkAXpSGYuHmRNbrHF0dE1bltN4tcYB1YofVgyr4ZyJyXgDlA/Y=
X-Gm-Gg: AZFdTZd2IUzZHBp+pM0+6uQAcGe6dQ4DUe9ZnMhmSzBEtbZ9JVV9RkaMY4Vxf+EG8yt
	t2hhCa/cJRwR/2eUrGtNgdgW5VmeARMBB0JEGHseGqfHTL1AzYiCxRhVdT375pJ5LAt3dEnIGTe
	Oi4Rj/CL5c9ZA6TvAjHfhVLqi0EDDKytLUy4GGGpX+60X6RxhTFNfoJRrtRNv7cXmRuXoq2ejHX
	juFNqQkOQWbIKSXUnBs5NI4rztnC4QweHCcj1uUsqIH5TXfj15gyQNgjgiDL3mqkiESgCebU+/9
	r/a7b80Vpfko/FCEdBOcBYS3GynBGBk4uXyfVipDkNiVZI5cExETQa6ePX8tRHrcqqzxpZvodX/
	lIUJf5oRnyU/6/i1Fvvtcy/6eRQsgqcAplyIqmHZw8DC2u+lt/uPBKDWEXSJ5yyEgxyHH5Bwd2h
	TK5j46i6GGPevZRhFfPYTg/Cb8bQVvXhp010uAWUr4/FBpfQaNO3lJRvronqmot5tI3/71EUe6w
	y7jJ6j+AStEZ9yyuCD01kBc6L7RUAWpdIoIOzJ8LJSntnfNy31bxKd3tDxpJRk5/eNko2qBC9wW
	r3tNFzi4/qjAd3jeWv2TbbLMh1RTxnhGbMSLoKOUhwBC0wpF8g==
X-Received: by 2002:a17:90b:568d:b0:3b3:cb3b:1965 with SMTP id 98e67ed59e1d1-3b8ba80cee0mr1534475a91.16.1796982215991;
        Fri, 11 Dec 2026 01:43:35 -0800 (PST)
Received: from n232-176-004.byted.org ([36.110.163.99])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8cba1f340sm1335869a91.2.2026.12.11.01.43.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 01:43:35 -0800 (PST)
From: Muchun Song <songmuchun@bytedance.com>
To: Mike Rapoport <rppt@kernel.org>,
	David Hildenbrand <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Oscar Salvador <osalvador@suse.de>
Cc: Muchun Song <muchun.song@linux.dev>,
	Lance Yang <lance.yang@linux.dev>,
	Qi Zheng <qi.zheng@linux.dev>,
	linux-mm@kvack.org,
	Muchun Song <songmuchun@bytedance.com>
Subject: [PATCH v2 1/7] mm/hugetlb_vmemmap: generalize the self-hosted vmemmap comment
Date: Fri, 11 Dec 2026 17:43:14 +0800
Message-ID: <20261211094320.1731184-2-songmuchun@bytedance.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261211094320.1731184-1-songmuchun@bytedance.com>
References: <20261211094320.1731184-1-songmuchun@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 6zn5pax1qay4qtykqwqpf1bqm14ehw7y
X-Rspam-User:
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Rspamd-Queue-Id: 9CAFA4000E
X-Rspamd-Server: rspam01
X-HE-Tag: 1796982217-527239
X-HE-Meta: U2FsdGVkX18Rv8rbC7/sxdxqBHsw2/7o0odFWmjyYx97HgHgUsJTOfoCtOoF9QoQAHny2GrRhQCkAQSuc6BRXuJenzPlheK0EuF0dORUKJ5EmFNiBjCS0luuC8IkXR2a5WNrUWE8bCFGUgO23nKCO7iSwVgK7BBupqhvVjBE9weIwybuX+s/Tgw84I1ZIpV4Z5/wtfGLu/NZpdsUjqFyAB6JK7gQ/WjLXADqcRwonx6KqBa+/llmea16PQNt6Sr5L2fsB351SjgMnqj1w9eVCJnkTbRF/F0T2t7o8Ci+vp0OPlrdsLv1uVgQhJrptwogpzAoK7zrIjHnmILw/c/EAHXxefgRvbnlEJYmkeExvBP8EFP9SCAasGkTDWhIchGB7R6lFoSiDmb272WlOyHbe8hQfFU2OzTLK2O7pT1gvcjGgQ5Na36cnkx++1BcHLy/brFS/t8VvTb7vycD4RFAikxVuRRyQMi56U85n2pKIGO8pdfHRPETOygICtuV8ORiC3rSegFkD/WicFfApyajo6IJFAj4utPrcutdeEof04tNypfJvaKjD1Rx+dHsw8ee3TdcbHY8E+sf6Ak59TAOTGpXbt84De+ankN8yMoqSx1iZXy79kXcqwSFOJ9arsVxrXyyWUpOkAW53Oy36nQXpW+JG6oZOO6n42oO3ZDT8JQ1x5cz/QfZlgXyf1zShZJsKD5oZb4Yd949oy3OTJ+aJK/MVGDjdpgNfhuo4WPOK8RPWfUcIpFY/Yct89n7wk9U3g1UN22AEHOCf/50cYdbYl8HrL8zL0BUOhx/s6Nz1T6rg1vHK0CqaEo+gUsJStE6ZY3NQrdUpxHmdadr3Il39X8SAFFmZD5TBhGvB2J+QDZy6N/2BNiHHGU2SYJcD2XrTzn9MSur3/OEb6FZKJsX2kp0jCisgJEE8rcfHWqyVtmA8EXTXdi9Vts4nQuXwDSI6wuQnzUu/qnRvRgVaEv
 xsVQv607
 DCO1aCo7JiehUc90xe9cuXVsknLWSvphtCYnulw8v+RqP2BPn0JilX+Kq+4iFpA9aLIU+6Yoy+OVTQ74Y7J1RLkZSx4oY0b2x++guewQ7SynBVmhHPSU85gDEr/TKBzKQ2UbwHNbvZxZLF0uS8x3tyCcR3X3+UNZhBHCOUQCYan06//6MK5ziKCYsmzCPXa+dRUp4C6FUAbwANQuuQ57/xjAMWiwkBA6AtGjzTg3A/dhdMNfr+hCNRli+OpY2zvoOqPpNVihJ+kOTl3GN/N9B/DeCIPkHU7+IJpFzua0Pd3gT/8sEaR9X97shwcif7QT31WiMA+/esqdo8J5SILFhecCnAxspMEOmzUez2m5kswcPTbBGIsBs0E85mSizPR0jZo7CeG+74zuPWFb0/HLs7rjsrBSOvpBrmkyVTIC8X5N6qaCHurZa11nNqxpsahwbMNDxX1AiogO0D6La2YcZGxNNXGxBnDZxMO3JUMJVAlzEYVWu+wk/ndokr3HjBqGdJRIlYCdjxR/kd3m0KqC5nn25Sprn5mwyH8lLuKTZ5XYc5YgrAVDKPAXKwfbRRaomXjPDHocsC1eI6mn6bSYeL7acMxBxX0qfds3k
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The self-hosted vmemmap check is based on the natural alignment of a
large folio and the placement of vmemmap pages at the start of a
memmap-on-memory region. Neither property is specific to HugeTLB.

Update the comment to describe the alignment requirement in terms of
large folios.

No functional change.

Signed-off-by: Muchun Song <songmuchun@bytedance.com>
Reviewed-by: Lance Yang <lance.yang@linux.dev>
Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>
Reviewed-by: Qi Zheng <qi.zheng@linux.dev>
---
v2:
- Reword the self-hosted vmemmap comment (suggested by Lance Yang)
- Collect Reviewed-by from Lance Yang, David Hildenbrand and Qi Zheng
---
 mm/hugetlb_vmemmap.c | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/mm/hugetlb_vmemmap.c b/mm/hugetlb_vmemmap.c
index b3d0a5c0127a..dd61e981ac0b 100644
--- a/mm/hugetlb_vmemmap.c
+++ b/mm/hugetlb_vmemmap.c
@@ -109,11 +109,10 @@ static int vmemmap_pmd_entry(pmd_t *pmd, unsigned long addr,
 	spin_lock(&init_mm.page_table_lock);
 	head = pmd_leaf(*pmd) ? pmd_page(*pmd) : NULL;
 	/*
-	 * Due to HugeTLB alignment requirements and the vmemmap
-	 * pages being at the start of the hotplugged memory
-	 * region in memory_hotplug.memmap_on_memory case. Checking
-	 * the vmemmap page associated with the first vmemmap page
-	 * if it is self-hosted is sufficient.
+	 * When using memmap_on_memory, vmemmap backing pages are at the start
+	 * of the hotplugged memory region. Due to the natural alignment of
+	 * large folios, it is sufficient to check whether the first vmemmap
+	 * backing page of the folio is self-hosted.
 	 *
 	 * [                  hotplugged memory                  ]
 	 * [        section        ][...][        section        ]
-- 
2.54.0


