Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5FA2A606A32A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 17:37:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oc1H709g
Received: by kanga.kvack.org (Postfix)
	id 6CF356B0619; Tue,  1 Dec 2026 12:37:34 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6A7F06B0631; Tue,  1 Dec 2026 12:37:34 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5E37D6B0677; Tue,  1 Dec 2026 12:37:34 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 350436B0619
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 12:37:34 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id CD8C040F7A
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 17:37:33 +0000 (UTC)
X-FDA: 85496121186.03.7608619
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	by imf27.hostedemail.com (Postfix) with ESMTP id 1ABC64000A
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 17:37:31 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=oc1H709g;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf27.hostedemail.com: domain of urezki@gmail.com designates 209.85.208.54 as permitted sender) smtp.mailfrom=urezki@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796146652;
	b=LgQKIamsX887XzK7hn6uIsRpiom070f4uOnhWhIaH8Bq8EfiI0IpJgYud+48OPNXzu5fcV
	P8tEuIBBxjwZ1F80bjtlLhPAMGWPA8je1TLLQa1y0cpJXeTmEewFiLCP16zJy+dCdfzov0
	2zaaO4U8XMP1TMg7eMAd7zJi/uxDUvs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796146652;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=9cpKYaL/d8hYDv+z2MdChICjYj+8hZT0odbDvjmCCV8=;
	b=lFv3KPueIWIt6ABEwtbuAEurKWwNTNVAZrOlsAYWRRJT19t8lJ7mbBXGqsYXIaEKrWxppc
	IFmaq6N5uFVE+ZaNr+DVEeYyEHDwzKcvYutrQPDUPBau8esNR45GTvMF2l/Lf6G4l6yWoj
	/lGdcpodWWw5Wy2Wm90tiL9f1DkipzU=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=oc1H709g;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf27.hostedemail.com: domain of urezki@gmail.com designates 209.85.208.54 as permitted sender) smtp.mailfrom=urezki@gmail.com
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6b87408c797so8175403a12.1
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 09:37:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796146650; x=1796751450; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9cpKYaL/d8hYDv+z2MdChICjYj+8hZT0odbDvjmCCV8=;
        b=oc1H709gIJ1SjaJybulE6RToxWEBVdJT2l0QjSqulS8syvlwCsii6prz9EY661VQkS
         rzJkksDiYpk0G5XeTjLwm7CnrjvD/8VFuMRaawN38nXsRlHVSw/pXeSQd57QEXgcs6LM
         d3DS8LEcu9pIKvvRD/H1X7AuhV8PdTW1hFRSEg+DkZ+RgL/QW9fByMtrwN3EltM1YUnF
         vnuD4NsOhWESE5RNFmcc0A6xQwjxVuMlweK0VYLb68qDoc9zaw9sUIAA/n+ARBNGyisT
         qrIURxjRk3wGCH8duflDZ4910b6YyJLrLiPbbd4N1hTFLDK11W3xIWD47wYsVR9wHevy
         rpHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796146650; x=1796751450;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9cpKYaL/d8hYDv+z2MdChICjYj+8hZT0odbDvjmCCV8=;
        b=m0kha0XZkU1aX/wdfIW+r9mNosV2UJG5dCnxi+gAz77cdg7sxPcCN6XmiK+eFdnFhL
         4KqAACbEvdTRRnyK8WPzuLlzCFH/0mKAoTbMNs7E0sMvyUawlY3Tb8k5tLHpGovv5aOK
         FTiDupijpwupz18+1a+/gjj8unBoY7I74zrDVWJ8hfcKzzswSV75Wq9WV1a5gutumkHE
         2dP6kQL9c69muvJ3+Ss7HKJp+PYvZUK8AJZtSYGk786O0bqegMnE5vxaTfFwXyLFdadq
         H9wus9nOlPytijpb1BPeihscmgJ8JA2hWjMHjZw6sK/rsy6X3GeUW3+8ISZv7Jg0l0eX
         PQqA==
X-Gm-Message-State: APuU4Z+zXURgIX/zOWMePlXdZA6FDQf1XhL4dL4AtJ7bwbToNUk3VBRL
	bbYOatrUU6qxsOGF05y+z8soP556NA8xLZhLNdDU3kWrfTofUK09hg+Pjq8nMxW1r8I=
