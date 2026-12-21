Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B4286606A686
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 14:42:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=hl5YXszI
Received: by kanga.kvack.org (Postfix)
	id C42136B05B2; Mon, 21 Dec 2026 09:42:52 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BF2CA6B05B3; Mon, 21 Dec 2026 09:42:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AE1496B05B4; Mon, 21 Dec 2026 09:42:52 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 8F94F6B05B2
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 09:42:52 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 1FD14A97A9
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 14:42:52 +0000 (UTC)
X-FDA: 85568256984.01.C76E389
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	by imf01.hostedemail.com (Postfix) with ESMTP id 4434D40008
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 14:42:50 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=hl5YXszI;
	spf=pass (imf01.hostedemail.com: domain of chris@chrisdown.name designates 209.85.221.52 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797864170;
	b=blqwZ6UL4BI9OM3fj4OtS6znuMtuXi+5G79c82ulLbvMTXffQUaJ7JL9jJk0QAYvbMTr/g
	azNzY8GiEquAOw7/G0ms8bTtX0z+G+Pffiwdza4VcX6VLq1Hru24rrkaULkk+9rS5av+bK
	hxHdJX/XAY/ggJqKoGHdzgDGT/wcJj4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797864170;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=YY/WhKTD0uW5KHs64ME+L7p+RfWzuewaEHgeA3rLKvE=;
	b=ByQvGGibCDarOnWvMnwAyPMtfvkyzzOZ9hdmuf/H/FewxItUZ4hS8zkYh8Yi8ejGckURhM
	b3dXYZuveVDiam1lFVth7313BP7+k19d22h3k/XdTt6y4fNCbFynnC8YTi90SDdKRXNbRY
	5YZ6rSf9bLm3WJk5ATG780OWcD6rmAA=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=hl5YXszI;
	spf=pass (imf01.hostedemail.com: domain of chris@chrisdown.name designates 209.85.221.52 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4ed8035aad4so1748922f8f.2
        for <linux-mm@kvack.org>; Mon, 21 Dec 2026 06:42:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797864169; x=1798468969; darn=kvack.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=YY/WhKTD0uW5KHs64ME+L7p+RfWzuewaEHgeA3rLKvE=;
        b=hl5YXszI6rlaoMkEOk4Q7lmQMfcSRo82kRkccivV9dKxuASSaiZU0SNnf7xnQxrVbN
         ghLOmF9hQ7yjc+JbaojGiCEAjYKVc0T+Ic2QMISlHIxqr6g+tBSvLuUdIL14yg2qyrNi
         UmZBS45AAXi9fHnljfErwBVmSGdWy7OlKJgEo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797864169; x=1798468969;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YY/WhKTD0uW5KHs64ME+L7p+RfWzuewaEHgeA3rLKvE=;
        b=ViGRSUmsYKorbpLZLcQVkogCqmwvhrRhW0kTJKYnwDUWQlt+B4IaUTh02HOK4IjMVM
         l3B25H8+GnHN3sd7EvnaPlt4V66sFxbGvyvSrxZlgTkwm/NsF4wE3W/Ew3LG9Ei5co4Z
         x2iU1C6i/vk8YcsfA0jshmGXrbsbc3/AnLMhe2Mreec8AZ/1oNT30r2vuqUQIvoU7s8c
         KuRiljQ2pgB3LTlWkeaC/SdFGHWhTjDo/8c76eTci0oLUvZZG1JJ6HKtnn+SvxZGGOq7
         zIlyTM8j5ZdwXDuid2AfSZtllIKAgnS5gD/xS/2TWr1mec+YlMppoayVUt4Kh9m6+/D3
         kBfA==
X-Forwarded-Encrypted: i=1; AL+hErGNaiPy50Ju2YE4bDDnDbkWWa28U1xkD1UJgjeM3IccxRIRmDawDKcDqoq8SFxFcrANjo4jc19z9g==@kvack.org
X-Gm-Message-State: AB4q+uGU+SaUEYpctXMy5lfRvEZ+5koT07gksG+FplX2nfHbHZwgwrjM
	rPVHK9wFUZGfxzkN5IQlOP9/FH2SuVoR8BXNJjyPLqcYU6hpjZXjgUrvRuDJwjBs/Jc=
X-Gm-Gg: AZFdTZcUBaGs1ySl7x2CY5tTDDxuQ+snAh0auAyqasS9bJD8bqnUIWHAJjPC42CfucE
	7XoHoZaUPMaMsHPpsb2Tmez550V6eYuzymD/5glCs9A08g9nbPBXAqi7MQ0D0lyMEEh5HJhF0HJ
	Ugm0NzwpVZWdHk1o2DXFimHIBNQlDm8D5U9PnVZNhfXKYOZYtPha3kBgXtmVvcDnNP5fB7AvDBP
	WXtnPmF9HKjvdxDwfuUISTwgZYOJgqyGTt5TKtapQdMgUvD+rNnJqCV7WZ7IcRkVPcCz74A7VGb
	S/3nniOyTedsNpFVQ64CujmZ7YOWmQIofWv/h+1FfJPrxKZ0Uqs4kKruKc0nTLKx9DZ+rKVJvF/
	c6fGDzLyImFzIGSN5d3jRWpjI8h0xPaOBQMqI0h/wQ0kYRM5fK6vNyH0QLuDDSpYpvBC/SXBy+/
	q8ysNrYIsPaNRvyu1ro8+HZCffFDmoy2kPUyzASxQiQrt8V1JMImOaKupa3WK148Ne1kceEt+Ln
	JEb+cLXO1TZUN+jfEZ18kOsxPqFg3vGa91yB7Vm5uMASBytaUBrelKxRIyzbFwsSJKOb0w0s+z6
	X8SyYVHPqj6y/KICjZltsjOLw4HBy8GmPCwQL4siWUB/qsZwtS2WrszOpk6GG55MPgArZucJ++q
	fyGakbL14ZXxoseEse6rnX3ojRdzkv01lAZmAaY8G6cqg8UYbzK/PEo6PnsTpKWP+glM+sEIDu0
	P/CuzJ/u8tP1ovMNFZj+qVw+KXgO9saPUSuTEWuQMCiG7QHPvjcZtw7+CUdnAA1ZKmUf2BAROD4
	qyEd8Mx1w==
X-Received: by 2002:a05:6000:2c04:b0:4ef:db55:68cb with SMTP id ffacd0b85a97d-4efdb556a2dmr5394847f8f.29.1797864168505;
        Mon, 21 Dec 2026 06:42:48 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a05::1])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efef94c775sm4626249f8f.31.2026.12.21.06.42.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 06:42:47 -0800 (PST)
