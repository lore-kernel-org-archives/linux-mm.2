Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 17A2B606A33E
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 14:43:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=MhVBBwY0
Received: by kanga.kvack.org (Postfix)
	id 390676B05B4; Mon, 21 Dec 2026 09:42:59 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 367036B05B5; Mon, 21 Dec 2026 09:42:59 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 193016B05B6; Mon, 21 Dec 2026 09:42:59 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id CE2026B05B4
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 09:42:58 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id EF7E01C5246
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 14:42:57 +0000 (UTC)
X-FDA: 85568257194.16.7BB7FD9
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	by imf22.hostedemail.com (Postfix) with ESMTP id 191F9C000B
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 14:42:55 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=MhVBBwY0;
	spf=pass (imf22.hostedemail.com: domain of chris@chrisdown.name designates 209.85.218.43 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797864176;
	b=GqcRyc+v9KQt9bLLpAPSwW/nQL1vhoRj1EIJyr5UbuXSp0NEgudOMhgZjW1zdWWyLwOdP5
	p4k3vRffg0YJR1htO5N4DKHVqwyka4B0rzZeX90MPx0qeJ64SyMNeRWSIsd8LllRjdYW2u
	+A/98T7R/JGau2E46ywlM+ORomc0YV0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797864176;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=09By2wz6zLYnrzIlt/bUpymfBWpwcCKeVN3gywRCQAo=;
	b=H7+46lVg73Mfeonn2m65WIPf89J+k2VSlopsDrqJclIAr7uNq7vuwgxqyDsIfTLb9WQrX6
	+ouWLNTtk1+bBnf9lmVWMWmyNny7lrYNLwSofDkLidNfSEOaYMEkcGRri2VbJ+0gX+Y4AN
	mjZ6klfWns+HUnCFClE2H077+N2N104=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=MhVBBwY0;
	spf=pass (imf22.hostedemail.com: domain of chris@chrisdown.name designates 209.85.218.43 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c5990c7b0cdso337934366b.3
        for <linux-mm@kvack.org>; Mon, 21 Dec 2026 06:42:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797864175; x=1798468975; darn=kvack.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=09By2wz6zLYnrzIlt/bUpymfBWpwcCKeVN3gywRCQAo=;
        b=MhVBBwY0lXLSJsPxnx7+s60BsTpgH4f0rf04FsOF4FxbBa6Q+ID6p4tmrvf1PmLJ1R
         yzGK87dhCDnWq5FhL9erTWqUcX2rCIDDsJhStEFTX0Ok7YDxS1nWTJm5JMUz8ILcl/x4
         MxoJuceFkT1galJAOkEpPiVc5ymmfHFjqhJ8E=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797864175; x=1798468975;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=09By2wz6zLYnrzIlt/bUpymfBWpwcCKeVN3gywRCQAo=;
        b=LgmXDGsrXOEDj7z4v8zVka5kZG0+XgnHLAa64b4+aqHh1WPy3XfCJhLrpVCmcLiBnB
         ItdsIQsEOT6/L4Q8KPJ6PvqOYkRBRbixGkRW+8I7kTpB67GTlQgKr/5iio4YSc6vI0gJ
         5Ta+NNgsnah7KdExKYbeX0Sou+d+QcflRGmKypQSTkn4vKYD2vVth//rM2TJJXY1eeXJ
         SQ6+kY9/j7+45HusqiiV8axYbNNgmw5+1b0gw2sFqFSPQkN3XMp5CuKvuCCcSxsEgsAF
         n0Tqw2O8rs1Vjv2v+0JiSf/2sX6mbBbbqi2VLXsOo8scTirfypkNErkzFte2IWDL1r41
         JXpg==
X-Forwarded-Encrypted: i=1; AL+hErEOKRGjF0X6jw2kDBv7K7tH89ftbGkoazT1v+4B3uEJ8pM5tC4LIP8/YfivwJuLDaEMb/wZe4pXww==@kvack.org
X-Gm-Message-State: AB4q+uEdYta8lvracCqesOARU34r6xMzWa7FAYipytXcukH/TcIXc1Im
	3kxK3kuBjMcJk0ZEm+IZUJm+25n+8JPYkBAJTNJpUuuDPRy+PA/HWVGej4hCnqfIwHg=
X-Gm-Gg: AZFdTZf2KMhrXbPyCcZVWApyrYkRbVgMmXF1SPlZMLN6JR6gM6aYR0kcetgZ+NAnjG+
	JRB7ZSRtUTq2G+N88HxHNe/w/IZjj5uz2rVcqJFlpt1GyaztKerkeAaT6Gs2FpzzAkbLAbQrHjU
	jqYC1c9s945gWshtj93Wt/VPXpEehi73lRVsvHDV+6QyFUp/ueqmzGfKlTZ5ZXEh7/By6ST9fXP
	l15lBSF4WzNf0/qMRGq7VAlCpPyjs4K/GUu/NzGrg3Q1aRLW9KrNGwepeRAGKkdKD+OBYkrmQGu
	wXxEfmZst9l/0sKvImDea37y6GxaoekUJDwFyxAWVFJXQJoON6U1XrwICEn2Uo9W1bckuwWKC27
	JJMecG9Er9H1eAqvCuc+ZHyIbyFgjMaS5lNXG18wHfZLHX0I1mQY0Wcmo3RdY5LoEex+j62X31k
	T0FwvDvtQIR0+DHFGOFaKiPx6UqLNmnzBvs97lptR6LHxv46w3kqm0bprMQTGrMaH1QtjMdxnj9
	0KvABrkLYGIvEsuzRojTzOOPRMKwOGIllfDbZrXZ+B+kZFnX85ALJerTx77RIFtxS1XU+czJLZM
	dMIjpqzvpPGENrMncDhRrBwlvEOqZRnKMf3erG6d2zBAGEOqyNkiYHsrDyLLHiuAvnP0GU9b1jU
	LOzRpeeRTFAQSNG/oXS0PZgVI28d3DyIGWaJDgKahHRLwrdzoYRapi6AO7avaVtPi9N55/sCHwv
	EAhSOaVRx6m14lzrdgHyT9a65El5Jjfo/AyAOP0piSzg17Vp6QsMpRifgs9ZjKOPxxgYyGLIoQe
	yhQMKGCyg==
X-Received: by 2002:a17:907:3ea3:b0:c59:dcc9:e7f6 with SMTP id a640c23a62f3a-c59dcc9e9fdmr83340166b.41.1797864174610;
        Mon, 21 Dec 2026 06:42:54 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a05::1])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a639a78sm174711366b.65.2026.12.21.06.42.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 06:42:53 -0800 (PST)
