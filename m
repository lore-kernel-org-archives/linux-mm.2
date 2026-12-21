Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A06C9606A31A
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 15:01:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=SFHJ/WaM
Received: by kanga.kvack.org (Postfix)
	id A49326B05B2; Mon, 21 Dec 2026 10:01:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9F9AD6B05B3; Mon, 21 Dec 2026 10:01:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8E8066B05B4; Mon, 21 Dec 2026 10:01:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 2C5436B05B2
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 10:01:00 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 8E69F8157D
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 15:00:59 +0000 (UTC)
X-FDA: 85568302638.17.4B5E4D3
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	by imf05.hostedemail.com (Postfix) with ESMTP id 863BD10000A
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 15:00:57 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b="SFHJ/WaM";
	spf=pass (imf05.hostedemail.com: domain of chris@chrisdown.name designates 209.85.221.53 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797865257;
	b=ZUdcRfVmHGCIccTQtL0tSe3htmBRBa5Dj5vZfiskPDZ3amG60A21ZEMKJhBlT2s3TWAfT+
	n9mIW5X12ZjCbbvJiIihWtX4bsv8+xDYZ26VZmQN6HyZhSoBDYnznojYjQ564WMIynYRm+
	fmZconadDdI8eaKiOpb1WyP1wD8W/a4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797865257;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Kincl2s6PTvY2kSDlPRUY1uVu97wNkP2hM9+aOnFPJA=;
	b=mN9gwpc/x8V8bM7oTRWhbH25XXKZzTEF2AhP4OCP1e5JFc0qyGFli+/nF1LCOHLGVY6KLX
	x9zWRA7mJMXl5VKxYJYjinfo8R4PfSgqPPrRpGf13BXfVDIQXIk2E0CC9GNfXg3T9wSOq6
	3EKI1H8JhLY/eojgdm73MU6df6JWqXw=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b="SFHJ/WaM";
	spf=pass (imf05.hostedemail.com: domain of chris@chrisdown.name designates 209.85.221.53 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4ef23c94113so180379f8f.1
        for <linux-mm@kvack.org>; Mon, 21 Dec 2026 07:00:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797865256; x=1798470056; darn=kvack.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Kincl2s6PTvY2kSDlPRUY1uVu97wNkP2hM9+aOnFPJA=;
        b=SFHJ/WaMQHr7k1uoY7EkoQaRr+9Cz5JstZMk1PHyqulM3szLoHkM9OVMXZDixBkcsj
         Vjt9pXayDQLD4vwV8aw9RhU9uUaI+aVj4pciAaj0tSAWJsUbR06l5wQBcByY5Ta0Z2uN
         tHeSj95yXhFYpuikVgbY5pbYpO8AGyJ2KEM0A=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797865256; x=1798470056;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Kincl2s6PTvY2kSDlPRUY1uVu97wNkP2hM9+aOnFPJA=;
        b=egcSdMS8A4wNg8UeUK9gCPDnzvZ9p2sk7yoFpSeUrmwzquZw9G4mRbutZzGZStE6kr
         tF7AoLqA+FwRLeks2UoF0988a9/xLlIMB9rTu6AY0/GoyiisurKUVaodyNXuUUVPr2EO
         nGxqXDoZyo1MZ8ak7ZpcfZNuw00O8fSWORJXbYnCLmV+xNVH2FT56JYFLxGizp4C+dSg
         WaJtlBxUzyNMEXZ3N1XvTmpm0z9r2H9T5GURWQ1QAxTtlCk1IyMQJlBwKYfDAwgVkJHA
         HvuZwL7aR/UATttfsrTSWtWFTxrapIzn8lOC5f+J0lK1F2U6EBJ5LVhXuvuNwBAqgS3Y
         l4fw==
X-Forwarded-Encrypted: i=1; AL+hErFuzMG+4NWCK8HGKdvD80fDVDSnS3N+kPZRHPCUE1dZLoOSAoputhGLv4e7n70fKT4j6TVZQ1YipQ==@kvack.org
X-Gm-Message-State: AB4q+uG4Ezj5MBVJAzSoPHTqbqLYye2gln5RPttOQtFwVbRI8+F0BIrK
	Lp2wtKIldtD+Ms2q+8J+9+aGRwv7GXBK3k9+QJSkovBM0MvOCaEO7+cJiRd55fbDkpY=
X-Gm-Gg: AZFdTZeFsh3GOL2FJHRp/LCfCY+leQEGb38icBVUsY4fgcarlJSkZlQMhbw1d8KXpBn
	k7DmWWaZMt0yTDjAAQG9B7/yguOTmaE7SJaJzzX7a/Dw6NLAk/1KczwOJiMrKEKY0eAAKpWUjzx
	zgkaqv/bWhP1ffHQgOeAFKaQrUKvtdlyoAqTGGIUUg8CTF6J26nE4C8MIJU+wNX7akZgPSa7kVt
	uulDWqHiCc2sD8us2k7N1FOt2ypa8VbIJ4D5cg7bLKDflkQLbh4GyhKSXysShYs16k2jqP+zIIc
	hDwyOD4Xqyy/elR9vqN2mpMLO/1SYYVA1CVNRn3Icy2D54yGl4a/wpfhIG/oIhKrCeJCwA9anJJ
	SDhTkN5tMdaKo1DjNEfB28ZSpH99g23zZQ/Qto1PQg9LlCAx0o8FloC1glHwGOtfFH+iSnou8sH
	SZmw9FQRAbKLLNlKBQQB/Plkfiyfqrv61gSqwKjM/VJiYgtDHl6h5Ei0eRA/E5YhT5cG94ULl5x
	zspzfhB5TTVE//U6Nq1ysESoggy1M/j6jQmO0Ypklghfx85t4sFFdUJeKs8iP0wAH6TfvyQmkuN
	cySLxUBjAFr148wSgacBRBArPBF8AsVk8V4HMuDMHNUZRde1VUmyP41LLfR1Algaju5VG2BSXUc
	yWCx1P6wrWUgdzhyyiFq+P7KYWvN5tDc9p/a3Ddc44baBY07rqryASqUY9umlM6M54kcYcrzgjp
	MjJXfkH/44kztDx+fVufZhFwbyv9ZV3UXCErlIwNiGKtACXSEvpD+h/zANWqGHidd7JkDh5spJk
	VVswboxkvncJNw8iahxJjHs00yKw6s=
X-Received: by 2002:a05:6000:41db:b0:4ef:f822:7f40 with SMTP id ffacd0b85a97d-4eff822800cmr227911f8f.4.1797865255999;
        Mon, 21 Dec 2026 07:00:55 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a05::1])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efa786d8b7sm12111023f8f.12.2026.12.21.07.00.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 07:00:54 -0800 (PST)
