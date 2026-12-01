Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9A43E606A333
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 20:15:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=soleen.com header.i=@soleen.com header.a=rsa-sha256 header.s=google header.b=G1Y8wEjj
Received: by kanga.kvack.org (Postfix)
	id C2F9B6B0637; Tue,  1 Dec 2026 15:14:59 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C07456B0649; Tue,  1 Dec 2026 15:14:59 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B1D2E6B064A; Tue,  1 Dec 2026 15:14:59 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 8EB856B0637
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 15:14:59 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 35E521A0CBD
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 20:14:59 +0000 (UTC)
X-FDA: 85496517918.13.A2C1A81
Received: from mail-vk1-f170.google.com (mail-vk1-f170.google.com [209.85.221.170])
	by imf14.hostedemail.com (Postfix) with ESMTP id 45D70100006
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 20:14:57 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=soleen.com header.s=google header.b=G1Y8wEjj;
	dmarc=pass (policy=reject) header.from=soleen.com;
	spf=pass (imf14.hostedemail.com: domain of pasha.tatashin@soleen.com designates 209.85.221.170 as permitted sender) smtp.mailfrom=pasha.tatashin@soleen.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796156097;
	b=YNExnvwPcJaXWDff2hXkkqrClnclUSK/S3C9FyBlrQJZSZ5Vqz6OdhcWQQVj1QvkcyT87o
	fW8y7Cd6L1UBEoJc7wv9QzXIH+XCgNOZ+x8Ng9YUgT1/NlnmPHePZM+2iRM0OQEXMy7pph
	sKXwL67h7u3OGcEpgiy5vj1Gnys+wSY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796156097;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=GNRkiNHyAha/QqwHLkNIvVI8vYNQ2wFAEChQ7sYVw4g=;
	b=Tl5Ar8TIOPqYYlESmed6179AskVWhpJFCHAixhnhkQ4isbPkxhJhZG8L6Ft53r801+k6ZP
	5MlLRd6uCl0j6XaU5u7fOt3C50tF3mJ/MWCbSGqWhOkcVGbZHO/BchSC/7EqdSj6xjIf3e
	TsZaMJwE12rhaytyGRyAHkwz5k57UrE=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=soleen.com header.s=google header.b=G1Y8wEjj;
	dmarc=pass (policy=reject) header.from=soleen.com;
	spf=pass (imf14.hostedemail.com: domain of pasha.tatashin@soleen.com designates 209.85.221.170 as permitted sender) smtp.mailfrom=pasha.tatashin@soleen.com
Received: by mail-vk1-f170.google.com with SMTP id 71dfb90a1353d-5ece3ab2e91so4391051e0c.2
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 12:14:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=soleen.com; s=google; t=1796156096; x=1796760896; darn=kvack.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=GNRkiNHyAha/QqwHLkNIvVI8vYNQ2wFAEChQ7sYVw4g=;
        b=G1Y8wEjjMQw06LXG6RKbTjXJd4bMgKYDejqZLhNG2YubZE/AVHW6YjF4IuwtSVr1iO
         hcOeV3WWfkd8Kn2shuYI/bcMyfnS4YKHkwqWorA5EN+OLFvtmcDCpeKmWyusSVuCk3NV
         F/KME8rVAPPubJ6J4MlDPmfakvDqcrM/gitrWzP1t63bWQ06iK8Rdsy4KNFjq2hIB3um
         Cs9XZpUMTnLpHztGhOEk+KgaA6UT2ShBkIdpd+yZiWlTibc3wn5ItPzvYojZ7OFoKLHH
         n6OUjGT4qggcmcL1H6OaGxaHYfRonfvGMP2ZVDtsbph4B5nPICFH8PWHhmuzPlBfT3cp
         XcDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796156096; x=1796760896;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GNRkiNHyAha/QqwHLkNIvVI8vYNQ2wFAEChQ7sYVw4g=;
        b=jpzsV1avEb/9GPs7/d0rDQrbuvMA3JAzmlr0BTGbrWcBhJTnvpTZL0tHbwEoC/ojfz
         iFlHal3uqWVUB7q1VhMb6QJZnB42NazX1iLM64fEYBqFqdtEY2Ljf/8FBFO148+/Qn25
         UVCcdLYaZjD/7IQjyQimeFGuda/jupCINPXjNzieyvBHWyEicpKSSJx933BvUkXdalzw
         sSwFDbC/jGppcMS6IgmaCpda7q190UgbchQnNz66jnqc0B6exrf9mCyWB7nnx/JH7SN1
         PYRpafXNBCfdIjC5YYhpjDDF98zA5urqrhntnFFVhh8DInczWjEbM28R6CbS4tfFLQZS
         +S5w==
