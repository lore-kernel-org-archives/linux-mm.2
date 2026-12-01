Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 87170606A31A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 20:24:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=soleen.com header.i=@soleen.com header.a=rsa-sha256 header.s=google header.b=S014/nwy
Received: by kanga.kvack.org (Postfix)
	id 51AAD6B0612; Tue,  1 Dec 2026 15:24:41 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4CA506B0619; Tue,  1 Dec 2026 15:24:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 31C816B0678; Tue,  1 Dec 2026 15:24:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 083D56B0612
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 15:24:41 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 73910160F2F
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 20:24:40 +0000 (UTC)
X-FDA: 85496542320.15.6CA5DDC
Received: from mail-vs1-f45.google.com (mail-vs1-f45.google.com [209.85.217.45])
	by imf10.hostedemail.com (Postfix) with ESMTP id 7BE3CC000D
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 20:24:38 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=soleen.com header.s=google header.b="S014/nwy";
	spf=pass (imf10.hostedemail.com: domain of pasha.tatashin@soleen.com designates 209.85.217.45 as permitted sender) smtp.mailfrom=pasha.tatashin@soleen.com;
	dmarc=pass (policy=reject) header.from=soleen.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796156678;
	b=sQOULOmBifXvZz/NawherrZazL638OyZJi4rMDEabCYDcUA/6H0lTe8f0J4qcVy87yb5hA
	fCUxFmE6+19+iTeBFgjiJON1Q8y3QDs4sZRSfM0lJyOADe1dJZGrHn8LBBR6LkuWXIn9Eh
	EG+mntxYAAcd0B5/T7TtRLnM+84aBa4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796156678;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=pjmKdZuV8xmVnZIWiRI0w4w+TwiFmrQR0BxtnB4XEbo=;
	b=Pp6A3Vd4EtXV1DO0qs/Ltlw+qg5FPWosUsi+BluyBNAJ0p0EkpUHfaD7WWTtoPYrOhf98i
	i9ambx8QvRB/E4Jr1YP+HtC6/Yq2fUxHapOf8NGijvlaXTOik8aCiDHKsYRbQ93S4AHug1
	CR4C9SBAJAPLPQ0/4ncZ99GOUbjo+T8=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=soleen.com header.s=google header.b="S014/nwy";
	spf=pass (imf10.hostedemail.com: domain of pasha.tatashin@soleen.com designates 209.85.217.45 as permitted sender) smtp.mailfrom=pasha.tatashin@soleen.com;
	dmarc=pass (policy=reject) header.from=soleen.com
Received: by mail-vs1-f45.google.com with SMTP id ada2fe7eead31-7d2da166818so7320023137.0
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 12:24:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=soleen.com; s=google; t=1796156677; x=1796761477; darn=kvack.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=pjmKdZuV8xmVnZIWiRI0w4w+TwiFmrQR0BxtnB4XEbo=;
        b=S014/nwy+kLbdAkpl+u+VEM8FMQnh6aLKZPixgXZ1MqiGszg3AHR2PAS4q9NtN43YK
         O3xmSkmrHeebIfKmoVphoi0BdxnNQGKv09IJd9Stq5+jZzS3s0JflZremRQPljXvcKnR
         FadPZ74uCl9DPS3gskuLyJNAqcLRIpfMy6zEXozMXvNBzVvYkOaT2n7zi6HLcvsXOXQs
         wbV/qBITz07t6H8HmH+C+hNLZsQ6VrHe9ypkhaFgNhYdOSu+EsQJIYIOTcRjtt4WPYNQ
         7Hi6yrYxcfwXSGn/w9K45InWIrALketSDp3Q+slJCDoqfwNP48o7c7wZ/1tXKphsAa4R
         ZDvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796156677; x=1796761477;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pjmKdZuV8xmVnZIWiRI0w4w+TwiFmrQR0BxtnB4XEbo=;
        b=JYk/CA/eecGUwoKRq3ZnuS2M5TcND1JtjLpxnUxsZ16fZgmDtWnAWaG8C/2XSuu0zw
         28Vv2YBIZs831cF2x/NVykB+EHiSsQC2dW9BLg8yrl+rJxn495xTh6Yf0OO0diprzbY5
         xsuur/CcNLNEP14wdeZzo1IUfz7rWjnX7RZ/VHNYTm7BjbNPGw5gIRvy4cNdnpEzuYDH
         QsTEwwKw+sFx/BBAIuLmqQaxtA3qTB9qFjNuiXxhPRvK2LxsEB5XyGL4iJ+pgqBzZbjV
         Ar6whXmT7ckGaOrwCIEMNcT9XmVeVqXJxufWpGJ29xTVivrSllAK/388YWrD08Q1sSS9
         7UTQ==
