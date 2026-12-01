Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 526A360A383C
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 15:08:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Q6sADFRA
Received: by kanga.kvack.org (Postfix)
	id 3D0A16B05E5; Tue,  1 Dec 2026 10:08:14 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 35A8E6B05E8; Tue,  1 Dec 2026 10:08:14 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 249886B05E9; Tue,  1 Dec 2026 10:08:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id E2F0E6B05E5
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 10:08:13 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 279F7140EE4
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 15:08:13 +0000 (UTC)
X-FDA: 85495744866.27.5ADBAC8
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by imf21.hostedemail.com (Postfix) with ESMTP id 6B4591C0015
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 15:08:11 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=Q6sADFRA;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf21.hostedemail.com: domain of 32eIOawoKCDofpdkqcdpkjckkcha.Ykihejqt-iigrWYg.knc@flex--jthoughton.bounces.google.com designates 209.85.216.69 as permitted sender) smtp.mailfrom=32eIOawoKCDofpdkqcdpkjckkcha.Ykihejqt-iigrWYg.knc@flex--jthoughton.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796137691;
	b=MTO5Mgetlkcyr4UJVGdeWOTrVsjDcxeZmP30ON6gzSYpWxhXdGQkhMsYcyNkxkr7Em45Za
	5IHZwbwmLsHhEe8M1/vyLPr3zyKU6z6iEmKP4n0Rmhj1hZYCmm+8kTO+ege7NxR9jo8WKy
	QLpJS6//hRiE2sVGo5Ot9827+aMXEJg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796137691;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=+x8NoR7L20RJFFhnLzxtNAWfn3x0GPtP/yTLYw7gZyQ=;
	b=zDUlkdPGo4U6XNHTPqaIy0+a642OC/tkRx59mXOi7cKUYkQUBuHiTPHlEFPB2nA7tfD5rL
	1ZvP2C1KDZr9ZnBqUpV17E6mNRc11nfZqFQ0lLbvtWFq/+A9Am/IORVx0v1bCkH5Yny8yL
	DUY9M/9K39LAAe1Hq59JihZi4Shnimc=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=Q6sADFRA;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf21.hostedemail.com: domain of 32eIOawoKCDofpdkqcdpkjckkcha.Ykihejqt-iigrWYg.knc@flex--jthoughton.bounces.google.com designates 209.85.216.69 as permitted sender) smtp.mailfrom=32eIOawoKCDofpdkqcdpkjckkcha.Ykihejqt-iigrWYg.knc@flex--jthoughton.bounces.google.com
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b4139b7abcso10212261a91.3
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 07:08:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796137690; x=1796742490; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+x8NoR7L20RJFFhnLzxtNAWfn3x0GPtP/yTLYw7gZyQ=;
        b=Q6sADFRAYnLBjxCUmv4apHZkXG77aqsfBWgOZLCe41/+f+07NF/RWElJY2N/jTekaI
         utpTNKwEEfN9hve4jCQMKZmGd/EXTZg5NncOxIB895bI/hXl2Wp2pvR9SkIi3KBDY8lP
         hHCqdBnoTu1Gm+n8eH9j8TEwRzq7UoYQdUHO+Kh1Aq1++o0R80n050vndK74neVQNDJK
         AhbXaMpGz5OybZEBGVINfkb3KLS+hR0LPKu8GrRHnbx31f1DD9lgDw2OZggcWc9KvmhK
         q8+L3C35Exqsi0nLxbAardkU7C0MmS8urMG9wIPE5f5+xrlExno0GAhrqaJX4vI68isb
         3prQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796137690; x=1796742490;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+x8NoR7L20RJFFhnLzxtNAWfn3x0GPtP/yTLYw7gZyQ=;
        b=KvJZogShWu310g6LG2MwYA8V8IHrWPz8/2IEMqR6eH7KvSTkO9hZanlZRR6KrK5zQG
         vKGI594Mumb4t/S0uzncdS9vaG9ezC3NNYMNJz3lCQpayXXnbGtw0vYpJvk5obQglgpd
         e4+cZzLWQGCEN7XMjq6vZhCg8kqRqrs3zFJbthf5zZVxR6k06ihEtHFl7O8rczW9k3YF
         gdyijj7CyWmeGIPZTD3HBWe4vEgvElK+8lJKU+lmQ39h6o0s4huWoD0QPJ7gisjKSbbn
         u/wtSZDV1hF/7+MF1ITXw6YtVCE1BnOYT9DZbAr4YP9bevrXwfc3v0KHu3zKOkAzqnL1
         IJoA==
