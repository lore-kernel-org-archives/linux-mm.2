Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 03F92606A325
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 01:53:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qw91swbs
Received: by kanga.kvack.org (Postfix)
	id 221606B05BE; Mon, 30 Nov 2026 20:53:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1D2FF6B05BF; Mon, 30 Nov 2026 20:53:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0E8246B05C0; Mon, 30 Nov 2026 20:53:31 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id C8E736B05BE
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 20:53:31 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 47C7680CD3
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 01:53:31 +0000 (UTC)
X-FDA: 85493742222.17.D96DE31
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	by imf21.hostedemail.com (Postfix) with ESMTP id 73D8A1C0003
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 01:53:29 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Qw91swbs;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf21.hostedemail.com: domain of ericcurtin17@gmail.com designates 209.85.128.51 as permitted sender) smtp.mailfrom=ericcurtin17@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796090009;
	b=jeeu010lo7GHMTgdpri2hkIyH8tVrgQ7zFGjw2dBaxCdBNvm8eQNrfnrsVhVHzJZkc4vcN
	hj3pra7GGQwl6wljV5RUcwlDxwdc+j7NCcRAsqIZCjfdb35+gVCu7vd3hybbuKEu/l0Ckp
	Yyfil5VSDPN3+6RYiZY7Ylknf4qzMbU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796090009;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=fOFcp9Zt3c4qHP0DrFujoZxFYsgdnHsJVoxLIAczb0I=;
	b=kPeStNp1iispiaRlRFgweg4XtXycD0s6KpZZkXihPknCFtXsLnLC8pCtfgJQ7DndvNbiJt
	tANTipe2WJBB4gi6OqQXKmliDQ5Lsu0/VLd+eMuz/NWE1maPN6WO93rGvsmoBDlz+PAETB
	qzDkM7Tln34enGZyGp/ZRDsfBTqn6OI=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Qw91swbs;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf21.hostedemail.com: domain of ericcurtin17@gmail.com designates 209.85.128.51 as permitted sender) smtp.mailfrom=ericcurtin17@gmail.com
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so142491915e9.1
        for <linux-mm@kvack.org>; Mon, 30 Nov 2026 17:53:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796090008; x=1796694808; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fOFcp9Zt3c4qHP0DrFujoZxFYsgdnHsJVoxLIAczb0I=;
        b=Qw91swbs0pk/ZvKHUy93iP5/3bU0YYORVt5u8vMDPADgH94z4ToCnccf6xpGXJgGQU
         5S8HXvIWVaWpHMGQ3+gIfV1sUdBqZBtb7caM24N1uIbdSjV0VgdrJK1yQYVqt4WXsXSV
         93x+dVyFIJHv/24EntGMTqOOjiGAKAjLmGSDO9gPYROamlKuKs6Gmn9PNhCiSJMyu9DE
         kRtkkVBfnHB6QOVZ3zzVBU63BJhaYmubVgm7Hp8FapEPmkQFblhgmcIql1JvWiSJ1lon
         ejMwOr1BVF+7UVm/mK6FcxUHoNR4+0kJla1MbI/GecGXcOEsDNHbicM/PSYoQ14Rf3zv
         ywvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796090008; x=1796694808;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fOFcp9Zt3c4qHP0DrFujoZxFYsgdnHsJVoxLIAczb0I=;
        b=ubayxXE1eQbLc8xl1GhBfQJtNCZlddLNUxTwvg7L7KjI0Ojea2eSIfQeb2rtODLjob
         39eKFtLe6Bog3Az7wDOeMRbN8neuhHAREgvkLLL9jrbZj8+hJ/gQcXrx4Z4CRo/C/GQG
         nozsy7Iq3ef4YY5LRtrWcoId7PfPFpC5lV5kSvRCPPsY2yJnjjPjeiRv5RNgIvgxRsNV
         0T9zUxYz+/zWT1g1vNYOWkw+OWrp/gh+uLuaxqdtRMyGwzmZfxWTfUASxs7pcefROJ29
         09vCnQN6sFBEcY7goTFshypkE6aLbGXWciMDfkMKTxztB3xq1kBSveqxP+Y5X10Q3qmM
         ZKdg==
X-Forwarded-Encrypted: i=1; AL+hErEluheJpvGw7Ebj82SXupOXqykzf5NZ5FrgMckdEVvq9exc3xlGiAUIEwoV8US5r/2ageg0aALzmg==@kvack.org
X-Gm-Message-State: APuU4Z+tBWbfWqz1L4gP0Og62wbcZteaV9SywKFZLvyGsMmG5rnvnn81
	1HzpHRqFNOJCs9DW0KnOXJcAmrH62T5izssnImdhIdO/URuspLVq6y2N
