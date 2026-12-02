Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 64986606A322
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 22:56:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=lTtaDGCD
Received: by kanga.kvack.org (Postfix)
	id E9F056B05B1; Wed,  2 Dec 2026 17:56:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E02BB6B05B2; Wed,  2 Dec 2026 17:56:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CA2A66B05B5; Wed,  2 Dec 2026 17:56:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id A5CEF6B05B1
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 17:56:17 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 34019404E7
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 22:56:17 +0000 (UTC)
X-FDA: 85500553194.28.0426485
Received: from mail-yw1-f181.google.com (mail-yw1-f181.google.com [209.85.128.181])
	by imf08.hostedemail.com (Postfix) with ESMTP id 557AA160012
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 22:56:15 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=lTtaDGCD;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf08.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.181 as permitted sender) smtp.mailfrom=chris@chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796252175;
	b=G6cg8VLan6AOzCsA4zY1N2y0Dh60uDd40iD0vwnNAbVdLct7h0vo4bTxxiMp06cmsv1vDE
	3igoHlbSAr3GkgozJBytYBU15T9EFWJCM0ec9wkCWZg72d4ZrEO89GFqRGTTRgyaz7fnaf
	7THXs1i96rnXNJ/YGmYp2FqJymmeHu8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796252175;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=/85p30848/VBe9qaSE3porSQs+1JAVo3dAvGxLNxhxI=;
	b=JBsc/cZCT9RlNmmtyFC5ibqzrtIjq2DH8yoPmMUTYke8ir0sMpaXHrhCFdD6A3fZa4IXf3
	IWMVyzvEr0Skb5+hli7qaujHD5xBQG7qHa4AwX173iah5FiGRPxpjVsdOvrUfq/kGuWVv0
	UNSrQK6ElIq3LdHSIzf1hCjXHsSGU7E=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=lTtaDGCD;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf08.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.181 as permitted sender) smtp.mailfrom=chris@chrisdown.name
Received: by mail-yw1-f181.google.com with SMTP id 00721157ae682-8b3402105b9so99956347b3.0
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 14:56:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796252174; x=1796856974; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/85p30848/VBe9qaSE3porSQs+1JAVo3dAvGxLNxhxI=;
        b=lTtaDGCDJ+gCXK7Y8qMvLKzoBu+BLrc5eWrjygVpMSMspC9BqpUgBUtnVT3Z4+zGLL
         AE6EiNm/ayU/iJ7gJbZGBFxNMP9dAOVbVIwSIGkwSkApyHQ7I7soLp40ZJW7Ph7LSicA
         WOo4sNGlo8pUlhINltHM08GiXGsRAG5k5ozOw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796252174; x=1796856974;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/85p30848/VBe9qaSE3porSQs+1JAVo3dAvGxLNxhxI=;
        b=LRDRvc8jlM8GDUZWZacr+s0A+JDMo4GUzvASXGtUwvisPxYN3nsOlGKSdoPYPBUuUk
         ZZFn4iQlOGrvHQKDPViEf8DE4ma38vEos8QH+Xhh5U7LYzY+JNbzHBUXYHVzXDuwuXAZ
         H/owBzvZhu+gOYF+vl4/FAZrvNfch94qeb9kFivcsthgcarPCMvZ2OY3wkHPRYBwGjBM
         eS7dSw1aDqAbGu5V4mqm3L/A7IBefkHpz/D4Fh3ln/uVl/zrHTmGxetEERgmxoqlJAwd
         rnLo8YVWpnzFbjCe4KkNXz+/2+q5Zp8LbU3KwXO+u2JCj54NFtlwqRug25xdjjtPTgCg
         K7SA==
X-Forwarded-Encrypted: i=1; AL+hErFMTbw9RH9/4XOUmprZ16cSGpaFdIy1DLowy9mtkCiXK5rJj9rf5AOA3TRMtDQtnFF7ph87MEmiNw==@kvack.org
X-Gm-Message-State: APuU4Z8yqbN9oyvygJoAiCHDyFkjiyJBG8HIzgER9wDg0iwlUfXm1Ir4
	kwgdiVKQUfP1i5lrHPWMMVQOu0JOJyjlV9jNKyKQB4hYX6QlkD1/FG4uPHMeeiyimUk=