X-Gm-Gg: AZFdTZfvib0AB6jrF5wtfKRRjDRNnEnh+iLFS8lwTQWzPJ2p5IEjOVyoyrQxhskVQ0Y
	8GUkjYfk3kf8+ZFqEFCWmUC6M7KRtwzm8lOARIgvfv9XzRGAZrXJrjLu+B2JuGCZGxXNkzteyFc
	BDT0tw9BWxbbSrCpzm6KlRfhVxC7NpoXhoTH2y/qg5hnE8raUAI2Wj8lWbk6nKjp2JBg/0rz2g8
	Vjv2OIwDMb2H/SoeXEsTYAEJmofS6BQTAM91dzPq7d/zqnFDWfqSloXL91f5MwPBNNU3a3MycTi
	gmUHv+M5tC5Wb7LY1jeKqqZEwf2R0ptvGAIr6eouJPYgL12ZvMZrw474xJIKZSBnNUJ5ze1oxW2
	pJcqKCsJhG5VFDvFKXRooLO0zDXwqRyo4d1hMmtczvgNpgsbpYuo53RaF8Dmc+XVc4clnuD89Gw
	m88KR9iLNX5XtDAbp/UuQvsvUESEwsRjTtOi+syX5SUJZHuuHrHmZJpXxGSrPjULJM+x6L+J8BK
	egNiEsIJUnkpTc8gsuHwSoCWAeSVE1QAPb1A7P+chvJ2OiMEQnLAwuLHO4WpmUrok54BpSutIKN
	JtjoEKNrtT3I7+/Tryj3
X-Received: by 2002:a05:6402:90b:b0:6bb:6a9:b1b7 with SMTP id 4fb4d7f45d1cf-6bb06a9ba28mr17506482a12.6.1796146650412;
        Tue, 01 Dec 2026 09:37:30 -0800 (PST)
Received: from localhost.localdomain ([2001:9b1:d5a0:a500::24b])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bc252f10f5sm1583734a12.24.2026.12.01.09.37.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 09:37:29 -0800 (PST)
From: "Uladzislau Rezki (Sony)" <urezki@gmail.com>
To: linux-mm@kvack.org,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Baoquan He <baoquan.he@linux.dev>,
	LKML <linux-kernel@vger.kernel.org>,
	Uladzislau Rezki <urezki@gmail.com>,
	"David Hildenbrand (Arm)" <david@kernel.org>
