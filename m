Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A7199606A333
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 16:25:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=readmodwrite-com.20260707.gappssmtp.com header.i=@readmodwrite-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=A42T9X+e
Received: by kanga.kvack.org (Postfix)
	id 9D1436B05B2; Tue, 22 Dec 2026 11:25:02 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 981A16B05B8; Tue, 22 Dec 2026 11:25:02 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 822946B05B9; Tue, 22 Dec 2026 11:25:02 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 499E46B05B2
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 11:25:02 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id BC9AC1C4A65
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 16:25:01 +0000 (UTC)
X-FDA: 85572143202.10.6609704
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	by imf27.hostedemail.com (Postfix) with ESMTP id DEB5B40002
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 16:24:59 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=readmodwrite-com.20260707.gappssmtp.com header.s=20260707 header.b=A42T9X+e;
	dmarc=none;
	spf=none (imf27.hostedemail.com: domain of matt@readmodwrite.com has no SPF policy when checking 209.85.128.42) smtp.mailfrom=matt@readmodwrite.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797956700;
	b=JzKLPtQGmSmAF1negTAe7EvIJuVaHYHsbD0mCT3TvKfGxmt79Qsf1xIsZktcsd4/ftW86T
	TLf7p8sKS8h113m9SZiLIVByH1vAzUcW4Gr2FLZtwRTtruTi1hBFU/vYy2TkkR/f4baoqt
	g//vWKSLOfLvEOB+ByhhkxxB/VVS+0w=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797956700;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=+XylWyqpBvkIfeKuqt7q3RH1cDjmysMYQnBsfKW6QBo=;
	b=PIbUnRt76tMkHPJlgXXvkisfQdJE3JRJTFQEFU9qq6EE9BsT6RqYEUIBTh6oDnbyU55Ird
	qa3adw8PPLkC2lXl6yx27FsbAHS8T73W1coU8NvcOVAJnEZLIdaRic99QHOKXsY6J/4u/+
	NbD5yzR6d6pmOJ8CotHnE4ASGqVeXSM=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=readmodwrite-com.20260707.gappssmtp.com header.s=20260707 header.b=A42T9X+e;
	dmarc=none;
	spf=none (imf27.hostedemail.com: domain of matt@readmodwrite.com has no SPF policy when checking 209.85.128.42) smtp.mailfrom=matt@readmodwrite.com
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bd8c5f3c53so7670145e9.0
        for <linux-mm@kvack.org>; Tue, 22 Dec 2026 08:24:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=readmodwrite-com.20260707.gappssmtp.com; s=20260707; t=1797956698; x=1798561498; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+XylWyqpBvkIfeKuqt7q3RH1cDjmysMYQnBsfKW6QBo=;
        b=A42T9X+euPf7mq03cx3TZ06S+8x5PAOUZf0m1uz05ils/KMVOQArT6uvHNTpQD53uj
         qLH66lL/YC8DfwXpV7/pehC4QjO72qy33f/r9McNdOMmEJFwTPG+aeeOAmrY0k2okAqV
         RSDwmIVtQzmPIMqJruss0REkHza3LAn39lR/dZVQyQ8+QE6uIy4eeulVTQOPYzOARNmG
         dr5q5DNScGKOGTKrQimOVpIwfbP7Q2pRUUcj6SZub9BHegK+j89+DEfLe3/DKsgFvI79
         7NFAITxDkwVUO3sthG0k7g4oq/oKC5TAXVX2ObT7S6k1EIHtlRzBNqZnFwSVjO6Ricg5
         fB0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797956698; x=1798561498;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+XylWyqpBvkIfeKuqt7q3RH1cDjmysMYQnBsfKW6QBo=;
        b=gBcdK+7rgVayDU9Zk4o365sbLCuaQypeZWIg3NcoVSA172kmD53Km6Rkh4iUzYeqtE
         BJiF3kg7dYZN5xnm1c5zelkQL8WaQiRfGn6XhuDq9HjCCobLE3w9DfehDLa03NdL4Mwv
         U8HlyuS+VkTIqT/PDDREH1n7qWrgTxGU/hfhMkwkK9zDR+JHttIQ2Kcob7njOuVypbBP
         ZZYl8BW4NpDQlCs2qFuLoMtFvRsNEndWUgGtOYHF5tfrexHxpVwLh4IoGa5bi/831ga7
         Wz5FMyhG/uQEVFbkFh1er3/5pCmQleEyQiYsLPibmW+vfIjvrqY1P8iUZqcwi+UsKE3/
         PagA==
X-Forwarded-Encrypted: i=1; AL+hErHiv1ThfIzQYy2RN0LEZeIcRF18mDaFyullcWjlUeHEyq+lvEPTVIdEy1+fFbnAJ5HkwyFaacAvyQ==@kvack.org
X-Gm-Message-State: AB4q+uHvTw+e8FnMNQElE42UfW1xDf4WM7RoqCzTRRx0eLqJOe7VH8dy
	T++q4bxsitIZhC9HUIVYl4ichIV9aSxIii85RQ3e65RiKFyyK2DsybR6qcwUa22ftkYPGcS10+0
	s5CYgdQs=
