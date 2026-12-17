Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CB0D7606A329
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 08:25:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=mRPmiK15
Received: by kanga.kvack.org (Postfix)
	id BC3606B05B2; Thu, 17 Dec 2026 03:25:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B9AE26B05B3; Thu, 17 Dec 2026 03:25:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AB08A6B05B7; Thu, 17 Dec 2026 03:25:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 340D56B05B2
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 03:25:48 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 8570B1C292A
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 08:25:46 +0000 (UTC)
X-FDA: 85552791492.20.0961E6B
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	by imf08.hostedemail.com (Postfix) with ESMTP id A0026160009
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 08:25:44 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=mRPmiK15;
	dmarc=none;
	spf=pass (imf08.hostedemail.com: domain of gourry@gourry.net designates 209.85.160.169 as permitted sender) smtp.mailfrom=gourry@gourry.net
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797495944;
	b=YTo/x7QObLmvR456UbiWqcIuH5vk06Q5wWFGBzDRlhpiwAVbKzmIKY9FGWRmcJczByYaGx
	EYZmebRJObgbLRIDUAMYceQTc0rJ+4+EC3+x28OxMU65vYTOSRu4nXtVr0kgCzq9wOeiMV
	POvEn4CW2kYulPsUjSr1y1HJK5Ntxbo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797495944;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=F+ekkJ/pWne14dKecC4E6yLb3LSH00wVRa22B3pv/RY=;
	b=Yt8C5FOYXUijG/TrzS6qUrXQmwl1rS8g7ShfX7QJkYw8ajldoTtHVy3/66Amv/jQyshEgo
	JFI3QI9LltKZORU0PS4BglOm53/ZQ6eQgKAFvwRmM9zAIuL9RzXzcueGpckudiNVvBLOH1
	AJcMt18Eu2apRnc11o3s6Cm57Meu2oA=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=mRPmiK15;
	dmarc=none;
	spf=pass (imf08.hostedemail.com: domain of gourry@gourry.net designates 209.85.160.169 as permitted sender) smtp.mailfrom=gourry@gourry.net
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-55f19d45cf4so6685061cf.0
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 00:25:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797495944; x=1798100744; darn=kvack.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=F+ekkJ/pWne14dKecC4E6yLb3LSH00wVRa22B3pv/RY=;
        b=mRPmiK15BQbQ6/6qPRt32q9PFlqtF27BX2Ma9/fQB6tnfIq5XIsQBjpUWKzEfl7RQq
         /dN6MjPlc6gzBTeOB3iInr2lCcVYdiOvAO80CUKXgV1xFnbOVNME8yfPUgc8BYw2XxYV
         85Ni7N5Ox1T1xk0M6OoJJbL3h3kltvXpsbstBoA51c1X9w8Sq+kNJBMEWOb3YyABbIUe
         EqMiKUT/hQ89tVoRUz6Tpig67fKBP8exFkeYoE7LRrsuNa6OZkXdU322g6adRB4kZ9nv
         RqhVFgxC6+aCvIiQOlDIaKZ+/Lx6IPnp4Ko7IYCWB7FGFCgs42+5vQa5DLpn/K01lXHD
         IaNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797495944; x=1798100744;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=F+ekkJ/pWne14dKecC4E6yLb3LSH00wVRa22B3pv/RY=;
        b=sA6pj7+pjqU/j5+PDbCFSwHs/htu6/4F6/urzDsleICpo7MMIHOnMJDlCUU6x2nxEh
         WXCdo826vMYx9h3x5tXFblqg08cb6ifGZedOAkq49XPGamjVn1ci3tQkzPvgcqPmukJH
         QAkGOQnRjVONaCmCjitTmIGwJifj30wrzQu152zmdfZ/fBmmblmtv23MsTvHELVDhott
         +hu+JSNR1E/OMdMJ90mTvQID/cc+zS2XksFyeeK2SoPnrMnwzNnkdK30SRxJCR/Psolu
         c559ed1x2YsjuV4dgrVKKO2IOsMTm6kk/9wUbJlA+Yz/cbnfnlm/MTw4AZhB8SF8Z/nU
         E/iA==
