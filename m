Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0B69A606A330
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 15:08:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=IkrwWd82
Received: by kanga.kvack.org (Postfix)
	id 9013B6B05B5; Tue,  1 Dec 2026 10:08:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8B2796B05E5; Tue,  1 Dec 2026 10:08:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 72AFA6B05E8; Tue,  1 Dec 2026 10:08:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 47A996B05B5
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 10:08:13 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 8478580EE3
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 15:08:12 +0000 (UTC)
X-FDA: 85495744824.15.CB60385
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by imf07.hostedemail.com (Postfix) with ESMTP id 8FEEE4001B
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 15:08:10 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=IkrwWd82;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf07.hostedemail.com: domain of 32eIOawoKCDofpdkqcdpkjckkcha.Ykihejqt-iigrWYg.knc@flex--jthoughton.bounces.google.com designates 209.85.215.198 as permitted sender) smtp.mailfrom=32eIOawoKCDofpdkqcdpkjckkcha.Ykihejqt-iigrWYg.knc@flex--jthoughton.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796137690;
	b=ClWjUzHU3w/286NgHnenOgj3qDCoQiwIetbN/ffKJ2efu6IuZ8tC7FlFcRmhAvwNl2l5KQ
	NnnbOG3ZNpRyT5GzNYYj7XUfJQzS1SJSu4vhFwgeUf1s9AUoAhdAM0RulwPXpEE0Yp60Hh
	suVbHgQfCVZVpCT0wx7vPvTOJ93T3l8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796137690;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=zXNWiu7J9qvqDJ7bsrbk/f63K3UVTo8lNpZHpT1R0YI=;
	b=8Bl9/S3/+rd0dQqITfhen1jBz7VlimlCxUJaua09v1G0FSnkW0suFVZou/4Ge6teOJGIhd
	VRNlZG18+0SFN2d8wH9I2QdTEuU4rzKam3bIXamjFXaU+9Qy5ijG3YqTl9lziddJu56OHt
	/e4yFtCfvRtrG0SMH+UsWSXrhdWw41c=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=IkrwWd82;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf07.hostedemail.com: domain of 32eIOawoKCDofpdkqcdpkjckkcha.Ykihejqt-iigrWYg.knc@flex--jthoughton.bounces.google.com designates 209.85.215.198 as permitted sender) smtp.mailfrom=32eIOawoKCDofpdkqcdpkjckkcha.Ykihejqt-iigrWYg.knc@flex--jthoughton.bounces.google.com
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cde02b50dd6so8236010a12.1
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 07:08:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796137689; x=1796742489; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zXNWiu7J9qvqDJ7bsrbk/f63K3UVTo8lNpZHpT1R0YI=;
        b=IkrwWd82SmXUKSm+G9tDfaDPOlmGg+dQj6U871EZNwG3pLNzl3h3ZqHCvutqx0bCMb
         3O7TD5ulcTbaHvSg1gMS9BfpSO96ogoQJ3vxEVceMVSWrqWf9+vRkFvVS5/pwmUf7uUC
         Irtbon6M3Tza4TF2UtZ4mM6A1a4872fzu/SCyTXbV5ROB6I5/v1jTyjnBw/8YTjd28uY
         tSGDTiUDhpG8ON3OMEPktuScb42de6vHHFZsiPFTVGi7GTvOl+iXTXeJCaWpp2RmUSiK
         PJkHpTt8tRYBsu7vwWGL1Szr4mf9j7lm4KPQvymuNC57Uat+qJOd6rq3OSwE+Rax+k5T
         WvhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796137689; x=1796742489;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zXNWiu7J9qvqDJ7bsrbk/f63K3UVTo8lNpZHpT1R0YI=;
        b=0VYoxPn8OL0GWJ/phCuf7vgc6pD4EJ1GFkau9BH4p42pgMwHBGJm4PSFxQRFLd0egA
         TJz8hk8YEWhMic48xefJrfR2wOMtjK0WXwEIybOMKaUsWT0UVIgT80C6pN8BoFHSzcoZ
         A7WApN1MXXchRzNBT7WsYBEHWLig9KuOI9fyO/BBVBTgjWSIYV+PNk1/XnJ7q3Yjt14i
         FkcdgzWOEc7+3dZiuIv+getgkJRR4PKAl0U/+SKQWE5sFHNkAQrbuBfZpg9Xydhrtmck
         Sf1FMNTb9FECYlbb7r7kxYFEnLvVG2NJGzG7pCXX9TGf7EEJX1aUn5TuO4D0zMlfFIXD
         58bg==
