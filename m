Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8E29B606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 12:14:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eAlMPP7m
Received: by kanga.kvack.org (Postfix)
	id 99A126B0643; Wed,  2 Dec 2026 07:14:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9240F6B0644; Wed,  2 Dec 2026 07:14:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7EC176B0647; Wed,  2 Dec 2026 07:14:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 4B4386B0643
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 07:14:51 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id CFD931A02C7
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 12:14:50 +0000 (UTC)
X-FDA: 85498936740.01.35229F5
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	by imf16.hostedemail.com (Postfix) with ESMTP id 0FF42180013
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 12:14:48 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=eAlMPP7m;
	spf=pass (imf16.hostedemail.com: domain of hanchuanhua802@gmail.com designates 209.85.216.45 as permitted sender) smtp.mailfrom=hanchuanhua802@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796213689;
	b=H4/UG4+tAK7xUHXgLkHdHr24jlvl0MNwg25lxJPVHwOzWPVyRc6LcDZcdfX0N/C49biACT
	AG3Xt/y0RvG09Dm1bVJqU8E7tD/N1qR+wAT4tg57ygBUYdDyQgByuN/jhl8mzruJwg2d2m
	MGAmJAQFVI7v/4++n1cGF21dJEnudr0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796213689;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=nnuSYjJjHwvjH/Z//OFgbv83pPZJUlIXBJkP6ppiDTc=;
	b=TjF30IBneaDHgyCxOEuho5ZVQCEqzSHvQEpx1hPiGCwUktL42L440aic1xoulhHZAaguzM
	EGal2cXIKsdTTh8B4ZbPmDpFZqO3xCQ16LX1Or/2NGu/TblWsczfwHR3rJNWfu5JiBhHzR
	At8tt5Sm7ri6RVCAFYbKJpc63yFfKjI=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=eAlMPP7m;
	spf=pass (imf16.hostedemail.com: domain of hanchuanhua802@gmail.com designates 209.85.216.45 as permitted sender) smtp.mailfrom=hanchuanhua802@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b40b3772f0so1558898a91.0
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 04:14:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796213688; x=1796818488; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=nnuSYjJjHwvjH/Z//OFgbv83pPZJUlIXBJkP6ppiDTc=;
        b=eAlMPP7mWQbUK79mDNWhOMdJysIt9WCFNhA8G9Ra8SInkJ14kg0fu6AoMzOr6AoozS
         DsRRd0ZxVzCoY5bL3cYkV51K1x3M/1JqpGQ7ux2PptpsgdPvqzDtnTbRuiNy8AtbDEtD
         cysCHLj4oQusU+Zs9VFelD+iGqUHqH7hys9/ApTlvac+wcVZyurU1sBOmMJYWQzDuXIa
         3FE7Qwur3ru3Yghmzi0jzSCIIk1x95ZgRo1+Qa2WIrfUkqiJkgdKH40CkNOAEqUQhvwf
         siobHIV2KUO9fnRbEf1qGbKPR4VaXTtz1z52VTKqdKnsnU3IClXKNj8YrFQGc4Vy0SaB
         WZKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796213688; x=1796818488;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nnuSYjJjHwvjH/Z//OFgbv83pPZJUlIXBJkP6ppiDTc=;
        b=bu9UfXtSGbTqSkBy923LHe2A8Sm7ySZZgJ5TjOSj7nbTDu/RuZtf03Ejw1tBNhkobo
         DDchIxCL5pC5GMxepdsYnbAT3vf/hgkdABfory61tffArdTcup3M0NHaHQKyYaXYlT6/
         C6Lulp5zQqLt83iODwc8tvauNa3qr/fgnwxNILeeAFjzd7edIzJPzxw6aAH8WMlRb1qi
         5g/leSLirIdfcQM0QigNXhtbhgqbAHp7wY+SI1q4g/gjKJHhYwqTUcM3Of/G6jIGg56j
         V9LtrCigFhvqJKq2dvJVRWCdLXnERzUQBMvD6eaJKkYnOjqd+0pqxK978S+n0TsNAkP4
         0g2g==
X-Forwarded-Encrypted: i=1; AL+hErG8Ykas4SytZ2UiqOA7AFuzMic+OaTJpyyrQooUw0YTTenzuM0hmlavYNlf225wIk80WWAXp4icYA==@kvack.org
X-Gm-Message-State: APuU4Z/5Ueh5DSmxxQ/25GSl5rwGAypGZLtC02m+ZBArPFlmaFyQ9Z3G
	7IEg3cJZMXNopJ0bz6mkB6GSg5jC7BQ+yYX/IXdnHT1RmwZErtdhkyIf