X-Gm-Gg: AZFdTZe+9y5I+xRPwkf1Up+fKr/Fy8WHL2h+u87n6wuhMYYXjZAyspmEiH87xzk2XoT
	tXP3dkN9pLsh6ZwQf+LxjR7X0d2Hw0A/qVhbwxWUY9v7LxooSRlXbm9RZ+H8A0kUsrFm9qwD/bl
	lbucXDLFhJXzZVLma4AlPkdXVpbJzWKA2DTOYJfThdI0flqyRH017AIXlHoH23UEgLgNbvEBhQ+
	xqHsg/hoaK3oENMVO0K4qMe4mpuSQKgUB4nNejNE9mGkSqFdfYRp7/69f0idcnHBKK5nkTTnyCL
	OLxhuPaNrCNnrtTLLw7GUtRZuZ7A7D3FXQWH6qWBLz9lAdyoXzEjL57EF/CN4m+uvGN3cE6gLa2
	9aMg1dn5m9DIuTJZRdmL8gizOI5qaOLrDsW2IUuqu9TUuNk6avYDD2cWsLNTW3Nd+v2rNDEA8bj
	0wEJottHGel97XRmW7+MqCAhl1DqZb2e2L8TaaX3zmlgQs57T02rTzEI/sUNp52PW+GsfP1ycgr
	ROXY7rkXhGq8hU082TY21PNMhwq0WP/yCPWC33368JoT1Cgbh4JrGz68Yxno9dtKkD3iE6OauqW
	rzz79tdYJGOUbdkJoh6eiuIPKS4yZcJGXkXyEeZdUKm4gp7aw7b6a6tEd9w=
X-Received: by 2002:a05:600c:468b:b0:4bb:5fd1:92aa with SMTP id 5b1f17b1804b1-4bb888160c2mr753067695e9.15.1796090008135;
        Mon, 30 Nov 2026 17:53:28 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884911e3sm1199037055e9.6.2026.11.30.17.53.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 17:53:27 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-arm-kernel@lists.infradead.org
Cc: Ryan Roberts <ryan.roberts@arm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	David Hildenbrand <david@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	linux-mm@kvack.org
Subject: [RFC PATCH v2 25/43] arm64: Size and align the zero page and FDT ptes for PAGE_SIZE_MAX
Date: Tue,  1 Dec 2026 01:51:57 +0000
Message-ID: <20261201015240.1017259-26-ericcurtin17@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201015240.1017259-1-ericcurtin17@gmail.com>
References: <20261201015240.1017259-1-ericcurtin17@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 7cqig6jomw73z48quqgojz71tknbajw3
X-Rspamd-Queue-Id: 73D8A1C0003
X-Rspam-User:
X-Rspamd-Server: rspam05
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796090009-11996
X-HE-Meta: U2FsdGVkX18t1A/tYv7esDSF0uh8GU9aDAd8xmhwp+OzF6yz5XMeXNJG8ABPBZromqRXW8y0Bi3bAxOSrQYH4BWuWHI96tn3PuE/ASC2Md9FzT+kV8tB6i4BMQHiT9JNXz5PS/U4X7w+k8EZKVEe3uZvwiWGTdsm0e04Yiybv/vZH60aOD0KDZU1LYlVzNdmRDU7lF5UI0s+/W2L7c3MtY34nAm1OEeX9bi3W8/TCp+wzp9vvB1gHhubiw7hCSB4v++HNRiq3Zoo99AvLuvI5sOIHNlb5mg5EHTwKvyRiOLSd6q5cvogueQ7dtuL58yPJH1KDg6Bb8gtXIrwsyRlKOQo+/ue/bjkf60cCZflo8l3YYytuOFB98sXsN+3laaa8YYBJD36CIzl7ExPYCPh5YYcwyFqBQnmwWz5LjqaYm03c1yc6i8yKu8EY5qo+0MNDVkTtIMBCeEbpn1VnZgP6zRS+QXCru5ag0O6o7089FZYDRu4XUW2zRb+tOODrOCx43WnEmEZCr0AQu8vht4s6W7lINN3Mof87iCAlmgR7Aa2XbacycMCBFqjiiA1k7zlgwYEZu485lQ+UOHhB+OdsA62g2+tPnFw4QFGyrUtTN6pyFbcCjxHwgdX4ANhOrsUTw7FkBpb+7FAw/yncDkYV91t65ZhAd9ULoKkneHDr+HE9FQkzZ60h5Gqal+Yy61nYwKm2XV1Ri+d8jdlEtcM+3E8ptUwJsuPbJxZWWMj8N/dl+3AO53shgtwzQAjPx+Y8DhgvKX8EhCuk9a7x3Js51Xy7/KqrUpodUAP3kTHxZ2FM41JIsx5nn3nrsKBzkHjYCK1/E/cSqyAJim1KztYeTp1M3biAuSEGQytva2Rwx/0t6uGk+kZ/SEbSdBmwdMZF/ImkciTkRPafn//MSl+xy8fqBCO44PWtMXxJzJFJc91Qk8rroA+eS3dZTp8WVtDq6FYNoQb/wOyeiW+v8y
 4i93lt0K
 jCKmexmmqBGsg5I3anpKlQj+MJIQvYTo7p1DBPDu7hf4jOKatNtyGz5E2ZYTEEFJnMzLILAxbu0jc5Wd1PIh/fZBdBny9F/XDJEEchjHR9A6I2GZrGoB3qVfAisHeWFoNCBwEaAON5/oVyLKNP0YC4iLXb6ngrCfw6Idp6r7SMQJU7KyJQEamgSH1r9FnSWHJnZTDh55j6eVdwWDOH3bk0ebpJQc3WaNsZS1u4M+MWRh7VMP0gu7t3qKygqlfM1T4WX95cHVT5KShKOzDQYGQqrxc9WUNP/O/T8URvSEe+5dgrmhnW7tPiMojqJ5pySM6GLJoDkeksAW0gtK3N/6RD1pVxJM811Lj/lCPzgDaXiIMEFL6daABU+jFcYyyskBlttMzfWgz6ZeFgAI4aH/B6WrHNM+cEIuOQgjYdcg32pI/N3V75ymemTCrt/PgxfkRjnTFKcF/ESMumZ7mbtylttcxCqKBQzQ0/ARB+QA3qM71UtvZuzeUMo3cZOsPMwMakX/LQ5qnJcQKZswbbM/6SsrYJDcoPgl88CLCBtnPGmpx6qTBVuKqwzxLtOlnr+GGCZgsXOZGTZGd7BvQDqWLOXKKC8t8CmamOkJyqla4o5HyZkLj8OHmpfM7TuGvA5xgm7z5b72uBEbxOGwH6kGAnmCr4wBclq5ORwOP6DLdb8jJlGPFWXzifKwFFBg4coXMh1EcMfAuCblvq5eZ2498OTktZoVuMIXEPgft0QdPmTLDxq/NSMSQt1tN90DY+YaQLbLIVeMQQepQKLH2NVZSrF5oaA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ryan Roberts <ryan.roberts@arm.com>