X-Gm-Gg: AZFdTZcw+D5CFc4V8ROAL9xT3TFZp+bS9oed8Xt+b1J3zG9W1fE3bk4qjZpoivLZ+PT
	ri/JTclihvut4spJSS+OfXm5huf5ew58GpqeiZIUq5pYWlU/AdmzZQRLjMqRaeFey64hTH81ZjP
	CnxJ+PLvnZbuqB25yuB5j9YkhPu9k8GZPGgzvysr4Np/5KfRyfANiNtrcFnj1/zb1ge99FKUyvL
	s3QDQGiXun1fBt/jsffq2yZuwDtxpe2pzXrYYGTm4kjV0xS6kHu+kZbkc2eWEGmALCZr1ZVE2cO
	3WBLKEG0RYIsovYZqzb8v/iO06G7bZxVS2+wjK/LtYuvY5giFNW9MVhS2DdaDi/5qatl4o+Wqtj
	gM3Zg1UEgESFPyMkrSsNDwKAneKWkCP4MtU9bOsWGMNZs2pCjR3VCFYWKbcFAKAnppa6PTce1/3
	Owq6/0zJwKjuWX6NX7zM01jrFRM7uQb3Z+B3ZBdCGpxFmB04h/wV5FQgx57cEbMQ3zFEGg7HW5u
	atSytf9EipYpIc2OvD8b9drRW7owFaDlLG9+TnyKkV2AsHd1FRQvDp3V+HezoEmStAyRqPzS+Ri
	zQ9g9w/NxHROoIpLTfA5X1B7MBNnM7e1/2tOfmOBOvlYQGijJ+zeT3F8deVS3UuVqEE2yrC7Rja
	w7g==
X-Received: by 2002:a05:600c:37c9:b0:4bd:c36a:5583 with SMTP id 5b1f17b1804b1-4bdcf8c0f59mr49910185e9.15.1797956698578;
        Tue, 22 Dec 2026 08:24:58 -0800 (PST)
Received: from mfleming-Dell-Pro-Max-14-Premium-MA14250.. ([2a09:bac6:37aa:278::3f:cf])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe6eb15bbsm14470322f8f.42.2026.12.22.08.24.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 08:24:58 -0800 (PST)
From: Matt Fleming <matt@readmodwrite.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Marco Elver <elver@google.com>
Cc: Alexander Potapenko <glider@google.com>,
	Andrey Konovalov <andreyknvl@gmail.com>,
	Dmitry Vyukov <dvyukov@google.com>,
	Oscar Salvador <osalvador@suse.de>,
	Vlastimil Babka <vbabka@kernel.org>,
	Harry Yoo <harry@kernel.org>,
	Hao Li <hao.li@linux.dev>,
	Christoph Lameter <cl@gentwo.org>,
	David Rientjes <rientjes@google.com>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Jani Nikula <jani.nikula@intel.com>,
	Jan Kiszka <jan.kiszka@siemens.com>,
	Kieran Bingham <kbingham@kernel.org>,
	Omar Sandoval <osandov@osandov.com>,
	Caleb Kan <calebkan1106@gmail.com>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	kasan-dev@googlegroups.com,
	dri-devel@lists.freedesktop.org,
	kernel-team@cloudflare.com