X-Gm-Gg: AZFdTZc1ofIGvvcmkCvLh/BToCbiWsTT9kHCtQYL2Ge0UkHGmtcJgk4W/T9MRoEVV/D
	CPmL9ykhtU7E81O+Fg+SUswivgEt/H0hAzdR0Y6O2GfPo/rD3yloRYSSbbncHTN7fkcAL3IUp8X
	ai37L/pJ73HC54rlAbScIw71JbP7CfMyviZyILxrZvOT5QM9j4iuXux6qN5CoIQSsqZQhxAkPiw
	jLrbXGs5hMCKxaAWJRd8xAUwegPlt3o6Dwk7MDHp7/jbGVoMNo3Dd+tIK7y/gcgp3FRphovY52c
	PcZo7ZHEpYYMWVSdVt/o5sc45WdF9ljGwHfMNEeqNCLPCQ9g1E4dfr0nQEWnGxJTcedLkh7LjYB
	sz3gZM/CYKKK64O4Q2OY+9GYvcZPePrUgmqUL5RuRQj7cQbIJm8kGCkljfUvuQntJ2hmlBUHYvA
	Q/niqNAzqUNP4e8+61zBWJ/MDAp0mitevd6UExt0VUOqFAjEqtfdZcajDzelq8M//YUBnSBO2yl
	zBsBcmXFMU2n3/2lr1a0lWy8Jb9Lp+c11ir2MTcM8Hbc85L8jX+sE50GtU7k3ZWQgcpgryxKxXL
	4f83biNFHV/Nz7c9CqTV60a+jsD8p51XyuR5H9oX13npfGQ=
X-Received: by 2002:a17:90b:4b05:b0:3b4:33a:4cf6 with SMTP id 98e67ed59e1d1-3b41c908fafmr61379040a91.4.1796213687805;
        Wed, 02 Dec 2026 04:14:47 -0800 (PST)
Received: from localhost.localdomain ([129.126.148.254])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b44b828ab9sm24519954a91.2.2026.12.02.04.14.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 04:14:47 -0800 (PST)
From: Chuanhua Han <hanchuanhua802@gmail.com>
X-Google-Original-From: Chuanhua Han <hanchuanhua@xiaomi.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Kairui Song <kasong@tencent.com>
Cc: Axel Rasmussen <axelrasmussen@google.com>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Barry Song <baohua@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	linux-doc@vger.kernel.org,
	linux-mm@kvack.org,
	Michal Hocko <mhocko@suse.com>,
	Mike Rapoport <rppt@kernel.org>,
	Qi Zheng <qi.zheng@linux.dev>,
	Randy Dunlap <rdunlap@infradead.org>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Wei Xu <weixugc@google.com>,
	Yuanchu Xie <yuanchu@google.com>,
	Chuanhua Han <hanchuanhua@xiaomi.com>
Subject: [PATCH] mm/mglru: document swappiness for the aging command
Date: Wed,  2 Dec 2026 20:14:19 +0800
Message-Id: <20261202121419.4026587-1-hanchuanhua@xiaomi.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 0FF42180013
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: bx1ibb6bg7zabfthiu7qbbgmmqikr358
X-HE-Tag: 1796213688-97980
X-HE-Meta: U2FsdGVkX18bO7+Q/FZ/zKlLwj8pUlZWVu4jdW6bk5HWXP5f45WERZYtCQA6TJ21AvWj14AX6WlhmHWHCHlCg+RNje3K2FnN0HGNgzSFUPbgYCATiGtd11kl9KygwwvsSD8AH6U6YXKE1mRJxDfGneWLRomeK3TFnqPTgIXj+VGyGyu5d2ll9IYzADc9s1P2GEyN72EVdhyivC1zNX0in9ddF5NvnaM47XGFB/hU3QhESHF1jRXANIhiMvvFjuext0yFgGuUHP7wj7nJYGVi286gHg0eFsTYoBgXgHjgkVI8DbQ+xNNmM4oKdX1D6pHAlpWs8vGtUCoVmr5uXLxlTA+WZsRrgxEyQ94msE2Zl1F9OMwVskmf3f8/rD2XmtaGtWPCtuMHOO38wvzbcvvutCp1jF/T+eN14IsIsloMK5XJq8M1sgjbVwFhNBJ1SH6R4TOXXQ9ezHSxCSgqvtbXMUQEOyr5o/DzzdD/tMkR2YQbCHxUwa+3xrnnVOlF8EWGzMcKecGiflq5a5e+qlUik8s6z9M2do33Z06pVYx+KGWJfSYN0QthCeSazHd+QrGXaPEJOx/W6SemCYCZ3w0U3oEqlFVKlE5bXX8eyUKXiwiY60Z57XcsYe3jEkm3P8pRcJeVLEOg5dwyVuSnEubRARVgBWRXS8HXl+rBLN9rUoHQ1ztE11qMV1BGWYS+eudSjE5AFxjJFu2ZL1CXGsVFAyezvpS5GWlFKpdKjzqM4TaNanmRsGhPJEAlLwaVABA7YMZskEpD1cQLKKWN/FjrHzjvtSqazRgmGCL3a3KzGwDJdbkIxhZxszkMuxrLASkiZeaj90EIsw7ATZ+uFDMB634j1F5puKd0OZbHGk/VBImh9nWpQO04lX+uf3rapkAANEg8lDVDVtrA6WaxzHDQqJ3+gTnc4vkLH8Qo+iePMPBDtUk/tSbncIMp8tTY6x29+XpFeG4+C8t2ua2kJ2q
 lUnyzufg
 8cpiJDb6c4VGK+0p1+8m0ayZjQhu6g1SZPodykOElTWIElObS4QTChICBHta91dpVCzhTzroEL3ZI84Z8Ko3Lz4iZ65NEeFmIlWVrPFNW5QDaCZysNWZq0NgRS1gAgyXKfzblhANN3U/YKZD3a05UBBPZc4ScXMN0MZmUXT91oItMg+XotFc9Gr/U1qjmBgVUbqX2h1/3xvjoVj0Y8QYiAzf57N/Fu6ssM63AA6ryTjTFXwqx3L/UaDMPCeMBiIoAr65mNfTe2Yi4YVs8Xmz86KrZrojYucMCMFDUTXunyBR+rZWpalOx/y/p6TP8ucHp5/X9WQR2545kX8w6qt1Ek/sUU51RBjYAXWTc8x2evYjSOAF/5HBt9O2Kyp4f5+iUxLufODsSbeH62z3V4ADYhH5mERCdG5gsN7oNbMM7QSi//d8e5LiMSUe/MOUTW6jVyS6q6Y1Hr9Q/ou/aEs/KwzilPz9z7WKRlpRZjSDjDm9Tg9w5lQ+VPS+DTzQieK4c/yHftnsFIdVpWUeRqtOKzqbd15qNk0ccbV1b1oEKyT8tf656d2MxPu9sH6kH8Dg0W5O/Ns9h4wllp0kX6JTa96nctxfHJ3/JSIUVpNsjQdyitWaOzgzMEZGf4A==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The fourth field of the aging command in /sys/kernel/debug/lru_gen is
