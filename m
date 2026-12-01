Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7EFD6606A320
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 01:53:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mdlVTMkZ
Received: by kanga.kvack.org (Postfix)
	id 493F86B05C1; Mon, 30 Nov 2026 20:53:46 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 46B256B05C2; Mon, 30 Nov 2026 20:53:46 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 359726B05C3; Mon, 30 Nov 2026 20:53:46 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 0D7A16B05C1
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 20:53:46 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 983D4C015D
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 01:53:45 +0000 (UTC)
X-FDA: 85493742810.25.292395C
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	by imf16.hostedemail.com (Postfix) with ESMTP id C68C118000A
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 01:53:43 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=mdlVTMkZ;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf16.hostedemail.com: domain of ericcurtin17@gmail.com designates 209.85.128.42 as permitted sender) smtp.mailfrom=ericcurtin17@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796090023;
	b=XLCo3Lh6IzN/aTi1xoGNdEXsX00WzR/ztu6GLSpSUI9V8DWv9fU1LDcMlIMo96Tx8bThy2
	J3mflJmUclTTe1DUEk6KrayV1Do0izfyqHm0dDWfac0/7y3xUPqRiE4l0J1Ak5WbzdhSju
	DFDXfsv3XVYKC4Ys1A90oFHApUhG7nQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796090023;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=pz7LjNfTQ6FXH8J7Vm63z2DaE84U5JRy0mKCiwAgmWs=;
	b=2jn+CHdvaf7MvDWPJl8dLW73mq3xB58swZ4pYQ6PoDQlhgjhV+tSRkMWZZv/e8Cg4nb/5Z
	Azp2mt/Pf64BOLOOEOvNovQIa/O0bzVJ4EuzewYqvj6KtVLP/DbP9xWZWuTwBdL5UAmkd8
	V4liODu9FK9i4T+YUjOvzx3/Jy0Jdkg=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=mdlVTMkZ;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf16.hostedemail.com: domain of ericcurtin17@gmail.com designates 209.85.128.42 as permitted sender) smtp.mailfrom=ericcurtin17@gmail.com
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bbcb9bccf6so6429525e9.1
        for <linux-mm@kvack.org>; Mon, 30 Nov 2026 17:53:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796090022; x=1796694822; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pz7LjNfTQ6FXH8J7Vm63z2DaE84U5JRy0mKCiwAgmWs=;
        b=mdlVTMkZFNeRCswEQlVkteLmZejdm6549icR3O5/dvrkdt+IyQdJVvd6EOdvQeUfmt
         yDqZba51QJZ7VXj/JSBFFfRPLHC7ZGLMTKajxTdGExqAZGJP5RGqgAo4IwuMMI3CZcuD
         sEs/BrgNP4xff28gJy41Var/7clRj/Yk5o/LNgWsK1vCY/c014ofiuq3VYnH2Ae7318y
         TwHWhGZgqIyzBWa3NJM4qV4Hrzg8cnEOf4dN4NCni8k/SLQYIiCt1/G9m9Im5IWMlCWz
         KLflKyN0aEZExk3aNlWWtqujgcmShmiERmvQtNw6q+fk6OGILoPJXef/t5MJ1qEqg+EG
         mvxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796090022; x=1796694822;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pz7LjNfTQ6FXH8J7Vm63z2DaE84U5JRy0mKCiwAgmWs=;
        b=v87qJlzE/hOKxO93Tl27er2L12LjBJRU4iJzBCXpGtAqsCkLX6wuRsKYsjdq4GIpVj
         6+UoLiicb70lqRRUxh7aAgqCijfgowk9SwPAkAiPk6PnWpiKjOYXzeb0befHdZVPUrsr
         iiz1R0BoRH5EzSC+EQEq3PkZnP5KE/OOxSk/yVsvOCb7mzBs1bxXew3nlZvNZyNgUAam
         mlHMvMkUu2nFeaSgDhSo/Q3To8I9cBt9YoyxDlEA7OY83aiU99Els76dpchJunp43mZI
         KWYftvM9OdC2J4vORi/IYgyyec8VXXk0f5HZPuNZbyohD1BrqLdWO3NxH/J+tvxEPyf9
         6geg==
X-Forwarded-Encrypted: i=1; AL+hErEIt/5R8/5MKtOXo9vvCS65WUP4zXYVeJXnNI0kosgbIlHxEv7bgHwKLLlPt8z/EuIaqtgmcnGqMQ==@kvack.org
X-Gm-Message-State: APuU4Z/6+7mHMgtbdEeQF8QS0ha73M3IgRUS2Da5Xd3DpdZop+Wlmd9K
	Wdvsm2ocmD/vkc3VxSVNQYjWAgJDoez6+iwjMB5KsKgK6s/w56IJUtBvaqnAqbAe/P++vPwE