Subject: [PATCH v2] mm/vmalloc: Bail out if in softirq context
Date: Tue,  1 Dec 2026 18:37:27 +0100
Message-ID: <20261201173727.90526-1-urezki@gmail.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 8abswgukzp4a68qbbeo36t9t6kyrxrpg
X-Rspam-User:
X-Rspamd-Queue-Id: 1ABC64000A
X-Rspamd-Server: rspam12
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796146651-505009
X-HE-Meta: U2FsdGVkX18Crxro+uX/naLA/XdkZytAh8iIA/bthaL2tKeD8rbrBPnEOdtSGBAJyUwZE1bNLUUR+60rKOj1Jfl+xXq5fwP1TTdSfUCVRnNJiwk6b4CGaO+91CyrtNP0bUMUx9kY3zPVXbLlzU2xEHXFcEdg4dHBLVCcmstYtIPhzGUqKGsfio/LYqN0qMr+EqKA/aoOYH1MECjRk/pEISnAmOee4VkEfUXgL8WOvFYGYQjYR9JMp6hpLuD+XJKdZy/0AoFG6a0rtVYsQtZekPHVq3R7lDObsl8lo3PmktY6Wzq28PKC7jaxcK5LUw/bGmN2xNjFnmXCANHgr4OD30jy2EjFQwmjL7eNABS6lMLOtBF2KQ65p3bKm37sMkPXNNGR7KLDsWAJmuStV1OfZ/7O2IgBc0Zo8XSbSITmzjxenDZwSasi2J6Q1iJM+mtbDFzb9Lc1kbWcd1wQ5ojeBVdNMQJfXFUv+ApvYMztaYZwKDs/dU3Okpj/PvdsV+f3AT6endVYH0V2Rr4eXCWbPGRK+R73J4MlO8ne1+DprbFb8wUutMSu73VzTKRhD7xT7WmLBbG/gZ9Kw1iKjNV49zXKjf/tTyT5O3+wpb1IILvVSHzrBgFXBsxX/nfmPw69oyTyx8JvwygzpR/0t6E6uljS/mp3xRf1L7poiaeAgYbX6MA4SwF0L1EA5sr5K5SwnwFYS5qsW0owePoSTOmk/ZK9EbMw9CXumPDzqKxvCz3itGqZKynGWdSz6CFNmpYuY3EvM9qmeQc9TTUbFRN2fsQxIRlkhQRhAmzKgy4PqbkKFihZ9Ut0AphTzRanad8oeaBMPd0JuqQEHIsYGXDkEI7gfNU/VkYVCHaayHdhDrE6l3MG8Rew7ODslzUBWf9n0Umf/TBq4Jbs8gtYoMz8bdZqxfROI9j+EIl5/O6a4aWmQkCkaLybN1hrJ8Zw2+VlpAecukprve9mKE8PRhV
 6eOp+9Ly
 eOT56/v6x0ocG7Vk/DohHXfPJF4Jgw/NFlxGq9mHuUYZStvzQNM6S5UIFu0pzYk9BK9HZrOoM3wR3vrk03U1RJEIh1Qj3zROtIj1EAzsYX5ycPm1Mfchf0Q8Y/ISLVdNYEKwtSbKpaRw8ie0f7FAJpIc+3D+ve9B0BPf4Dq4AyoWDWB6oR1VVU4jyNfTBUQJQuIo6GZBgmvn2gZ0ANTQWXhwg1BbX47jJbc/uQO/J1MdN33KLHFTXWaSADt+fbDKCNHoJP2+u8QyqVsKjTLSTNZ0GW+o7chK0YALaZcJ90LC6AcXQXAo2zyNZxKpS7secbPQnro1MJjok2LT62otUp6R0dEsFDcmAs66uZ8Qgj7JmMTY0TSOqeGQZDkq5wnlW3ZB1PJWg/eXZVjqeSELxku1e8Nqkx9ph+4+ZwXhjfUcJVbbht29f2Mlpp7PUhKocZ3vVkgEkuOmApR3lPQtfboXOEzSX1i+aKuuLQk64AgguZfO2UJ+L5HMJWV9qu8J9XhOYvImCx0jmQBzMlKm6p/M+1oqJvV5Aa29hFTaiK6tsTVMvQDv1YCmV8XYpwRbHrMpqhj28oTL5HpfBd8QS39l9tORM0M1oShF888dPcOoWnbBh6NPNCSlMGu2vdvpi4dg7uvWKVXxEiDrzMFPPl/ldBn0qpCSH56kl
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

vmalloc() is not allowed to be invoked from the NMI,
hard-irq and softirq contexts because doing so may
deadlock on internal locks.

Commit 04aa71da5f35 ("mm/vmalloc: do not trigger BUG()
on BH disabled context") replaced the deprecated in_interrupt()
macro with explicit in_nmi() and in_hardirq() checks, but
unintentionally dropped the softirq context check.

Example:

<snip>
vzalloc() in a task
 spin_lock(&vn->busy.lock)
  <------ Hard irq
   irq_exit()
    process softirq on the same CPU
     vmalloc()
      spin_lock(&vn->busy.lock)
       spins forever
<snip>

Restore the original context restriction including BH-disabled
task context.

Use WARN_ON_ONCE() and return NULL instead of BUG_ON(), so
invalid callers are reported without triggering a BUG.

Cc: David Hildenbrand (Arm) <david@kernel.org>
Fixes: 04aa71da5f35 ("mm/vmalloc: do not trigger BUG() on BH disabled context")
Signed-off-by: Uladzislau Rezki (Sony) <urezki@gmail.com>
---
 mm/vmalloc.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/mm/vmalloc.c b/mm/vmalloc.c
index a4c22c569b1d..fe5bdb4fde52 100644
--- a/mm/vmalloc.c
+++ b/mm/vmalloc.c
@@ -3258,7 +3258,12 @@ struct vm_struct *__get_vm_area_node(unsigned long size,
 	struct vm_struct *area;
 	unsigned long requested_size = size;
 
-	BUG_ON(in_nmi() || in_hardirq());
+	/*
+	 * Reject interrupt contexts, including BH-disabled task context.
+	 */
+	if (WARN_ON_ONCE(in_nmi() || in_hardirq() || softirq_count()))
+		return NULL;
+
 	size = ALIGN(size, 1ul << shift);
 	if (unlikely(!size))
 		return NULL;
-- 
2.47.3