Date: Mon, 21 Dec 2026 14:42:51 +0000
From: Chris Down <chris@chrisdown.name>
To: Ridong Chen <ridong.chen@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	"David Hildenbrand (Arm)" <david@kernel.org>,
	Kairui Song <kasong@tencent.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	"Liam R. Howlett (Google)" <liam@infradead.org>,
	"Vlastimil Babka (SUSE)" <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
	Barry Song <baohua@kernel.org>, Qi Zheng <qi.zheng@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Michal Hocko <mhocko@kernel.org>, linux-mm@kvack.org,
	linux-kernel@vger.kernel.org, David Stevens <stevensd@google.com>,
	Thomas Andersson <thomas.andersson@gmail.com>,
	Yuanchu Xie <yuanchu@google.com>, kernel-team@meta.com
Subject: Re: [PATCH 2/2] mm/mglru: fix memory.low under MGLRU
Message-ID: <ayk66zr5StVrAO0v@chrisdown.name>
References: <cover.1797540904.git.chris@chrisdown.name>
 <325c292375541c019afee13668cac90529c5cc1c.1797540904.git.chris@chrisdown.name>
 <f7a8c3d1-3893-4cf1-aa3c-ce1ddfd02065@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <f7a8c3d1-3893-4cf1-aa3c-ce1ddfd02065@linux.dev>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)