documented as can_swap, but lru_gen_seq_write() parses it as a
swappiness value, the same as for the eviction command.
Commit b40599930f00 ("mm: add max swappiness arg to lru_gen for
anonymous memory only") added "max" to this field, but documented it
only for eviction.

For aging, the value decides which pages the page table walk scans: 0
skips anon pages, "max" skips file pages, and any value in [1, 200]
scans both. Document the field as swappiness.

Signed-off-by: Chuanhua Han <hanchuanhua@xiaomi.com>
---
Tested under QEMU x86_64 without swap. A task in a new memcg touched
64 MB of anon memory and 64 MB of a mapped ext2 file, leaving the anon
pages in generation 2 and the file pages in generation 1. After
"+ memcg_id 0 3 swappiness", lru_gen showed (seq age_in_ms
nr_anon_pages nr_file_pages):

  swappiness 0, only file pages scanned:
            1       1013          0          82
            2       1013      16394           0
            3       1013          5       16448
  file pages moved from gen 1 to gen 3, anon pages stayed in gen 2.

  swappiness 1, both scanned (200 gave the same):
            1       1017          0          82
            2       1017          1           0
            3       1017      16398       16448
  anon pages moved from gen 2 and file pages from gen 1, both to gen 3.

  swappiness max, only anon pages scanned:
            1       1028          0       16530
            2       1028          6           0
            3       1028      16391           0
  anon pages moved from gen 2 to gen 3, file pages stayed in gen 1.

 Documentation/admin-guide/mm/multigen_lru.rst | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/Documentation/admin-guide/mm/multigen_lru.rst b/Documentation/admin-guide/mm/multigen_lru.rst
index 9cb54b4ff5d9..431013f098de 100644
--- a/Documentation/admin-guide/mm/multigen_lru.rst
+++ b/Documentation/admin-guide/mm/multigen_lru.rst
@@ -122,10 +122,12 @@ the former is the largest and that of the latter is the smallest.
 Users can write the following command to ``lru_gen`` to create a new
 generation ``max_gen_nr+1``:
 
-    ``+ memcg_id node_id max_gen_nr [can_swap [force_scan]]``
+    ``+ memcg_id node_id max_gen_nr [swappiness [force_scan]]``
 
-``can_swap`` defaults to the swap setting and, if it is set to ``1``,
-it forces the scan of anon pages when swap is off, and vice versa.
+``swappiness`` overrides the default value in ``/proc/sys/vm/swappiness``
+and the valid range is [0-200, max]. If it is set to ``0``, the page
+table walk skips anon pages; if it is set to ``max``, it skips file
+pages; otherwise, it scans both, even when swap is off.
 ``force_scan`` defaults to ``1`` and, if it is set to ``0``, it
 employs heuristics to reduce the overhead, which is likely to reduce
 the coverage as well.
-- 
2.34.1