X-Forwarded-Encrypted: i=1; AL+hErFKDG/fRot9jadSxeqZP3Fd2clh6TfP32qC1L47BA24JKhS18rE46DzHUInpjcgAcN6pxOp1rtSIw==@kvack.org
X-Gm-Message-State: APuU4Z9uFId2HtjYMTT1uqVA0bsYXqRzYh01xCd98gin9TZI4ELQahDI
	jQkcMxsIMmwAnUhSOMsaE8vfASDJA+EX42tkI05m8qpzdKNhXQPprK2H2U9xP5CrJxCV0AgkekC
	22QJNknSgYWyKJL6xfNR3Nw==
X-Received: from plht15.prod.google.com ([2002:a17:903:2f0f:b0:2e1:2a71:d15b])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:902:d550:b0:2f0:1c03:be13 with SMTP id d9443c01a7336-2f031fc8f58mr316344925ad.29.1796137689034;
 Tue, 01 Dec 2026 07:08:09 -0800 (PST)
Date: Tue,  1 Dec 2026 15:07:43 +0000
In-Reply-To: <20261201150801.2239894-1-jthoughton@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261201150801.2239894-1-jthoughton@google.com>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261201150801.2239894-2-jthoughton@google.com>
Subject: [PATCH v4 01/18] arm64/pgtable: Clear AF with LDCLR on supported systems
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
X-Rspamd-Queue-Id: 8FEEE4001B
X-Stat-Signature: 4cbpi6qkgjda7fo1geiw8wput7ni31yj
X-Spam-Status: No, score=-26.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam04
X-HE-Tag: 1796137690-52001
X-HE-Meta: U2FsdGVkX19TbcUVDgyndzdz1veedrV7U6qfcC4lzzu/I07Eixo1A0sfD8vKPrjlNEbCN8q8ddQCfZCEO3IX5tmAWs0OYMVqJJfFw/GI1lxbbZHdgYiX3PCOWj0FCZZLdgc9z9+Te4KHeymCsfTFmQiW66GgWMM6QwaTayaIKnJRzTJZ4RPQn+C8zmRr5DAi/9waIhvNuy/k9cFhRbB4YlB32BmdE+eJq/eM1xaGKnDyNmJIDONeyipiIoAbQDCRjzgiBz2tQ+jl9RhyDEu5/ZpyepORinr8hvDSF5xsaSnurcREdSyXHpXh+CHmaSSfv2ur0fQi4gfk3FJZUHK4jSXq0HPjOCKtYcz1GVp1fXYju4mhL9CykqWxwd0+J855B0M2dOzxBcEbCvTnsaQcnHIUzrJHHFN5h1MZkhLYVmFA9sNpg8AhRDUCTgjmiWjDQ30fh8dTp+ysYyW9E/xoniL/b92gnxKateItYu+k11nDSxDHhjoQ958tReRDKRZA0m3b8A1+A2+zW5Vq4T+yXGLuIRCx4cVM67TMRuTFWQ5xy2q3px+K1dpDwdPhSns0ahLPUTZ3hTw94zjqNjdwqfSOlFXHcMztk85XVXZOPp8Y7JbhqMyEXWpcOVaiTqfGE5bLCa8CF2WQ6Qz9eUTnKMD5JTyNYXtWLMsA22Gr+Kwnkor1sCWqLePwh5SicW4j9GdkYnaQyA/b2SDtAMB9JaOSx+VTEOPMXGjZR+yeiuHlx7Ex+l7Y0mAitJxjmUxKfb7wNkzFefB+z9VecMOPn3pv7izf6R3Xs0fTA08huZAwTzJousdJChY7IRj9ysGZYFRM/JhmKVGN/nugfaDrnPsVQZu43NDW7tI7ZK9ESzAoeen1O78J7lCjg1lwyvQZEuw9pM6ZZypNlv3055c2a2KQNgHBFiTKip4Dn0IhcjPcYYjR0gEdhih5gnH40CXFR19lp63ly2eHZmdre2u
 uqB2qR+7
 4zuAPeunbGa0CgJtTCeZQAcMSvmojO/AbxjN+vjReU01rOHvsRm4qnMSYlCHDM/uT0lsOK897vNQLwD54IkQBp/VoWfXZ93Fw2gVLF0o1vu+BPUUonw0Td1cEPllRmeBbouzbzG6A/rWEMISr5MYYnIht4/8A8QGtOhoASZhQo36Hmz6MKxGAJEhdEJOZbrjHMHC2jGOT2/V5XKvWNeI7Hyac7G5PBITL4KOBNzkCxTarWkOl/AAPirqIb/r7yHXYi+H0QO3QXsFTovbW/LnyJVspzgCW4c9d0cJRzs66VCjgeWrr3wmaZ2ZArIPgHam7HyevFU9RBhC8stLqO02JXr6domVJr9CLtv7B6866R35FaxVXaE2BP1Qq6YYR7BKrM4LqZCiU+peI4Uwz0Nfo6gbMFzv+su2e1Wl/zZSegN/siG9BPGkMMm0f8Ot0c12IOtot4lhOTjuejjbSgEKtnQAqfJRRQPhhZ3qLEtQLEGOURrBXPWSSzbKBbSkz5bwcy0KbheCseHZkhd2OCpxgdmGF4jc5N7CmOfxdC2Y5zRjuZls6UOsJUvrz+b0E6gNlBvQi6Q7/d4euS0gTq5iSJt6rP5hlekxZvV1Ofj9GR6jstprKdmLa+r4v+Sry+XrBEA2GXdO8cMb5AQf0lx9Rt2cDgQbk+N7M11qoz8P0dsH8PzYoCwCXYlPxMTwkZtc+2QR6KxSANnrPK/PEQD15CUNmauQpbLFGQsWdKZR3ozZ/e2P1GBNBfMcpoCjU7Mao/EFDKk626qKLsYbWYnCNsJEPfgmNERcJ8YAVsiP7OB8R5aM=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Replace the cmpxchg loop with atomic64_fetch_andnot_relaxed, which, on