X-Forwarded-Encrypted: i=1; AL+hErFsIyo0DvZ5TKuvcItcu/L66TUPYa8vewb6d7xIqsqzeTn8FZIa6g04tbq8tRYgK3L86P/te4zhDQ==@kvack.org
X-Gm-Message-State: APuU4Z8z1rr/YVE6KzTPW5IDJK+J5qZOGPV88PAkKIT84HY6Z9b79sDr
	RhFsMzQ5Yui6UZwzOb4nNlokUh26HoypnH0hRCWBIMMAN+RgRYTSMjGJnSo+S/MqO9tq4w1RYP2
	mwlG0LBWsJo2rsam1m+q4XQ==
X-Received: from pgca16-n2.prod.google.com ([2002:a05:6a02:6390:20b0:cd6:1fc4:6199])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:50:b0:3b0:b35e:b373 with SMTP id 98e67ed59e1d1-3b41c7c2378mr37821322a91.4.1796137689855;
 Tue, 01 Dec 2026 07:08:09 -0800 (PST)
Date: Tue,  1 Dec 2026 15:07:44 +0000
In-Reply-To: <20261201150801.2239894-1-jthoughton@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261201150801.2239894-1-jthoughton@google.com>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261201150801.2239894-3-jthoughton@google.com>
Subject: [PATCH v4 02/18] hugetlb_vmemmap: Always flush TLB if needed upon PTE remapping
From: James Houghton <jthoughton@google.com>
To: Will Deacon <will@kernel.org>, Catalin Marinas <catalin.marinas@arm.com>, 
	Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
	Andrew Morton <akpm@linux-foundation.org>
Cc: Kefeng Wang <wangkefeng.wang@huawei.com>, Nikos Nikoleris <nikos.nikoleris@arm.com>, 
	Linu Cherian <linu.cherian@arm.com>, Mark Rutland <mark.rutland@arm.com>, 
	David Hildenbrand <david@kernel.org>, Ryan Roberts <ryan.roberts@arm.com>, 
	Nanyong Sun <sunnanyong@huawei.com>, Yu Zhao <yuzhao@google.com>, 
	Frank van der Linden <fvdl@google.com>, David Rientjes <rientjes@google.com>, 
	James Houghton <jthoughton@google.com>, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"