X-Gm-Gg: AZFdTZdV/sTLe0dgq9dK27NWitwtMzmOxEDXccBfo9enUPial6QKmtBzaJTkisNCEJc
	FVXoUWTAriPqDLoTht78HjkCPFr8guvRuhO4PYXYUg2WFPQEaxMHh9H/1ICOkct7YNfU5Oqs/D6
	bBRZLFWOel1Vx0g0puxheM+mJmIhgHt/dhu10cCn7soSaCbHIFcrKuY9iJjCL8MH+zTzoz3tIcj
	vDzASdf54OWxab4RMFliJu8m3uLS0N7/wS/3mv40FOljnNp6ZITe1O6A0HpCruXYJISe0X3OV6j
	IHLU5pghJv4TJqiwfQSEIhtakGU/YPnaMHxEE/rBHK+GOlwGXlt7puDMqioK+3FIYrJ7F2wTNI3
	9nN0IFZF0Iynl6I6oNEg7yTLVp6x3WMFvdYN50eIBDihaC/zzkxjoa0fkCkyX1W14yNVK+P5me9
	VNGMnHj7mBpq/hKTqYgve1zPYb3/JCxc7feqNL7pGpxGxLhm4dgZFoyyhg+wgX1nsUYEZ0purFc
	GeiTWkbdOKB0jqRIuYd7oryfWiPU4OeLjJ71f/HKOSZnGMuykDpACV8XWQjCHTSfK155QGPVuBG
	IXG3fYRViCtjisasSO188uK34Fe2EUMKlIHdEg==
X-Received: by 2002:a05:600c:6749:b0:4bb:5d38:259f with SMTP id 5b1f17b1804b1-4bb8881099cmr673119605e9.12.1796090022530;
        Mon, 30 Nov 2026 17:53:42 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884911e3sm1199037055e9.6.2026.11.30.17.53.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 17:53:42 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-arm-kernel@lists.infradead.org
Cc: Ryan Roberts <ryan.roberts@arm.com>,
	SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: [RFC PATCH v2 34/43] mm/damon/lru_sort: Initialise the stub access pattern at boot