systems with LSE atomics, should end up as LDCLR.

This is somewhat overdue. In recent versions of the architecture, if a
system supports FEAT_LSE, forward progress guarantees for exclusive
monitors and cmpxchg loops are relaxed.

Mechanically, I would love to write test_and_clear_bit_relaxed(), but no
such function exists (test_and_clear_bit() has full ordering, which is
also undesirable). Implementing test_and_clear_bit_relaxed() properly is
a pretty large change; use atomic64 instead, as pte_t contains a u64.

Signed-off-by: James Houghton <jthoughton@google.com>
---
 arch/arm64/include/asm/pgtable.h | 14 ++++----------
 1 file changed, 4 insertions(+), 10 deletions(-)

diff --git a/arch/arm64/include/asm/pgtable.h b/arch/arm64/include/asm/pgtable.h
index ce51c1b9be22..4285b7e7a6a7 100644
--- a/arch/arm64/include/asm/pgtable.h
+++ b/arch/arm64/include/asm/pgtable.h
@@ -1252,17 +1252,11 @@ static inline void __pte_clear(struct mm_struct *mm,
 static inline bool __ptep_test_and_clear_young(struct vm_area_struct *vma,
 		unsigned long address, pte_t *ptep)
 {
-	pte_t old_pte, pte;
+	atomic64_t *pteval = (atomic64_t *)&pte_val(*ptep);
+	s64 af_mask = PTE_AF;
 
-	pte = __ptep_get(ptep);
-	do {
-		old_pte = pte;
-		pte = pte_mkold(pte);
-		pte_val(pte) = cmpxchg_relaxed(&pte_val(*ptep),
-					       pte_val(old_pte), pte_val(pte));
-	} while (pte_val(pte) != pte_val(old_pte));
-
-	return pte_young(pte);
+	/* Atomically clear PTE_AF, checking that it was set before. */
+	return af_mask & atomic64_fetch_andnot_relaxed(af_mask, pteval);
 }
 
 static inline bool __ptep_clear_flush_young(struct vm_area_struct *vma,
-- 
2.56.1.839.g22a8290db9-goog


