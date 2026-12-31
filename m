Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AA13B606A31F
	for <linux-mm@archiver.kernel.org>; Thu, 31 Dec 2026 02:23:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=LvphIBxP
Received: by kanga.kvack.org (Postfix)
	id 89F016B05B2; Wed, 30 Dec 2026 21:23:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 84ED16B05B3; Wed, 30 Dec 2026 21:23:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7657E6B05B4; Wed, 30 Dec 2026 21:23:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 462A86B05B2
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 21:23:32 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 6A16F1C4504
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 02:23:31 +0000 (UTC)
X-FDA: 85602681822.06.0430126
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	by imf21.hostedemail.com (Postfix) with ESMTP id BD9F51C000E
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 02:23:28 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=LvphIBxP;
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf21.hostedemail.com: domain of songmuchun@bytedance.com designates 209.85.216.54 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798683809;
	b=VMJCZ+DB9RsF/jfYR1p0T3q1TqzVVU4YY63KHVYDeG88q7oSJ8Z428ddIBxA6WlDXdo7Gn
	+SmPiDMUU8+LPnzOTwVgB+a0toh9vKu9JOS8pzqapMGwFxow8RVD5naphyB+qsJDCu3GWC
	h+yo6V6yTWm+Jk+If1SssEuYHEMtMS0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798683809;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Tc/UA3C5t0q0mxCHKZamCQdutpsnT6/HNEi07XgkhM8=;
	b=xacf2uKQ7ba26oCodFl1vJViNZgO7a8BYwiCuHwc8VV3YjCMUeAZqmoUrzRINOq77yC4ZI
	zuHBbnvNujBYgAzIMkq8OELaoyUtBxWWKhVdFohqHvlufEI4JJkcCrCTKBrS6ZTp7yorbh
	sFETJAgaJarGtHtZ3WEIOgDX9VM+Cks=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=LvphIBxP;
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf21.hostedemail.com: domain of songmuchun@bytedance.com designates 209.85.216.54 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3bb70e0be6fso4943099a91.2
        for <linux-mm@kvack.org>; Wed, 30 Dec 2026 18:23:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1798683807; x=1799288607; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Tc/UA3C5t0q0mxCHKZamCQdutpsnT6/HNEi07XgkhM8=;
        b=LvphIBxPIVYgl23ViBofFdM+FNhfUnhQvwGeaQ7e/QQn103Z6Ma2xb3jtVVZ49ffqB
         DA3FwOEd8+GS1RW1HIAfu2NQt+iK5juYSznG5IpEA5gjL34ArGHnoTGeR79LIMm7YtSZ
         DGQuUk88zoDRbsoESnOkYBRDuzZLnn9SGtq7twywtUSWip7UvK8jn6GWLBYHAhKsp2Gq
         TwTv3m6ryEoAEF3fRJ05V1udE2RPcYFHyENCryoI1ojKEw0w0FYtKiW73TdGahh9YWtO
         gSBWee0W/LZV5/sMDRLZQI393b0wyffA7pD+NJd41os8q8MKBgrudkf+pknBHEhFV9Q7
         rTjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798683807; x=1799288607;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Tc/UA3C5t0q0mxCHKZamCQdutpsnT6/HNEi07XgkhM8=;
        b=pY2KHC2ene3lnEtLlgdSN7rFvyNWx75oPpYeYXN03YDj+FvjVCShse9R/i/f9Oh1TQ
         lJtXq48c717QPK3o/6IzX1XCsdYyufWPzOW3e9zg+i3Znq/WhQzUMDJUT6CZ6HUPhVPY
         O+LiEkOwaPkocxNQ51SkUus1W1DOZMN4kgHKQxEF1awh5CKC/HHlSVaMZvHYYiZ+P5yU
         nMPW9WbDY/toLIC0/gBhMto3wQnXgg+i5ZDnxSQmiwfFpR4B06pqwzqRtEWmQeZVJhNz
         TGVsdoKGgvSoIQmpWHr3RMg9hnCklVp1nqRZPEFxcIj5Dxsjzt1KKjXTydChANj2FEXM
         MUBg==
X-Forwarded-Encrypted: i=1; AL+hErHnoxu9UWQtw88fsfcjK9T2+FJbVDn/cSF/SqEgnkEbQmeUCsshgmgJBMF84ggwFa668LmkjGRSKw==@kvack.org
X-Gm-Message-State: AB4q+uE6b73qBotIQ1NorIa+ScIvPswayYu5k5FmE6WkUsl4h/ZBWUNY
	1GFzcR/tr6MkcSrDs9xl6e5BN1PjeK0t6Wy5qdththG8hR855fIqHUxC2KoKCdynnXA=