Date: Tue,  1 Dec 2026 01:52:06 +0000
Message-ID: <20261201015240.1017259-35-ericcurtin17@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201015240.1017259-1-ericcurtin17@gmail.com>
References: <20261201015240.1017259-1-ericcurtin17@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 1tfwk88r66knjbgxg6isf6bsw6pygnmd
X-Rspamd-Queue-Id: C68C118000A
X-Rspam-User:
X-Rspamd-Server: rspam05
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796090023-382071
X-HE-Meta: U2FsdGVkX1/NCbUNBfz46kSYsWgim0JiPSJOtbzMdVe1KMf6GZS7MJ8kIj7l7LPVevJB2Z4TpEpT5wbsRf+3eze+EIfCBT+6Gki1tFaFTBuDR6S1rk6Z9JzCGCMQ8hh+5CbgLbIdDf5FAABjojK0f5phE3gcbohWT9EF9QUsFPXDv9b2bAuBCHMXL5DmFtNoV8kxxxaUokSDe/F0qjr91gcGzTn6srdbxkbLAk7OYm8KQpk61zxHk5x9LRgo8cCyqQUzEkUNpZxzjp58GBRlJ6a/kYkYLxbIuxWzCBYtnIy6zAyXoFZYaMddMo4Tyv+MgEoQZoXiAs4Q8kApS7TY+sJ0IankMZMyNnL760NbNNtNWsSjo7/Dh1wUiybnt/2IIL0bt0CtRsirZ7gQ6uJIsRAVw1L9FjVi2xWzmxPIUL7yrzdY50NXOcLy0V0qnKUpcFZ8bxSNw860Kpv+jThy0OLxikFGoXni0Ptc4cqYF6Gu3UTnJ7B8wGxZQRfsXykXMy/d2gR1C0xTdw4iXu1AgP5yyL4TOpsFSDt9ilp2OpBD91j8tswYelhJpjy4dxpt053STOxmyxsNiGsPO4YGaXQ1VpXmM9f/scdK9whGtfvACsQ71RhHtc8BUOdsqIMR13pUhD2atJW4oaIOw1HyEy0RQYcuCX1WOC9cQpm1M1yDs5rxlfjyG0TKW6C3Gg4DRX2ww83k3Fz9tZgseoBSvfjSwqVwJx+E10GS8GaY3C2QbWrctEjQuNA9hIB/n2FpG+nv5+TVNseZcsN1vHMXHG8jcK0OHR6XDSM8aQ2e5TQFMR5FYFs5f9a6xYjPOOVXGoHMw+qSX67ITpuQCfhlsS/HjTmM4aBxlyanEhiniDq2cYf7qrfGThAb1Z8wXLclZWhJdK+3REzUReLLjN3zyeiHhV9ibZVWTpMXaBbVP3QibthtF2z3qo+Ch4InO4eXmoqfIjlTf6SbxO5FxjF
 jHRMYZiv
 nn3Nxx9OPlpa5sVa1kPKr45CIYu0JZ54S/guPfzQAlG2NRtzfMmHJPu4QbVj/g/188d/4QSoYbbbqL6m57mL1W9CWZQsJEMUzLTn04KYKNSQuN4MxmBzbEm8CP413MDAvlW1vGl9v9ASXLPA+iyGr9D32fMF+PElaXR1WochB4tJMPNqz9SGWaNVTcYryomtaaIWaCCX3WT8yX/H9PSYlu1L1vVnrTlGSM1EPJPsmzpFynz6qNS3xM3WRoGqN1600YgiwnTQQv98YByGX19U+7+HxZEecN7wiVciJlU4ZtX/++7kOP32ypPHm2GdehfnWDE21wUZ+Nas27RO1gBdsZV384Tl9RoO766q15MAgChrFfDsiIfCP6R8LrYUOnrzms52nioTwCpBMdHSuBLm+N4x8bUHcHKdwauxMsakBOPRmQDZnanB5BH3nXCLrDcHt5Mj4+BunLzxj5WhW5gNby2lyfS94Ys4tXQju8GYVbiw8riek3E51BuYLyGA5eiL9WG+910SU4maX08CSyTg49OTNCoxErn8kfAFutqdA/10dRMzbaxj2LU538qjR0ixmjkqfmXm+FQzD7AuQphLrSiN/zTf9hAY2y4+8FJEXzev2mtHSJOr5bx8grYPlo+OCOBzSqMDfXWZMUA3YUVwcucsR9/wnoeDAJNRfBx2gD6sasdUpJKlbKwFbIqtJVITEduKIfh62fGfKX3zLcZzulDd2izKenfbFKiC2mQCCE4UgDwXbUo2UEN94UC9GqY0CVHC7jqW06FmRoH6eBizupZhSMw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ryan Roberts <ryan.roberts@arm.com>

damon_lru_sort_stub_pattern sets min_sz_region to PAGE_SIZE in a static
initialiser. PAGE_SIZE is not a constant expression with arm64
boot-time page size selection.

Define the pattern with DEFINE_GLOBAL_PAGE_SIZE_VAR(), which keeps the
plain initialiser for a fixed page size and otherwise fills it in once
the page size is known at boot.

Signed-off-by: Ryan Roberts <ryan.roberts@arm.com>
Signed-off-by: Eric Curtin <eric.curtin@docker.com>
(cherry picked from commit fed214a06106c320f2e46950b5b6672966952196)
---
 mm/damon/lru_sort.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/mm/damon/lru_sort.c b/mm/damon/lru_sort.c
index 64e086985eb5..37215e9b956c 100644
--- a/mm/damon/lru_sort.c
+++ b/mm/damon/lru_sort.c
@@ -170,7 +170,7 @@ DEFINE_DAMON_MODULES_DAMOS_STATS_PARAMS(damon_lru_sort_cold_stat,
 		lru_sort_tried_cold_regions, lru_sorted_cold_regions,
 		cold_quota_exceeds);
 
-static struct damos_access_pattern damon_lru_sort_stub_pattern = {
+static DEFINE_GLOBAL_PAGE_SIZE_VAR(struct damos_access_pattern, damon_lru_sort_stub_pattern, {
 	/* Find regions having PAGE_SIZE or larger size */
 	.min_sz_region = PAGE_SIZE,
 	.max_sz_region = ULONG_MAX,
@@ -180,7 +180,7 @@ static struct damos_access_pattern damon_lru_sort_stub_pattern = {
 	/* no matter its age */
 	.min_age_region = 0,
 	.max_age_region = UINT_MAX,
-};
+});
 
 static struct damon_ctx *ctx;
 static struct damon_target *target;