X-Forwarded-Encrypted: i=1; AL+hErGH5PNQwJxSaxlFHuaXaxgc8wZ49KSEI0OlNDc3Ix+upawOA/8F/4dhnpc7fkjg2+5htYclWrt5TA==@kvack.org
X-Gm-Message-State: APuU4Z/fmcLDER65+7DxtRUt+/RgN6VoUDFnJlefjVx+3nbSM5tXswSl
	wBI5faRPGIE3E24dVHL5tlF/4QMpGx3K/FHfDvN6hH7wy04Y88tI/1zvEvwFGIlSXm8=
X-Gm-Gg: AZFdTZedEO89D/cuaoMd86OLInea+D2+v3cx2sU5AWavKE/3P0AA4RqWNj+bVLp7IGp
	u7if8JAUqNnwdhPFZrtcr26wnfgNRymBlTC8sPx0ZUiArb9mSloX61p/V4MUo2uoWvd1nPN4MJi
	L8ViMqZPRO37X9+oopHxChFfjDoB2xtMxGO7URQWiSgWGzGlOxZZG4W4XKcVX0kbI/ZpB41HN3L
	lrI3cH9D0Z2jalJp/EA+5RaS/RbFZZNEexS1LSobG77ju8UXA315fe/LY1xg1nj4GQRWa3WzaPC
	YfqdxgcORgqDVogfMYcbegdSMzcgijsQgRJw4bktd4GLpezUaR9Kg+YqVLp53kK8QMTYvSPUBoU
	l+gXb+v3MiclmXzIy8xr/rz5XuzmvzoTk55628+oSoNsYLOMXRwZMKrVR/G8tt1tyXLnRY0XTjY
	SB0Onv9GiXW2dea6vmbxA1X3uPOWptDuDN4jLmpp/2RN7EqCURKQc4c0pfRrIvCNJZ6/z/pIggd
	T5NdqaevsnbrsNdbWqDJsFBq7jZaAss64Lekd/iDubYE44YQ18EhHuuUYDPevNr/mVIumoyCGoK
	LEnS/T8+cbRqx/VmOt7u93VQv97t1xaM0LOkIFgRj6OeWmbFuVGFc2cYdlu0n1PhEx/5+WjgDLN
	E5ICGxTY3Mu5bp4zCqeoyf/7KgWpulQQ=
X-Received: by 2002:a05:6102:440b:b0:7c1:f386:1b7a with SMTP id ada2fe7eead31-7d739627ed5mr25263426137.27.1796156677517;
        Tue, 01 Dec 2026 12:24:37 -0800 (PST)
