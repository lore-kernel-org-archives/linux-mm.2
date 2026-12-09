Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 935C2606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 06:28:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=Zc3p9R+3
Received: by kanga.kvack.org (Postfix)
	id A258A6B05B0; Wed,  9 Dec 2026 01:28:02 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9AF5B6B05B3; Wed,  9 Dec 2026 01:28:02 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 875746B05B4; Wed,  9 Dec 2026 01:28:02 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 18AF06B05B0
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 01:28:02 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id A0A2F1A0305
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 06:28:01 +0000 (UTC)
X-FDA: 85523464362.25.4F29FD3
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf10.hostedemail.com (Postfix) with ESMTP id CAAFCC0010
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 06:27:59 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=Zc3p9R+3;
	spf=pass (imf10.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796797680;
	b=ahaB85cs4jnei+NNVLuxaVH5myldXE0Yzmjh9tHTd7WtGUOOInOpjIBAicPhe9U1wAnHyr
	7xFiAaJVpLQPoL2Klpw64Q0V4vKnI2umsWVXQrcadlq4rb+E0c6WoBtKjqQwjOYlWH0XMI
	nsAtqHUorDtBvxDNMYCgEYBNZqzOUxg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796797680;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=p8P5h7RuTgvKdn5htjFA5I0xmXktcNqxNV9jUYY7lts=;
	b=v6xYKDeZMrb5bATbIDhIWjXJHi4KE+zsM0NDQ1adwexOJ/pt0u212MJ+Y6C0/qd3K/kf7Q
	olZWojzSaWNyEAcXJYJ4h4j5S2n5A0wtjLWvpyxP8zrNfvxypZeJAdqrPj7tcUU65PmrIW
	jvILO80Kkv350zdmE/DSEhxqIcJpkDQ=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=Zc3p9R+3;
	spf=pass (imf10.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org;
	dmarc=none
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E1B70451F0;
	Wed,  9 Dec 2026 06:27:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A0FE1F00A07;
	Wed,  9 Dec 2026 06:27:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796797678;
	bh=p8P5h7RuTgvKdn5htjFA5I0xmXktcNqxNV9jUYY7lts=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=Zc3p9R+3mUhvMtSqgleW8scMTeijVL5DhbMYiga2PBv+n1cifWd7RssTlYtEotoSU
	 teYuLp7PFamUFG6miMHI78KpVNswbyOTzZOKEUkB4Z6vYr7nYDwRbqDjZAA+sYxZHf
	 c+epZXq+1fw1VCmu2wWIER68a+fZh4fBJFby1fbc=
Date: Tue, 8 Dec 2026 22:27:58 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: sashiko-reviews@lists.linux.dev
Cc: sashiko-bot@kernel.org, "Andrei Vagin" <avagin@google.com>, "Shuah Khan"
 <shuah@kernel.org>, "David Hildenbrand" <david@kernel.org>,
 "Liam R. Howlett" <liam@infradead.org>, "Vlastimil Babka"
 <vbabka@kernel.org>, "Mike Rapoport" <rppt@kernel.org>, "Michal Hocko"
 <mhocko@suse.com>, linux-mm@kvack.org
Subject: Re: [PATCH 2/3] selftests/mm: include linux/mman.h in
 map_fixed_noreplace and mremap_test
Message-Id: <20261208222758.aeeea8afec676723701006b1@linux-foundation.org>
In-Reply-To: <sashiko-outbox-258110@kernel.org>
References: <20261208234322.886919-1-avagin@google.com>
	<20261208234322.886919-3-avagin@google.com>
	<sashiko-outbox-258110@kernel.org>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Stat-Signature: 9mibchdibatntraraoe93w3bx3rbjh55
X-Rspam-User:
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,NICE_REPLY_A,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: CAAFCC0010
X-Rspamd-Server: rspam01
X-HE-Tag: 1796797679-525277
X-HE-Meta: U2FsdGVkX18f9eDIOvafMK9TGmq/jZ3t9gLDsD+ovMBWERpQa/fWeSw6KX+lvZdUA8Q9aVqW5wXQr9qrTpKzhwD38/cWL7GjaCSiRO+68SKgr1dXEPIarH9JO+IG9+SPnf5PJN4IZvQI42Yxb0fhnh6xA0FS6f1O3QRZDS/0E9vCAJG+I61cYkKEAsEAthN0/jIdzSaT2QU8CylIZza7j0sx5unmLAdE51S4Wl4io0Yj8Fgt+CUKDe6IM+o8ViyodeqhS99aN7VRCW45Q4Iho58jIsML7hH+SS50UtWfmOpG5G1/kPgcQXNCAYakTOSol+koC4z1vQRgQZ1HmKcE0/mDBBqKvDSb/a17kYUw7LTDfqBD9EhsRgugzpzPBFzj4DIpSjmY97dTanlDBa2WTkEItrwDVIFCTHulSqefeSkEpWL0zxFgwaYyLoDsD76n0GTA9DHMWj4Dxra8EuqrGiszPbcI/YyPgWeu6bu7B1DXys48T9MQQpZPPVDERbQ/k5NeQXgEI1nh3MsjDC7fY1D8tWf6JMrSDcTdjP3tD1g4IW7lNT1jF5RcQQyiz9Y/IYaRubR8aD05ztKEaEfcS1cu3Ee5EqPl1WhrGFpSAQuVkiKJB242TTYxJPFph5Q/ajKjHONYIfAfVvEIu5ckG/o+nsElmWbhbU3+0XvzU2c7/t2bxL5BazYjp1xnyJ5gh4bitLgzz0xgfW6PZMJ2pPSk72tPwDpjfUX72c/ycDddvzo9Y/5jXrFaWoKlTMyJEiijrytApb8f/8brEHiNMeCrIj04bInhxfCftGG3DZOu04g4jKdvxqn/TVxEGdfEbZJVR+Q0anTsMHvZ6OpTjvc2R5WR0ow3xpdE0w3Jor7bPr9FgUSEUT5qT4p1gli6KLTSpAwwTU5bNB1e9EWGTCYgnDTSax1K1CD9TGxBXA0ST8bdBsROk2V+SvqrCdn3IzoGucL9ArV2OODCw0J
 ta9BUh95
 0fAUlfWZCtvIFUaq61wcsgL2hmAhul/YAtYA5JbUANkwmAecBTW+4QKI7sVjzBIbvVixSJlbShyny0GPrEw25kZaxEKzC6LX6pISIcZlrn1dqcB03adlvNOs960KltuA8cIQIcNZmcMeCR8YCKwmWRuOxzWWTsZx15wEd0+YhRaYaMhPoPt5ZF3Ah7hvEk39PZjMxhvHwh/vWd1hGJNCuM2gsoiKEAZf9V36k7N1CUUuYhbZJssXFBR7nhH8PUO108ZpL1/vj0xCxJ07aHlx4idsDZ8kM5yKBa+MLsfRUOKKbzrtVhj1ATKM4mjmgBC9xIC2YLeFDMzXhj7Ry6fEVB1zgedOFyET+RcowDe0j9s0JtrxZYGLQ8+UtZra4jIEIe03yrrImfnwkVP3Sn28OOt51+udL4DGLxU776wt2wf8G2KwzREqO7rSkXZUrHJAeQlFTv9OpA2+A3r41axNF502ISYB82BUIJBhITNPZZqaDlIaWZ9CA4zqWPoq7gRaoJcTyzVYaurRAFj42lpAlFpiRCw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 09 Dec 2026 06:21:56 +0000 sashiko-bot@kernel.org wrote:

> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] selftests/mm: missing Fixes trailers for glibc build-fix commit
> --
> 
> commit 7a506c5b667375056dbd14abcad6fc1191593f9d
> Author: Andrei Vagin <avagin@google.com>
> 
> > selftests/mm: include linux/mman.h in map_fixed_noreplace and mremap_test
> >
> > map_fixed_noreplace.c and mremap_test.c use MAP_FIXED_NOREPLACE and
> > MREMAP_DONTUNMAP, which aren't defined by glibc's <sys/mman.h> before
> > versions 2.28 and 2.32, respectively. The tests fail to build with older
> > glibc.
> >
> > Include <linux/mman.h>, as other mm selftests already do.
> >
> > Signed-off-by: Andrei Vagin <avagin@google.com>
> 
> [Severity: Low]
> This fixes build failures on older glibc.  Should this include Fixes
> trailers for the commits that removed the fallback define in
> map_fixed_noreplace.c and introduced the uses in mremap_test.c?

In theory, yes.  We do want -stable kernels selftests to work well, for
the kernel with which they were shipped.

>   Fixes: 0183d777c29a ("selftests: mm: remove duplicate unneeded defines")
>   Fixes: a9cc9c345655 ("selftest/mremap_test: avoid crash with static build")
>   Fixes: 7062387ed690 ("tools/testing/selftests: test MREMAP_DONTUNMAP on multiple VMA move")

In practice, no.  glibc-2.32 was released in 2020 and our oldest LTS
kernel is based on linux-6.1, released in 2022.


