Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E185C606A32F
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 19:27:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=MDLMCZXr
Received: by kanga.kvack.org (Postfix)
	id E4C166B05C5; Tue,  8 Dec 2026 14:27:12 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DFC9A6B05C6; Tue,  8 Dec 2026 14:27:12 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CC4466B05C7; Tue,  8 Dec 2026 14:27:12 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 8A7596B05C5
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:27:12 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 287771C26BF
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 19:27:12 +0000 (UTC)
X-FDA: 85521799104.05.666C79B
Received: from mail-qk1-f181.google.com (mail-qk1-f181.google.com [209.85.222.181])
	by imf04.hostedemail.com (Postfix) with ESMTP id 369C240004
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 19:27:10 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=MDLMCZXr;
	spf=pass (imf04.hostedemail.com: domain of gourry@gourry.net designates 209.85.222.181 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796758030;
	b=I8tK3bUhAvR6speE5C7rgnbY4WXQ0wqV9/NOOzFhuDd0Nsrs1aMiZzED1/H9xn2fiqE+E5
	9nH2rC7VIo3wTzG00O0Im87DNIP0jnb1/9k6u/mmOmA8BjRc1kKO+Xq7Poa9f9tvZ72BPb
	QKS1+mQADbh7rvSl7gR0nfPpJCEb6bY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796758030;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=PgsqaqhRBtmpxvPyxQr+T3A5ZcJQ2T9SuSkb7ari6oY=;
	b=xpsEaUDlaoY2dByG9RgXaWIeQmzAoO58vgKZgxUtasZq64kaP9FAYEt6y6QeFMMeNG4DSQ
	dGbBUGCHhKlvnH/QttWpCaYhrMHpvWGHoNd1jt3zK3xSToMRnZM4K2sktSdj+EgDMDm/iI
	+fSqxZmpTnEOBBh1KaflMsUN3Dn7ioM=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=MDLMCZXr;
	spf=pass (imf04.hostedemail.com: domain of gourry@gourry.net designates 209.85.222.181 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
Received: by mail-qk1-f181.google.com with SMTP id af79cd13be357-949680e6d83so20430485a.3
        for <linux-mm@kvack.org>; Tue, 08 Dec 2026 11:27:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796758029; x=1797362829; darn=kvack.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=PgsqaqhRBtmpxvPyxQr+T3A5ZcJQ2T9SuSkb7ari6oY=;
        b=MDLMCZXrHl1/VZAAM0A8g9wysftxi2OPNZG0o1POFM5z3m/kU/ON6zEU9OduUeXHQF
         bWUP4eutuPpL6ZFGJTHSSzWezDX5AsvQ0xc+uUNG19n8KMNt8YGKYPLHUH9x+Sbre0Bs
         xpppQ3JU8zpeSaylzLnFdlsstQ7x0ZYIj5areAPCIxc8xTq8vomCtc4Jsb99E+PYIC0B
         qMMIuhnl21EjxrwMKC3ZT6QyimYAQiiLbKIpbWSS7Mm9T5frTuV+IjQm3DGmiEdUzd/1
         3Xip07rOdSCQd2bu6+jCzoNg3+ScvLRyHF3FlxvKwhFmUkYX0io7Y86UfxDZDtcMsm0P
         /hEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796758029; x=1797362829;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PgsqaqhRBtmpxvPyxQr+T3A5ZcJQ2T9SuSkb7ari6oY=;
        b=WB+6HkD9T3CoFNYC8iEekVOxlf4TVyz5PmKiGAnYzBUXpQ54aZN732+on/tiyN7eYR
         YlBaIKvdc5jglZtPCGUrTF3ZG0ovxNihzbKwAbUL5Ex5REZRqgbwqzhdbFhxsZA+s/Lh
         6Jjq2twEbHGl6hSjbkYlADsRYbbjoPhJHb4YQfhZDm5DgOMDimRzHDpaoAVQWRyJBi2I
         hkDKN3fJdUeZy5iRE6xnTge99vjAbJoOfFheEz/L6mLgxaPU6RwxGWSqSdB4RaqNIVEt
         3fclELlHY8eWMi4rzIkGoSEyVSxQloYxyb73USuisomO2jvbnkFHr0qi5uOMuBbGetWX
         vT3Q==
X-Forwarded-Encrypted: i=1; AL+hErGIzwmDu8kJ6m5x3xD24leiDY8uYFNzu0qyO+IE3nNNVG0qyXvIxWdwNtDxFymrunaShIl6PO21YA==@kvack.org
X-Gm-Message-State: APuU4Z/YZth//qFrUUmpkCxBRJY3ZiCtK43sHr5fy/quVrnRctVKgQgl
	x6yWUpl5Sz7/f/ShBZ5K+fLegSIzIC92FzKeiwdZjCG240VzMLDgkk0+wFmZqtCLhWc=
X-Gm-Gg: AZFdTZc3O8Pkd32CXCYEN9BaGB60X8bSzScyzWmMCvoxlm6/ZSfijos2HJ86ry9QtoR
	cxJWziQP8zI8/qW5hdJj++xTVa6Qdmo3epX79KG2LfvCuXppIrZeFSvbU02AsBJmPHJVLIsHehu
	IVh+/MqViHk+kuBZS6AAHwGkbTEel2js4xkAh9bj1JaVCOrfa2ojOZH6zm3iqqiCz59dK6CD+1A
	JFC9WcHJhu/TInOp5l7x1sFPfSwNUWo8Zyiv9EEPtSDjRj6uFru6Io+VX+DKr1mUFX5xzuwaXoT
	EqONfWSqGSRw2FbkBs/zNyHR3Xvz1Nav3pzxghdbbI8g8h5xjzfCTEhCMRNsTI7VWtNr86oMmDA
	V8aPJ2DDNL/RAw9bWKQZg5YgduwwhVU/ApZl9cQomHspXyzRFyTDYlBUnSa7Y7Iuw9Y0C73H8Ts
	MGj0sGylLQbQiRs6ztCmS6Rx61OnmL7nRNuGiWRFTV6VYgx+Kqp3oeB4MJD6oZ0R8l0+ZoZGHwu
	nczIS7DOymQNCtH/0hg+XCK7sgBOEtIB9UtKhvqTri+Xc3xMppxI9Gue5l17GHBcTp0l1EhaTvZ
	2SIw8lx8s4RKMZvKdBgvqjCow7YtOZjP474tVBlOGctTjFdLaGm4RB5F+E7dy8EM1JL4kbIUELW
	NEFL4FVw=
X-Received: by 2002:a05:620a:2954:b0:94a:9a6f:a9d2 with SMTP id af79cd13be357-94ac2f44cb0mr94230185a.46.1796758029197;
        Tue, 08 Dec 2026 11:27:09 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ac43f82c7sm236885a.11.2026.12.08.11.27.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 11:27:08 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 18/60] mm/khugepaged: base the recommended
 min_free_kbytes on common memory
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: Yury Norov <ynorov@nvidia.com>
Cc: gourry@gourry.net, Yury Norov <yury.norov@gmail.com>, 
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
In-Reply-To: <awMbTMt2M876rTy9@yury>
References: <20261120-private_nodes_v6-v1-0-74f5f9a115c2@gourry.net>
 <20261120-private_nodes_v6-v1-18-74f5f9a115c2@gourry.net>
 <awMbTMt2M876rTy9@yury>
Date: Tue, 08 Dec 2026 14:27:03 -0500
Message-Id: <179675802355.2841792.17344328811543103384.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Stat-Signature: sp97mecnecb8bsij7wtxyxwhrgpcsi39
X-Rspam-User:
X-Rspamd-Queue-Id: 369C240004
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796758030-659367
X-HE-Meta: U2FsdGVkX1/zNUWJrfRsx0PIXIlDfCd43eq2jdiu7kTdr2h6+sBHvOD606Far+fPBy7SHI/on6JL3t2omQJt47MX5iLtKjAiDqjr9QZe58XOihBnqFyDXhuDwr2JaYF+YX62Q956rsLITwQVEFtyBefsonO6Kg7fHZLG7P8DAlAFMdU7AeWwQAOkdtgMt3oY7n8XJJNRXiTG1Y3slyYwx1GdN6bRfpibFco2ECKvRvh5kgnc5PPSAiaTLsDZoTe6WJRORdk5EgLJpd3Jsmy7cZWP30I1NcEdWhMrtar1tD9YtZh2TPeXH9tHVk1foQWMBAson3WuRNcN8BA8kXQWsEEHmRuvVjd2icCQFSFJiIxYOuYopp7fI3QbcgDYySpHYCVeLLnfYT6zlBFIAoP+QIeFcL7p2ysNJ+hI+YGEf/z0cHRVXpLt6NbwarE6LEnOAAVTB/I9slSd8iQtFyl0H0COKHTWdoyZckM37+9Q0xvrILpKOI9Q168zlnd0obror69jmsYqndc/HnohBFT6OrN7louIqFBF5H3KUpzCjs3D4AdfIR+3Vi9H42PHfZj91os3OG4e0qMsqGCACYLcKfNXiYyyeI85JGx1w7/ZI8mhL+iWAHaAySHc8Zk5Bd53gKWfSK4wRi3khRXUQV2kPecgJdN5J/AqbvyChB0uoxAyETU0r25Tc8XWC5sRjcxwkm/H94d8FDjk89k41Opc2SPhTvMcW8Jj3pilveJxpRBaH1sCbvZlXz26MbzGggpCdw28tg6UTWYOr0mJ+SdMkmV88ypaqkpQVfqsYvGuXDCQsbm8zEaucpPU0IkxqyMr6WQJPfLI5UTWuymoHeyICCJLCdBkXe9scSYpCLQ+dP54BFJ/S84wUVXVk9Omer0m/C9son52pA8hgK3xcexFlY13aJ6zpG0cyLP/Pt7Z6Sa4UbYrnCRUzGHS/M2Gk/t671DAUKRlTzUaCoVFDpS
 3mA7iTb9
 dEyrPt0umtjpUoJvuTY3BMTflgNnp+Ki4T0WxUFp/KoHP2ot+tKOyTKcV68FjbxsPIsvbUekXBGvOSCHobLkA4z8FlOl0FGRGSRqfWzvGbMAoITm02gjwMffLZNAeecRhrcUPgYInZS7muAvBRfPgqCgL2Ntih52553kDUeNO+s9a189yzsAZSw1sWjVZLA+DVqbnK7mIKHDU2tEzJHXPmtjraqqYbTPdMnIXwSjvY7B0Ylxipr53IcBLgO2mCuwL4ux8ltAnOcNuiPSfoyhbCmJmGzjPa4nmboQm+PgI9pCAKjAjl5CY7oseT9BcNbmfAmQ+gtYwTcIJ+v4l/n+yyr46UvNtJmtGd+vDyD39kyBHqTu3BJV2yTOOAic7stF468vmzzNCPMufz+GwpCx2X5YdOf3+XQSmot+F6h0GbqI2mQsVbDpj4Vgy98GBlMEH3AebBfao5VV1DXacrXROklgUBOhnzZcFPkzrDr2XHc3qKZT2L3YkFkk+Z6ObM1GOCgpYlGH3OdoXK4Dr/dsc9dl1Sp4I+3h5bgxGaXQLOlq5wrS+XYcOZnqAGGHJD00ONC7uiQZgR41DI50C7EWu86oQBDoj64BoiABETVcA4MCtGN8=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-11-22 11:41 -0500, Yury Norov wrote:
> On Fri, Nov 20, 2026 at 01:09:09PM -0500, Gregory Price via B4 Relay wrote:
> > From: "Gregory Price (Meta)" <gourry@gourry.net>
> > 
> > set_recommended_min_free_kbytes() reserves two pageblocks per populated
> > zone to help THP allocations avoid fragmentation. The reserve serves
> > ordinary allocations, which use only common memory, so count only the
> > zones on N_MEMORY_COMMON nodes.
> > 
> > Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
> > ---
> >  mm/khugepaged.c | 3 +++
> >  1 file changed, 3 insertions(+)
> > 
> > diff --git a/mm/khugepaged.c b/mm/khugepaged.c
> > index 2dc4245814df..a930d99f89da 100644
> > --- a/mm/khugepaged.c
> > +++ b/mm/khugepaged.c
> > @@ -3151,6 +3151,9 @@ void set_recommended_min_free_kbytes(void)
> >  	}
> >  
> >  	for_each_populated_zone(zone) {
> > +		if (!node_state(zone_to_nid(zone), N_MEMORY_COMMON))
> > +			continue;
> 
> This is the 2nd time you add this check. Maybe fold it into the
> for_each()? Assuming, you keep N_MEMORY meaning unchanged, that would
> look like:
> 
>  #define for_each_populated_zone_state(zone, state)            \
>          for (zone = (first_online_pgdat())->node_zones;       \
>               zone;                                            \
>               zone = next_zone(zone))                          \
>                  if (!populated_zone(zone) ||                  \
>                      !node_state(zone_to_nid(zone), state))    \
>                          ; /* do nothing */                    \
>                  else 
>  
>  #define for_each_populated_n_memory_zone(zone)                \
>             for_each_populated_zone_state(zone, N_MEMORY)
> 
> 

After taking another look, we only seem to use this check 2 or 3 times,
it may not be worth the additional generalization.

I think i'm going to leave it for now, and if we decide the pattern is
likely to repeat, we can add this cleanup on top - for now it's not
much of a reduction.  Once things settle the patterns should be much
clearer.

-- 
~Gregory