X-Forwarded-Encrypted: i=1; AL+hErH2jgbENj3YvsCkiadGKGtYvTCmNDBahJaSNJOjzQn32c4z5qzs/d96vjirwEB3eQr2s6cgrY+zwA==@kvack.org
X-Gm-Message-State: APuU4Z/OFVNQ2Ci0lUqoNhLEfuR2lzDxBXeaDd1namJAIJ5918BxT5aX
	832iHZ3Qnb/oddtXjRMSbK+2TL6SGbvDyVKPpI4L8KwEHkc5laWQMpsc6KDKmNR7Rho=
X-Gm-Gg: AZFdTZcvzSxriw4IYXIkTGUImZjLY46g75q3+T4mGRfbA/6QiHqk5C5kquPhRdPK4KT
	8gs7an8YdyWfeJf5+/+Im4HkCFdstngdf4ONFw4X9Y11/odmYNsJ7CYjIfr4N1+uvbmQy8O6U1O
	Dj9qrSou/zsUW7lZPaBIu45RBHxypQNnRXxfGhrDiOIsRLtS2B77ms7zSRHlL3ytHWsRngofIE9
	vmYAnQND33cfxT+nbpxdQIBrj+WFvJjk/1CTQhSlst1OoF5vioVeh5beDyB3NfKyeaczvuK+hY7
	9d17pPDiCUxeTiw1ZhfOiSVBeb7vNtezKZfSnnoMwGMAzo58RDDYzMuUJCG2IMbOVqGqHONOBm8
	Ibr6bchNUFgCUjKis7VNwBBBq5nGn/tEYHw3Us0G06vG5ZtPfSAlAdSIyyCgSqeQ/yKdfXF14Bx
	QLxvTVIFYf48hzi/97TB2RgArRNh4LGl8MZZkfLlmrRjEO/nZbzS5eG6CcQTjH9FJbmzHEPRa7X
	0m52t15iMavZ1jy05ipeqbM/u40R4SK3FDXLSHlLdnCYFPo0rysC0dBIWZ/Qs9emLBOC0Ts7sdz
	15un/994C5LUwp/qmG6bC4tbf837GBL5JEbBtE4435ZI4GJU+bNE/i64ap1Dp3hE+lTVQSQjXbV
	uz/Zk+MXn5ceQr7nnggqbKMJA718gq2g=
X-Received: by 2002:a05:6122:792:b0:5c7:a9ee:dcfb with SMTP id 71dfb90a1353d-5ee8aeb7fcemr26067919e0c.5.1796156096275;
        Tue, 01 Dec 2026 12:14:56 -0800 (PST)
Received: from localhost (57.233.150.34.bc.googleusercontent.com. [34.150.233.57])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-99e6df8a29csm38364884241.5.2026.12.01.12.14.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 12:14:55 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 01 Dec 2026 15:14:54 -0500
Message-Id: <DN9O72N2S60H.163WY2UQOKKLG@soleen.com>
Cc: "Andrew Morton" <akpm@linux-foundation.org>, "Miaohe Lin"
 <linmiaohe@huawei.com>, "Naoya Horiguchi" <nao.horiguchi@gmail.com>, "Mike
 Rapoport" <rppt@kernel.org>, "Pratyush Yadav" <pratyush@kernel.org>,
 "Alexander Graf" <graf@amazon.com>, "David Hildenbrand" <david@kernel.org>,
 "John Hubbard" <jhubbard@nvidia.com>, "Peter Xu" <peterx@redhat.com>, "Xu
 Xin" <xu.xin@linux.dev>, "Chengming Zhou" <chengming.zhou@linux.dev>,
 "Kairui Song" <kasong@tencent.com>, "Barry Song" <baohua@kernel.org>, "Qi
 Zheng" <qi.zheng@linux.dev>, "Shakeel Butt" <shakeel.butt@linux.dev>, "Axel
 Rasmussen" <axelrasmussen@google.com>, "Yuanchu Xie" <yuanchu@google.com>,
 "Wei Xu" <weixugc@google.com>, "Baoquan He" <baoquan.he@linux.dev>, "Baolin
 Wang" <baolin.wang@linux.alibaba.com>, "Zi Yan" <ziy@nvidia.com>, "Matthew
 Brost" <matthew.brost@intel.com>, "Joshua Hahn" <joshua.hahnjy@gmail.com>,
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
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>, "Pasha Tatashin"
 <pasha.tatashin@soleen.com>