Date: Mon, 21 Dec 2026 14:42:44 +0000
From: Chris Down <chris@chrisdown.name>
To: Barry Song <baohua@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	"David Hildenbrand (Arm)" <david@kernel.org>,
	Kairui Song <kasong@tencent.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	"Liam R. Howlett (Google)" <liam@infradead.org>,
	"Vlastimil Babka (SUSE)" <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
	Qi Zheng <qi.zheng@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Michal Hocko <mhocko@kernel.org>, linux-mm@kvack.org,
	linux-kernel@vger.kernel.org, David Stevens <stevensd@google.com>,
	Ridong Chen <ridong.chen@linux.dev>,
	Thomas Andersson <thomas.andersson@gmail.com>,
	Yuanchu Xie <yuanchu@google.com>, kernel-team@meta.com
Subject: Re: [PATCH 1/2] mm/mglru: actually full walk on memcg_full_walk
Message-ID: <ayk65K650irphmo8@chrisdown.name>
References: <cover.1797540904.git.chris@chrisdown.name>
 <aecb4711f69942b318211b87becbd12accf42f87.1797540904.git.chris@chrisdown.name>
 <CAGsJ_4y_5wLjg9EXB4_K69R_r_Xz+HjvGQQ+LgiZ5ijNiErzRg@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAGsJ_4y_5wLjg9EXB4_K69R_r_Xz+HjvGQQ+LgiZ5ijNiErzRg@mail.gmail.com>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)
