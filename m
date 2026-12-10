Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 57523606A325
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 17:39:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=VpPjc2P5
Received: by kanga.kvack.org (Postfix)
	id 6E7566B08EB; Thu, 10 Dec 2026 12:39:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6BE996B08ED; Thu, 10 Dec 2026 12:39:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5ADE06B08EE; Thu, 10 Dec 2026 12:39:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 28B656B08EB
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 12:39:54 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id B6B1FA7C85
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 17:39:53 +0000 (UTC)
X-FDA: 85528786266.14.5BFBE6E
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	by imf17.hostedemail.com (Postfix) with ESMTP id A80614000F
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 17:39:51 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=suse.com header.s=google header.b=VpPjc2P5;
	dmarc=pass (policy=quarantine) header.from=suse.com;
	spf=pass (imf17.hostedemail.com: domain of mhocko@suse.com designates 209.85.221.47 as permitted sender) smtp.mailfrom=mhocko@suse.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796924392;
	b=hvMRKbvL1Tk1JyXyj2qPMhWcB0a4U3QlAcHunmLBzXY1Cc9Wxc/c2wTviZvnNLFQKrOuwy
	yMTmGng/7b4QHxS1HY+izFCHf/72ZhaWrS+mx2Pt4HrRyquU1I55X9QRnLZMtcDldHmS/M
	1kKE4eZNJMSQi21ocd8CZdq4rQSud8c=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796924392;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=XNPFK1XJnO1DMCH4f2CtJR27vKa2I9oaTkq468cQp6I=;
	b=niE92AmJ12ym4QeVmB1nmspgJf+qRIY0//sqvM6CBRsPbxQ1M4ZMlmxwUjwhMd1gD9PrLF
	GvRdLVw2+RJY8BdkzyzFrOMWhSMcBFvKoxvTiHTzrDNAVCCEm44O4GQZ11jgc1hxJQ6cHG
	Ezj7256DJcz3PM+SNdnTc1dy230yxb8=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=suse.com header.s=google header.b=VpPjc2P5;
	dmarc=pass (policy=quarantine) header.from=suse.com;
	spf=pass (imf17.hostedemail.com: domain of mhocko@suse.com designates 209.85.221.47 as permitted sender) smtp.mailfrom=mhocko@suse.com
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4ac08f4a0b2so2264f8f.3
        for <linux-mm@kvack.org>; Thu, 10 Dec 2026 09:39:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796924390; x=1797529190; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XNPFK1XJnO1DMCH4f2CtJR27vKa2I9oaTkq468cQp6I=;
        b=VpPjc2P5YkD5pfexrXAVB+LsywkzCVHa6UbSyX0jcJK5kn2eKGynxskSP6dHtlAYns
         V/U5zoU75mjAJoa060QcADrC9eA3X7xwBmfJsDnKi12WYgWiK9G1nT6i8JDxBws+PGT7
         u7PD89gwRWhKcx/AVUAflw/29JWOespHhU1/Pa3XhggYUxcMVfGafbddFBoz3Xwqcfpt
         SSRSw8HWRLda2hrJZe9DDCn1xnbPVydVKfto+Bf0tpyJ6O+6Z7g8HYhAhiS3VguBkH/v
         t12r7RUF17WOYBON+aifbFPKUTHsPHnj8fw59aMsCi5pS/KsMqVp2vE4DMlW6JcrAdjl
         l+9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796924390; x=1797529190;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XNPFK1XJnO1DMCH4f2CtJR27vKa2I9oaTkq468cQp6I=;
        b=IAdhV4eTCdlRIGAkjtMUKoeEGMATeCaMbtjoZTqsMCN18Tjag8nd4ZCQn76XVpWLjh
         anBx3EhbJICdrH05Svv1nsgZTvE8w/TxDleIGnGrcE/kLcmaLTFL2SzN19FcDUyOXv8n
         A4PgHbewL9VAwEirO1m48WyHjPNotzXlljYvWgCoktF/U6TVp656MBUUyqsGc4c5lXqH
         ZwaP0y8j8CskYxN9dVOsMlGTmZ96V/xc/GhATMyFIZ3ozBHUVxRVR18XCJaeKlYlEzKm
         xpwyOxneBLJZooTGp2PGDYmkSJMLaxJrEFm6j7ykawefg/B5gAXBUKLJcmi50+RmcRdB
         noUw==
