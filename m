Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1CD3660A381F
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 03:27:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=K7bNvIDy
Received: by kanga.kvack.org (Postfix)
	id 27E8A6B05BD; Fri,  4 Dec 2026 22:27:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2564B6B05BE; Fri,  4 Dec 2026 22:27:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 16C126B05BF; Fri,  4 Dec 2026 22:27:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id C1A186B05BD
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 22:27:15 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 3B314C020F
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 03:27:15 +0000 (UTC)
X-FDA: 85508493630.08.ABAB12E
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
	by imf16.hostedemail.com (Postfix) with ESMTP id AB079180005
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 03:27:12 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=K7bNvIDy;
	spf=pass (imf16.hostedemail.com: domain of songmuchun@bytedance.com designates 209.85.215.173 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com;
	dmarc=pass (policy=quarantine) header.from=bytedance.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796441233;
	b=bTSzHvQ90hY/66V8pQhqLRamx+Gljzk6gLP0ugtqUxUoSd1CQ/E63QuAwYKCkxhNtOZ4Ng
	w0DagWXVRnpKF2OaJE7HXd2L0g6yKRoPlVq7gADRtk7SKupo4FzETS5ZnpirywFxS+/C7J
	5YoZQG7zjhdSivqmPv84ihJlmAnQoh0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796441233;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=jxvPxTLRjF5GbnEg1pR24BFhzhOpLBoRBU3Xue2D5wY=;
	b=ZrKExJWgFxO0I+5UziW5j33gGrHfluw5+bHVYkSkGZsl6bLX0afdqywqfpqtOew6C4P411
	PZi/KhC3rQNMi8xgn9O6emzVCZc1MS8/mwGHxPq5PHSKMs8thlpLSEO3KkfyBVsSYP14/1
	/hhBdMH/ZDm3AL1pwxPykgO5sVEh0S4=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=K7bNvIDy;
	spf=pass (imf16.hostedemail.com: domain of songmuchun@bytedance.com designates 209.85.215.173 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com;
	dmarc=pass (policy=quarantine) header.from=bytedance.com
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-cd62c570b5dso1229917a12.2
        for <linux-mm@kvack.org>; Fri, 04 Dec 2026 19:27:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796441231; x=1797046031; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jxvPxTLRjF5GbnEg1pR24BFhzhOpLBoRBU3Xue2D5wY=;
        b=K7bNvIDybWEvBCBHuQSrOmw7+vZyQk6ZQHLAKyMVcQaWBMP188W9GCYKHkEcRnXvRL
         /CLCs6o/tW42IYx2vsQTTVySMFfL3HwfhNZb9U8diuGF3vronzianrsIrfht7OpDq75z
         WW+hH+kYn4LH4QRePvHd+1UOwD9iHSHBnyFXMOsJ3H1rITIfxRVM0oE4qKOyH0eOVXfM
         6r1++jGHgs489YdFzAuiVxByi2RSDpMwMb1ukEY5MEezuN86p4dqqX/VJuAnVVM7N8T4
         DYTxiFYUxTOZUfIdm0HdunDKH9qyIZnky/KbzLUg+F4WpEfA3qEK4cr3fcgkNmvOSV2p
         ogKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796441231; x=1797046031;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jxvPxTLRjF5GbnEg1pR24BFhzhOpLBoRBU3Xue2D5wY=;
        b=PpRWlL8aspOnj8V+A/Yh4hEM9q2CF3GvN2N+4GoG39xUDxI3Dp0ZbgnSrhbUnEcrce
         K3tzmEQv+WXOW1DQXqv7Dmkf/JiSDFaeoEAnbCNEvwZnqc7eUXHe9ViZwYyLAc+91RNm
         rtmh9P/+/j7WmgvVnNiajqFUNftfBUB0dTB+2Bq9K3+m19km2LJKgKH/hcFWIKfBF90Q
         ZegRoo3m3JfZCd/8X4oWKoGX8oRwLFgi5hsxB9f/i6042b+y7mQ3aol7E44a2klwxZIR
         EV5Z+i79/ISP1hBGWND+eiRrp2jbY67T2pjGEAYEP48nTe3m7wZD7/Z3S0GxpE6VfYRs
         pRKg==
X-Forwarded-Encrypted: i=1; AL+hErHNEoex5EaSrHqieA3k9aV74G1umtB0LfcySYRGNN6B3hRp3vcW0Y/fSgootJASLzczCCdhHgRzbA==@kvack.org
X-Gm-Message-State: AB4q+uFkRN+iB3uyhLFqPvSn+VOhLNZGz1A2KlCgGMay644CmeWPV7Qb
	ahOWowxLxb5n4hnwSyHMvp7KnS1riacd5+1QBF+QvTFUJmNpBMw85nmaZ8cHoO86O4XgZF45+vz
	S2O2NFAo=
X-Gm-Gg: AZFdTZdDOg+yz0P24EkmN+p1xUo6BU7xk7NB6AzSiyAYkknyZSbQySPMTkBrubzczU4
	E80quxNpv/m7zf7PJs4x2+OXSUhPmNbral+OTWsqBwxCGHXE8WNJCfYawoQt2IDv3hM5eiB+3rC
	gWkv6wKNdQ6XNxthXAkyUj2BMYbLXdO/yBIiwN6jRmhgxalc0ENAUBINPOuuG0mK6D6n3vMG1TI
	0iIfKEoIsSNpB6rMEsXTrgHtKpVEK6V3kc1/Oud6iETUFt5zkU6LpX0HTGbw7quYzgN7q7ecOvn
	y3pjDw5Ejohh0m/hg2jfpJSaqkKE4TUM/sw0fIvKHTLXkUdJR7L6Z6k8Akj2uXck76ZPGit6WZi
	uuetRKAnwzGUW+YsabEZ+bDHfl2U1xCnTQHis8ZW6DLNZp+FRgd48qx5SdbFMPaaCf2ENuSeK7M
	CDj+Aj0Xg7EZ8m/g5LMBbSr+VwBEuqgD7srkgLCKWETJ8IN90vWxo2L1INqXV9BP9do1mz5GWfi
	q5qdK3jTn3+KaleFU8JHapu0nfKXL2uOSCx0jhO8RE905cu69TVGxJxDmj1e1BpoTCYYoh2THPI
	S53hPEZ/7I2tB6UxTwMujfLIy9jfDVPFnWdVZtk392m16XP2Kx2mVkQ=
X-Received: by 2002:a17:90b:590f:b0:3ad:ce34:f63c with SMTP id 98e67ed59e1d1-3b5e067d7b4mr3407971a91.30.1796441231432;
        Fri, 04 Dec 2026 19:27:11 -0800 (PST)
Received: from G6L4RL2QG9 ([2409:8a00:1832:6900:bdaf:c63b:725e:ac60])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d10d06sm12774893a91.3.2026.12.04.19.27.06
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 19:27:11 -0800 (PST)
From: Muchun Song <songmuchun@bytedance.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Mike Rapoport <rppt@kernel.org>,
	Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: Muchun Song <muchun.song@linux.dev>,
	David Hildenbrand <david@kernel.org>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Ritesh Harjani <ritesh.list@gmail.com>,
	"Aneesh Kumar K . V" <aneesh.kumar@linux.ibm.com>,
	Pavithra Prakash <pavrampu@linux.ibm.com>,
	Lance Yang <lance.yang@linux.dev>,
	Qi Zheng <qi.zheng@linux.dev>,
	linux-mm@kvack.org,
	linuxppc-dev@lists.ozlabs.org,
	Muchun Song <songmuchun@bytedance.com>,
	Chris Down <chris@chrisdown.name>
Subject: [PATCH v2 4/7] mm/sparse-vmemmap: support PMD mappings spanning sections
Date: Sat,  5 Dec 2026 11:26:24 +0800
Message-ID: <20261205032627.4745-5-songmuchun@bytedance.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261205032627.4745-1-songmuchun@bytedance.com>
References: <20261205032627.4745-1-songmuchun@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: AB079180005
X-Rspam-User:
X-Stat-Signature: rtw1foq91iwqu74aykwtigx3o68mkdna
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796441232-351900
X-HE-Meta: U2FsdGVkX1+ku3bOfCt1Y3c7XxWtRZ4S/lAB+Fw68nDb/kKUOHbGvEB3q+Y2O9hSedcjb39Hp+KoxJs0UW96uxhNMaIWTm5n+NtanhTOWcM6UFOjOM7DAeqcingLKKS1y8HYDC/u+xMq2Ijite3CeFxrKOe9tNMiFt8A8old1DNX5ZBghXSvwKWXc877yzEDT94Cf5HtPVtNEx0zPGrULPSn1chB/nrXN5JIHKx14N9jv5gPLi3SM4/2XPbnqS1XA76J/a9iadRoK3aXZOvbguLCl1XQJuEzbDuo4HLSQD+4/oL7hAgDYMGcYRUombuCXSiC2fwfDZRe3TxurbFfeTsANupbQz8dbrPB3PrlmvS9xuopc6060cbMNM2zyICvcLCNMI3RBkUxvHi7dZRVNI6hrZ8sNnYlM9LmpH42U6cE1NQZQpGB/DwyahtbDgPYs3tIDfwVn112AbT2AgPKFBz5/WV54TvVvSATn0xVJI2d2kANcfG3hjRx5fWDmcRQYoMVPG5E9I3do2WNVX+n2OZP3I8k8ee5D2v2ZgWiMMrlMVkTwZS+eN9QczXmqSbRBPTMcqHOjLI5rUc+FgxCRSDX7ltG1ZsCnNpMVLE7E34xXGtu4Mdz9b2X4pFGakg+5EKFVQzZr39RuM6gVVEwERwHpufZ1yJ4paFDqEWYfyjJV9ds86yz3x81aT5Ll8hkeKkU117QUYlJ4S9UtnadAVyA9XxSVV0UPlmS4T4SRM05xzTEV6zzc+XXOxtYJkTL+jo/wm5WUfOWurx/zCUd30MMN8AKFE6rTkxm444FebZthjy1OtdTb5DrDZwGxea3GjnPyvPzO6qGJ5fzM8cG7whs1fe5U7uhgll/95/6qbt8nb0I+G2X9wDw2Z2U7CYqI1D3yPhes2+bue1P8j0C2mHmyji9MFT9HKhKzbn3AodA+CeggP3TZ1rLgSbj1ITikBOPTzAbdo20oaX41rU
 WIxKlOid
 TYRjSOvttwfd6HU4GlHcl+0Y+3zc/ihgRh8LVXvcUqVO6b5/bhEsgOquJ73O+pT3ZyuSV0WaaJ/wA9s+TVF5nY0rLX07PrGtrkbsFeJhZ63QhuMAxKMXzd2Rv93JNmGjUJhRIybZSZrf9j+VBmRekLg/GlOhn8ri0TU7v1jwWsKyPoQU/dzUINUMHsUF+AhVy28OE4PJRaG3GL0iyRkBglVc5+XC/HV16KEYVWp1TJYTUPQ+dY1ur81JCLy17IHwmx4Jrl2AWW4XN/tbGGmVVwO/l1zkTUOZd7n8PROCThj8pG4VXYG2CGdwqronkqkOC41oYzLKdBZmU7MrcHpxFArDra1b0G/oyAIdeDKBb/lvKm1TrvX6QZ+MZa7znmEV6jmGBbNJhxUsXwghuFs/zeOvf+dYphPC4OUbqHqvQU7zcW/fKbdjAaa7IeToHZzoFUSAN//G3s6A4eBQXNBNXhIo0s1FU8sLidFiLQr7wtzLV9goylAETOxFf3R3iTP3SpzaXMjnpteaDhZbUIN6YpCcN4/HNrW3DG4doiXbouwsQEDlZfAadmQtTVNInDTTHn/kb+T1MugsRZn6p3F0Tw2P9KxJYpGesvQfqW2ZK82YhcY1OYatUWNNHQw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Some architectures can use a PMD-sized vmemmap mapping that covers the
vmemmap space for more than one sparsemem section.  When such a mapping
is created for one section, a later HVO-capable section covered by the
same PMD can find the PMD mapping already populated.

That PMD entry is ordinary vmemmap backing, not an HVO-specific mapping
for this section.  So mark the section as not HVO-enabled.

An existing PMD mapping can be reused only if it came from ordinary
vmemmap population for a neighboring section in the same PMD-sized
vmemmap range.  If the naturally aligned HVO-capable compound page spans
that whole range, the mapping must have been left behind by an earlier
removal path, so warn and fail instead.

Signed-off-by: Muchun Song <songmuchun@bytedance.com>
Reviewed-by: Chris Down <chris@chrisdown.name>
Reviewed-by: Lance Yang <lance.yang@linux.dev>
---
v2:
- Collect Reviewed-by from Chris Down and Lance Yang
---
 mm/sparse-vmemmap.c | 19 +++++++++++++++++--
 1 file changed, 17 insertions(+), 2 deletions(-)

diff --git a/mm/sparse-vmemmap.c b/mm/sparse-vmemmap.c
index 9bcde4f69523..2dc0b3533c3e 100644
--- a/mm/sparse-vmemmap.c
+++ b/mm/sparse-vmemmap.c
@@ -459,7 +459,7 @@ int __meminit vmemmap_populate_hugepages(unsigned long start, unsigned long end,
 
 	for (addr = start; addr < end; addr = next) {
 		unsigned long pfn = page_to_pfn((struct page *)addr);
-		const struct mem_section *ms = __pfn_to_section(pfn);
+		struct mem_section *ms = __pfn_to_section(pfn);
 
 		pgd = pgd_offset_k(addr);
 		p4d = vmemmap_pgd_populate(pgd, addr, node);
@@ -492,8 +492,23 @@ int __meminit vmemmap_populate_hugepages(unsigned long start, unsigned long end,
 				return -ENOMEM;
 			}
 		} else if (vmemmap_check_pmd(pmd, node, addr, next)) {
-			if (WARN_ON_ONCE(section_vmemmap_optimizable(ms)))
+			unsigned long nr_pages = 1UL << section_compound_order(ms);
+
+			/*
+			 * A naturally aligned HVO compound page covering a full
+			 * PMD-sized vmemmap range cannot share that range with
+			 * a neighboring section. An existing PMD mapping is
+			 * therefore unexpected.
+			 */
+			if (WARN_ON_ONCE(nr_pages >= PMD_SIZE / sizeof(struct page)))
 				return -EOPNOTSUPP;
+
+			/*
+			 * A PMD mapping from a neighboring section may also cover
+			 * this section. Reuse its ordinary vmemmap backing and
+			 * disable HVO.
+			 */
+			section_set_compound_order(ms, 0);
 			continue;
 		}
 		if (vmemmap_populate_basepages(addr, next, node, altmap))
-- 
2.54.0


