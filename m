Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D5BC4606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 11:31:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=VX4/iWbk
Received: by kanga.kvack.org (Postfix)
	id 690866B05BA; Wed,  9 Dec 2026 06:30:57 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6425F6B05BB; Wed,  9 Dec 2026 06:30:57 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4E2EA6B05BD; Wed,  9 Dec 2026 06:30:57 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 17BB46B05BA
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 06:30:57 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 7CD62C03B2
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 11:30:56 +0000 (UTC)
X-FDA: 85524227712.30.6C1BD78
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	by imf05.hostedemail.com (Postfix) with ESMTP id AB13A100010
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 11:30:54 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b="VX4/iWbk";
	spf=pass (imf05.hostedemail.com: domain of songmuchun@bytedance.com designates 74.125.82.177 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com;
	dmarc=pass (policy=quarantine) header.from=bytedance.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796815854;
	b=AvKmODKhalAM/MIcR8Vn3RE6bwJS0o9LikWV2HPFTVkoo95P7ZhubXwPKnMo9xzkAIq6y4
	iNXmlSbONV6bpYVhIDa5U8E7uf007Fe7o6MPgKe6tG85MqBYdr1nm/B5srFS19fFJ2vFLv
	mKcmdLmAmKzbQOm55Cr62vJlVHyO4Zc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796815854;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=5qjVJT+4EFmyhhp5U+V7Z/8ABM4E+x22o4p/1O/a17s=;
	b=hxuYb7WUd0/ROyOcexVS4MD8UIXMizqmBw4qPM1hJZaNiVNat8Sdn3RgTgHYLx96GWvV3W
	avYarbXLj39dG3mfTrIJbhB+YFdO2SVoyUnj7nIF9T8juRO8DY3HD7Z2bhNTftntHfjG6n
	xnA57T/3sYBOMu7y6q/qRv7lM/2sATk=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b="VX4/iWbk";
	spf=pass (imf05.hostedemail.com: domain of songmuchun@bytedance.com designates 74.125.82.177 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com;
	dmarc=pass (policy=quarantine) header.from=bytedance.com
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-3874cf36e63so1250015eec.0
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 03:30:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796815853; x=1797420653; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5qjVJT+4EFmyhhp5U+V7Z/8ABM4E+x22o4p/1O/a17s=;
        b=VX4/iWbk6LlibB+EPvhs6HcSWOeetFrX3IJtffG4UEnIAqjNImQdULiSJ9fEfHPXMB
         0WH7IS3B+Zzdh7C+Q+555ZGGKw8UFAItw0DgnmHCZdJKOa2TBiXhOTrUZElA+m+kWzIm
         zaRmUR9kIXvcXqc/3KgYBomqsUZgHYWExjCcMdicxJ0BtbYASLyLTbTf0X49gxnxQutm
         SW/nSuIG2FuwUZVloCsmFxF/1HMHQj2FgsAAjo1epHUaCuTFSKbbrSfwpyea+DufmQc2
         R6VvzWPDcz3ZnbJxsDyw77G8dbZA7RWcpFE/RbO4ai74dPpylGLGIpuOdmLKp6IXi6cs
         1dBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796815853; x=1797420653;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5qjVJT+4EFmyhhp5U+V7Z/8ABM4E+x22o4p/1O/a17s=;
        b=Tppb7zNCBx/Bxn47ewoKjvmdSzeKioywBCvREal7gRce+F0ThfI3ZFoMez8vLN6YJV
         6+muT2upSN7mjD/pE2lxOctWjbkQ4qFvXEPKRCVSSJ2PNF5gc2U1t3dK0qTII32LtRFH
         iUT9cATbuNNpXjAe7aEI/5sXsqClkOnynu+IoLR5Y8isEEehP4uNfVK49ymuJCVsDjiw
         wmRsxREKMdp5FT+8PJ0lLQRT2v/G5MyhdhXsCO0EuCQw4eHvhKrQ0X6AG/JFFQ/pyqRP
         i+FWScRkiObTJC+JLAlA6RSXo2Ns3fEDLPnOoOk8xj7yoIJfYXZOKRKbWzjRRroX63CX
         DwJA==
X-Forwarded-Encrypted: i=1; AL+hErH7AZUF2JyM3FyiyaGoZEfq0PykdSYiBW9eiKVaiH2KIFoxn7Wut8uF330n4BewlSrYX2vyCq7eug==@kvack.org
X-Gm-Message-State: AB4q+uF28l8uk/7I37zkKaZ80WY515owtcqiPbBxqHSIlowzghFHCJzA
	O3ziAeV1C7XJfnDp5brPvdxsBMZj/pzKjs2gUIfUntK+UFgPe1e0WMqa75QOcYU1Kmg=
X-Gm-Gg: AZFdTZczHWrRLj3IKMJEND1i5O7oOzwgx1NKWbxhxY98I5mE4TRgOjngLWTWcNn8rrx
	a0jyZdlumYtRgdp9jB13J+GyVu6/JHTJSNMobrW3UvnrUm48WO58gcDXYyP/JLvIrZbJ9ILhoXD
	/spaplEOZE8Zd8raJACSzdVUiBmE4GrMi+R513QsIntMG4lJLhcSY3LIWL8HF39qFMs1xS/EpZ2
	JAD+bxsrplrFqO4egalpCJdyebT3nIWyjl7AAeBgXULqfAlUsBm2NIqqMDRFY0MtjNZjYerNw/b
	ulHbxhjaePRsi/WpbzXv1rHFMYD/dbabn71heJVROooushtIqDjylhDgZDeUihBQsKCog4KlnZJ
	nAYx7Z5e/y9EOqHFq/mhve3FXwCpDSlaHRK+NXncRDFPgTQexYRx9X3y9qiQpaH/aTBYlN45KYb
	GfJukZ7lBnEVah97CtZgQdumHpru3xcJccoMAKPGslOCWLOi9yySbETc5xv+e8USTFyE/ugzF/s
	DmPmICLt9l5vA5fyBzSuIYQtUZ5GEuNcRMqi1ln5sV0mrlJKw8YNCBio1Bck74+AdKSoNoeTWlP
	5/aL+ZFAcq0z4i9GkMoYvGwVDkYydWqVB6FmvjaJe31e+a1DJBOWb1MPTAkCeAXJ/PJY4jr80Qd
	u+VgShMH/
X-Received: by 2002:a05:693c:8952:20b0:386:c6dd:261e with SMTP id 5a478bee46e88-389bc38b86emr2075972eec.19.1796815853116;
        Wed, 09 Dec 2026 03:30:53 -0800 (PST)
Received: from G6L4RL2QG9.bytedance.net ([61.213.176.12])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befa229dsm8545380eec.17.2026.12.09.03.30.50
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 03:30:52 -0800 (PST)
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
Subject: [PATCH 7/7] MAINTAINERS: add vmemmap optimization reviewers
Date: Wed,  9 Dec 2026 19:30:09 +0800
Message-ID: <20261209113010.86993-8-songmuchun@bytedance.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261209113010.86993-1-songmuchun@bytedance.com>
References: <20261209113010.86993-1-songmuchun@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: AB13A100010
X-Rspam-User:
X-Stat-Signature: yhchm8ju1k864drexx1fa3f766cheu6m
X-Spam-Status: No, score=-24.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796815854-178566
X-HE-Meta: U2FsdGVkX18fw7d7jAxwlrDt1xJMLrLh3cUBt6QUwcf8efCM7lQzRDMNysC5UN+Xy8kjZJSqHWkvTB/1QlI2AdCTv5lYH2WA0yBtb79Tghija4qNzUj02+QdnkHm9ZFWc0sm4nUFwPA4Tb6VzPxGe6L8eh879FNP1V07fbvB9YYZw5uqtRHOKtzxh45mFDKGG0DM+oFsm41f8wPtY2j3j99d1dijvzhvFs52cv66Ks8kJiySnm4ATR2ggh+HuawpvlmFJJ1SQ6lLVDjuiOdktqXHi5DYVkHKD5mKdZNkgEVG+Q4gTnTU7j8rst3UgVo1LoILCQ0Fq6P31Y2eIrkH3c4vQiiBFnCz7wIqyhvnSaDPBcu5WMs99BeGXezHbiq5xGR37gIV4Q62DdBC6XnS5YhSZiSlFE9Kul4A2kfq0OzUU2ZUYMWv07eNOyyEn5X1hCvm3YN0S0O0FdEzat2LdWhlBvRqzWAZXxGGtOO9RxkodnzDr2xjmkcbG6YBAuUeEmFzEUh4oHsxIbogeYohnJE/4d1dEu7Aox7osQKIOHv02kbkPJz8DdL3MwkL2HgXMXID0c5weSLN5rQuTPNavqbpDcpPjefScEmFxp6uqWdmGeWw/Wqsb/q+yDTGJ42bisrLwID/ehiNx1M7OsKOk93zklCEbZR1orsAkDO0Ag/AZn4qsO3bO3cFalIAjbUawZwRaQa/FQVhrJMgh/dUfSLYP3vev7YqM/NA0Zr7vZTr1Vx9QSipECrzPV83CzOu+K07sOOWUpKYm3hNgzN0M7Z8bUaHlge9ttvUz06VwvsLAVx1d6Gng1NJkrdkK38aVo+uNdfPLjqmXj6X8quHB/GylxclKLvcs7So3rEvrp+9dM5I9DOnNW8MyLsE0m1yvjXNlzFDme7DcMGNUNtFaAM9/U9OWEq7NvLyMinrsiBW7n/6mhXXH9W8y3adkNSdKdziUJN7OPmA7NylMWM
 MtLxcvYH
 /hSMX3a/z2DzB0548/J2CNRR0NQLYo3K7y0jDJv5NMWHuLFS9q42Rw9VwfY7yoAgTRUE742c3WdyX5Y7K6XUbeeP98BFN/oY2bgva7MZVBbm457QnzpWvJwzvCOCNi3mjCjQhLmWEaTZ49D/aw2RCMo8xgDtbkkJXefK20NZy0s98m/n0jjhUjvKFqgEcNE2SjgsVX8ioWTSEoqg2C1uVg4jY4OgVROGpVvzoTu9NTAXE4iKnrplJmwHxeVM6ZqhcX16FzFUSgoK6oK3hSNf5VWv5ofUji+/5Q0hUNBjRL2cL0LxSd2zo/xZSTloxSE63Xa5moixqU4OV7cMBB8TyMxC7bkdfFH6MYnxKP4pBZUQfSyO5PnimatBfZrVX3+GLT3QQ3cxnAAmuR1KCv0SE5agtsYnfa6n31GCnC7z2jK1K6TiI5No36VvdWgpuw1ZLbHXyphVuzwLhyNdVg2hPUPGJ9lxfKp3Q3YP/oWM/DWTuTJKOHYN0vIoQCqtDv63WKJ3zAb2BmzDeIHthtM8zfn9/6H+UySiVdrwV97rdwnPRt8P8KSLqfVD1jT8+Lv0K9l2KDLbGpaHXK87/KHEQ9UsUmZ3CbpMD1Qx9Prs7CIraNe0=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Lance Yang and Qi Zheng have consistently and actively reviewed a
substantial portion of the vmemmap optimization work and have agreed to
help review future changes.

Add them as reviewers to MEMORY MANAGEMENT - MEMORY MAP, and annotate
their entries to make the intended vmemmap optimization scope explicit.

Signed-off-by: Muchun Song <songmuchun@bytedance.com>
---
Oscar, would you be willing to be listed as a reviewer for vmemmap
optimization, given that much of this code originated in HugeTLB HVO?
---
 MAINTAINERS | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 422447e55e88..ff2c2118be79 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -17616,6 +17616,8 @@ MEMORY MANAGEMENT - MEMORY MAP
 M:	Muchun Song <muchun.song@linux.dev>
 M:	Mike Rapoport <rppt@kernel.org>
 M:	David Hildenbrand <david@kernel.org>
+R:	Lance Yang <lance.yang@linux.dev> (VMEMMAP OPTIMIZATION)
+R:	Qi Zheng <qi.zheng@linux.dev> (VMEMMAP OPTIMIZATION)
 L:	linux-mm@kvack.org
 S:	Maintained
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/mm/core.git for-next
-- 
2.54.0


