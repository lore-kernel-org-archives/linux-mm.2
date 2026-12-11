Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AE5CB606A31A
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 14:26:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QtDf0jWQ
Received: by kanga.kvack.org (Postfix)
	id CAC046B05B2; Fri, 11 Dec 2026 09:26:52 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C83B46B05B3; Fri, 11 Dec 2026 09:26:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BC1476B05BD; Fri, 11 Dec 2026 09:26:52 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 9CB846B05B2
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 09:26:52 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 214901C4442
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 14:26:52 +0000 (UTC)
X-FDA: 85531928664.12.43280F6
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf25.hostedemail.com (Postfix) with ESMTP id 5161FA000B
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 14:26:50 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=QtDf0jWQ;
	spf=pass (imf25.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796999210;
	b=1p2O8SDe25FzpxOJPiUcEwiyHDxZyKsSulRL/ZN1VdWczwCCkFl9uYcKrVP+BkJCHYZCoX
	e1t+Onvp396BW8Pw2pqJh/ezqK8pA/EsazhHYidh6USXyqZcdiGHCnVqXFmtMVMBgMt9Bi
	mRe8Yh/cNXinNR3Qxj+JG4tpGijGf98=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796999210;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=T1IJAh0t4vRLVobn+egS6Toymd0/16Sf8byv8a1UeDo=;
	b=kzIHS9T5Dq41uTj2bjxIFmplY7IX7/G+EEMA8jgljFzEhHtRSE6HOXSqUUjQtf6SNVg4Xg
	tb8P+vsC+IVyxDivn0gFljp29XbHTfA0L9sETQwpfdt+GVoPAN6lSzSgo6izbctBcs6xN+
	R4Kp9Oq5qUwJYMMMnea2x93XAXfWHBc=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=QtDf0jWQ;
	spf=pass (imf25.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id DFB844152B;
	Fri, 11 Dec 2026 14:26:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6706E1F01564;
	Fri, 11 Dec 2026 14:26:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796999208;
	bh=T1IJAh0t4vRLVobn+egS6Toymd0/16Sf8byv8a1UeDo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QtDf0jWQmlqP4A8pj6o5IAtylJH5eirHSuTe32NaiunWlPnwDsGIHKocJ8EEn+nOW
	 M4hlrD+esCBcaSW+EFHUtOC2VrM/ntmoAaHDgarUIxH9FM0JgFoHgkGiUxds9N5NHf
	 6kPcBFgGkbgd1rQ4iN92b2tqseA/WLjpFdG14iMepsqqKB3WenkYJo4Ew+517+5j+W
	 Cd3piovLAwdlfsh7rn8H9kmLW9ymUgxtuw113XyBoW/R7Dz/OMNUtA2xwTAItXrl4j
	 SgPWvYsnujKeekG9EmeKy+00OhSKx0PYul3rtykFuP2CT0mhPnPLN2aGxPoE4DW44N
	 RtnGzoe88O3yA==
Message-ID: <sashiko-outbox-263676@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 38/65] mm/page_alloc: keep private memory out of
 reclaim reserves
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?R3JlZ29yeSBQcmljZSAoTWV0YSk=?= <gourry@gourry.net>, "Yury
 Norov" <yury.norov@gmail.com>, "Rasmus Villemoes" <linux@rasmusvillemoes.dk>, "David
 Hildenbrand" <david@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, "Vlastimil
 Babka" <vbabka@kernel.org>, "Mike Rapoport" <rppt@kernel.org>, "Michal
 Hocko" <mhocko@suse.com>, "Andrew Morton" <akpm@linux-foundation.org>, "Oscar
 Salvador" <osalvador@suse.de>, "Johannes Weiner" <hannes@cmpxchg.org>, "Suren
 Baghdasaryan" <surenb@google.com>, "Brendan Jackman" <brendan.jackman@linux.dev>, "Zi
 Yan" <ziy@nvidia.com>, "Harry Yoo" <harry@kernel.org>, "Jonathan Corbet" <corbet@lwn.net>, "Shuah
 Khan" <skhan@linuxfoundation.org>, "Randy Dunlap" <rdunlap@infradead.org>, "Greg
 Kroah-Hartman" <gregkh@linuxfoundation.org>, "Rafael J. Wysocki" <rafael@kernel.org>, "Danilo
 Krummrich" <dakr@kernel.org>, "Johan Hovold" <johan@kernel.org>, "Joshua
 Hahn" <joshua.hahnjy@gmail.com>, "Rakie Kim" <rakie.kim@sk.com>, "Ying
 Huang" <ying.huang@linux.alibaba.com>, "Matthew Brost" <matthew.brost@intel.com>, "Byungchul
 Park" <byungchul@sk.com>, "Alistair Popple" <apopple@nvidia.com>, "SJ Park" <sj@kernel.org>, "Ingo
 Molnar" <mingo@redhat.com>, "Peter Zijlstra" <peterz@infradead.org>, "Juri
 Lelli" <juri.lelli@redhat.com>, "Vincent Guittot" <vincent.guittot@linaro.org>, "Dietmar
 Eggemann" <dietmar.eggemann@arm.com>, "Steven Rostedt" <rostedt@goodmis.org>, "Ben
 Segall" <bsegall@google.com>, "Mel Gorman" <mgorman@suse.de>, "Valentin
 Schneider" <vschneid@redhat.com>, "K Prateek Nayak" <kprateek.nayak@amd.com>, "Kees
 Cook" <kees@kernel.org>, "Michal Hocko" <mhocko@kernel.org>, "Qi Zheng" <qi.zheng@linux.dev>, "Shakeel
 Butt" <shakeel.butt@linux.dev>, "Kairui Song" <kasong@tencent.com>, "Barry
 Song" <baohua@kernel.org>, "Axel Rasmussen" <axelrasmussen@google.com>, "Yuanchu
 Xie" <yuanchu@google.com>, "Wei Xu" <weixugc@google.com>, "Baoquan He" <baoquan.he@linux.dev>, "Baolin
 Wang" <baolin.wang@linux.alibaba.com>, "David Rientjes" <rientjes@google.com>, "Len
 Brown" <lenb@kernel.org>, "Pavel Machek" <pavel@kernel.org>, "Nico Pache" <nico.pache@linux.dev>, "Ryan
 Roberts" <ryan.roberts@arm.com>, "Dev Jain" <dev.jain@arm.com>, "Lance Yang" <lance.yang@linux.dev>, "Usama
 Arif" <usama.arif@linux.dev>, "Kiryl Shutsemau" <kas@kernel.org>, "Xu Xin" <xu.xin@linux.dev>, "Chengming
 Zhou" <chengming.zhou@linux.dev>, "Lorenzo Stoakes" <ljs@kernel.org>, "Pedro
 Falcato" <pfalcato@suse.de>, "Jann Horn" <jannh@google.com>, "Chris Li" <chrisl@kernel.org>, "Kemeng
 Shi" <shikemeng@huaweicloud.com>, "Nhat Pham" <nphamcs@gmail.com>, "Youngjun
 Park" <youngjun.park@lge.com>, =?utf-8?b?TWF0dGhldyBXaWxjb3ggKE9yYWNs?=
 =?utf-8?b?ZSk=?= <willy@infradead.org>, "Jan Kara" <jack@suse.cz>, "Waiman
 Long" <longman@redhat.com>, "Ridong Chen" <ridong.chen@linux.dev>, "Tejun
 Heo" <tj@kernel.org>, =?utf-8?b?TWljaGFsIEtvdXRuw70=?= <mkoutny@suse.com>, "Dave
 Chinner" <david@fromorbit.com>, "Roman Gushchin" <roman.gushchin@linux.dev>, "Muchun
 Song" <muchun.song@linux.dev>, "Dan Williams" <djbw@kernel.org>, "Vishal
 Verma" <vishal.l.verma@intel.com>, "Dave Jiang" <dave.jiang@intel.com>, "Alison
 Schofield" <alison.schofield@intel.com>, "Shuah Khan" <shuah@kernel.org>
Cc: linux-mm@kvack.org, linux-cxl@vger.kernel.org, damon@lists.linux.dev, nvdimm@lists.linux.dev
In-Reply-To: <20261211-private-numa-nodes-v7-38-1be29f58c80f@gourry.net>
References: <20261211-private-numa-nodes-v7-0-1be29f58c80f@gourry.net>
 <20261211-private-numa-nodes-v7-38-1be29f58c80f@gourry.net>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 14:26:43 +0000
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 5161FA000B
X-Rspam-User:
X-Stat-Signature: exuxdn9p88oeo5ns5wjessa8gxejj91j
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796999210-541225
X-HE-Meta: U2FsdGVkX18LHoZYiD/AqIJMvjzAfPHqZcLtLXplVrDfVkJU6Wzhi+UQKCWDZMfDxQGpEfrphuNdwu85VB2FFcyueeyFwzMLKHXYzhZ+YKw3B+1Mu5ou9XD4AlRqvaoxnJbW5Vwdr3oTertcrTneclYA5Pr4Xte+dl2/Q4e4QKp5fDkPt3caC4Knum54wytzbK4q4W6LAIdWFl18pS2CuJglA6sRkwjEI2W05jq73K/GP22D6pYIvfESA7S9HpdEZa/K0slgfJbMCZuXUa4BA1hHoxkdU71Y3EnolgrHo5j3P1ZM6Pmzl5rxHrSS+9FdPfJ1D1mW+z3jySArSOXtDOVhRx/Pld9wlOj81iCQOOatk9qpt5e6yaoQjXDWFQ5C0a00/ppPFHfmEQ+A1awDpOrJymo/aaFigtKchlN4ApB5C3cFvI0jLAQ24pVyYUjdRTNJSt+crggeMFuv52mBuqtNRh8WuHY9kZuBu4MAid0YFRphyy84KgRVzgt9X192JBERaR4m2GyeAsGopKVJYFnowyJeFqGhHKknuQPA+3Qm5qcAk715c3QENTb50VOc2df6tqjf9Ui+3c3kQzAR6Y2a37ZpEjHsO6KISdcO+OYRBnEMWp2sjkK4QCzHTLsmRFRkGGXnPZXOdkDLSTWx9eUoJW9CEuiQfX5sHGaEOosnEiooZvQ12X8vYsT2xBOvUhpSsRbtrVD06NEGWq2VfbE09wy/fxyzKnSO+uR8GEHW0lgFH2/Jy+35dfyaZPqd+VtG4AuELX9d6WDGibe48nar/80uXkxlK7n6S1eD6xDltE/EnuFqjH62hGHHLElifamm11iEsed6yQ3ofSzRpV0MNbox4DP3+9+WlabhnbewUcLXMC1lsoyitCFiqJDab69CFMenki0R6CoSqWxpnMaQEwJigGeZl/vmmzZvGrvx8KinHmmkDuhDmWdO/+bhEqma1EIevcVyoQnnhm0
 GJAQyfIu
 KgC1+TFhpcdstuZXIEDZkqps98Tt+DwTiqwhRtUDAp8XRY6Jp7sxWAdU95ObyWrYCNH5ZgLMLBA1yagGXQKMqlybi119T6vi6kROfrCwJicevkZ0I+XZ7SNmWAk6gQJaQhEd75CidbjgGBNfWOV1ZVysFhJG2PvjvIi7gFtSMg9oVDS7wlbCAC9au48CRCSreE+zrG+gOCOPBbDNSD6yjNFMyJoQPXf9I1GksqQSj8AJx7/HCnU+BpVXfHXOcw7o6zBBnTLTy4a81s8Pr9Ia4h9mw9iDhkryZkwiWMG1vmr2C8+0ptjGIX09fI+4OZWen4ZhHv+/nRd+NcwOEGCJOjNxPfJ0/GV7HCRJei7xFR3OKKrwFEMJEAoY5/kLErUDTiyCFKaT/2fXbYfPtDJz91aKnczNfexDlYQXtebbs/D8+zwcZCkiIRBRXV+Tcq3CyR428/4XTp54p9yWA+HLNXl/AgVfsHcBOa5EjiNpPOPqwc41lA78/9/anWHFtA/a5os3WB7dLu4JOzFsy4vKjx4IQNjvXeLbHzVr3UjYEpWJy9DacB2/M3YY0cMXT0tyvWDoUNVhO0c7+axSG+q8IxooIG8X+qkugTLg3HjIQI5dT7xoYMUjVtWhs4IFGfxA9NVX6IlqeKu2g7ZiZECe9E43P+k7elYvF2qpf/ZVNDo0toMHMPvnJY7WBtVR5jHXOIz6tw8LkzQYyv0Gb/OrBQ+GiP3KNk5npnZ/CXh0eaNfWLugPymYdGrKStq/YRUO0NAd3o0xaBaEN5WvysIeVMe13OJbMk0TLNs9saNrhRvbI49DkWbE+GNqt46Zb5y3O+ggiwxNcuF+9LUCKXdxGLZNH5SyG2sfuwtA1V+6KuYZrrbBEvBBm9CV4OJmQa6fortUt8EZu48py7lo8jyWJ7ouJqESKxZ9+tu2gJ6dVEXLoMR4=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mm: __setup_per_zone_wmarks() skips tracepoint on private-node
  early continue
--

commit d184b7bd7f10f08b580e8a6cf7de1f006909050b
Author: Gregory Price (Meta) <gourry@gourry.net>

mm/page_alloc: keep private memory out of reclaim reserves

This commit excludes private memory nodes from the global reserve total
and lowmem watermark denominator, and zeros watermarks for zones on
private nodes.

> diff --git a/mm/page_alloc.c b/mm/page_alloc.c
> index a94a619a237e8..b7ab5bb7591d0 100644
> --- a/mm/page_alloc.c
> +++ b/mm/page_alloc.c

[ ... ]

> @@ -6715,6 +6722,16 @@ static void __setup_per_zone_wmarks(void)
>  		u64 tmp;
> =20
>  		spin_lock_irqsave(&zone->lock, flags);
> +		/* No kswapd runs for a private node to restore watermarks. */
> +		if (node_state(zone_to_nid(zone), N_MEMORY_PRIVATE)) {
> +			zone->_watermark[WMARK_MIN] =3D 0;
> +			zone->_watermark[WMARK_LOW] =3D 0;
> +			zone->_watermark[WMARK_HIGH] =3D 0;
> +			zone->_watermark[WMARK_PROMO] =3D 0;
> +			zone->watermark_boost =3D 0;
> +			spin_unlock_irqrestore(&zone->lock, flags);
> +			continue;
> +		}

[Severity: Low]
Should this early continue still emit trace_mm_setup_per_zone_wmarks(zone)
before unlocking zone->lock?

When a private node transitions from memoryless to populated, its
watermarks are overwritten from non-zero values to 0 without firing the
tracepoint.  Tracers subscribed to kmem:mm_setup_per_zone_wmarks miss the
update and keep stale values, unlike setup_per_zone_lowmem_reserve().

Sharing the tracepoint and spin_unlock_irqrestore() tail with an if/else
would emit the update and avoid duplicating the unlock.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-private-nu=
ma-nodes-v7-0-1be29f58c80f@gourry.net?part=3D38