X-Rspam-User:
X-Rspamd-Queue-Id: 191F9C000B
X-Rspamd-Server: rspam03
X-Stat-Signature: dj48gpns8nonssfyz1dus3wza3ur9u9h
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1797864175-647385
X-HE-Meta: U2FsdGVkX195C9Zunui9ph/f8nv6KX14k5htlWWjXg3khqUOWkD04gNbmzFiS4X+/yf60kqV6lOjRylVbREjtNV0cD5XvIOzi0mOFAym6s2bwJrzLEWp0NZS8ISeJxea1zASx2YnBl87ppf3dys7kYO4iik3a2nZfAvBOkYKUGGVUbN4x41RtJnakTAu+KLcBgDORnYxBrE9CxJuwo4eMCvO6TZlEaJSb8x/gJD4sYIMZiypFdL6UWEUmlTV/X34V1RcGcPHUzU6vkYXSf1O1/+8BUHCPwN6larajVkcuIjjk8DZLyPmmAOXHT/tygQ5MfYctcFColGkyhe6Q8Ytvc7RzP0PYSfxd2yw/u2gTso5oVAfwXaURHz75JaQSoqe7Tplsp4ppV/uQCm8sXgQV+6aw/skNfxmMPXgq+GIFZtbDtmknyhA9aWyjaB7ewsqlurxnkGmaeUQCAb7CrYIJIudg0IXmLK0MW8zi8lxAgAfgnnS7Y9CIghMnAEs21gHt77xuziVmUEiWQDqQyCIbW5WgXROD/thH0eX8gNFT6I5MuozrPFVDxVpiZGY9NEUINNQL19aeJ0wR43ezFoOQgnPVW0nte9Tz40eeRKqH2AG8jBC9+XdZCcRkL5/z8dWFAKyp2fik+vVp9mPl/CB4aoQsNhFwQz/J/07eFrj+EkGKU3N3H7jePs9DmYbaJ1aOliJ7uV4bLUdY88mb/pnMuv2sFDev4vSVBcLh7s04DbIkIidojI5zARgn8fvacElr7aLcyjtvp1JMhnIwd3lhG0wAoK+Nn3crhv7DCd5c2l1PVzbDZyGboWGr8LfVgLbjUHC8n77yr/mdTY7tlGygv4A6pykjG3Swae7k4m84DBA7f3Ns0z0FUJmTzU3GldFzGUSjn9jYKoyex8LznzWYp1lpfRmzIM2hjSVl2ihJZ72GWwITF6Le4dW6zSljfdLpxL//h1XJBUNEPGGR5A
 57tEXa/h
 vNDjMw0WJgqCuA/C14yQU5Dwud1N+wH8qgt3rQbnornYR5ezY8hn3Vk1xqwiK1sDWcZzJN/kvnJglrYI+gt3EminyVspQzp0mP/1VbhkEbsw14VGFYRerGGyPquWCTiE6wVNvjHTXeBxO5phpUdmE5W+P00sVyPufAkxYrp5CQgBQ1VjXwi/xtEcRvfdlpQWHGOlvbLVx1P8KzwvBuLvGiJ3euQe9qjufaTXDAHekYPed4JOJ4t7wKqqKEIJ/r/vkuQsjHb05eZ4BydLqi/3pwnqWQehe37425aR8TPrZHCPZtQtP9pC6wasuDgEwcP4AmOmkcj+oQoZqZmmDDx7saYQFScDyG3GbAyGdEDERJ55TBzeyO3T4lwt2SHszdpKXvZzupVKDN2CPFSv6g8G2iV0hpLdUMNiXBc3FteLDse1cz3tQxQch9SXxb105pntfCZmQJS3BZZq5dLulTQ6VZdAgr7UZ7jFrWJZyQBiZFmyBjELwjw0wbhR74oE/YXVMmk1KXM9uH310ec3yEHl+zTuKbKUkU20kXW5HPb83bRBbF95NMagVerU/jnhg7l2RuparKVrkC/BMi7YqIUsG0oS0KVkDaVqobH68b+e6+tvA09+uYYrLoLPYLbPh/YnFVd35cYFMzLi/9j+G76Kh3QlRkkqQsDHw6YBhyiAGx7mFl6+3b7FVF8hRrrskFO+xGYxzUPY8KUUc26bfAQ1o8zI6TACKNFfTxENTyOCiC8YkL9u/4s5RTA8398z8q3kfiL6YWfR50zJ4a1U=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Ridong,

Ridong Chen writes:
>What about breaking memory.low in the memcg_full_walk pass already,
>instead of adding shrink_all() in patch 1?

I gave this a go on top of patch 2, with the test from my other reply where
everything large is below low (that is, 8G, 4 CPUs, and four readers in a
cgroup with memory.low=max). With that I still see low breaches, compared
to none with the full series. It does narrow things, but doesn't close the
issue.

>The protected memcgs are not out of reach. They are moved to the young
>generation in the first pass, and once the old generation is empty,
>memcg_lru.seq advances and they are back in the old one. The second
>pass calls shrink_many() at every priority again, so it finds them
>there.

That's true when nothing else is reclaiming at the same time. But other
reclaimers can still be in their first pass and be each memcg below low to
the young generation as they come across it, and the walk only covers the
generation it saw when it started :-)

It also doesn't take memcg_lru.lock, so it can find nothing at all while
the last old memcg is being moved.

It would also override memory.low a pass earlier than the classic LRU
does, so the two would still differ in when protection gives way.

>nothing at any priority, so it seems acceptable to me. It also saves a
>full pass over all priorities when every memcg is protected.

In my testing the behaviour from this patch was actually quicker than the
proposed version in various scenarios, but let me know if you would still
like me to change it.

Thanks,

Chris