The zero page and the page table buffer used to map the FDT during early
boot have to be big enough and aligned for whichever page size is
selected at boot, so declare them for PAGE_SIZE_MAX instead of
PAGE_SIZE. This affects empty_zero_page and its declaration in
linux/pgtable.h, and the ptes array in map_fdt().

For a compile-time page size PAGE_SIZE_MAX equals PAGE_SIZE and there is
no functional change. For a boot-time page size, unused memory could be
freed once the page size is known, but that is not done here.

Signed-off-by: Ryan Roberts <ryan.roberts@arm.com>
Signed-off-by: Eric Curtin <eric.curtin@docker.com>
(cherry picked from commit 5394b3c8ab37b41a0e4943c2b0f8220fc63a07a6)
---
 arch/arm64/kernel/pi/map_kernel.c | 2 +-
 include/linux/pgtable.h           | 2 +-
 mm/mm_init.c                      | 2 +-
 3 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/arch/arm64/kernel/pi/map_kernel.c b/arch/arm64/kernel/pi/map_kernel.c
index fa3549701927..16f12fa8c890 100644
--- a/arch/arm64/kernel/pi/map_kernel.c
+++ b/arch/arm64/kernel/pi/map_kernel.c
@@ -213,7 +213,7 @@ static void __init remap_idmap(bool use_lpa2, int page_shift)
 
 static void *__init map_fdt(phys_addr_t fdt, int page_shift)
 {
-	static u8 ptes[INIT_IDMAP_FDT_SIZE_MAX] __initdata __aligned(PAGE_SIZE);
+	static u8 ptes[INIT_IDMAP_FDT_SIZE_MAX] __initdata __aligned(PAGE_SIZE_MAX);
 	static bool first_time __initdata = true;
 	u64 limit = (u64)&ptes[INIT_IDMAP_FDT_SIZE_MAX];
 	phys_addr_t efdt = fdt + MAX_FDT_SIZE;
diff --git a/include/linux/pgtable.h b/include/linux/pgtable.h
index 66d369870a74..e3544dd7871d 100644
--- a/include/linux/pgtable.h
+++ b/include/linux/pgtable.h
@@ -2075,7 +2075,7 @@ static inline unsigned long zero_pfn(unsigned long addr)
 	return zero_page_pfn;
 }
 
-extern const uint8_t empty_zero_page[PAGE_SIZE];
+extern const uint8_t empty_zero_page[PAGE_SIZE_MAX];
 extern struct page *__zero_page;
 
 static inline struct page *_zero_page(unsigned long addr)
diff --git a/mm/mm_init.c b/mm/mm_init.c
index d99af80ec752..0abbe36f5667 100644
--- a/mm/mm_init.c
+++ b/mm/mm_init.c
@@ -62,7 +62,7 @@ unsigned long zero_page_pfn __ro_after_init;
 EXPORT_SYMBOL(zero_page_pfn);
 
 #ifndef __HAVE_COLOR_ZERO_PAGE
-const uint8_t empty_zero_page[PAGE_SIZE] __aligned(PAGE_SIZE);
+const uint8_t empty_zero_page[PAGE_SIZE_MAX] __aligned(PAGE_SIZE_MAX);
 EXPORT_SYMBOL(empty_zero_page);
 
 struct page *__zero_page __ro_after_init;