X-Rspam-User:
X-Rspamd-Queue-Id: 4434D40008
X-Rspamd-Server: rspam03
X-Stat-Signature: 5f36wap7djdqqagfdowsn48akkzrrbub
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1797864170-286328
X-HE-Meta: U2FsdGVkX18fGE6nD/X+KvNGMIw/CVbO+loy8DsNspUvJXasDAg2sKYVkra9TKNfz/yjUJXDiPH3GZcXB0tSigom8Ka34qKLuW1W6luWwuVoAI0oVhs81niaeRsYsqyJsuG/gGofwk4a189uVGQHD44WKhGIy2T93o7QoerWMTF/kcqflHycj3SByf2BNslXUywXsS0o8LSJzKUABJwkVWmvhk4lPBUE7tbml027wnclhqCoBpLee+iZrmPKhr8vyyA6D+J5xn0LceHqr6NDNk/jkZe6Mxl4Y0i7JVnJFZ19kRdHUsmCdc8v0tfgnA1v1BHiLn2yIkPWSnZQoacKq387YrXdIkaEONunt5F+YyByRZoYZA84mqNXBZxLgAUznEger52zToIQ7qDZUp8KefvwbaC7QAyxocry9o0tkfgnuGXHwaJ/NU+oFzIYJ5P/7MOs5DHVFmsje+HxVD0RCsPH3YH4D2tewRInh52nr3c+p86lsdfGKy6HIoGvAJ71mt2WbuS1MDzzRxpJ5hP4O16xZR8CipduYma3HR6R3bsgFWyuf6q0SaQQuvcyzH/r+reh9HgJyiP5soL66gqLvyWW/T7ypZrjgpvWspaYCiRDFUA7j5b1exhQHP5WEWkYJES0NTBbyeKpITVsedWeZ+8pvH1Jm3wBHgqhzNFUgJ4M/Knn5vpSV+B5iUx81wSTsCYFCxl0ww+anMspkmW+BidYgzL7bBv1M2JdroLlWENw1Mdn06hVaH3Eu19PeYIXPVpIC2WMXU7DfQJT4YPP7QXsHLH8yoi17YscL2XxmbeUK/LIbNej6DyO2r6vUTqAxibd9CW5wfNw1r95odV/IOnFH/o87nSZXm5VTpVsif87xCxu9CcV0O2CaPFxtk31DOluxC39YYfjIgU0joHqrXuMLcyU/izrIjuGk92hsMAJhrroq3e29u0fEysvvi5e8gHDRuAxNJEqYJvemh8
 1Id4Pqm0
 cmDhLemWPhsT7LwSAuVBj/lFITbQxZwqgjvUzw7EjTPWL4LD7AifOaT4G4K5x2/TU6CC2ac8scq2aTBi4wiQ8y/RoKUg1PQjkfflQ2S4puYqX9gSYKy8fUgHRPVKvC44z56T6eTc2bMCHeL54funSOM49tBytRmtJXKZlAgPw3Zm5z5y3wkDdeN/At0QvX0DShzzsFlve2VQjOzKCEBeH0Cc/BQ8geWqk4TfPpYG11rTybCSNja65h4l8mFUvteU9bk9X0MWugtnqB8wnHVU1S8Y2Tdbj8nceYoaPqq267DRse1oJCqvv6w7EnW3F8Mze9Nl1YpAZ+fnSfvSw6+ltyvO5Np0DCGSBBrLtkrC2wryYmQwOff6h6JJoEKL3I+07tt2/kMKMxii+CyNaP1XumOL3RGtTHWFUYtGfOF0789hCkEhxx9cifS4kq571Km0hinVuixzWXRF3WMyJbYPvlYyOtvGSMvfjNHCaZpdam6pJaKb75IRMtxAH3WSen8ijdCB00+JsHxJvtWULEUP6zXB44Eh6ngOiJaDf24fOFSH7fb0gEJJM8aiUg49u7dtuJVak1hHK5cEgUxfh9hOccalQ31W693g6yB1Dnn/5eg7pnd3hej5odPgK51F74VkitILwnTx3C9HcjJp9Af17Xn1ComxYTWQ0j9pN89ZOpF4UolGRRWhhYKCqHS0yLwFQTfy+/5VI4RrpVZz65fPPwizWKZcZ0SKp/dMPriFaEjW5s3MjHC/q2yTfS3/3FvCrUcMtIB6dCaWgZABdw4Iz4IH9mbrP4ZGhjv9V0iLGOTSYLd51nNjcn8DMRg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Barry,

Thanks for reviewing!

Barry Song writes:
>I'd prefer to avoid introducing shrink_all(), as it could hurt the
>tail latency of direct reclaim. The current memcg LRU is designed to
>reduce reclaim latency while maintaining fairness across memcgs.

Hmm, shrink_all() only runs once do_try_to_free_pages() has been through
every priority without reclaiming a page, which is also where the classic
LRU switches to a full walk. kswapd, and direct reclaim which gets anything
on its first attempt, still only use the memcg LRU. Maybe you could clarify
your concerns a little?

>So I'm not quite sure how reclaim could get stuck with an empty old
>generation. Could you elaborate on the scenario where this happens?

Sure, it can happen in this case:

1. shrink_many() only walks the generation it saw on entry. With patch 2,
   other reclaimers move each memcg below low to the young generation as
   they find it, so the overriding attempt can finish without reaching the
   memcg which has the memory.
2. The walk is lockless, so while lru_gen_rotate_memcg() has the last old
   memcg off its list and hasn't advanced memcg_lru.seq, it finds nothing.
   Then nothing is skipped and try_to_free_pages() returns 0.

In terms of actual user visible effects, if one only applies patch 2 on an
8G/4 core host with a reader per CPU in a cgroup with memory.low=max, in my
tests, around 150 of 360000 direct reclaims failed and 4 of 14 boots OOMed.
With patch 1 applied as well this does not happen.

>Does the problem still occur with David's series applied?

Yes, albeit less visibly. With that applied we still have shrink_one()'s
behaviour around skipping a memcg below low once and reclaiming it the next
time.

I did a test with that patch (rebased on mm-new). Even with it, I still see
low events in runs when on MGLRU whereas classic LRU has none.

Thanks,

Chris