Date: Mon, 21 Dec 2026 15:00:51 +0000
From: Chris Down <chris@chrisdown.name>
To: Shakeel Butt <shakeel.butt@linux.dev>
Cc: sashiko-reviews@lists.linux.dev, Johannes Weiner <hannes@cmpxchg.org>,
	Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Andrew Morton <akpm@linux-foundation.org>,
	Tejun Heo <tj@kernel.org>,
	Michal =?iso-8859-1?Q?Koutn=FD?= <mkoutny@suse.com>,
	Muchun Song <muchun.song@linux.dev>, Harry Yoo <harry@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>, linux-mm@kvack.org,
	Joshua Hahn <joshua.hahnjy@gmail.com>,
	Vlastimil Babka <vbabka@kernel.org>, kernel-team@meta.com
Subject: Re: [PATCH v2 3/4] memcg: cache whole pages in the per-CPU objcg
 stock
Message-ID: <ayk_I4CuZ-MkYWOp@chrisdown.name>
References: <cover.1796765403.git.chris@chrisdown.name>
 <070c84d893a085c73515f258fc8db1bad04be3b7.1796765404.git.chris@chrisdown.name>
 <sashiko-outbox-257840@kernel.org>
 <axnB4hWDxDTRhhU2@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axnB4hWDxDTRhhU2@linux.dev>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)
