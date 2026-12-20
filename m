Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 41BB1606A31A
	for <linux-mm@archiver.kernel.org>; Sun, 20 Dec 2026 22:05:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nlu7fqBG
Received: by kanga.kvack.org (Postfix)
	id 0065D6B05B3; Sun, 20 Dec 2026 17:05:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EF9E96B05B4; Sun, 20 Dec 2026 17:05:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E0EA16B05B5; Sun, 20 Dec 2026 17:05:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id B1D846B05B3
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 17:05:09 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 1EC4E141303
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 22:05:09 +0000 (UTC)
X-FDA: 85565742738.12.7CB4820
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf26.hostedemail.com (Postfix) with ESMTP id 7E44F14000F
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 22:05:07 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Nlu7fqBG;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf26.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797804307;
	b=WkW8EcrCOiGGe05Z+6JYW4YmZL+YE8Bbp17qewTGG0dN50qHGp0JeEmflBGd0py7BYAYAj
	oKQjWYPalh0fF6sOm4Ix6wL7lmC0koALLkjc3x1aGiHadzDPbzQcy6BPkc7S34F6pmiAip
	BmfmIvkt+OkAjwT9x//AFyHu/dTVQZw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797804307;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=DdZOiDlY3DUqAu2p5GQYB+qitbokJqtEzhUh0JoRAKc=;
	b=A2Qd11TSO0jwnDS45tFn8/c39r8QedbwsgFvzMjq5fL08pziblrGO47MNGK8olJN8Ovk2f
	FfZmNrMEwGJFjlp8+6fZLFfSAIDMgle3slammedSAWXzqjUWwxAT8CklxOS3ecrD65xkwg
	TA9V4NOTfMgX96lEsGE1U9pY3SSv2zo=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Nlu7fqBG;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf26.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6425042EA8;
	Sun, 20 Dec 2026 22:05:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 18D521F000D9;
	Sun, 20 Dec 2026 22:05:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797804306;
	bh=DdZOiDlY3DUqAu2p5GQYB+qitbokJqtEzhUh0JoRAKc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Nlu7fqBGb4yAGCT1ATXm+Y7FUUWRy9xsQ2dMToCmJFK7H19gRKwFwS+EWe1hTmUZb
	 QJ0jSztzZU1aLN1Qh9WouFHeIb1VNlurlAm6Z4uiinbofjCQvVD8x4SP+qrZ7PmNuE
	 0ZQEf9/2VzmTnkpkXsxz0viAYN7FCs+w0HyLJs8D4x7A+k+HFD6E7mS5h62BQjTivc
	 ge4iQ3DiEpmpQrriy0xwrTbdo+bsuTZHaYLQlN670D8iZ53hQWvJ62zqr7YlF6onRT
	 ynu2sSL3nxRL8aZhvdaq08FXCKUuehpqD+F9CsJ0PdbpHz/sN137L/zpLLbDHK3ikT
	 SFWKf8pq3Wkgg==
From: SJ Park <sj@kernel.org>
To: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
Cc: SJ Park <sj@kernel.org>,
	akpm@linux-foundation.org,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH v3 0/2] mm/damon: factor report queue helpers and tests