X-Forwarded-Encrypted: i=1; AL+hErEmGQLoav9dd5xueNnDChYXMQH3aU33J6zaKU6udQki6DmStwmrARvWMbECyOmU9hTEYU4j5g+x1Q==@kvack.org
X-Gm-Message-State: AB4q+uHOERNPxHMYeV49SlvRmcPoy/FBg3YS9Ald+Kj2JIqUzcsm41iL
	e1tWVAqiiMZADrDUXK/Thj66vEXhnSxlIgnSk6TF8t99o+BiFMn3QdWJgfz2b/oIug4=
X-Gm-Gg: AZFdTZfA3LcCuRSk4neg2i6PuWpvt7PRKKB0aiecK5rL9JCZSX8pudLFOKitGZAHk1V
	aR+VoAV3hA0UII46ijq58O/Zb0nVU8/pbAyiTFMVz8VDDbtdjpiR5ZPrgpHDcplv5K32NMoQvZT
	TmtViClAwKz1SU5mYJkIpNsJdC3aR6ZzLtIc6/XVxG5wf5kB3j7+jZqwEVmq7W0f7napkxYXnlY
	U5CQG9tFYIGQc2L2Z/YLQk45G5vH/T9Yk5oUUcU2OoDJCXS/8WpUTszg3X+/JWE+xOPjktykSTV
	38HHY3VFoHd8WUavTPv9ERS8PPJ1rxdqpyZ8Suz6UFtfEi7K3P5voyRFSsbS96QciyABd2qxvSc
	rU/5WOom13w6YnpLIkYHcQCXZ+hsIvKp3GoezJgSTiHwwYUOU/VEJ0bremNLPYazr0lP69MlBr9
	WXKNrpDnuC4R4Y0wYPQvTCLM1oIXmIrB3Qw6P2C7c0K6R99bLZye0kHDxlJspVO4XMCQw53/Qpm
	qDNNoZaKGCs2lLGVtaBRyusYrE2BBtAco5RlJ3BNOsCiNq2C7zsNqJo7Irnl8PPa+rW0mdvhtb0
	jL4d+loPBPxio8qnr2xPiW2jKZh0Ca1PkODIyA/dIhpSQ0Z9FVIELlyzIokFh8bO
X-Received: by 2002:a05:6000:258a:b0:4a4:7328:21f1 with SMTP id ffacd0b85a97d-4e047fedd30mr11862827f8f.24.1796924389928;
        Thu, 10 Dec 2026 09:39:49 -0800 (PST)
Received: from localhost (109-81-27-207.rct.o2.cz. [109.81.27.207])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e192e12b29sm8059890f8f.8.2026.12.10.09.39.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 09:39:49 -0800 (PST)
Date: Thu, 10 Dec 2026 18:39:48 +0100
From: Michal Hocko <mhocko@suse.com>
To: Roman Gushchin <roman@kernel.org>
Cc: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Andrew Morton <akpm@linux-foundation.org>,
	Miaohe Lin <linmiaohe@huawei.com>,
	Naoya Horiguchi <nao.horiguchi@gmail.com>,
	Mike Rapoport <rppt@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Alexander Graf <graf@amazon.com>,
	David Hildenbrand <david@kernel.org>,
	John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>,
	Xu Xin <xu.xin@linux.dev>,
	Chengming Zhou <chengming.zhou@linux.dev>,
	Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>,
	Qi Zheng <qi.zheng@linux.dev>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Zi Yan <ziy@nvidia.com>, Matthew Brost <matthew.brost@intel.com>,
	Joshua Hahn <joshua.hahnjy@gmail.com>,
	Byungchul Park <byungchul@sk.com>,
	Gregory Price <gourry@gourry.net>,
	Ying Huang <ying.huang@linux.alibaba.com>,
	Alistair Popple <apopple@nvidia.com>,
	David Rientjes <rientjes@google.com>,
	Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>,
	Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Chris Li <chrisl@kernel.org>,
	Kemeng Shi <shikemeng@huaweicloud.com>,
	Nhat Pham <nphamcs@gmail.com>,
	Youngjun Park <youngjun.park@lge.com>,
	"Liam R. Howlett" <liam@infradead.org>,
	Nico Pache <nico.pache@linux.dev>,
	Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>,
	Lance Yang <lance.yang@linux.dev>,
	Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>,
	Dennis Zhou <dennis@kernel.org>, Tejun Heo <tj@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Yosry Ahmed <yosry@kernel.org>, Muchun Song <muchun.song@linux.dev>,
	Suren Baghdasaryan <surenb@google.com>,
	Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>,
	Rik van Riel <riel@surriel.com>, Jason Gunthorpe <jgg@ziepe.ca>,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 02/17] MAINTAINERS: remove inactive memcg maintainer