Received: from localhost (57.233.150.34.bc.googleusercontent.com. [34.150.233.57])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-99ef5ab0a98sm4629005241.0.2026.12.01.12.24.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 12:24:37 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 01 Dec 2026 15:24:35 -0500
Message-Id: <DN9OEHNO7GHQ.1AG3M86U8TUD2@soleen.com>
Cc: "Andrew Morton" <akpm@linux-foundation.org>, "Miaohe Lin"
 <linmiaohe@huawei.com>, "Naoya Horiguchi" <nao.horiguchi@gmail.com>, "Mike
 Rapoport" <rppt@kernel.org>, "Pratyush Yadav" <pratyush@kernel.org>,
 "Alexander Graf" <graf@amazon.com>, "John Hubbard" <jhubbard@nvidia.com>,
 "Peter Xu" <peterx@redhat.com>, "Xu Xin" <xu.xin@linux.dev>, "Chengming
 Zhou" <chengming.zhou@linux.dev>, "Kairui Song" <kasong@tencent.com>,
 "Barry Song" <baohua@kernel.org>, "Qi Zheng" <qi.zheng@linux.dev>, "Shakeel
 Butt" <shakeel.butt@linux.dev>, "Axel Rasmussen"
 <axelrasmussen@google.com>, "Yuanchu Xie" <yuanchu@google.com>, "Wei Xu"
 <weixugc@google.com>, "Baoquan He" <baoquan.he@linux.dev>, "Baolin Wang"
 <baolin.wang@linux.alibaba.com>, "Zi Yan" <ziy@nvidia.com>, "Matthew Brost"
 <matthew.brost@intel.com>, "Joshua Hahn" <joshua.hahnjy@gmail.com>,
 "Byungchul Park" <byungchul@sk.com>, "Gregory Price" <gourry@gourry.net>,
 "Ying Huang" <ying.huang@linux.alibaba.com>, "Alistair Popple"
 <apopple@nvidia.com>, "Michal Hocko" <mhocko@kernel.org>, "David Rientjes"
 <rientjes@google.com>, "Vlastimil Babka" <vbabka@kernel.org>, "Harry Yoo"
 <harry@kernel.org>, "Hao Li" <hao.li@linux.dev>, "Christoph Lameter"
 <cl@gentwo.org>, "Roman Gushchin" <roman.gushchin@linux.dev>, "Chris Li"
 <chrisl@kernel.org>, "Kemeng Shi" <shikemeng@huaweicloud.com>, "Nhat Pham"
 <nphamcs@gmail.com>, "Youngjun Park" <youngjun.park@lge.com>, "Liam R.
 Howlett" <liam@infradead.org>, "Nico Pache" <nico.pache@linux.dev>, "Ryan
 Roberts" <ryan.roberts@arm.com>, "Dev Jain" <dev.jain@arm.com>, "Lance
 Yang" <lance.yang@linux.dev>, "Usama Arif" <usama.arif@linux.dev>, "Kiryl
 Shutsemau" <kas@kernel.org>, "Dennis Zhou" <dennis@kernel.org>, "Tejun Heo"
 <tj@kernel.org>, "Johannes Weiner" <hannes@cmpxchg.org>, "Yosry Ahmed"
 <yosry@kernel.org>, "Muchun Song" <muchun.song@linux.dev>, "Suren
 Baghdasaryan" <surenb@google.com>, "Pedro Falcato" <pfalcato@suse.de>,
 "Jann Horn" <jannh@google.com>, "Rik van Riel" <riel@surriel.com>, "Jason
 Gunthorpe" <jgg@ziepe.ca>, <linux-mm@kvack.org>,
 <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH 00/17] MAINTAINERS: remove inactive mm maintainers and
 reviewers
From: "Pasha Tatashin" <pasha.tatashin@soleen.com>
To: "David Hildenbrand (Arm)" <david@kernel.org>, "Lorenzo Stoakes (ARM)"
 <ljs@kernel.org>, "Pasha Tatashin" <pasha.tatashin@soleen.com>