X-Mailer: aerc 0.22.0-39-g5d7784875be2
References: <20261201-cleanup-inactive-mm-maintainers-v1-0-a20c7610600e@kernel.org> <DN9NB8TKFX3K.32Q7JFRX69BHA@soleen.com> <aw8kM-3clJAUhGsU@gremlin>
In-Reply-To: <aw8kM-3clJAUhGsU@gremlin>
X-Stat-Signature: n5rnxjfq7ttruro439h5iinz44kfy3sw
X-Rspam-User:
X-Rspamd-Queue-Id: 45D70100006
X-Rspamd-Server: rspam12
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796156097-378036
X-HE-Meta: U2FsdGVkX18ey/RlWoM3JnCOT72uYPZEzuwNY/VC7RoI8WSpopGGi2+214hxd0QAPwymV+XEzLr05XUEWlItlaVqDdwf6/tN81qwf4Ed2BJu2frKLoFCXK1g4837KCzVHCKlqZSjOrUaRWORYfBj61USW06e6Qflgd8uKOKW5UE/L1z4l49/krRfSDDFqGUw6CwELPqMDGSi/qQZPnuJZeWSP9OxZq+6ZMk+46jED0LCSP57ILkmXyoHy5IxOZZUSneJG1zOudop5pUgncT2+cXrI8U9DU52dnm5D1twwtrXcdqG39FvvmFlTJBi2UVhud2i/EXXXfDjeO2e2I/UZNgQjdrwd2KSALsC2MzLqb89AZqHAVYR5aAXL2p5ZS41VhB19MwqlvA6e/95z3RtJb7Hzbo3AbEAU5mPwpUYzmX1Z4UST4Wj+Ws9OudifpJ32gRu5OZw6RWmx+CIjh4mhipQRW4Y3USflBSI00iZpA1VazwC4IdQ1NUuphyQQ/g26q29ZLp763M7lJhGctGPb03szuOmxEcnCJKBUV4UWjHCXqa1BVb3yPHZ0OeQAWQk1DNWbLzM2xGrdqcEjjk8gJthebPyNP/p8pffrnXbvik2iTllyl6zdEPaWNt3D0CtT3E7/2SDC5rKQapmJrYurNMGOiVbsETjpQlj8OdZTPfYJo/Q1OKYMG2RYvs1hGOAPrkw8u9F57RBYERCcvczcy5YY9mibfpklNzUX4K5DYjLZrtH0iDSwbFtKluUElvxVNcpw/dEmIioejonhsq5dScc6f/1ByP+oDxAqfNWOKyBm0gdccRPxTJcPvmWndRuX7HOmHhyBMK+bKmkL5+vt1zlL8ha2jnSQigCDxtkOe5FKBAhC9iTTWBgZG4Bi7Fa1a2WBDQp7SKDEeAKXT8U6VEpAsJK45fJfCG1huxyT17dTBM3Z61tn0Ug1gZ9aPwUTXEscqI0FULgSxdTsVZ
 kSlbSyCP
 yCkJ9tJ0d/wO1G1WwgkybLFbJf3lBirI7gUMLFac598zXsq1Hll8/D6sv55y1+1FfBq8ibqWe5Tpda3zCzVZ05Cy+iSs38PZMnOskNd/dNkSGZecvWa2PLY+Bg+E1eQerU4YneFpk/wsDfLE0W/qn65AeLvq/a+Vg/fYiqZydDu6TPYTsv9Og2XDekInyrc0iIggRFjxLpV2asUZBPyWSWEyihtMvToWprGR3IEH4krS3x60QGq/LIhKoVIHpbiz91QCoLP14qiIDmzOlPD5maYZtQqC/6pgOXa82DkrWxNoCbSu1IhcRtTxlDK9n3yppLrTv6Kb5yY8uWer5fpCzsACJKrOKOyeWV7g7tRH0M/Q4UZEGM/IQ7u4s/Ct83XGAc1LnUyapnO5EDLkQK7Qe8sS+zFif6gL6ZeXpCTznECUbl6BnKBGMOSlvfDbJRXfoZD2OvnoxtPag7BwG0pR4b+cfQfMD1mLEWSf5+qLO3fEf2DsoEBvPwH4AbjjWGto3hgKSVe5e1sZ3Oqs1SoY141PysWXZFe0mTHTlvvbT5w1O7ddyPyZXwN5pUz7C0D7k7RrvwWfI2EnwOmdk7Z4RXERN6WdQp9vUKbUxi5+2O1VtRXNhhVRFFiIGMG6J7HUe0RaOR6ClAO4zQOa/Cvf1+VMGoQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue Dec 1, 2026 at 2:51 PM EST, Lorenzo Stoakes (ARM) wrote:
> On Tue, Dec 01, 2026 at 02:33:20PM -0500, Pasha Tatashin wrote:
>> So, we will have a data-driven removal process for the MAINTAINERS file.
>> Are we also going to have a data-driven process for adding people to it?
>>
>> i.e., if someone contributes more than X% of reviews over the last 6
>> months, will they automatically be included as a reviewer?
>
> :)
>
> Well reviewership and maintainership are both voluntary things, so I don'=
t think
> that works.
>
> But people who end up as either tend to be those who are very actively in=
volved
> so I think it'd usually implicitly the case anyway.
>
> In general this series is assigning large error bars to 'are people busy =
doing
> other stuff?' so the MAINTAINERS entries are kept accurate.

Right, I have nothing against this series; keeping the MAINTAINERS file=20
current is important.

"mm has moved to a proactive model of maintainership, and as such..."

Based on the wording, it felt like you were laying out a new process for=20
automatic, periodic cleansing of the MAINTAINERS file based on=20
participation, but I now see that's not what you're doing, it's a=20
one-off cleanup proposal.

--=20
Pasha