Message-ID: <axrj5JJbBDtYRdjU@tiehlicka>
References: <20261201-cleanup-inactive-mm-maintainers-v1-0-a20c7610600e@kernel.org>
 <20261201-cleanup-inactive-mm-maintainers-v1-2-a20c7610600e@kernel.org>
 <axHNXbFRzigP0e5I@linux.dev>
 <axcDUOjhaLGK3-0c@gremlin>
 <7ia4cxrcizu4.fsf@castle.c.googlers.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <7ia4cxrcizu4.fsf@castle.c.googlers.com>
X-Stat-Signature: w7cn4p5eon9tto8jwb8f5fjzx8xjhqrx
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: A80614000F
X-Rspamd-Server: rspam07
X-HE-Tag: 1796924391-148912
X-HE-Meta: U2FsdGVkX18+4qcwqNi63NVk33s0jb4SqEEudL0Bsk4mB+ADWm6DKHI3KlcY6ZHafUpf2LgRLG4BgIYv7z4l3ry6HJHBpVg8FYFyh/rT1y1NFXVayaufF2zqJB9WjGgmKWinBsV+IidgAdcUH6gIO0By/qvqCRyQNP+sbJ5E4kBvbrVMkTyZ4qOEBtDTTXWXXrL819l19mXhTESrKCiQ1FHamgei7yuo4f2jUh1mvjQVa57hKX8clnyFZ7BQqeModgjWA+AHckkCaT9qxJOEZ7tRBb0eTeIRE5lkQKV/6mGBCQpTMdwIPlBy8O5Qd20RM5xZMYdh0lBOI9I9s5JFGh4WmpeAlmAT9vrgtbrW7O6bJdCR3SPTsvSAN9gTJfR6uSydEXvhJ15so3KUbdYlJljY630FT9sX9UxDp0qEWTf73OxNORstvnOCfXJDY3/6AWID9S3YVsd016e4oAdtsPRFanc5VeF8oqJ4I8BUSWqQEK3PhIr2DYavqUhVcBYMfh0CUFToJccoVqaifEYRhrJprRI0k0C4/4z903YR2YM/EMlwlAU/DcYe6u2bW47jmDkrpW8ummbiE6FlyTaLFrJP4PqDSZA9a5au0PuTwaYOXVBqTLvT+LWp1HVNxnpMm8BYbDXodffBzJKe4PrmpAKR6GCrilxT4RAzfwv+oPpIXgmOEvYL0m4IHoSYWhidYGuFYw3vSB2JTG+iQmYeqIO5949vpMmk4RFEZLMd5fZqmrdphKCsU++4tQYEx6j1f8lEBht1rUNm+05HY1TLR5IBymBlLp+d0zlTaLigIJr/BzMgOOGumDWURTYjFGppfsNaMmwcijznTwEz9FqXkYgB8sOULvNW19hX3cQIsg2Aocq1DX/R9YqbE0NAkrUOz/M6HzI0I9p79JFwQSixrtFmORr2VS6qrktRtdADqUjVnAq2hOo2S/8MhnOzuc9HDCMqEUMQTDEHA7sB6cj
 T+sSjLJU
 7zMfWEgiaNz+yJmI7sC9c69McsDAqsRkquwI8c1cfdh2uf4zYlVRqJXmAEY6xfeaTvewmvI7XY7p6lUnlhiUjUgV6T+izUSFii+MhvZ1Okd+9CBKyaVy7O0VCxogwM6fpttAhxqWg850I3tAANqMx+XWJpNttK5GQJoJgfLy/elSx7K81swxYNBOpvxGBkJ4R2CVugkP2X0vrbMe0SF2BQNOhX1U3laTqij2ta/54J/Qa+JdjdWVoIhMy3a6QtLr96ejL1XexV1kgXdCmd+6rvD5XngBbLcynkaNYkEufdR8mtI4PWfJsVFwSSNXSHPR23xOzYXZfJKp0BSAEuK7YQEmo/Skvpejf+D53Ja9qVkcNt1zYirxNRQXs+/vF5S9WsdWhQ0tURxVOXfg5fFACRTRJeSfnvgsG36Fu8ur5i4ywzYg8rPsyV8/ZA6gAeR6KXoym9EKPevc/7Os2YCT/Mu4zQvPKdtSdaZnU4T0Y1NtPotl+JnSCGi0sr8mVqjwEZhejQDl9wgNwmzgAgTjhoWk3u28H0UbIdjSDlht8Ts1Q7zGfqfr9px7d0q1a0h67K/Ts4PEOjuy2IH0dnetEV6m9ikhko6337+gOmO+o1w2YrfCwEh2UH5g17DdKu0gC62nIPGz1EEKOxmHfB8D9XT201Q+iXxQUODxHImikhjZRpQ4=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon 07-12-26 20:46:11, Roman Gushchin wrote:
> "Lorenzo Stoakes (ARM)" <ljs@kernel.org> writes:
> 
> > On Thu, Dec 03, 2026 at 12:14:12PM -0800, Shakeel Butt wrote:
> >> Please drop this patch as Roman will continue to help in maintaining memcg.
> >
> > Hi Shakeel, sorry for taking so long to get back to you on this.
> >
> > As per other responses, this is really only about bandwidth.
> >
> > 16 responses over the year and 4 over the past 6 months, for a component
> > this busy, suggests the bandwidth isn't there at the moment.
> >
> > As David said ([0]) there's no shame whatsoever in this, we're just trying
> > to ensure MAINTAINERS reflects those with the time available to do the
> > work:
> >
> > 	"A maintainer that is unable to keep up with the responsibilities, for whatever
> > 	reason, is in fact no longer maintaining that code.
> >
> > 	...
> >
> > 	It happens to the best of us and there is nothing shameful about that.
> >
> > 	But that person will be listed in the file and contributors will have the
> > 	expectation that people listed as M will actually take ownership of their entry
> > 	for code submissions, reported fixes, high level guidance, conflict resolution,
> > 	community work ...
> >
> > 	This gets even more important as we delegate more responsibility to MM component
> > 	maintainers."
> >
> > So I think it's a question of whether this is likely to change - Roman, do
> > you expect to have more bandwidth for memcg maintainership moving forwards?
> > If not, would an R: entry be a better reflection of things?
> 
> I hope so, but obviously it's hard to predict anything now. This year
> was really busy with Sashiko. So if you/David feel strongly about it,
> feel free to drop me. R makes not much sense to me.

I do agree it is hard to predict anything at this stage. I can say just
one thing. It is better to have a committed (even if not active
recently) maintainer than not having one.

Now that memcg is moving to a dedicated git tree we will see how things
work out. If we are not keeping up we might need to reconsider our M
entries on our own.

That being said, I do back up Roman as a co-maintainer and I am not a
huge fan of stats based nominations and more imporatantly
de-nominations. Stats might be good to start discussion but it should be
a personal decision of anybody involved.

Thanks!
-- 
Michal Hocko
SUSE Labs