X-Mailer: aerc 0.22.0-39-g5d7784875be2
References: <20261201-cleanup-inactive-mm-maintainers-v1-0-a20c7610600e@kernel.org> <DN9NB8TKFX3K.32Q7JFRX69BHA@soleen.com> <aw8kM-3clJAUhGsU@gremlin> <03db4d1c-db7e-427d-bc0b-fc87bcc12250@kernel.org>
In-Reply-To: <03db4d1c-db7e-427d-bc0b-fc87bcc12250@kernel.org>
X-Rspam-User:
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: 7BE3CC000D
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Stat-Signature: gsqbpu9emg9fh4ehpigc6dozhq64exhb
X-HE-Tag: 1796156678-971808
X-HE-Meta: U2FsdGVkX18LshFtDzazloAmIDGuc1Z2w3kwWMccDn42ap9jndML1hBZopyaXudwSyshsXbXCez3wvOOR3HLPcGfuWrj+MAgx3Czv85uMD80uNINShdLzQJrLTtZsQpRG3paiPJm0YdYv9gP7fG9ILsc1azrRZZL7K1Y9WoqT2FQ3gb4eqm5axuOHAHk+RYWMu/zvW+7T2ifUQgoiSk/XLNhO42vQp1eQb9RS8huGeQf8yLNPrnqJbX5YujktH84AQnt1jffKXqI0Z+ffnoTXB7wXIkUbT5D6CATYcb7qov4iB7oSUjhnS+gOy+R3rhmcJEfWqjlRC/4OLFwoOFAphWalYlXiG395iDH8/Z6K3DwPHIQl6lIen8fzObTYCuULBu/WzYLkmbvuz9FOVD6rFfw3JLabaJbO2H4W1+5a4DbOXrCHwzri7bbE8Tw1xGAdOI1PCHKJyakZSZ+3opgPrB6QGAi5f87ySHL3eIIpcq6fN07VHUhEH0Uo3GZ/N6+ItiC/XmsCATDvxA7aMSu9vOMHlwLTs9YMkGkDygEJdY2ArjQnfkVkj+cDxkvFN6j9T9f5uAZVyoWxgVn/At+g/kUuIc/peujNeGtGcpt6h/RMjgwtqQLO1RD+Yxwg+RWt3EGs0GlZlEXx/2eFGqTdB+3aUioZ31BbDw48XvrKz1EBJr7bfiRF3E6Nu9d25DXjd11CRZHiZgZw9M/GJ2G1gJI1Jbk4r38DH7Rg4wsGUAy1IByBXotayOryUu0NCyL9AVkRU5DRWESmgK/09Zg7M1hGyAZr69Qe2YiEcgRONiWYIxUlqKCs+Y3FIHwSodb4ajJEH3rTcKPsXw5GL6hkWI3wkjhRKT/fympXNxv5RBFR9tj107e+Oja/dSyaZSqxHoS/Cnp2OUh1pJ17XiGsnQWwTFhxzGBkzFfKBIDbivfalUs6yssXO8o61K/mCnJiH+DVmMzz0hc+UkS7Vp
 cbKbY9/h
 85fY+fbHE2txsEOPtxV2XJ/P/+xrbWjGDotFRKbZ9pp8xe5bLW0IzlLI7PRDuTr4h7cAXdwylWBfptGqRFOva8RSRVgg4+6Fw77Us1QNqxXtw7yIxGH9lkIy4zcbrVgIAvCO7tokqy5LjbQ07BWxHeMHCCwMVGcwCr17AHBrX204FgpNfPHMp+UOIGC1dsetFR6C767kDHze+bdF7lDYKiDwo8OrgIz963Ru6iY9AwrS2t9EYkmm/SG56G2NGr44/vqVz2e+lCieRX8wW5RWuNM8WOelzNTyGeAvDcyWsQMMr2L2gvKuwFOrhUMIvwhGTs9orf0SOdA0/hIkAwbYpD3yaxVAgdpWb+upusuIeG5m5LEXzepRagUPN+FsfRJ1wMj1Rr2G6KlKqlPvZIP51HolAf7ccjh0vd/TVhL49v2G4t3KO+7zdq03nYOpUkNq3InsFa/1A5B+Kyxr1n6RKHcp9bqref3bv+qJe2U0CCu3YlTQpXDw8/KPfhPqG+yXK/JJpIsBNlDsHiXS+PJqcqDUbDDkx/bKhUQpspDYHp0fl/zjd+Q8ytm/lsYwhQ1jdSdbkV7Fk8mrJemKPTR03IOVH6iXaDTcJJZJsJcAmIqN3hw06PXSeEDdc+sbmODsbq/yNaAmWWn29yCo=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue Dec 1, 2026 at 3:13 PM EST, David Hildenbrand (Arm) wrote:
> On 12/1/26 20:51, Lorenzo Stoakes (ARM) wrote:
>> On Tue, Dec 01, 2026 at 02:33:20PM -0500, Pasha Tatashin wrote:
>>> So, we will have a data-driven removal process for the MAINTAINERS file=
.
>>> Are we also going to have a data-driven process for adding people to it=
?
>>>
>>> i.e., if someone contributes more than X% of reviews over the last 6
>>> months, will they automatically be included as a reviewer?
>>=20
>> :)
>
> Let me ask my 7yo daughter whether she wants to some emails to get into t=
he
> MAINTAINERS file ;)

Sure, you've got to start building your resume early. And David, I'm=20
sure your daughter would provide better feedback than some of the=20
AI-generated reviews I've seen on this list ;)

--=20
Pasha


