Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4C172606A680
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 20:06:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dSC+KHwQ
Received: by kanga.kvack.org (Postfix)
	id D0A1F6B061D; Wed, 16 Dec 2026 15:04:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C72DA6B061F; Wed, 16 Dec 2026 15:04:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B332D6B0620; Wed, 16 Dec 2026 15:04:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 8D8B06B061D
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 15:04:18 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 247331C431B
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:04:18 +0000 (UTC)
X-FDA: 85550922996.04.5AEE896
Received: from relay.hostedemail.com (unirelay03 [10.200.18.66])
	by imf22.hostedemail.com (Postfix) with ESMTP id EA6BAC0011
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:04:15 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	arc=pass ("hostedemail.com:s=arc-20220608:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797451456;
	b=i/4Os6yLz1SXZWy0zSBj65vFAv0vWmZDgTjgZDRjIIpJ16JZblLDE6WzVNYChdO67fUWzj
	qg3RbBQ23ZUiaIJPw9P1hKOwOIX6JjUA5VLavOY3c3uXUwp546/deLH6tu5sdgvCIuz2NV
	fHDGUjQK4cL0xKIXyEq4Y3md3aPN15I=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797451456;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=mMQzQ4TmM3QLuWDJRVGVnv3v6SnR/HabW32rxDvGDQ8=;
	b=Fh7M0eG9F9b3OODtH6SyrhyZ0Xcy20/J9i8glmIvn7omx7ghMIu0LecZpMxZvsXiazPB4w
	mWQdVIHN4AFqZZCHJUbrIKbQ5ErrHWQfalveiunUe1tLVBF/DhxobPAVTDHeds/34pPSws
	7oY7xJ7uWuUDPBAJYdl3VgQHX1yGpKI=
ARC-Authentication-Results: i=2;
	imf22.hostedemail.com;
	arc=pass ("hostedemail.com:s=arc-20220608:i=1")
Received: from relay.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 83507A0AF6
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:04:15 +0000 (UTC)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 53D9C1C4526
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:04:15 +0000 (UTC)
X-FDA: 85550922870.05.7E3DCB4
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf19.hostedemail.com (Postfix) with ESMTP id 71DD31A0021
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:04:13 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797451453;
	b=o6S8VYL72/9KLGKceGjO5wHZIy+lYkIo+YjSAkZKbh/6lD9kAIb9Z89KBHVFxxZWi8Rn1K
	nFbtty2c4nokH4eSSjYutMdBxMBKEJXppZGbmyrKrQ1yXgGlUfYFFC0GqYB4+R8cr7UhbZ
	433gL/Mqug3sP7fts5/Fvk0WClH01d0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797451453;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=mMQzQ4TmM3QLuWDJRVGVnv3v6SnR/HabW32rxDvGDQ8=;
	b=cnhsrx6avnnOwsT4m28J9BTc+LNiHOqXuW18FPv8XKB1g+iFc0rbA+gSThk8re9oTy6Cbp
	xq9y7PCF/5RAlxdv2q0gvTb/EnhqvoPSJ+UUtohw8jNyTXZlsUOpOd+TRNOVEHKCC1HsWs
	FPstfy1oDgNBfsqlDE6TVuW0sYoC3ZQ=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=dSC+KHwQ;
	spf=pass (imf19.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 94A7E40611;
	Wed, 16 Dec 2026 20:04:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2297E1F01577;
	Wed, 16 Dec 2026 20:03:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797451452;
	bh=mMQzQ4TmM3QLuWDJRVGVnv3v6SnR/HabW32rxDvGDQ8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=dSC+KHwQDVd9lwUyhFK1LdAesaUoY9w0gHBmYRWYatNqO49EmNuig1QLDHftSuT2B
	 fbPvrdl22DQlyMo7A9j6c7vKh6AywwdEQZX2TUdVtOgmkXEpkBxyyRlt8maUIf8uBL
	 V0nl6ZR9fhTYP0c77mGvQx70wWiXOooAbdRRZIn3/RCNW5F90N4JbcGENen/xtaaQL
	 3nfH0vVC6CBSk1B+LzKozTqMtPp8RuztdEOVik43MLq0nY2HbVIa9fdPfSGaYoXIvp
	 sS68RdEtTz2r7tw51wajK2gD1lZQKdOCtfOPPHIDv0Kwj0ZLdH0H6iVHmP9+JoGWPl
	 2vK5D9QWH+58w==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Wed, 16 Dec 2026 21:03:03 +0100
Subject: [PATCH 03/28] mm/migrate_device: fix splitting the fault folio
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-fixes_core_4-v1-3-294d43c772ab@kernel.org>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
In-Reply-To: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
To: Zi Yan <ziy@nvidia.com>, Matthew Brost <matthew.brost@intel.com>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
 Gregory Price <gourry@gourry.net>, 
 Ying Huang <ying.huang@linux.alibaba.com>, 
 Alistair Popple <apopple@nvidia.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Balbir Singh <balbirs@nvidia.com>, Yang Yang <yang.yang29@zte.com.cn>, 
 Xu Xin <xu.xin@linux.dev>, Xiaokai Ran <ran.xiaokai@zte.com.cn>, 
 Oscar Salvador <osalvador@suse.de>, Dan Williams <djbw@kernel.org>, 
 Andrey Ryabinin <ryabinin.a.a@gmail.com>, Mike Rapoport <rppt@kernel.org>, 
 Peter Xu <peterx@redhat.com>, Suren Baghdasaryan <surenb@google.com>, 
 Chengming Zhou <chengming.zhou@linux.dev>, Hugh Dickins <hughd@google.com>, 
 Jason Gunthorpe <jgg@ziepe.ca>, John Hubbard <jhubbard@nvidia.com>, 
 Saurabh Sengar <ssengar@linux.microsoft.com>, Wei Liu <wei.liu@kernel.org>, 
 Naman Jain <namjain@linux.microsoft.com>, 
 Michael Kelley <mhklinux@outlook.com>, 
 Roman Kisel <romank@linux.microsoft.com>, Dave Airlie <airlied@redhat.com>, 
 Gerd Hoffmann <kraxel@redhat.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>, 
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
 Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>, 
 Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, 
 Anshuman Khandual <anshuman.khandual@arm.com>, 
 Vlastimil Babka <vbabka@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Jens Axboe <axboe@kernel.dk>, David Howells <dhowells@redhat.com>, 
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, Jan Kara <jack@suse.cz>, 
 Muchun Song <muchun.song@linux.dev>, Dave Jiang <dave.jiang@intel.com>, 
 Steven Price <steven.price@arm.com>, Rakie Kim <rakie.kim@sk.com>, 
 Mel Gorman <mgorman@suse.de>, David Rientjes <rientjes@google.com>, 
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>, 
 Kemeng Shi <shikemeng@huaweicloud.com>
Cc: linux-mm@kvack.org, linux-cxl@vger.kernel.org, 
 Vivek Kasireddy <vivek.kasireddy@intel.com>, 
 Lorenzo Stoakes <ljs@kernel.org>, Wei Yang <richard.weiyang@gmail.com>, 
 linux-fsdevel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
 "David Hildenbrand (Arm)" <david@kernel.org>, 
 Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=5468; i=david@kernel.org;
 h=from:subject:message-id; bh=Mf7XVoydPLoALS0iICoFmOHK/GLJpvZBolNZ0ev8nvY=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLKV3tXv0z5T2rJxWU4U79/C9bPj4s4t97K/+Zdx6oz+V
 +Epe2ysOkpZGMQ4GGTFFFmCgu8bvHy5rrbajY8ZZg4rE8gQBi5OAZhI7H6G/zEevheeGRhquG4r
 Lw7fclRzjw5X+dE3LlOKrQ5NXDTjbQDDX5kFfxINSv2+9v8/495w8q1wb3aAdG2K5z3mhxselPh
 8ZQEA
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-HE-Meta: U2FsdGVkX1+Q/vYNHOTak7X9ZmtQKdrcG9vTQSrpTHa09N7L2c2UQ7cunL1t8ds/XLecBkkp6Aw2tvqUkWwU4tB0xhcKvJoSgsXSAaZCcXkpufaOHmjMlzjCME/BAIqnj0o8m03Rd0z6MfU3ZD0+b2QI7HjPsEUJpPBwtcA1lN+UWMCGr6wxNeRFlxjaku5mTRLsU+MnMtIDe36JAw0EswbVd8KGPH1EG3Jlh0wHmaGcxqzPM6Nu5wywRCjy28XE72IPzOOk+n22UM6+hPA8DAZQBtX4jOxAyj9nakXdoKp2uX6vl0vd1bUtF04DIbuwzlONFerZgaG+Lwi4nc7/0i9iO+G71TyCY/ZDE/MvsaXGhX73oWLthOOURvnGm/NGZWAYZL/EydhLjpohgRaCjBSR3qo9Odnpmtc4yUU7MKhiQDGTOEN+gmkF7ofB+68SwbcJD/0Ast7Nfc3zm6xjFIJBWQ/J8x7uBqrrYMqe3Y/yL87XeP9ohyQZTBkeUNc/946o7+WElRQH9qOsY9IwqNU9DkxuqiBQldp4jFxKHiPR5mw1XMzyuDZ5nJUHSyQ/sUk7F8uOvtCleUfCfsZG78f7w8uWw9rsDNatQngRMyJRvGxDSkaGpmkEVhIS+V2Bw7yO7bbAoNznb/pU35BPgArbGGF4wzDV1vFKt5Msgvl2wpYigt6yTFBQd6NLpP3AlS5m8TaJrQeqGA3Ehick6ipdDTQ0mEfNBGLHs+59Gw+CW2+xhq2gIGR9oYkStiloMyhT+GhgeKvd1IXeYs39uyVa578TnOWLTyg0jzSubKOVa7bDMerK9fCTiXgcOwRgi4qWoRo0thgOuFDijEsyazkrYQHHHHL0pGvhOviNzBvYdSyNoUF4G6g6j//K8Cnkm8Su9Z5+PA9yjfgNX2wo+h2wRY3kHUz1xbtzz0CYHKm8iPCHn+4+mXbHpnqwgWSTmD+RD1gXC1uOJgLjmte
 m4V9OHy1
 GRr9CUIqSU0d+HWPyakgpOCyv8FCiKY7mkgg/4glGKQ+bHIv7rXSjSvcJnAznTvMyq3M1/LmUUVR4wLugyGkAWk2IB71iPjEUICXmr5Eox5rQ7Fq2gM1j9CTlIe15JfsuEojrI7Zq3dqB+BAoEDiyleD2JHHTUTbELvhjxvnufO5znNPcyKwtZ/slEProRv11EIB0rKv7SVQUx/DtJoJPwHeo5iKsXQbYCFYwYD7WpX5jM82JVCMCGAwmNQDgwnJcF4CqM3YD0mcbq4uZyFFHoGoIL9OeXdF05dbGi2X0ImRcUsI1FiW7HGhtXlBLjiGBaNoNWhhG5fgRWcLfyvAW6hjZKoBM2qOQbbNflhKa+N30zXSSqn72gyW1fAzN9+VLWP0nlcvWAg83KvKgz8fOTSgxfYct932QdZhVQ32/kf578jWQKl9aqt3Uk7Xs1FUjQqa06D+txlIMTyYBee/kNU9tsUkmB7MDFge2tw03jY6RX/g6a8kvLGXMovAwl1IDYZ/X81aqnCIe2g15rqi4bRYVplB7HtUrxdRKKRYqv8bZkztulEgiSZ2AiVrt66MhRyZo1QwQuiVzgWlcGJU139ge7g==
X-HE-Tag-Orig: 1797451453-109269
X-Rspam-User:
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: EA6BAC0011
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: 6ediizfinw99ambxdcrfr7qjykzt68xb
X-HE-Tag: 1797451455-360037
X-HE-Meta: U2FsdGVkX19Yi9N3QI5DAuTrSLl5C9wT1hyEwryY9eqnm2BKfyMe9BQRlBcQ77wRPDYkyIl0QIeynM40wdZxJsjHaNfl3q7hD553B+A86RaSUsrtcsA/a5+T6G2zqpKZdm7RruNBpIAOARqjYEntMFibBJ3DBBADgDJzrmOxzlkL/xfEhCHtu/aVHMOvLyemei90DtfPUVIkYYax/94G2BDwZyheHyHZQKovE+7pDvn14VvCOu4LB9PhgtF6OHj0m+UynY6mXaJo/Pn515yTNKOOZ3bm2UyLuX45ijRzrdFlb9Kp7EMV+RZYsidwVFaU9BmaMYplecfH+LwMhoFNRPpoH0riwS+blfhLmkoMeLPWqktnKnW4xJGzdXJGuK3Mn43XpJPqX7Oa3hxg+tigEoBANdLXirA11GqE6s+3NvUkMqt6Ff4lhr6/UKj75TnILbgXLm2SGuNwIbBOFB6ER1ojwL/upLAtGwruk+XhuVuCH+PdWfOI5MK860ed58YlIWAs/4pzRF9B/0Y32fs6JrHjDkmm9/XLMT3xJ3knRFWKNUdNR4EKUnXl4oJFCdhms0hobXwNi2lJv4Rwhz31j32yyFBKElWEGFcUTXsDWgZsc9QrtEL+MXUXMQkee5ovFck5f1DWPoUc4mvx+GkJz1qRdCu1Zusqwc6OIUsIIV7cPd2uYopbGP3nxxyfgOwvz/2e//yY4vFYLrt93Qbdyn3UjszQ2IygpYO/g52aM8Mq5iJrCOJveeDi1Mci7O1XLNctTkyWrYtZBCpvB/mGU4NXaGq1l2KYxmthMsL8inbpb4rvl7hzq5alPjTbfQjbWQks7bCzRq10KKZRgUP1SUsL1BesiPnftGhm+oy5jBVYEom01SMEcHIO/0pM/flbjpx3oz1e82FNwvQu7y9cicXfSQnM7ffDrBMTZNXRoJg6J0pHQBwzKZV0tqR33fCnOGy1Pp5Q4mRXcrD+P3M
 J3YA8frC
 25U6WGdbON93hUFhkfG10ji3O4EbCqRM0kAWdrq/GmUz9+0fvRp7fmY77f9MqZmAQng/2kXuVDEeF3A2AKq42oD1t3zLFljKrMFT++waRuvPZbJF8R+/nkL8QYcusjqwNnYQAeQT5qsy/IQqZfku5u+ey0SWZZ8EuhSA75H33VyJNV1+f0imKD9SkNcvpa8drI6tZ/8f+kiXQZIatzsrKj8l/3soLRX53QcDYc40TjfxuceCocf4FkvyMnyJZCnmPkyKl7iKrb/22Seou6UNNvGpaSHU3NTfm83sewG0s47r8UDeDFUnkszEfVOZfLUYpioz6Ri/W3tb0deu9+5itK1rlMDeOKesM8yo/+2pxIWR/7beUJCSszwbHBnMtI1E14Bt/GAbwU6xkfC8pzyPIhj/P+jt2hsYvk5M7yCEe7A4rLtQ=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When migrate_vma_collect_huge_pmd() cannot migrate a PMD-mapped
device-private folio as a whole, it tries splitting it.

However, the fault handler already holds a reference on the fault folio,
so if we take another one, split_folio() will just fail. And even if it
succeeded, the lock and the reference of the fault handler would not move
along with the fault page. We really must use split_huge_page() on the
fault page instead of split_folio(), like migrate_vma_split_folio()
already does.

Let's fix it by splitting through migrate_vma_split_folio(). Then retry,
so migrate_vma_collect_pmd() looks up the fault folio again. Retrying after
splitting makes the check for pmd_none() unnecessary.

In migrate_vma_split_unmapped_folio(), drop our reference temporarily
around the split; the lock and the reference of the fault handler stay
with the head page, which is the fault page for a PMD fault.

Factor out lookup of the fault folio from the fault page in
fault_page_folio(), so we can reuse that.

Reproduced with test_hmm by faulting in a device-private THP with
HMM_DMIRROR_FLAG_FAIL_ALLOC set: folio_split_unmapped() fails with
-EAGAIN.

This has low urgency, as no in-tree driver migrates only part of a
PMD-mapped device-private folio on a fault, and only test_hmm falls back
to order-0 destination pages. No need to CC stable.

Fixes: a30b48bf1b24 ("mm/migrate_device: implement THP migration of zone device pages")
Fixes: 4265d67e405a ("mm/migrate_device: add THP splitting during migration")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/migrate_device.c | 41 ++++++++++++++++++++++++++++-------------
 1 file changed, 28 insertions(+), 13 deletions(-)

diff --git a/mm/migrate_device.c b/mm/migrate_device.c
index c7c7752657298..4f2f9f5576005 100644
--- a/mm/migrate_device.c
+++ b/mm/migrate_device.c
@@ -73,6 +73,11 @@ static int migrate_vma_collect_hole(unsigned long start,
 	return 0;
 }
 
+static struct folio *fault_page_folio(struct page *fault_page)
+{
+	return fault_page ? page_folio(fault_page) : NULL;
+}
+
 /**
  * migrate_vma_split_folio() - Helper function to split a THP folio
  * @folio: the folio to split
@@ -86,8 +91,8 @@ static int migrate_vma_collect_hole(unsigned long start,
 static int migrate_vma_split_folio(struct folio *folio,
 				   struct page *fault_page)
 {
+	struct folio *fault_folio = fault_page_folio(fault_page);
 	int ret;
-	struct folio *fault_folio = fault_page ? page_folio(fault_page) : NULL;
 
 	/*
 	 * The lock and the reference of the fault handler stay with the
@@ -222,14 +227,17 @@ static int migrate_vma_collect_huge_pmd(pmd_t *pmdp, unsigned long start,
 	spin_unlock(ptl);
 	if (!folio_test_large(folio))
 		goto done;
-	ret = split_folio(folio);
-	if (fault_folio != folio)
+	/*
+	 * migrate_vma_split_folio() expects folios other than the fault folio
+	 * to be referenced and unlocked.
+	 */
+	if (folio == fault_folio)
+		folio_put(folio);
+	else
 		folio_unlock(folio);
-	folio_put(folio);
-	if (ret)
+	if (migrate_vma_split_folio(folio, migrate->fault_page))
 		return migrate_vma_collect_skip(start, end, walk);
-	if (pmd_none(pmdp_get_lockless(pmdp)))
-		return migrate_vma_collect_hole(start, end, -1, walk);
+	return -EAGAIN;
 
 done:
 	return -ENOENT;
@@ -250,8 +258,7 @@ static int migrate_vma_collect_pmd(pmd_t *pmdp,
 
 again:
 	/* The fault page is in another folio once its folio has been split */
-	fault_folio = migrate->fault_page ?
-		page_folio(migrate->fault_page) : NULL;
+	fault_folio = fault_page_folio(migrate->fault_page);
 
 	/* [start, addr) is collected if we get here after splitting a folio */
 	if (pmd_trans_huge(*pmdp) || !pmd_present(*pmdp)) {
@@ -608,8 +615,7 @@ static unsigned long migrate_device_unmap(unsigned long *src_pfns,
 					  unsigned long npages,
 					  struct page *fault_page)
 {
-	struct folio *fault_folio = fault_page ?
-		page_folio(fault_page) : NULL;
+	struct folio *fault_folio = fault_page_folio(fault_page);
 	unsigned long i, restore = 0;
 	bool allow_drain = true;
 	unsigned long unmapped = 0;
@@ -981,6 +987,7 @@ static bool migrate_vma_split_pmd_one(struct folio *folio,
 static int migrate_vma_split_unmapped_folio(struct migrate_vma *migrate,
 		unsigned long idx, struct folio *folio)
 {
+	struct folio *fault_folio = fault_page_folio(migrate->fault_page);
 	struct rmap_walk_control rwc = {
 		.rmap_one = migrate_vma_split_pmd_one,
 	};
@@ -991,7 +998,16 @@ static int migrate_vma_split_unmapped_folio(struct migrate_vma *migrate,
 
 	/* Process all PMD migration entries installed by try_to_migrate(). */
 	rmap_walk(folio, &rwc);
+
+	/*
+	 * The fault handler holds a reference on the fault folio. Drop our
+	 * reference for splitting.
+	 */
+	if (folio == fault_folio)
+		folio_put(folio);
 	ret = folio_split_unmapped(folio, 0);
+	if (folio == fault_folio)
+		folio_get(folio);
 	if (ret)
 		return ret;
 	migrate->src[idx] &= ~MIGRATE_PFN_COMPOUND;
@@ -1374,8 +1390,7 @@ static void __migrate_device_finalize(unsigned long *src_pfns,
 				      unsigned long npages,
 				      struct page *fault_page)
 {
-	struct folio *fault_folio = fault_page ?
-		page_folio(fault_page) : NULL;
+	struct folio *fault_folio = fault_page_folio(fault_page);
 	unsigned long i;
 
 	for (i = 0; i < npages; i++) {

-- 
2.56.1