Date: Sun, 20 Dec 2026 14:04:58 -0800
Message-ID: <20261220220459.111681-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261220193713.65239-1-ravis.opensrc@gmail.com>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 7fimsenyfjkapfw388xhatxxg77cz8gr
X-Spam-Status: No, score=-10.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 7E44F14000F
X-HE-Tag: 1797804307-556058
X-HE-Meta: U2FsdGVkX191X/6Bii7AAi25h5lO9CEoYpe8HUDxoqfaK47466qmTyIHwLMxJGrY8lwwUIQnp9yNvzERPOouOYo8swe61DNiQZYOgHCVXh5ifR1VKO1huFk6RkBCsZ1CeRBsN3syyL/tjuSLo8bYJs8iEpzpfAQLBKJl0bN6T4ZQUnmFeSmbJATFalmT2g+NLyIEFbMm0jqng6ngWaLxhXgr0JVGhl5b218lp38o6dNj0svCJ0hkqiQzfBC4KnUOSR68McB7BQY0ZhgBxGYCnxtH+zwWW57hujJw9HinLreimpm8ChF1OoiOEhDvghFGqiyTDzHsbkNIbSoDFh2gQUY5zZKeSfmR9WXbv/DZPwIbhy+AoFp05DpZqHnPNl5MeFP735dW4ZPcUkpx/sv+5EAU1i8LIalZc7SwCUVzAhdV711CDA978R9k1Ch3mil8gkyRLcLm78PkN0rhwxh8fp+XtTwExBHReetSo3l6C7AURz3lfPgld/6TdsVj1geRw1O3KoXZgZI47K00Q9SBODDaJODrYGfAniXd6K+k9FJsUyKWjHdjOE/p1YcUzfQ653bJmYaE2BExr6V/jZJRqcZ95YJwTKqE1M9iQyTTbY8h6FGyN1ce7ZwgWxEDHFvlBP1WqxnzxplXspGPxVNyOZQd2eO1RTpuYb9L7n8pKeSK7kQZDdBETCs6bpRBQ+wCxQjQBaNvi+ZEqTvsKQz9JsWJD1RET8FsR5WW9jXL+h1evK3i6wkvMtJQOekVkUA75cNVmpFRpuByVrd/NKYkdHNSf3FYW0v+CJ54HWjlJZvIqW0T+c/LxRGtQ7+1tBaNJhopFs7bobC4S4NlcHN2Lu37+s1heRJbyGJfF3a1HuR5DBt8bMrDNaFrYFSwq+C2JUXaOUf7ty/Bmx1E053/bevqbaUXNuf42pBE0vdFzXbNThvLfjZj/VauRe2XfFhIc8fk5N3RD6xaEhLTnej
 nKQu/7PR
 jHHQJZzgClta+DiFtKxsjceP3TOQJAIct57Dk4xcfyGp5K/dVDZGpAwqvY/ALe12aat7PDiEdzRon+rP9leRI+hLkF31EQ5L+jcULO6zb4kI0bTLLNd32fm7l5hIjde9JIRpqwMb9rMbE4QiJJlel/UA7HLbzeRb5yUO+UwyBqTrqSUj43OjQGqeR5ofvX4SyK6GtMYoL+QzqehgehENa+nXC0lrY9++CHNfmnfYYMDU1sszwvblRUiB1TnDvSksKSzyHlnjcDXXXKc5A1ncOVjNTGuKukoUFr61jzLsGaLZnNFW/eeAt6ZUlYKb8+zRfIIItqRjE/udStcpYuy39B/I3/6FvNI3MpvANcGCgxLM/1an1gjKlwRgypMtiFNOxQB/HT5SfQ1hGKbS2DxJ9qLlOjx0DntCe6r891hEHaGyXHPs+Jo1RNxEbX4tjuXsZvUaF3YTe9gHuFjMgVnadJX/OPiBbgmC6SO9C8OuQGXk5GstR7JPumtuxwxkVLe1CODMLpGLdDseuqNrC5t2ngMzrHA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello Ravi,

On Sun, 20 Dec 2026 11:37:11 -0800 Ravi Jonnalagadda <ravis.opensrc@gmail.com> wrote:

> This series factors the report queue helpers behind an
> explicit queue argument. KUnit tests can then exercise a
> private queue without disturbing live producers.

Thank you for revisioning.

> 
> A v2 was prepared but not posted,

From the next time, please don't bump version number based on something that
not posted.  Also don't mention unposted things at all.

> so the changes below
> are listed from v1:
> - Drop the nr_dropped ABI. User-space producers receive
>   -EBUSY and can count failed submissions themselves.
> - Drop empty and inverted range rejection. Input
>   validation remains the producer's responsibility.
> - Rename the helpers to damon_submit_report_to() and
>   damon_report_exist_in(), as suggested in review.
> - Trim the KUnit tests to queue behavior, including the
>   held-lock -EBUSY case, and use plain tabs.
> 
> This series is based on damon/next. It should be applied
> before the hardware-sampled producer RFC, which extends
> these explicit-queue helpers with producer matching and
> replaces damon_report_exist() with
> damon_report_exist_for_producer().

From the next time, please do following, too.

- Post a new version as a new thread, instead of a reply to the previous
  version thread.
- Add full changelog for whole versions.

> 
> Ravi Jonnalagadda (2):
>   mm/damon: factor report queue helpers behind an explicit queue
>     argument
>   mm/damon: add KUnit tests for report queue behavior

I left comments to the patches.


Thanks,
SJ

[...]