X-Gm-Gg: AZFdTZdggaqZKY1RFpPpl+lS9DcbJhv3APtD7XMTqx1OE1sQrDiL7CFaawAreqeniBR
	IhaZgFF8xkzdMRe4zho5eNbtZfJR4TeMXgHvMxgreJJ7+ArJIeN5Iatvy/47FXOyb9pEvVI2BLv
	xZQdWBsw/pq/zLsv87MRPzLdYsDNv7ffieRzQwCuqunvBMkqz+2EfKXK2sMatlFKEg8K6Ho354y
	0+uDHamOIwFKxSHFNFFddPRTShyMURs7MxijUCAB/eTDFWUvXDSyc8I1Dl58LTKHqx4rEATPFWK
	dwZAkRmwvlMQffgNc3eFn8srr5R/ewUbJb91phltecRcj0zhX4j1FeFM573kZFERNaMhTDSWK/N
	hxVD+QvN+mI4W7kAga2MSKQC+zbqzYceN4n417KXXHHDObHJqijHT3PtWHF4kmwes0TGb61GRW1
	lE/aO06SdrgiJla0Y4RErg1gnYQuWlCS7xkw9sm44AGp7iEB/5JL10dwNIBoVJWCpIdeQ6AsAKX
	Tq9YMW0dkJGkEdi72YAok2louNSalYfeWNjz50PeLYW3ugqUG0UfRuL5FOFaAt0OCMuoYOQxVX3
	D58o0Ix8QUBE4oLXmWbthpRwLVW7RWJzkBw4IBrmVRYcNfTy/0lBsqwHamMaE0fggOgTHk4yYng
	ad+UGmSFF+j3zo/rSQQ==
X-Received: by 2002:a17:90b:39af:b0:3b8:d7ee:8fbf with SMTP id 98e67ed59e1d1-3bbbb6b5b45mr23656640a91.32.1798683807132;
        Wed, 30 Dec 2026 18:23:27 -0800 (PST)
Received: from n232-176-004.byted.org ([36.110.163.103])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbd176597dsm44409143a91.11.2026.12.30.18.23.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 18:23:26 -0800 (PST)
From: Muchun Song <songmuchun@bytedance.com>
To: Heiko Carstens <hca@linux.ibm.com>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: David Hildenbrand <david@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Lance Yang <lance.yang@linux.dev>,
	Qi Zheng <qi.zheng@linux.dev>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Sven Schnelle <svens@linux.ibm.com>,
	Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
	linux-mm@kvack.org,
	linux-s390@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] mm/sparse-vmemmap: reject unexpected PMD mappings for HVO sections
Date: Thu, 31 Dec 2026 10:23:20 +0800
Message-ID: <20261231022320.2555944-1-songmuchun@bytedance.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261210115613.2684136-1-hca@linux.ibm.com>
References: <20261210115613.2684136-1-hca@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: dzj7r6yet95na6dsxstrw7zc9yjzpxi5
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: BD9F51C000E
X-HE-Tag: 1798683808-874299
X-HE-Meta: U2FsdGVkX1//FAKGXMmTEnZxBzGSRhH2MzZt7u7ry931d2H5lHFxhpH+Jw9Ym2GHRJXgcfNkY4yM16qUrbEHkP1FKUL0l04DtJckV8hRGAyviL2depKN0GEkYJYHlogGyBKze2ozSc15woeYFf6mI886ILIdMy6A22SZpCQ+YqKGpDs7eVazaOExaN7+VtAKJBU1E8Af2MT5qqpsKXxaxUjv7CKfr1ClkH1yv6K8IP9hLeSlm5+auJbktkTyt0LTqnYi+gv7bc6NU77vDR+9gYXnQ3E6zMUlMxT/IXMS/OYZQWYZEk/2gYpRciDYaB/R6zIjjg0RbHhoWDg8pj2SxvZ3SejQx4NUBGJyXy1rLB4/JhEQK6rgVDb8cQqB+WbTurlkMaQAiOIDR7IcGxWcPfttLBqjYH8+Hd2Tz0qKEj3AnayeLNejlAp4YGUs/0MgXiXVFf/rABXR6ALvG/FqiJe9x5OVoSwpm8G2xtfoe3O10IC9ZBFOboCLE5OkXa7j2P/Hq3bTFItDZCvpS0RIf8AUfyn33QWpCs2LWyF9FVfOOYhJFPT2bpnlNaTfEoNZ1oEWVtw8j7dFokVWz67RQPfnujQ26ZNuFWBb9MTsH8fMZpVSdV5t9tTR/vZpPHuplR98HW8nMon1eBzMDaa7rxTRN65/8T3QBS8L8AKlKL5J3LRq5IYb1kpruzXZThe37VG2glajTwwy8YIsVde80OpqDxbH9PeNPaxSQgLOc2SItgAyoHcT2jXr1IgjE7/Kf/UbGiFRhVqH2WnforBDGaFEBkPRh8iXqTa4ucDsVhvMJYIA5Uydpnl8z45SdDL/pjUk5s76Fidwo5cpRZkqXzrzpLyLwhfzaVCufomjCYKxLONgGu3wcRaiOcebXRdKXNqzNVddb1v/FoD0NRxu7NYevtVfeSmn8fCgjKRZs7icnSCGQK0q3hz41z1JzY5VJNuVEIg7J0TIvl7ilUN
 XlNgNCG2
 zYkTaKBTsnTaEkz89EhBqP/xUI22N0ZQDrYKY2ITkcv94d9X9Ne1f9iCm95/G0Cpo8S5CYToR8o6A6NeBRLgbd3jQQyIO0hOPmeVh0j8V+xwmGZ3gBNhdepRUFTCNFFeEOC0bUdoql12TcHmNT/Yr15LaAVMP7sP+T1AbWm8EQX16nVy91vEhgbHrob49ezHzMNvq5n9xXGpsUTTEEgcTUP+BX/8VIwQAt8c7favt8DD78rMRFpggHEpeVJrkj5y8W2mbeFZe6N0BNj+ZpMiKP4KndMDoj6tPUAx4HgteQuN+RfPqazOPW0PVlShEZfkBX82UQDj3iSt0GAUHMgl9LLyRXZbn344SCX/L0y5Tuk8cjPNbC1GdHbi4FOOe2oD9/3vuiGoLvJbjli/OKhZnKFaI+QLZKJR790zWpsk7d05H6H5PztSOoSod+I6M8E2hU+tSTtwh7aQ/BBEWvSEMHzZ5EolSWKWVJKcXfrZcXakpwqT/WGzCBRH6CYuMfMkxAKf3mmjaQeC+k18ckkMox373iyjc01X5L16+
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