X-Stat-Signature: exd1ma34gfa9ns9ui9388i3y5nwrkb6s
X-Rspam-User:
X-Rspamd-Queue-Id: 863BD10000A
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1797865257-9933
X-HE-Meta: U2FsdGVkX1/yRxjaqjgeTJiHhWOvRJ60H5kgeb5kMnteKZGuRXZmXj/b7qMRErTnNsEahXDlvHIVuzKZ9HfUMhKCw97c94QncZMJrO33UjdcanDzA+9pfGD2A1nx2iXbDW0agwk+wu1ASnd1JQ6V8i+Yra1FvPBYI/7rHPMJWFHb17RGcr27G2JJb8MZI6P3mDeUFhisiF+EfqbnzrFYRRwuETDQdo8aZYO4KSDQMgmjZG8JOVXRkOqrKqFE1meSEwjC1utcHamF3X1TI99jTwTrEx8UXiFoEs6aLAyDQUsbSs4Nur/Z4P7ljwjVnw6pVFhdjKA6OjiLsw/6IjxWa5x7frraiGw1Rx/RsJeVFw5yg/iUBGfJxwDfhwoJZs94nbqWL5L+5dUrmisNGcYNmtjR+2QueLmRF87k/GcMOLuUkmVzmH4DPhtHXxEIJxdvCozO6+zbQz7uQJ6zMKbM0dsq++AnxauwfRb2H6qe0kMFVHpYGRVpPq9k5ygBbUxUNVsVlFSa/D5qM5OHRZ5qWUvH6HeUsvwxwVqj3/dWmMTUx8oiI7OD1V13uIufs+hsC9M7DHReGo/juX/gZlJNdhLUYNtv2lD4LusgeWwzR/Pbu912JWsLWQMOij0uC60aUpodSi84fni4oZPQ0SGroGvqbKlZ8XwIYb66fL4EnT44cp3yZgovii2XafszlWCQmTkriyNellvQTIzMyCH9cXTZq9+ZL09js/X0A7W5vjzIsch0TX1kf7Lcxz8oTXfUyDEKFhumistMYfFQiLuQ133JEmKBoo7P5kEOko338Kkh6IH3HCjDzha4Enp9YlsQ/owg1YmqkS5UqrZro3nAdcTGeQphPLErL87gXgvA/yUgS6kD7C8yj1iAv+QoWtwJKbsNf3+Gyr4CX5cRlYmzTNDCgcHlPH0sRxOCICubyM9j3IoHgnBnXCKJeiA27zAvh0YNbZyKYhGztOZo0w0
 A/EbQfS1
 kHqOjDu2RIgITi2FwPntjMGPi39V5A5fly9n5Awo7aUHP+05ApbypLqW5MxMGQEkLr2Av3Bv+BkxVNhXMggBCK2C+rB+Me+3TWyWBapaFfeY+qkQzipaeyiAXebr6+YTRUhJ1sYATUA4OwJk1ltNGXskRicvhMudc6NCpBU0i8DLyDoYN6YVQmNYby1SbdKUMSvOJo6iXGhesWdyOdR+L07ANsjJPdPu4swW4UyxgB4N3I08Y2Gz5OJVHO0xLauRfgEYalDghX081smF5ett5JN48tQ3cPDlEfyZNm8ORGVNtncSQPxz8k14+njixk1wdtD3jAA1l4OqJ0kls1CpYKLWYHgf3DOc83JaT9XiexBHwM/oua2KDNO2N54AVMtY+NQ6SbSAN88jvFvsTm/VLJO5Za7UVv6LOGbl+kNVLE5GaZCPhakz1x4qp3Uody2pYJxlUPx+vOIcZ1nGM5lt+y+QDyD3ryG7a756+cWt1QWXXkpn6F1u4yYqt6FFkN/WEwMLwDEpAV0cXEa1EZv1rATthoYcoNOyI09JfZxUIdZ8ltSw2AVH7QhDai5ZrmH/WjRm6lsl7uRUWD8PteuT3AjOrnMajEXFaHW1drKsVi7ksvRl2l60NwbriWDbggHN1cHAz0MkZox5k2ITxntB9IgCNdFYGYhaOAvRaTf34mh2y+r5bJXy/+iXFPVtMLm8r270ndMyXNE2biWnFwX5hikPW6phSdZ+QEH1C9y43kkCzD/H1QP1q81jmPaEYh1FEGHHXiErXdEXpglI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Shakeel,

Shakeel Butt writes:
>If AI can reproduce this using KCSAN then sure, we can add
>READ_ONCE()/WRITE_ONCE() but I don't see this as a blocking point.

Yeah, this is reproducible. If I read a pipe's pages on one CPU while their
cgroup goes offline on another, after a few minutes I get:

    BUG: KCSAN: data-race in __refill_obj_stock / percpu_ref_kill_and_confirm

and the same against __percpu_ref_exit().

So in v3 I'll mark the two reads in memcg with data_race(), since it
doesn't really matter.

Thanks for the review!

Chris