X-Gm-Gg: AZFdTZdRK4H2X0XW2waICxK2dR5W4XUIAvpqTngXB1HutnJuuMI55bAK+3LQXwaFhQY
	EBiba6VwdeIKFaVl0z4i8bRcOBohXwv7dBc/CV8C4l0I4yQfI9H63lC1/Pt5S3Tct3B4mqiqPrW
	jqiT8pMAHnO8p9xHQimZLGfxiGiL+MeRxKcJHUHFg9erYTxIHhtb3hQ1p4p5VxiwhN7nVzxxbjY
	/UDrG/MgBZc5VyTfTfK6eWxhMgpCryBVa1ccfLZ99RPq3pAYHWZ6dWDizr0S767/tqQ2jubrAXL
	uc2N7WDwUqHEZektGuSVfYuOHR4MlsjtmL9Arz5jTm55veqw6ScTouhTAU8doo+oCoXop9X1AUL
	uqgAwfkBAXAgttpBygAgKNZdK+9YH98tKjwk6tKW5nQxOHXMrxgFT9ss7VkZtDwm+f+iae6z28Y
	YI6GGuJgu9yOLNe9q6PJcEqwXBVpL/TdJAGeQpw7JPqmHYc+D/Sf/kbUuEOycuF/f+ZOdfz64yk
	wlGhwsW6FH8cnkPgz3dh2g7F9IVpE0EJfIPySrTsnW5GNb0NrudgJYe5OGQaNW/5L9QsEV82Lgs
	mYudxI4KmV9nSbLurub1Ay/g+vGRsJxnhdWzBHiycTPqP9YOY20zElASScBYhPjqLkmZDjK7UN7
	kIw2O0Kk+4rnhzCiInnxYgj63c5zp98w8axUqAkzTiGjqKDH506bt+CCbthNQ50ucgYlPtfGuNE
	8crkBEqX1IndsgmHwy7bu1bc7kvCGT96Nfo9y377wjitjOxVd0YOkrhnHzb1pXYLZAAePp93o9P
	lfiNdl5R4ZXxB6d5C/e/ew=
X-Received: by 2002:a05:690c:c9b:b0:8b5:1085:bb81 with SMTP id 00721157ae682-8b5204981bemr172651927b3.51.1796252174258;
        Wed, 02 Dec 2026 14:56:14 -0800 (PST)
Received: from [172.20.0.3] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b5202b085bsm167093037b3.16.2026.12.02.14.56.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 14:56:12 -0800 (PST)
Date: Wed, 02 Dec 2026 14:56:10 -0800
From: Chris Down <chris@chrisdown.name>
To: Muchun Song <songmuchun@bytedance.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Mike Rapoport <rppt@kernel.org>, Madhavan Srinivasan <maddy@linux.ibm.com>,
	Muchun Song <muchun.song@linux.dev>, David Hildenbrand <david@kernel.org>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Ritesh Harjani <ritesh.list@gmail.com>,
	"Aneesh Kumar K . V" <aneesh.kumar@linux.ibm.com>,
	Pavithra Prakash <pavrampu@linux.ibm.com>, Lance Yang <lance.yang@linux.dev>,
	Qi Zheng <qi.zheng@linux.dev>, linux-mm@kvack.org,
	linuxppc-dev@lists.ozlabs.org
Subject: Re: [PATCH 3/7] mm/sparse-vmemmap: introduce
	vmemmap_optimizable_pte_populate
In-Reply-To: <20261201115651.3400202-4-songmuchun@bytedance.com>
References: <20261201115651.3400202-1-songmuchun@bytedance.com>
	<20261201115651.3400202-4-songmuchun@bytedance.com>