Subject: [PATCH v6 03/10] mm/kmemleak: use stack_depot_fetch_into() for leak reports
Date: Tue, 22 Dec 2026 16:24:44 +0000
Message-ID: <20261222162451.986282-4-matt@readmodwrite.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222162451.986282-1-matt@readmodwrite.com>
References: <20261222162451.986282-1-matt@readmodwrite.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: DEB5B40002
X-Stat-Signature: ung5xu9kfghw57xg7qn8mfm7wjropjy1
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797956699-936678
X-HE-Meta: U2FsdGVkX1/5edAn8rWof+HDOBiOOTSRwFUC1CyJZmlSI9WhQd9SyqzWT+0M60l8fOyg8sAjDkupjEJN0N1K7FDNrSKPrZfH6Zktza3buz6G7MZqzhCVMQhKUPTVZJS59SCQREIREq+5R1R744LFeyRmFsL8mzMAfjDVt0M9EUX3XjNNN5YZGtjgXQtJDtT91FqoyXjhC3J6zQOXPlM9p7H5QC2T7iA7GgUCa5yEeoXbCkOno/qMvPGYpzp8nI7ldWjwxI97gl6iOfE5y7TK1nFJUtnaheULLsD2k+o4TPADl7iuGUcNmI2KSw/koHQAOIp9w1/Gr4cRVrqAm8IskkT7R8f1bFK5WtxKnyBkYIBBLCLJCMr9PAKfy03ysk0xKlMQ3tpcDhdsplHxuDmi2gDBOA1PvxCb/AUGMODTbkO1ZxDJo/Uhb/62E9de8zXQNza3gGmZTACotooPvWFB1JTb0StD5udkcd8owCExjetq2V9HxA4CWz3VfuodRuEMXmSfFpmly0cHkkIa2vaoKxABhgLDeqlyAhFM9FiMRicy6RrBazK7PBzL+InB0oiVmdOKHVcSK31c7JzlpXjG5w/jdTDcNWdsWBUGZzIIz0j4jMrG1b5OKgWTg/e1NEIA0y5lCCrXY4TWAQmis4Rjm0FaM8LJmHsN37dTI2MA6SQTVKqLHuJQZo8Hk52bXG15vdOAUpfx4NC5N2AIonbMjmXFGflGOOUxlbzDqKku69zRKQ/XUKh6Ft+RXn9BWS6MDV9sW7X5mngL8mayQFMc2XEHoB1dbueiavyn7ln5qVB8/0keyy7pyBGKuqm6fSWQc1xzd7qzwmQtCJH5QlaejGjuaCHcdj3wTXUmpRu6MiCp2ULAwTe/bgEV0hVJ//mdE/Ts/mHioZ6RQLE8AzDQieK0upeBGSZVjX3op+irt7sreeUvoJvkTjLzzMajEZloetsE8QPkxErFT7aL41c
 TvRguzTN
 H86K0gue4Wvg96JQT6Lwg5eCpD9Hgo4dmVJgl/jlxGTaBTUFaPJ4Hm5HJGpIKHWmeA99fX2bY7BxXm3VbGCyT3CudArFt8s+uTqEgaoMSLCHkaf1aw0OgVzShirUo8LLamHQTE99KGQgGN+8FG82F8SjTnk0ZNzDzoDaJM2z3VYUmXdiqvkTfCt0qIXWafziZIdneuQ3uCjMM/AtdWAhxWt0KMBjtM7js8UHmMSmx4XRukuYV7gXiE+0mPj3bOO8Vc5JpcDMwV0cvHLDQlUFGdKanR0IvDVZo7M6YTFouZserz9yX02LcsLpsH/gy7L5zVk8QF5jn80nIWUsbQPgvMNTxxa4yWcWic0yv1T3ThA1I9nCapzbqdFo7IWYRec4ya6h3GsB5qamTPrPtWdevDyhjwoM2dosHrtfe3Hly4YfnJJbuTA0Uflk59yKRmqkm792WIR6JD49sFudjkO4zMXS935w4BiCyOqeXVF5lhh968N7om0idXtIJ4vkIzU74Ne/3mMAM/MAVKJIZYiNQUfjnEFiasnco8qRz2NFPtDNvvYkxuegbpo0b20/yisHxiE6q5QCur2NqXpgGpHIS1lfPQ6xLJIeg/d2Jo81pSDMwOCfRaGnvebfNqGIRXNL8k+9rPtIYcK6M9faJKpDStLCeMAV+tCXS7AUJ3ft/uQDrgS0Yurnuv1LCvntUfQA09LOolbB6zxEqsD8=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Caleb Kan <ckan@cloudflare.com>

kmemleak stores allocation backtraces as persistent stack depot handles.
With compressed frames, stack_depot_fetch() cannot return a pointer
to unsigned long stack-record entries, so leak reports would omit the
saved backtrace.

Use stack_depot_fetch_into() with a MAX_TRACE-sized local array before
formatting the report. MAX_TRACE matches the save-side limit, so every
valid kmemleak trace fits without truncation. Preserve frame order and the
existing report format.

Signed-off-by: Caleb Kan <ckan@cloudflare.com>
[mfleming: reworded for compressed frames]
Signed-off-by: Matt Fleming <mfleming@cloudflare.com>
Acked-by: Catalin Marinas <catalin.marinas@arm.com>
---
 mm/kmemleak.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/mm/kmemleak.c b/mm/kmemleak.c
index 20c0eb41c8730..61ff4a10ce11e 100644
--- a/mm/kmemleak.c
+++ b/mm/kmemleak.c
@@ -378,10 +378,10 @@ static void __print_unreferenced(struct seq_file *seq,
 				 bool hex_dump)
 {
 	int i;
-	unsigned long *entries;
+	unsigned long entries[MAX_TRACE];
 	unsigned int nr_entries;
 
-	nr_entries = stack_depot_fetch(object->trace_handle, &entries);
+	nr_entries = stack_depot_fetch_into(object->trace_handle, entries, ARRAY_SIZE(entries));
 	warn_or_seq_printf(seq, "unreferenced object%s 0x%08lx (size %zu):\n",
 			   __object_type_str(object),
 			   object->pointer, object->size);
-- 
2.43.0


