Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 83C33606A31A
	for <linux-mm@archiver.kernel.org>; Fri, 25 Dec 2026 00:45:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=UctnAGEg
Received: by kanga.kvack.org (Postfix)
	id 529F86B00EF; Thu, 24 Dec 2026 19:45:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4DAB96B05B0; Thu, 24 Dec 2026 19:45:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3F05F6B05B2; Thu, 24 Dec 2026 19:45:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 1ABA66B00EF
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 19:45:13 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 604251A0B8C
	for <linux-mm@kvack.org>; Fri, 25 Dec 2026 00:45:12 +0000 (UTC)
X-FDA: 85580661264.02.39F6C14
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf30.hostedemail.com (Postfix) with ESMTP id 919988000D
	for <linux-mm@kvack.org>; Fri, 25 Dec 2026 00:45:10 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=UctnAGEg;
	spf=pass (imf30.hostedemail.com: domain of akpm@linux-foundation.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798159510;
	b=IXeX3kuwOUZGKXX9MFzqsBU8BWURNw0Tdh+/W5b5AWWpI3Jii8NxwxlBNffy/JzTcRVx7w
	7/D7KN1UvV9MLnwSzSkW9tQHrFnkEa7X3s5EPRVVn6h6sC/84XyvfMDTpSVP5+sPMC0QrC
	mc4SnNP6l0swutAlSarlErAqU9CjdEg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798159510;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=UL0ODExB0N99o8NtBT4yGhhpQyo72+IkgYJqsqc9EvY=;
	b=s3qgFdsH8dW/FmW9dnFGxzpWBWThZTQpNeoQbVy9xdToKwbsDAMMla5jHObyuEijITj/Vo
	UCfGAYWoVrBpcy6Q6s1jhNBuDr0UIgXb9B5qxogGD/8EGwE/qhydeuVW2CmKFTG1ZQRZtW
	gThNQpj4ZZgwwJEsqPt3KygzF9gEaFE=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=UctnAGEg;
	spf=pass (imf30.hostedemail.com: domain of akpm@linux-foundation.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org;
	dmarc=none
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0C2B36004E;
	Fri, 25 Dec 2026 00:45:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 22A791F000D9;
	Fri, 25 Dec 2026 00:45:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1798159508;
	bh=UL0ODExB0N99o8NtBT4yGhhpQyo72+IkgYJqsqc9EvY=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=UctnAGEgyFlXKvuE5AlN9ufc7ALmi8xi6SHNthi77jvuAY7JgF3/d+69QhxqWLJOE
	 mKDuwzwgewY7znzLqpBiiKJGkcd0CLKrYfrtmgh7txdOhzSkDfOZ6FiYqbeXjJR+Yx
	 EHGQuggXmoMpihPfLQOsYd+6u87zlH1Oza6o7h2Q=
Date: Thu, 24 Dec 2026 16:45:07 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: "Hui Zhu" <hui.zhu@linux.dev>
Cc: Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>, Qi
 Zheng <qi.zheng@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, Axel
 Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, Wei
 Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>, Baolin Wang
 <baolin.wang@linux.alibaba.com>, Johannes Weiner <hannes@cmpxchg.org>,
 Michal Hocko <mhocko@kernel.org>, Roman Gushchin
 <roman.gushchin@linux.dev>, Chris Down <chris@chrisdown.name>,
 "Jan Alexander Steffens (heftig)" <heftig@archlinux.org>, Steven Barrett
 <steven@liquorix.net>, Oleksandr Natalenko <oleksandr@natalenko.name>,
 Brian Geffon <bgeffon@google.com>, linux-mm@kvack.org, Hui Zhu
 <zhuhui@kylinos.cn>
Subject: Re: [PATCH] mm: vmscan: fix overflow in proportional reclaim
 protection
Message-Id: <20261224164507.efcfb46663e46483626988e5@linux-foundation.org>
In-Reply-To: <20261224070423.55586-1-hui.zhu@linux.dev>
References: <20261224070423.55586-1-hui.zhu@linux.dev>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Stat-Signature: 1rr3squesyqur7rqu8h6e966nie3ysgx
X-Rspam-User:
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,NICE_REPLY_A,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 919988000D
X-Rspamd-Server: rspam01
X-HE-Tag: 1798159510-122707
X-HE-Meta: U2FsdGVkX1+dEhTAIfvE5/f8pSq95hi0b+BY1qXwbJK2ghR8uIhDzeeinGcFWUzoc0/cCgu2J/5uEAq7Mq/TJI9MzNzDcMiaveYaU1NovTjyYwr8GDu5pu+UEqb/6JNbtlN+yHK71KBMqtymx79dniFLSDYHVmcjXaitjPJ5Mc4WVwYzEz+S7y+4/k13R/NcEhQmxdjkCzj/NYLGUdaUWyQXMThcv231fHWiQYrFiQWSCHfoRNp24mYkQwXsTfCCSLXn9fmM74DJ1wdxHYapSdX75fQUmWHGLFeB2H6dS9bp5Iw8fG5DJdAeJq196rmMVw+Sk7Sy2xnqVasq3Urw8mngoOMehLL5EZT0Qh3WQROHF3Q9Egth0Te9vufussNZ8sXV4awB7hJNimdwjwr8gXfet5IeoVZxcvk8PZgA3rE/d2C478PWkjyZt3PQ0xEW6HfI39iyW9sIZFDoNtr7cAbhgaEu49Nl/ygfPYMmDw0NufyVUDcIhPNs6w5sVci7MODGJb0Ecxnkz1KvFFL0N8KeOd0W1dTwAKiSPYZrUKdreARwjbqL/NI1QQltbFal1WkjjEy8+xPs1s5HIbfdINi8q1n9FQOwttr9/LvTmp0JnT5A22C3nhs2u/rD82bDHuKH5J5sv3ljYSoKFTAG9s6Qz9HKovhxpq6Mk1jvR7xyx3hp59VtY6hwrH008oiLmp+8r9fN0MGf8d/Ey5WBqajXZOtRmHq4yJolvZ0v1qHiaMEDHBsuPQQX22mIL5O/nV4x5AuJ3FUNI6e+/uxjQ5MBuBhR+Hh8Xn4sjRec9TzMDRm2EPLjocE+R3C21JnfvFX1zP7nIQUsJ8s4E04NGcDiirqv4y2rwJXTKO5VrU/n66xQEXrNqCCi5wtGdahbRFa0rCYZHU0/mPSrGJhknqaN7chVqJMRmYT5+/6gr0gzNYneScKyMrAZapo9XxrcsD6SZVDCSheXx1J4QF1
 6mynU7sC
 RD5Lcks3tBTm0030WoLstlzjJHFZydPX2t/m9ufJAVkEtIiXmZpOLCh5oOJmBKJ+SBz+rMjjhgPV4qJwXLLgk9j3RdPObHRDlh7I5KIurcNEP0S4bDqHH0DI38GYXy+aBzPN8U4nLDAn6/HIly3fi4o37i3PjI6sT4N0Do3xdu7kyuxCi5yNuLq4qp8qenG3UqCgE96K6mu0vP272WbiIOwej6vF4ucAq/nghTCHZjZahTMYdnE0HSJMXwUXYjjUHvwtm5AwBqKyNHtfDX/XQPZmRGFDV4vkjMBXlPJp9ep1h2qcfTc7TewPMC7x5R3V1eKBC4Sdv20aqAjmwA2Q9asM/KoKOFIJ83uHQxhi/KrO3oo/wMOUXhlcfkxdiIPENbRYB+ZyCSHq/M9py00pEHx3UPIGviitomWA/pUJqt5r+crUELauQHIzZ8g==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 24 Dec 2026 15:04:23 +0800 "Hui Zhu" <hui.zhu@linux.dev> wrote:

> From: Hui Zhu <zhuhui@kylinos.cn>
> 
> apply_proportional_protection() computes the scan deduction as
> scan * protection / (usage + 1) in unsigned long.  On 32-bit kernels the
> product wraps once it reaches 2^32, so raising protection can increase
> the scan budget instead of lowering it: with scan and usage both 131072
> pages, going from 32767 to 32768 pages of protection jumps the pre-shift
> budget from 98306 to 131072, while the correct value is 98305.
> 
> Use mul_u64_u64_div_u64() to keep the product wide.  Since protection <=
> usage, the deduction never exceeds scan and the result still fits in
> unsigned long.

Thanks.  When fixing a bug please always include a description of the
worst-case userspace-visible runtime effects of that bug.

$LLM tells me

: The effect is that on 32-bit kernels a cgroup which is above its
: memory.low or memory.min can be reclaimed harder than its protection
: calls for, up to the pressure an unprotected cgroup gets.

So I'll add that to the changelog.