X-Forwarded-Encrypted: i=1; AL+hErHOXydexjeh2xwhlWgqvWC4LitnBacc0yIBGWJhNkEk3MLLoXMrarGZwy76hQ8m7kzTFs6fYHDipg==@kvack.org
X-Gm-Message-State: AB4q+uE0Knj0WayXlC5WcC6XQUdNAEoFu5Rf93EVwM4z48tCnUfVcIb4
	sQuDO8BJ0nOCQAvTaR/ntHIUrxf7w9Cz5i+sNkTg6fvxFS4uJWgXaeO1+V16U2fb6mI=
X-Gm-Gg: AZFdTZcuFBY66N6kD+ssfqYMgYk/tn27lm5OIiJbVCXR+kkUIZMEbss7bTqI5unxaiF
	QY5ddN98v0N3XS473emZXlcZPzdo47BTU9K8rb4hLXlGsVUSZ2WTXlx8PWE6UX0V3eLA3PLX6Hy
	japO8/njwVUAscTEitwlyvXBVbcc6J4m4sZjnjGYMYseg/ZlF5Jtln3WW7QcmkIvH6z3hwA2Wxh
	Bal+ZYdbh+n9BlCeJTbYk6u3SqXex40/R/U18dGfFj3XOxK+pKUPBC8RVws7shKkgrQj75I4gRo
	Y0lOuGwfanZNBHCaGBbljVrI67wYXIK5E63rS0l3FF1n+L4rffJjft6/yuFwtszh9h5uKyHodAl
	dsSwVj0tgLV7hdA+EDGv989vSZfcHkZgNw+bfdDG58dCriUYENSmpM9I4GNfFc3kjDZYxsCYZ0J
	G5786DicQPNVY43DidwRCsfXkyEP2daDcVcBhWpEprCJwScbkQJZcKC2vPgXPkz7eaEUdI/vX2J
	HE1Aaff/riVpy8gyst7Vhp8G0nTX5ba+JKTCcxJ/rMOlBvX3hbDY41x4qyMZ0ggZ+XIrvRlcfd1
	k/fLkcuaaluF3VFbrbrydVyDBzyEw9TI7YgrdIkunHBTbcfwk7RESeV7BikBQyD8qugpP3qKLBK
	pnLKZFE4jEQLE+GWmVpdaF02KVyA=
X-Received: by 2002:a05:620a:2a10:b0:949:bbc8:4965 with SMTP id af79cd13be357-94f12b9f026mr167972185a.60.1797495943765;
        Thu, 17 Dec 2026 00:25:43 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94e04070bb8sm250936185a.19.2026.12.17.00.25.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 00:25:43 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 11/28] mm/gup: don't treat truncated folios as
 non-secretmem in GUP-fast
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Zi Yan <ziy@nvidia.com>, Matthew Brost <matthew.brost@intel.com>, 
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
 Kemeng Shi <shikemeng@huaweicloud.com>, linux-mm@kvack.org, 
 linux-cxl@vger.kernel.org, Vivek Kasireddy <vivek.kasireddy@intel.com>, 
 Lorenzo Stoakes <ljs@kernel.org>, Wei Yang <richard.weiyang@gmail.com>, 
 linux-fsdevel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
 Chris Mason <mason@kernel.org>, stable@vger.kernel.org
