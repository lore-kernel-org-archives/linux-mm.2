Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 750BD606A32F
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 03:36:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=IOzlZxXG
Received: by kanga.kvack.org (Postfix)
	id 7EE0A6B05B5; Thu,  3 Dec 2026 22:36:50 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7C54B6B05B6; Thu,  3 Dec 2026 22:36:50 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6DC126B05B7; Thu,  3 Dec 2026 22:36:50 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 4AA616B05B5
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 22:36:50 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id C4F50A025D
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 03:36:49 +0000 (UTC)
X-FDA: 85504888938.25.185184C
Received: from mail-qk1-f174.google.com (mail-qk1-f174.google.com [209.85.222.174])
	by imf31.hostedemail.com (Postfix) with ESMTP id BFE0A20006
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 03:36:47 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=IOzlZxXG;
	spf=pass (imf31.hostedemail.com: domain of gourry@gourry.net designates 209.85.222.174 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796355408;
	b=y+EV2nWTV1wgIP3IESZeNtcgOxEdt9MCMs46ehe/wEQ/wqHrwIE8B7H8tAirMB8gf1NqPA
	FMgkXVdvEeNa4j5yfEZE/M2sZd7LGiq533do3Jjqg6g1bAcdXZE1Vt50W8KwdWb4jlNoRH
	M42cr8jzd9bEQoyIOUDTyal/KC6SdUs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796355407;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=6yLebVXJp/ePLhL0uuPU2fmdYrSuDfYSef8WY/aeNXE=;
	b=i+GmUxCbRACuIwnTydHJWyi4FcA+X4uJyHbIRyAiPP8NCP3avqh28WHpftLf/k+7WQt/BX
	VFwtaptKwvDycmZqOp6bgOS3pbyA98x6ZUUs7s8YLy44D6jd8UIAAgM/Ji6syloBiq69qS
	3yCa8bIJ/DvPXIEjMZZuhPxzuPKrrFk=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=IOzlZxXG;
	spf=pass (imf31.hostedemail.com: domain of gourry@gourry.net designates 209.85.222.174 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-949657a20d7so37107985a.1
        for <linux-mm@kvack.org>; Thu, 03 Dec 2026 19:36:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796355407; x=1796960207; darn=kvack.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=6yLebVXJp/ePLhL0uuPU2fmdYrSuDfYSef8WY/aeNXE=;
        b=IOzlZxXGUO4AYe9HDkbqn0PT3NUNNq7XyrGauSCM7BU09ew1LeNYyeZa6LtZ9Tru7r
         0lJuT7u2g75cZYsPvpKtXbRRCBt7Akk3slM+KN48uDcJ5m0ic0vL8f79XMeIzCOx/HeZ
         sFQPxHf2oNLxcLJXA1v8CektuexsfNWP7V6trQ0C/XsxtvYB3QZTyPR7kjl1RFdqLh+s
         d/PK/GTPZtZqMAdgwql2XtjN3Ohqcwzef4gyv/IRqWD1wOBL5/BCAP0Rocbaik5b0eP2
         AsCGJf16mzOOolHgtuNtJNB9nwJO6Ew0Bxm9xvh8szKr8aRtbUAI30Sivpl5XIriUzij
         EH4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796355407; x=1796960207;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6yLebVXJp/ePLhL0uuPU2fmdYrSuDfYSef8WY/aeNXE=;
        b=YiC7l4VNkdvEqqUQw8qs4HCssI8bHaxfncxQEittRth9Kwn+FttVsWdoArciUGWCUY
         DT2DjfTxjmM6zEK0HfA/V4Wizuj4h9kc1EEWqTZcVTZUFWILRct8R6uSLYNVdME3T9NI
         UrxbVCV8vSbn3QuzURNsImH+DrNnY/iUPd6d359fSEjiGoPve9Kaa/izAAEflrf1S4ah
         OIUHwO24oZ55S7HCzMizF2+u5+klj/pj5nRKFNxFlQxCVsC+VbdqQUEN3ARFPHuPQ3BJ
         V3d9S34+mWbMt7HUVmm7vBuWrO/uioGGhKd3ccEwXoepte/VYchAVRYWX0ZO5iOOX5dK
         vh4Q==
X-Forwarded-Encrypted: i=1; AL+hErEoJ4l3d9WGP8iqewXathWYTs9iKND3TXhqEKqHLvZxVlXK/DaZ8cC0V+bEuKbXEyQIlKjQz+2zJA==@kvack.org
X-Gm-Message-State: APuU4Z/0ONYSTNsVZDinnxE77IjW8vimRJGhP8LQRC0p+/v+ZBHaamBf
	ibZD2vsolREKfujR1INWouL+IjLHT/Z+FYBxnNP4UH/iLtsTjMys05o5Z6aO4c5U6As=
X-Gm-Gg: AZFdTZeqXqrhoEcqPi8GU+Kjew/aikaLoxUzSy6v+LqhKmLFKB3qP5VJTK6J+CkAqpG
	6k2u/4xtUii6QNQvOiqLq7NglZ2det083GMgR/UhChD32A91A9FHS72pN8iDbz/XxsMBVLqvBls
	qMExcP9zLt+4gP6Wtzs7UfUUXUt4lvR/XQ+wwYUI/91g9STTwQaH2Mpp5mpZFKJTjNwVUt01MV5
	N/NpEGJB8hgY3BdvFIlSV8EuscwUXgjODINSi70OTjQO1AFiF67dFsUmGE03959rmplOl4SXp5P
	vDRKVcDIHFnmUpIULWaU8lAUB1EHxVmSQPMk1uL1U2uklvcL0OJn+jz3ltlLBqEdYsW4igkvE5+
	CRZ1duiTMb4+lPHDgCdIY9GtAwXAhXjZdIocRQibDgv0X8E7Uda+whbUZUnvfHMi/yDCxM2SvUx
	1rETDd09rIHCr8nxTyRWEWGyLhu78xQXXuHZla+9yGZdQ5Ez8Ikxlp5AF4DZ/xGNkganlRhxK1/
	XTQX5NjOOcgsbVUz4lZep2rqNvlmWLZadnd/oJk2v7HET4eZMqRYhZW+ef4Is3ZJkQdOfnMEbjX
	4ZdoQIyyWx4+3LnwUeJsmyqjpGRAlxd3l4NoKsNl1jUdmCLWRMhsdP1om/0a65NFMTOzJ7F/nLl
	9nbDGSBY=
X-Received: by 2002:a05:620a:4889:b0:93c:a191:88fe with SMTP id af79cd13be357-94a82690380mr117680885a.8.1796355406678;
        Thu, 03 Dec 2026 19:36:46 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f5166c5sm131422285a.37.2026.12.03.19.36.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 19:36:46 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 11/11] nodemask: add cpumask-style operation size
 bounds
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: Yury Norov <ynorov@nvidia.com>
Cc: "Gregory Price (Meta)" <gourry@gourry.net>, 
 linux-kernel@vger.kernel.org, Andrew Morton <akpm@linux-foundation.org>, 
 linux-mm@kvack.org, Rasmus Villemoes <linux@rasmusvillemoes.dk>, 
 David Hildenbrand <david@kernel.org>, Zi Yan <ziy@nvidia.com>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Rakie Kim <rakie.kim@sk.com>, 
 Ying Huang <ying.huang@linux.alibaba.com>, 
 Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
 Johannes Weiner <hannes@cmpxchg.org>, Kairui Song <kasong@tencent.com>, 
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>, 
 Jens Axboe <axboe@kernel.dk>, Peter Zijlstra <peterz@infradead.org>, 
 Mel Gorman <mgorman@suse.de>, Steven Rostedt <rostedt@goodmis.org>, 
 Masami Hiramatsu <mhiramat@kernel.org>, 
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
 linux-mips@vger.kernel.org, linux-acpi@vger.kernel.org, 
 linux-block@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
 "Liam R. Howlett" <liam@infradead.org>, 
 Axel Rasmussen <axelrasmussen@google.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Baoquan He <baoquan.he@linux.dev>, Barry Song <baohua@kernel.org>, 
 Linus Torvalds <torvalds@linux-foundation.org>, 
 Lorenzo Stoakes <ljs@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Mike Rapoport <rppt@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
 Shakeel Butt <shakeel.butt@linux.dev>, 
 Suren Baghdasaryan <surenb@google.com>, Vlastimil Babka <vbabka@kernel.org>, 
 Wei Xu <weixugc@google.com>, Yuanchu Xie <yuanchu@google.com>, 
 Yury Norov <yury.norov@gmail.com>
In-Reply-To: <aw9f3BAkEtF3-4TF@yury>
References: <20261127230128.111933-1-ynorov@nvidia.com>
 <20261127230128.111933-12-ynorov@nvidia.com>
 <179606877701.412063.14508847057119050581.b4-reply@b4>
 <aw9f3BAkEtF3-4TF@yury>
Date: Thu, 03 Dec 2026 22:36:45 -0500
Message-Id: <179635540504.2841792.2005044088717378533.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Stat-Signature: yug1iqugcy8kejxgstczmzo3zxia7z6h
X-Rspam-User:
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: BFE0A20006
X-Rspamd-Server: rspam01
X-HE-Tag: 1796355407-875902
X-HE-Meta: U2FsdGVkX1/HvIdwUTcGUFMDdlzOpScrea9nrHCeh6q2T9/T7Abf2RalL7j87j+y9HRgzgyvgu31Y0k/bStSnBnoLUvmRjTa32kQNqJ/CR92DF4Tia2scMjcdiTgcU0wj5gJZTCDorhQFOlX+9WN8wfq/Q4hHapqTltrRDCfcb7UgVR4yfN5nfYPZpmYRCj1DB/A/wi0APj23LGpObNgmD98jFZF0lgwitz6b3BiT427v6+hvPzPL0Hc2Z+zcoWP4j9A3At2od0NBI2EvoQJoeR1UHcopdk5sZt4kej94K481GKt/XcWjpCHDH9gm6yKDgi6+/epNMFWDjKxyPOiZfO+Wum8E9weUcwfX6t0JCCflDTccz5y0c51kQKfOWEZh/K1k7/E8lCNtVhPs+nNRJUfeq/85F+TbWdoGnfmMRBbhGh1Zh8zTLnn0dm4YGqSfjZ/ithgQyY5aMupFcMhGYikUInADDLB5lKm5CRLxpDNo+/O6Oj9l13OJXpkUgTBQJKFHyojqWtGgqxNSMCs2exeIEP46IY2v1ppvBLD5oYN4FKznfmkJfgN5wwh8jV1HFaSwvQ9FDsBpQoh1LIEXcjIenbUCxS2jFL8ozOwzveM5iiVPYfS7eCAKu6dWOGfBNjar0PyBTrhbw06aqRw842snH2/oOrnKoIiT0RsxTKWEvx585SjsC02e6/ewxQ4NoY9f+ohxUWc5rVlt9jjXQQDtNa2OTEru9CxKSspIjcnDg2k9E8SlK/kiEmxyfO/vI/M2ru89GObaCe1GCCUOwImre8eOe1IBzQj6JEng8mTiJ/rlZXF/sSccmo99FqiMeuhA/aW3kb6p0+FP7QUBtK6/A0mw4jjFZPwlQgZwDv9HgBBXFwC67psQuIAELavbqFW59qNm11XI/S/fgnVz5zb2g/qjDIufd3X9NQRorf68KzAh5NoadK1yeOU7YA4JCDhYADHUSJUSYYqhMJ
 vaCnoxPV
 wsK/R/9wwfY+hiYbdD6aEyhNP3AJUhyHtLs13k3bCVEt/8FIHS8wG3aUoE5t5btKmJA5fKyHxBJehuP6BTtvF0s6sRHPakOoYBKcFPbJZG2fuOX+ny8r9oOvE+dlHTo1CSjAnObrod+s10RldUILngIVh0GoulgDtMylRUPlO+Y2Q6sNvnwO44VqyeFioNvXHRVkHiNv92lUR8adquhZDn/Vv42eYfY8nbcNQT/BvXo/2zOohACAQWA2dSKYV4OxUdSwW9/4Semge1hXJsFoQfxPlZrmkoKDZZvuqoCw1K9qqiD0JQhVvPqe4fIEtcaH6KQ6gFWT2qzFqJUny8xaMZg4J+ncbylvIXdiV38kV+ncXCxrX8pNu68f9w4wmRInIcm/17Vc5qY8HQM0Rwtaithp0dqhnYyJi+OMmGl7B/EkZf219HH1DTaORbRN9tf+I2oTbKSIy4bZ7agp6cRN8XTyvEGcUY1XaHVoy2+Inl81zoDxd1FbqdmQ+fAQw1zAF6yfM
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-01 19:01 -0500, Yury Norov wrote:
> > This breaks cpuset.mems :
> > 
> > 2 node host - {0,1}
> > 
> > echo 0-3:1/4 > cpuset.mems 
> > before: succeeds - result: {0}
> > now: ERANGE
> 
> Here user explicitly refers non-existing nodes 2 and 3. So, as for the
> patch #3, it's unclear, do we erroneously accept the invalid input? 
>

You assume they're non-existing.  They're not presently hotplugged.

cpuset.mems can contain valid but empty nodes, and this is allowed.

> Any example with explicit boundaries is vulnerable. The above 0-3:1/4
> would work fine for 2-node machine with MAX_NUMNODES == 1024. But if I
> will recompile my kernel with MAX_NUMNODES == 2, it will return ERANGE.
> It already happens on master, and nobody complains. 
> 
> > echo 0-1:1/_ > cpuset.mems
> > before: succeeds - result: {0}
> > now: {0,1}
> 
> Did you mean 0-1:1/N? 
> 
> I'm one of those who invented that N notation, and I'm pretty
> confident that "2 nodes and 0-1:1/N" simply means all node".
>

Before the patch, cpuset.mems parsed range endpoints against
MAX_NUMNODES, then checked which nodes the pattern actually selected.

After the patch, it rejects anything in [nr_node_ids, MAX_NUMNODES)
before applying the pattern.

For example MAX_NUMNODES=1024 and nr_node_ids=2, 0-3:1/4 used to succeed
and selected only {0}.  Now it fails with ERANGE because the endpoint on
the range is 3.

Maybe we want that, maybe we don't.  We should be open about the change.

Another scan, this can also affect the tmpfs mpol= mount option.

At the very least, please note this in the changelog and make it
obvious. I will likely test this all a bit further.

> I asked AI to find an example of using N in the group part of nodelist
> description, and it found nothing deployed. I asked to check all distros
> and major apps that would immediately observe this switch to runtime
> nr_node_ids, and it found nothing again.
>

"clanker says this breaks nothing in distro code" is not good evidence
because we don't know else is using these interfaces.

It's good data, but not itself an argument to go forcefully changing the
ABI without discussion.

I'm otherwise ok with the overall direction of this, I just don't want
to overlook these rough edges.

-- 
~Gregory