Message-ID: <axCiCut6xqnljRq7@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-Stat-Signature: 77e6bpmmcci3p5jswbr4fzjkso5nu3d1
X-Rspamd-Queue-Id: 557AA160012
X-Rspamd-Server: rspam10
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796252175-194959
X-HE-Meta: U2FsdGVkX18BA4olqYG8c/jLxUDybbVGed2jGPAtVj1O/b9sP4YskPdmuxkkcyBJ26R0omb89+K/DAIgz/I6ls73uC55DETrfoA1O6x01pdmSKiZ+c7ADP9E7ADlokD99ekY7A2cxLQABW+ESeF1ZPIdymf5UPOiCcvM44GTFHViv64rtZibmDaBbR5SuMgwZlXjvL/yWphFrApBLKof2Y13XWTfUN0gJDzCXMwd0skbrvrmzbc3IOcwDtyRjVP0yIlCaArniQ4wS8uUtnqZFum53sghZzMrJq3Vuh850Pq1NJdTGNqzWoXUwFGkA+HSqOOBmrtJ+b3pQFbGI4M043CxdDUWM1SElqIXrALY1MA2HRmhJOmRJiap3zHO4Hg/8x42jo4S3O6uWZoeaUgplCjWziFM/yhP4ID3vNKncZ1kIgrlEOrryBxdzg5LMD8z47RfYL/Jh6j8D8qOv0RukHBlDifzU/dVQBN5rMsWFv1HhlTU1Xth9R3dd/r8PgkFZe8G5tCJ0dP0y7EGS+dm/stS80lPYvR8Tc4qN89aMT7MbWwz7DS4HUc2BNOu6taWC8tIj/l0cVpLxgYSyr6t37YZJwjyXwYaxiuyf14WRoO3jc9ztr7+Ovf1rMtHVf/jPEVD+31bF6ETjacTJJ3YzPpk9OH3sHFzvd+YNiETBh/KhxkwoUUeDuS44GmEtoXit3pIJRUD2oDGnT05ygPbJz5/9imYxeopPuDBYQuTRMaTZx9nW2g7st41U4XUAPpjFTil6E2t3XovZ0upFNnN+JOaxeV5zUquVZD9p+Uzg5v7pkkzdFZ9LCQB1dn08etcOac0B5SW07Uv+0j7gHcl4+vgN97LvPdBqfxEISh4xWrEwLQtzEmitXz76EmY0RGX3A3Xzc4Ty6DJKtTZ7+ZC3UuteeJWsFL2IvYxYVsCa/2Jm8ah733mPpqCafbV6QNLke8fzpy2xGs3WaRFJxO
 n1XYpmnX
 7pHsO1JmrkWs9CUilF7QvMlDogjhBv3KVe41rg/KpA9RNi0/4Hu5SNsDeKJPs3HCOpL1mFSGmd4hU+hmb4O3cVY4K6aBP7vt8sJxUUtkZmZZrkaWhTtBhILrjNZi2GIL12jhPvXWM2LGccTA0Dii1+02lh2F+2UnMoxrlYCNmpjCwK3V1W2kNmELDzuzFshIgHpWByN6csqPFT6u8JyEWQhuWTrxqtvTuYCz6I4eCwfmXa38tJqOJloUYK3L7LAKVgG1u21NLX/ISeAgYsK1ZCBC3jUXiE6GF/2cewV52pERD4+bPwHkdEgNBXDnqpaGUMVnLoFbcBvkL6K8WVuMzgDvneAJNXyHpQy/wT8W7IZqZZu32B9KQ1UMla8TKK/ZOzWqG/dz1tyqPphYNxrFOkuO8aoWqDKC9yVo6Zp2Bdj7Cqq3EmFong7Oe+alYE3IY1yJZIiV6lK9tGmSqTbiyBAtgmvjC0UNRpKN0+EvVTzo2U2J9VjPxB/MI93WuM6jURbm0CmUBqodFRNaZ3jQWpvKqI6Nbr2dv5+TpUVC/h+K7gw9FSLpRG4gqdqThZeU0dWcIRYKoNMJXk/OpIKrQ1TLIGb7fgTiGoS1Pd6c1mYt8QJU5t34YIsG9gjnJebvZgmuURv3hdBo+L6VqcJV2+UqD0POhfiduiKXDo/yfBZvUjyZ36rFeghNKYww6v8Z1kWz3bTsMH0wGGvEDgHXVXvVU5uH/o2CTjC6cD+vMlijx5t684YaQ5KmkTinR6V3xqlvb0mpzHINHkEM=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Muchun,

Muchun Song writes:
>+	if (!pte_none(entry))
>+		return pte_page(entry) == page ? 0 : -EOPNOTSUPP;

Not a big deal, but the old code warned when it found a populated PTE in
the shared tail range, and now a PTE pointing at some other page fails
silently. vmemmap_populate_basepages() turns every error into -ENOMEM, so
all one sees is a failed hot-add with no real direction on why that
happened.

Maybe keep a WARN_ON_ONCE() for a PTE that points at another page?

Thanks,

Chris