In-Reply-To: <20261216-fixes_core_4-v1-11-294d43c772ab@kernel.org>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-11-294d43c772ab@kernel.org>
Date: Thu, 17 Dec 2026 03:25:42 -0500
Message-Id: <179749594212.2329398.15834224923485483660.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Rspamd-Queue-Id: A0026160009
X-Stat-Signature: swtnwqqdhnquxcoirm6ok4k1xgw4zua8
X-Rspam-User:
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797495944-242644
X-HE-Meta: U2FsdGVkX180qiPAg6Cz2ipl/B1ajFPLumXJGwNexhBopOM7p73qFSKOkMmYhfI6KIWWM04nYf68k3HGZfIYrSqAPUvY4hKAOPDS+pRWslFhaIo0lrEc2qgjFB6DwJdgDq90B8oOzhvsv+flPqceOQDAu2GWAXw5F/NB+4MrdQccgerlVtUuPXB0hQFzMXJV8znU5HHCFhGMcdP1UwZy5wGGES2ZltDM8ZeB30DnvycSPUkyrprbYnNLQrKqxWZNuCY97IGgG24nfLK7q2Wqoii2NCD/dHOS9KJItFRbmhXXwthzwtSQ1ePEG8lepixpA3ptFprB70DpWm8EPPBQ6/lK7AcnWQj7o8xo6cveyRqZUi7qzCDZcd9f5UH6wvUtX9ZqogqfXVbWKbAhyHKIiVmidNX0yqJ3UnjJUBw7lO/aAD68BzLQX7SZENTuBDdI612b/KJZTSSbsR0vICrVocdy722ta7dazFrYQDrFeG/TtkK9K6C8ww4M01q7q57uUe15G6viT4z4BDO6V2V9jAoasjFhAfkCTVh5ISKG0/mWj7bFaD7EmClxsKPsw7vFEm5lTs3x9iJNKlWXrbBte+Xoiv3sVOvQ6BpnK5dOMErdZF8ThelkOnmHKYGZLeqL+aQZuJYMbNV6kxshkHtDP3EjktjOS/gSR7198LpexzMEbwMJxWp5H3cXZHp0upmkoyOYBS+LIHH+1UyedXoRr6V8armGEXuKgDxoWwZBQ9gcmM/5ceCy+q+rMyIaKcgF+aqPtlZ9+/Iv3mR5cU/7RPHsEtjtEeT/E/tZmmE0skLJPDFy7tlWMiEeKaoTD564eF76LXOsYb7rFwnL5aDmGKxVGJd0HbeeuEr8TeTRIppERUdySS+JZTw/zHcTGYqz3wvWr0KWCLLoUKwipgqYEo6F85CoXpjzHdRaaaguTThB1dq//m1kYQSSlBvULkFiND11q39QvoIwVqJYTb9
 k2gSazT2
 4x1Tsm2RJ6IiTPO2mJQxrvH++iVLtqejNt1Bbx3ADBTiIrSNso+y2D7GkHFKKYESwYASqlZqT/yXCPQYUBfYmw7IeNn/ep/de6fCgQnr9jHAwY/6dPPiER3iIUH/z1e5UExgGv02HmOpQ0Cl/wxUO6oZXO8g5VDn5HfIUSFAk0drZvw0ejWoxAgbqKQ128W2IetAt6GskwsE62fBpNnBujX5jVToCRxnLmj6V0bLUHa7PDDwiusIirsc1tbCG3BnyLYrMJdCN2w4cqTLLUQhGJljwKSjSF6QTAfGHtZ2qJb7WOpllBkDG57jbgrjWgoHgwgC1hNaNVnO3s5Yo6WvP5/z95vufLeXio9ytnInnYIjNgD+YzaKicTmlke2HksO+DV1Medio6eLxbvd9aKkmZflYsv5kBsEhBKjbWgDj9r+fdHK9QYQddPmvXnzZyFpOQQSpFKkHyHCWKRiPLxNEg3GlXpxmnNrcvXIj/jC4AeJzomxQ65i+14VowD0O6Tnn35J2l2N2+cXxQOpmnP342SIm7u2yi2Bij0+0Tktdi1WqnKvOP8M56LU5DUolZz1U3+Gu0NXJLkzt3GBeLsqob5STUw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-16 21:03 +0100, David Hildenbrand (Arm) wrote:
> GUP-fast must not grab secretmem folios, as they do not have a direct map.
> Since commit c494788faffe ("mm/gup: fix GUP-fast fallback for
> NULL-mapping order-0 folios"), gup_fast_folio_allowed() treats a small
> folio without a mapping as not being secretmem, assuming that secretmem
> folios always have a mapping.
> 
> However, truncation clears folio->mapping while GUP-fast might already
> hold a folio reference, and secretmem only restores the direct map
> afterwards, in ->free_folio(). Consequently, GUP-fast can return a
> secretmem page that is not in the direct map, and the kernel can oops
> when accessing it. This only triggers if IPIs during TLB flush do not sync
> with GUP-fast.
> 
> Let's fix it by detecting concurrent unmapping+truncation by looking at
> the folio mapcount: if the folio is now unmapped, we must reject GUP-fast
> and fall back to the slow path.
> 
> This has low urgency, as the race window is tiny. Still CC stable, as
> unprivileged users can trigger it and it is easy to backport.
> 
> Fixes: c494788faffe ("mm/gup: fix GUP-fast fallback for NULL-mapping order-0 folios")
> Reported-by: Chris Mason <mason@kernel.org>
> Cc: stable@vger.kernel.org
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Reproduced and validated, otherwise seems reasonable even if it's
kind of a wart.  Makes me wonder if there are similar issues with
secretmem elsewhere making this assumption.

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
Gregory Price (Meta) <gourry@gourry.net>