X-Rspam-User:
X-Rspamd-Server: rspam07
X-Rspamd-Queue-Id: 6B4591C0015
X-Spam-Status: No, score=-26.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: zymhzdrucpus5nygissz5jdzhrhwu6yh
X-HE-Tag: 1796137691-677086
X-HE-Meta: U2FsdGVkX1+sG3TQdxvZFz2wovTBgZU4pRJ3SdGakQoPkbupmeVHvVAYUOb2lhTzq8ScMFbJOKEABcVgh1IsXMNrVHuJBASq4Hyj5EXGG5ns5wc6RVOGvFgalaDi46S5vm8okJX4Y6Z+IsMDabs/JfV16NUWZzenRbtE/xFNREL19vJgX/+yIhUTKM0v/B5om7YoCdTesOx2NZAG8+4URpMeHHuDZQk2R9AuEnJMFTanUXQK+GfZK/EFfgqspbSia2qpTkNiuDwkgSFtPA3dUoKP2aUtGf1F7HP/H0IsT6FMVHWo0vtCbOgGfvIiJF8wT7afbj4sD1JqBgV+9Rd0iVBsUde+RKTMQJt180/cbONBmAAFGIjxyw4s/AwRA0SKfVNvbRB2PfTHmXvimaxVodRlufJvoWN9OyQsQFS5JFLMTVgiqzUPzKZfFL7lX//h8rlbXpDbDUr7/1/sO5iH4WnqhxAuThfyJwLqDMWOcJdHxOPtX1h73qUKqXDaVfj7WBOGDAXrg3kaDbE/H2LL7+/lwdF4hSOQPvulSmlg++IxAyw8Wf7g9Y0kEhKy0KUXQGqUCo9iUykM7P8LshbAOBl00wWtXvFi4sk61q7WvCiw6ZlVQWeKm7BkpMbp7CziS2dtMgN9bdkZ5A5Iljxic9FPH0R262ddSWj6m7pLCNTeAMHM5SoYdfbGh2OqCiDaB+SPDElyB3bqRW5RrO1A8kKZvv26Yi8y/Y6S5AFH3+Zmtt+oIMfn9498I101mP7G9wHZGFP7JC7NgGENDGgACrcH3HiYqfhUAjyR63MQGyT+IA1wKaABIMj98yfqr/eddB9o+NoUiRhtNjh2Q2G39t6hH/BvwKXic9H7GL6Icvm1i1Clmoudi3aT+CdMkV4w4cTHvYmDOE6MfD5+kueXnkAZItK0907s1UAulRFrvcUveJbCWAin0l0IMOyfrbjE7UYzjbj56UZMe9PS5UJ
 FfpFNJJb
 pe67UgeeVG1NAktWEals7Np0UaOGfNODsfc/o5BMRG02kqnOV1nOfWkajhsJMLnMAd6a8VpwuqzHPO/8PsFK7jkyyxv572yJed491KrJmdrKKgQieafZMDsPoBRojQ4RmRPJhBGanY9fYcTIkl4t0xmjfxFNeHmjb8MrPuegFls5YNfkd03Qcux8fbfdW86xNYK27zfFSA7QGuUzIR6L3PI/toLWDksDBUB6dJrERPSM8M+l+T379OGwldOu/ecTor63E3u7Tlbs/ua94gBI4pXRVVuSfmOw+Ht58EZUYyDwZ5RP0mf+KTcvBbhzxG5WkNtypeNK2Oa5YECHC5iKsX6a0Fi5wU4bOgd8OzDhKWsnwmno8kUQFw/DmAZ4h3KFvoWG+atoQCci/H65w1N0NfKr5ngdLaYX1ThMnzkyMP6k0ozchl5zSG4NxIzjCSNu6OGJZVOZDwUUICmTnue07dwB8EgNW0ID1BwWczEec4gXuT2/O4dcAoBIPsqPiYuwEDFksidWdXcsToArO2N9ZlbnNjSwYAhtzgIT3AOBATMZiEpTdcICFqD9nVWcoxcDarcPfaEKoVw0TZvje4eZUN60NLNOmnkXaZZb1mifIW0t96W0BHzEmlRc12iwS5Ndh+NFEFN/Tun9vm/U5cGbnJ1EuG0490GTfIkZ3Owv7TtnhYSd6RYS89Q07A2t9i8xjR8rU60tR2VY9gy5eh064i/NxkEK+f+rA+7kTU5NQSbiPaeJcxx/TFquObk5Zr1gpAAnUeyApV8zbe9z1A3WiUhW8ADwnGRsoMa1BtjcoFGxcoaKRktRk3s8CH55srFlpCng++MrbBZgeUkzJfFki4jm8mQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

vmemmap_remap_range() can potentially leave the vmemmap in a partially
optimized state. In this case, a TLB flush should be done if the walk
caller asked for it, even if the optimization was not fully applied.

A follow-up patch will more completely deal with partially-optimized
folios.

Signed-off-by: James Houghton <jthoughton@google.com>
---
 mm/hugetlb_vmemmap.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/mm/hugetlb_vmemmap.c b/mm/hugetlb_vmemmap.c
index 09b9fd83c198..a4727558cc57 100644
--- a/mm/hugetlb_vmemmap.c
+++ b/mm/hugetlb_vmemmap.c
@@ -163,13 +163,13 @@ static int vmemmap_remap_range(unsigned long start, unsigned long end,
 
 	ret = walk_kernel_page_table_range_lockless(start, end, &vmemmap_remap_ops,
 						    NULL, walk);
-	if (ret)
-		return ret;
 
-	if (walk->remap_pte && !(walk->flags & VMEMMAP_DEFER_TLB_FLUSH))
-		flush_tlb_kernel_range(start, end);
+	if (walk->remap_pte && walk->nr_walked &&
+	    !(walk->flags & VMEMMAP_DEFER_TLB_FLUSH))
+		flush_tlb_kernel_range(start,
+				       start + walk->nr_walked * PAGE_SIZE);
 
-	return 0;
+	return ret;
 }
 
 /*
-- 
2.56.1.839.g22a8290db9-goog