An optimizable section can span more than one PMD even when each of
its compound pages occupies less than a PMD of vmemmap. Finding an
existing PMD after installing shared PTEs can clear the section's
optimization state with read-only mappings still in place. Later
struct page initialization may then write through those mappings.

Reject an existing PMD when the section or compound-page vmemmap
covers a full PMD. A neighboring section cannot account for that
mapping.

Signed-off-by: Muchun Song <songmuchun@bytedance.com>
---
On s390, the vmemmap for one sparsemem section spans two 1 MiB PMDs
with 64-byte struct pages. This patch will be needed when s390 gains
HVO support.

 mm/sparse-vmemmap.c | 23 +++++++++++++++--------
 1 file changed, 15 insertions(+), 8 deletions(-)

diff --git a/mm/sparse-vmemmap.c b/mm/sparse-vmemmap.c
index d67272e20b3b..80ce48404287 100644
--- a/mm/sparse-vmemmap.c
+++ b/mm/sparse-vmemmap.c
@@ -357,18 +357,25 @@ int __meminit vmemmap_populate_hugepages(unsigned long start, unsigned long end,
 			unsigned long nr_pages = 1UL << section_compound_order(ms);
 
 			/*
-			 * A naturally aligned HVO compound page covering a full
-			 * PMD-sized vmemmap range cannot share that range with
-			 * a neighboring section. An existing PMD mapping is
-			 * therefore unexpected.
+			 * An optimizable section is populated as a whole
+			 * section, and an HVO compound page is naturally
+			 * aligned. If the section's vmemmap or the compound
+			 * page's vmemmap spans one or more complete PMD
+			 * entries, those PMD entries cannot be shared with a
+			 * neighboring section, so an existing PMD mapping is
+			 * unexpected.
 			 */
-			if (WARN_ON_ONCE(nr_pages >= PMD_SIZE / sizeof(struct page)))
+			if (WARN_ON_ONCE(section_vmemmap_optimizable(ms) &&
+					 max(nr_pages, PAGES_PER_SECTION) >=
+					 PMD_SIZE / sizeof(struct page)))
 				return -EOPNOTSUPP;
 
 			/*
-			 * A PMD mapping from a neighboring section may also cover
-			 * this section. Reuse its ordinary vmemmap backing and
-			 * disable HVO.
+			 * Otherwise, the section is not optimizable or a PMD
+			 * can span multiple sections, so an existing PMD
+			 * mapping may be ordinary vmemmap backing from an
+			 * earlier population or a neighboring section. Reuse
+			 * it.
 			 */
 			section_set_compound_order(ms, 0);
 			continue;

base-commit: 1d13ac1521613f14596217d28de93389b3cd2924
-- 
2.54.0


