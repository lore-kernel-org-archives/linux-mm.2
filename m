Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 04845606A32C
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 18:41:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=ByxIFwnq
Received: by kanga.kvack.org (Postfix)
	id 1E2FF6B05B0; Mon, 30 Nov 2026 13:41:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1BB456B05B1; Mon, 30 Nov 2026 13:41:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0D0E86B05B4; Mon, 30 Nov 2026 13:41:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id D8F426B05B0
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 13:41:36 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 77A4F160BBA
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 18:41:36 +0000 (UTC)
X-FDA: 85492653792.03.8635EEE
Received: from mail-ua1-f46.google.com (mail-ua1-f46.google.com [209.85.222.46])
	by imf24.hostedemail.com (Postfix) with ESMTP id 8C5D4180014
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 18:41:34 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=ByxIFwnq;
	spf=pass (imf24.hostedemail.com: domain of gourry@gourry.net designates 209.85.222.46 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796064094;
	b=5aJNAvt9mGa4/ttfetXD5n8csGJ7nk9LWB5d/gZvJbVW5C7QJQE3van/Renjv0Ocz6l0vW
	IQ0xadFenAnQv0e749MRjq677uU1MCzjBpdO2ncRark4LUgJtAU02dB9LED0dt76yGuppQ
	VO6FKaSlXQ9dxRVIIknlrXBoeodJ578=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796064094;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=EZJe6O18K2umV4KCZxKsTmPZHRlah0z35PXJrLQPdcc=;
	b=hIysSQG1gtvaDohSv3EbfpbDyv3c3U1H2leNiaxpOFpu/LaVu3TTKn4Kjp/1cen6HMLoKe
	gUuEqYQD4rGwyUYxvza4lb/X7lMqPcQVN2dq3AfPiYXaePr95tz8OfMiHMlPtvTgYHvsSY
	aaS23bZR0DbsupomqjzuSGKGAM9svFs=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=ByxIFwnq;
	spf=pass (imf24.hostedemail.com: domain of gourry@gourry.net designates 209.85.222.46 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
Received: by mail-ua1-f46.google.com with SMTP id a1e0cc1a2514c-9851592ada1so2918915241.0
        for <linux-mm@kvack.org>; Mon, 30 Nov 2026 10:41:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796064093; x=1796668893; darn=kvack.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=EZJe6O18K2umV4KCZxKsTmPZHRlah0z35PXJrLQPdcc=;
        b=ByxIFwnqFtnPpNs7Tgem7STW2clkLpbEGL7MHt1bzrcpO75N/K/uGp90sFUoYgdhLl
         dgEjD7ufObdY1cp//kGxJZ+wn8qtp6qqO63LKYeCZqVv4Z0F5jeN3MMyHwjqOePbAGm0
         jfnIwc7pNpK47zIY13cB0lyOL4yU1aNWQ76bDhI+wHrDP11XnNK+26vIMHZzeM9zTIgW
         GfB7YtJ6sN4XZRGFHO7adTZoNXswI2KjlA8RKLJ8H3NKsG+4K8LVuuie9niXGLHG7l3O
         CK+h/I2de6bhGE8QI2JQuuibwa3eent+l1cc3XHcml7IHU7h9U2kNPWv281fOXHM/wP/
         uc+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796064093; x=1796668893;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EZJe6O18K2umV4KCZxKsTmPZHRlah0z35PXJrLQPdcc=;
        b=Cj3JHlXevRpj+pQQEH5UkcLll2LT8zDXBDqxqOwufTP6a+jdlFbf+ZfMPr4ExDpRR+
         nmhCOQ4FVlKQusMTzfTpNUt0x1wF7xg+ZH2wHfjbg+hCU4YvV6pQWOeApqXy2RH1y0m2
         viSzhoWIVtPiNnsXvMhJvlJE2dYBj0/9fFlc7sxw4vA4GDY8v6fRu8PzvgqtCz5oNlmr
         kY+OLLQ/wauLa8/S2UUyNBc3DlJze4z+xAa6i+Rybe0ZoI5MLUxb78pVQ/avdLdYstug
         Wu3V6L8OmxFb/p+hjzvLfRQFYc6EAscNPUtUCDgVKDcf+b2wxt45TT/n8Q5nKnm91hpc
         bn9g==
X-Forwarded-Encrypted: i=1; AL+hErHbDw8aHUPNz6GGIIPo+KSAoNwmJC1JmKccVaJ+aw8I8BtqZsblEawDaFGEbnHHD4/evNJtzigx3Q==@kvack.org
X-Gm-Message-State: APuU4Z/tpnEFZNWNKj548/I+2EsJ046/Yiw4Qg9AtbCe9l9G+iIJoxPw
	SQ4i2OTM6KDW0ozQz7sH31CEXQ2cD/dFGodV17b2MTDAPVdXKwGuQLEFuouEo/BFkTg=
X-Gm-Gg: AZFdTZcL8fuSrRCWugizgW2dS1AzJptUgYVOF6lWNaPyw9hOQ9v1YLED/643opjnDBr
	5NPiHYUe6blG2sZoYEu6+S5FytuyFZoTivlrpXIjJBIUXVWl6nMULOmyE5YjWsigYrbzhkhNYgy
	LryXZi9/s6tU0ZoO6Aanupl20csAGNqBz7yvihWIhaEL7U6Jai2XyqZ1HCGrA96SzpVJS2Bn/Nq
	nlQqvDpsanAMt6f0zNZldIQRzA7cLbbvGdB8vnXjIMUoggZ1gw757dImiAvE2yB5FJaOpb5/A6z
	TL+C3mjFEyH2urb51KOPs1y5DawPZhkb6Mthn8vW5nvM2xKxf+iuMeHpfq+CF2Ld1ZHLQF7Obso
	yrDnBWs27eFQB/8aNlEbEeCA++TZKlZW8H2FgTUkvqZtMpIo4nQdxisihww1KjdlEa1bbC7Csqn
	zweH9zS2Y1scSUUR+dlTu4Z8ETqTSukQc+Ai/LudP6gd2wNkLWlFfDHnPxdjmKcFVk//XxV18O+
	PGpxtTAl8EGYtr2noLvPVO2s5e9tfcJHdywJzUtDSU93RrVHgmmon5UaECJKPZAtV8uISP9sDIZ
	lUdVTknq1pj6F+fpMgTiOTs5Ek7kqi0C2Hyr7t9Ozs/+LNPiYd5wCWeGoE39T9hp3D4KTlNzIh2
	fMhxmR2s=
X-Received: by 2002:a05:6102:2ad4:b0:7a7:196a:84ea with SMTP id ada2fe7eead31-7d744311a7fmr20975026137.34.1796064093365;
        Mon, 30 Nov 2026 10:41:33 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921349b081csm299192426d6.7.2026.11.30.10.41.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 10:41:32 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 00/60] Private NUMA nodes
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: Yury Norov <ynorov@nvidia.com>
Cc: "Gregory Price (Meta)" <gourry@gourry.net>, 
 Yury Norov <yury.norov@gmail.com>, 
 Rasmus Villemoes <linux@rasmusvillemoes.dk>, 
 David Hildenbrand <david@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Oscar Salvador <osalvador@suse.de>, Johannes Weiner <hannes@cmpxchg.org>, 
 Suren Baghdasaryan <surenb@google.com>, 
 Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, Danilo Krummrich <dakr@kernel.org>, 
 Johan Hovold <johan@kernel.org>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
 Rakie Kim <rakie.kim@sk.com>, Ying Huang <ying.huang@linux.alibaba.com>, 
 Matthew Brost <matthew.brost@intel.com>, Byungchul Park <byungchul@sk.com>, 
 Alistair Popple <apopple@nvidia.com>, SJ Park <sj@kernel.org>, 
 Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>, 
 Juri Lelli <juri.lelli@redhat.com>, 
 Vincent Guittot <vincent.guittot@linaro.org>, 
 Dietmar Eggemann <dietmar.eggemann@arm.com>, 
 Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, 
 Mel Gorman <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>, 
 K Prateek Nayak <kprateek.nayak@amd.com>, Kees Cook <kees@kernel.org>, 
 Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>, 
 Qi Zheng <qi.zheng@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, 
 Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, 
 Wei Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Michal Hocko <mhocko@kernel.org>, David Rientjes <rientjes@google.com>, 
 Pavel Machek <pavel@kernel.org>, Len Brown <lenb@kernel.org>, 
 Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, 
 Dev Jain <dev.jain@arm.com>, Lance Yang <lance.yang@linux.dev>, 
 Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, 
 Xu Xin <xu.xin@linux.dev>, Chengming Zhou <chengming.zhou@linux.dev>, 
 Lorenzo Stoakes <ljs@kernel.org>, Pedro Falcato <pfalcato@suse.de>, 
 Jann Horn <jannh@google.com>, Chris Li <chrisl@kernel.org>, 
 Kemeng Shi <shikemeng@huaweicloud.com>, Nhat Pham <nphamcs@gmail.com>, 
 Youngjun Park <youngjun.park@lge.com>, 
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, Jan Kara <jack@suse.cz>, 
 Waiman Long <longman@redhat.com>, Ridong Chen <ridong.chen@linux.dev>, 
 Tejun Heo <tj@kernel.org>, 
 =?utf-8?q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>, 
 Dan Williams <djbw@kernel.org>, Vishal Verma <vishal.l.verma@intel.com>, 
 Dave Jiang <dave.jiang@intel.com>, 
 Alison Schofield <alison.schofield@intel.com>, 
 Shuah Khan <shuah@kernel.org>, linux-kernel@vger.kernel.org, 
 linux-mm@kvack.org, linux-cxl@vger.kernel.org, linux-doc@vger.kernel.org, 
 driver-core@lists.linux.dev, damon@lists.linux.dev, 
 linux-pm@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
 cgroups@vger.kernel.org, nvdimm@lists.linux.dev, 
 linux-kselftest@vger.kernel.org
In-Reply-To: <awcbCkFUNfBp3ANM@yury>
References: <20261120-private_nodes_v6-v1-0-74f5f9a115c2@gourry.net>
 <awMdeK8O-5mffg2m@yury>
 <179537469194.412063.13456998694958645706.b4-reply@b4>
 <awNavE8dAGr-amfQ@yury>
 <179542121527.412063.3452837736734095837.b4-reply@b4>
 <awcbCkFUNfBp3ANM@yury>
Date: Mon, 30 Nov 2026 13:41:30 -0500
Message-Id: <179606409008.412063.14078709203102662193.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: 8C5D4180014
X-Rspam-User:
X-Stat-Signature: dprudp8997pbokejjhna6r78qw6tntwu
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796064094-238044
X-HE-Meta: U2FsdGVkX1/uvxL0iqOZMZrzzW4TXGP5C/yWB9L+d2xT6HREjdFv/1VQIilPosfkHu9hn7gDCbOxw08j04mYbO/AcVWIwDPWiWDsKUhw7IXl72GxkSPGeYZ3w4LRg80t+PMF4QtD/eARbjZ8/YqTui+td+r2B+/uA6sbv1aBUnjtcHyfRVGtMQzuP8G60Qs2+RTMfFjWeUoCoRR2egBrX74cd3ySsoNnWvHDn80etE0q8vhN8EUeYuNX+VqafsIxMCF2Qz6r5xZPip/xa5/53Zir4BiGo1roQ7w1Xq2PseRJUzAR0sn8yThQ8w60M9ta3ez2iWYiSPFQvY1npimysZ7s/BCz1Evyv2JgzyZ6CEqaPJAzPoirhQlvEdJNM+IvyCXPVdFO46XXE2oyAskv6XbWOektRZ2sFU4/dlAD9gpm3eKMyDmSEkmVqJx4FAjrmDnqvThGHviwunMEttCKVpNo/QwtzJhovpM8hshXbx4T9swmtzW+uqYXgLRUDfto8ewSS5drLFilYPIqL7qJdQnlQSAbwWKJvkoZq6XFHlOcWT94uzHFmaTx5wlVuFsuH4Bw3m3X2QF6oXTLe9UsOGgPtsiiQhyGjNIkTFO5wJfHDCYFcwZJHGCZGrCYR86Z80aj8vnJClNfkf6njrPhUHstUlwf6WFp2pJuP4kSyw7GucVuDY0xziDUiegS5oBvAb2NquPC5eBgqX+etsv/MNwncsi7P7C00eu+ecFZlgB2O0Dd55YVRNoNatyysoLVieXrDmGvVAlyxRSSRa+fbSiLdW9EC4ub0/7+vXhMinz3fsh0o7/xykBv2P3boxLLM1nxQa81cXYBOteiiO2GyuuNbTtg40wem1pEEoZzGjnCNWQD5XdXHnmw+/8vq9vZoXtCr1BviIrzCUdzLHPOaWxOp7Bc5Dkj3Nevx2TunvtOo9ra58wPzH73sknPwjTGDSJHuREq01sELBAc7JQ
 pEgBI4lE
 dR2f7eFpwHjN1LvRRTlSoWwpjG7+4yJzVlm5jkMxeVD7RjbF19Cx4wE0Oxc0FoifBFt/hIpP8/mNZeVNgL/c7am43Q9p6TdD0KBh3pyLLbrrM8/VfhJSDHAnxOYpcwX1lo2wWaIK/B2aslgWZrBa5R2u3UaWIWKMwDpyfN+bFuvc57MD/Z/OPcbpejiSfWRxi9a/Yr2VxKvymdYMaNzpg/Sq8vjckIYSowqoszWn4dRac1z3XszgFxEc/fvyoAsrHg1PBPivf6CB+Rn1aDAeK9nX753ZJjBnrR7+RUcfqzk46Uk1yeAzQwJ0n29Xq6qQZO/NIhkl11zRJlJSieM5T2ErVhzgxL+S9lvfxLSZdp+1vxwDojiogy47/4sXTWBB8Kjbxb4Yt7Y1jzzaEk5XgfJIaSz8l+damJT0RVjs2WmKua3NV6YVzgJzkKUT23zRAdzC1mqDcR90yhW2We397b1qf2onaw7w5q3/QvVJXXesWnkGIK4s7ZofqHu4aR+gXSPVktd0q0Czo3Yp3w8cJ/s+kDZ8knRAj6KtKcAfe9K74sRL8xGPqMv8FKDItjHgKLKJ8iVzPM28NJy5Ywm61yyqnMg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-11-25 12:29 -0500, Yury Norov wrote:
> > 
> > Patch count is not what we want to be optimizing for here.
> > 
> > Your branch carries the same code (+3 lines net actually).
> 
> Line count is neither the metrics.
> 

Right, i'm pointing out it doesn't appreciably reduce complexity.

It's the same code just shuffled around.

> > It also broke get_mempolicy(MPOL_F_MEMS_ALLOWED) - it now returns
> > memoryless nodes even if the system doesn't have a private node.
> >
> > > The more important thing is that N_MEMORY and the proposed N_MEMORY_NOALLOC
> > > is a disjoint, contrary to N_MEMORY and N_MEMORY_COMMON.
> > 
> > The proposal here is not novel - version 5 was also disjoint:
> > https://lore.kernel.org/linux-mm/20260720193431.3841992-5-gourry@gourry.net/
> 
> Alright, this is the important piece of information, and it's not
> highlighted in the cover letter at all.
> 
> For the next iteration, please use the [PATCH v7] tag to highlight that
> there's some history and background for the current design.
>

I recently shifted my workflow to use b4 prep branches and didn't
realize it didn't pick up the versioning, this will get fixed.

> >    N_MEMORY and N_MEMORY_PRIVATE are mutually exclusive states.
> > 
> > I moved away from that because it changes the definition of N_MEMORY.
> > 
> > The subset model is easy to understand
> > 
> > N_MEMORY               - a node has memory
> >  -> N_HIGH_MEMORY      - subset of N_MEMORY
> >  -> N_NORMAL_MEMORY    - subset of N_MEMORY
> >  -> N_MEMORY_COMMON    - subset of N_MEMORY
> >  -> N_MEMORY_PRIVATE   - subset of N_MEMORY
> >                          (COMMON and PRIVATE partition N_MEMORY)
> >  -> N_MEMORY_<FEATURE> - subset of N_MEMORY
> >                          all N_MEMORY_COMMON
> > 			 some N_MEMORY_PRIVATE
> > 
> > It's additive. Users pick the set of nodes they want for their purpose
> > and don't have to cobble sets together or remember special helpers.
> > Users don't even need to know about private nodes most of the time
> > (mempolicy being the one major exception here).
> 
> Do you support private nodes for HIGH_MEMORY? 
>

no in-tree architecture supports NUMA=Y and HIGHMEM=y

> 
> Does it mean that COMMON and PRIVATE is disjoint in this model(s)?

Yes

> If so, the COMMON is excessive.

No.  COMMON is the set of nodes that don't include private.

i.e. the set of nodes services / walkers / etc should use by default
unless that service explicitely has been made to support private memory.

Without common, anywhere you touch N_MEMORY needs to explicitly exclude
N_MEMORY_PRIVATE.  Rather than make everyone know that, you have them
walk N_MEMORY_COMMON instead.

> 
> I didn't understand the N_MEMORY_<FEATURE> passage. Can you please
> elaborate on the 'all this, some that' part?
> 

consider COMPACTION

compaction.c walks N_MEMORY_COMMON by default after the first set of
conversions.  This means private memory is never touched by compaction.

Later we introduce N_MEMORY_COMPACTION and compaction.c walks
N_MEMORY_COMPACTION.

A private-memory node-owner then registers the node with compaction
support and compaction.c is allowed to walk / touch that node's memory
because the feature gets turned on.

COMMON nodes are automatically opted into every feature (because they're
common memory - the kernel manages the memory by default).


> If common and private is a disjoint, you need a single flag to cover
> both states. Or I miss something on it?
> 
> Also, it looks like the 'COMMON' memory is one that available to MM
> allocator and other API. Maybe N_MEMORY_MM then, if you still need the
> name?

N_MEMORY_(MEMORY_MANAGEMENT) lol

N_MEMORY_MANAGED but that's equally confusing. this can be adjusted
whenever in the series, since it's a big find/replace.  I'm not attached
to any specific name.

-- 
~Gregory


