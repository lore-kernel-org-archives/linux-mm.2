Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8D50A606A31A
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 02:04:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IRWpFJyn
Received: by kanga.kvack.org (Postfix)
	id 836F56B00EF; Tue, 22 Dec 2026 21:04:41 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7C08E6B05B0; Tue, 22 Dec 2026 21:04:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6AF5C6B05B2; Tue, 22 Dec 2026 21:04:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 4AC896B00EF
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 21:04:41 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id C736C1A0503
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 02:04:40 +0000 (UTC)
X-FDA: 85573603920.11.451128B
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf03.hostedemail.com (Postfix) with ESMTP id 29B7C2000E
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 02:04:39 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=IRWpFJyn;
	spf=pass (imf03.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797991479;
	b=IztPasFqfSZ64blhIPX+QzsmjJ0SgL0LGwy0zsPP9U3C4wa4VIazOmsHIAQNoU3L+z8OHL
	m6DrAB9VhhLwperR9V1kop9T+r3AlcLyq5rXRT9hJIzdYlFeuudPV/vI+UzCJSp6XQ+0v7
	tHxqQ5Kgo1fJUsmkD+twYCLGxJOhumA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797991479;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=JVamTfVtkmzQE/SYdTHKUnUoaR6Ff/iRG2dlDDhYpKc=;
	b=jzWTAsODC9dv0ZxdzogSI7KuqCOTXrmvdGiv2xPxMqk5mPV3ynB0J5rbvD3Ir3o5pNxnUO
	IZ7M6nfWpY0nYUH/2aX5HVSY2gQCl9uWXBe10Zjk7o0OI4JZHP+8rYDbIuRSeKoej5qHwQ
	ONCrTUY4Mo6xYk7jSIkvrqiPswJGt5E=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=IRWpFJyn;
	spf=pass (imf03.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 42BF461108;
	Wed, 23 Dec 2026 02:04:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 90AF91F000D9;
	Wed, 23 Dec 2026 02:04:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797991478;
	bh=JVamTfVtkmzQE/SYdTHKUnUoaR6Ff/iRG2dlDDhYpKc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IRWpFJynuvqVNkuEg8A5pQrRid1MKloBUnHJPLyicWIhgiqKp4FNazN5VV+xJB4X4
	 tAchYMUyiTNjewU1K2o4NQnueW/wMQe3XP/43s4085X3khgO00+ItSchcZ3uloUKkE
	 RHBompniozXkrgErhkk2sQ4AX2pdKRzytQHLAtS9i+ti8uzII4UaR8M24kBq9UQTE2
	 BYGQp3Equm/KSiZ/eEcUfg7xwLLsyFhWoNtaatUkKKoci0GvB6MYN011l46ruO1Zyn
	 AD7O9V0ldr2Fg1PpIzIybjjS7K5eIaRUmpFZW0brFHMtowCMa/InpCm3y4ZoKwcvjR
	 oLWBz2R4RJWpA==
From: SJ Park <sj@kernel.org>
To: Lorenz Barta <lorenz.b.barta@gmail.com>
Cc: SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	"Liam R . Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH] selftests/mm: cow: check malloc() return values and fix memory leaks
Date: Tue, 22 Dec 2026 18:04:30 -0800
Message-ID: <20261223020430.95602-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261222163041.67416-1-lorenz.b.barta@gmail.com>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: 29B7C2000E
X-Rspamd-Server: rspam03
X-Stat-Signature: zoi3jugjs1rqoy9x11qbdws1r5cdo9qs
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797991479-476219
X-HE-Meta: U2FsdGVkX19Youw9FdwRrTYQClQOjkpzyQ1e+ub4xSeFofz+RCQ5yskK9q4S27RDzgO5mESfLMDi442T1C2QMlWONi2u/YIMIQ0W8qDxeoshk3z1OeP9QZJYzf82wQ/cBxkA1vDKDmw4JriqEBlglLdELr7Jyz+MBEtlbs11+VkDOWUPGp7dfTfX6vbLiqK38JE/aX9UPwjUMrLPPivMjovOLZobNEflZ6cZYJom/caLEuWEN/Ao2GQKxv0yIqsSmUjmA/pcLkqH/t9g2ndUB7DhMXOeANtNqIH2A9tPDFe2s3Md2W9Me0KifImU7qARrYqJD/nZlJf8+NsW70Kq2Qoc6iYiMI/Wmw7pE7CmEL/VFh0yso40qwgsgz6HFsw/VihO9eUBzZFmpPLB8pZO6wzA5fksgWHzeJhZwYI6jP87q0YBgvqMzaP+uL0LDjv+avECoSUYJGcXnd7V1t4xQPAd9l70rJkA0zuupAUmFhvoKAT6ZXW0wEVVJKg3O4CPlSFLih49iwXYBVkGlAVHjh2l23p5Tu1rWhZkqyeZxckdQkUervj3WltUnx1kzePQrW3xFKvs4l2FEveAXta8dDBL2jUpdJIV5OvSVmDd5kwtHj+S8MTC7Fv767ZFZpwLRtE4lxZPQnvrbrOIYnIJQ8udsrlywUTT+l7UEpL8YehyBpQ9vu2HLydGGKQk1dHBIJCE0Zme7uoCT8s0UT7cDIvbClPJdFGOTSzV5HJhJMw3xlgNSxavvlh+tJvYVg1r1b0VDvV0t2qQVxxKio3dLFEs9nsL2WoIsIMhqj3FNoMPwnH0325BeEGsouvADw9nMpkRUuiB69HeYHYw4qj4jZDhL+1YydnvC2g4EpAwmj4QrfHjq0swa0WbzL9zer4VtcjVAEyAAE6TD4okLRP7L+kw+0el71KK1dLFKieX55f+eP2DB9MnLDcbaQOCwgOxYjJNOquv+dR1ux954rd
 ry/ZixeP
 IJdOf1BTJRpG3lg4C67aUqTqgDA8Kj5YXefiE1kGGyqG5fITPmW6tkDvSiOFJYHVRMloLGj7uchOXnDr4DZI37l/9GhC5S1iY2rweZ6C73ZMQOyWym9Xco9eNehd+rR56iwZrdPuzFlwv4yhZjyigvs5JWi9144zfNbf1zhqd1Q2peThVawzFl3scVT/btkaYFjBKsBLGm+8bBq1vtX6d+R7qoyCiJRww1Ew1ZNVOhJkkIR28tY04EvCt3Ar/9DZtqPj+LSMeXevQrvAvtquITGB8WSBLAVkqK5stMpIGB52oDpsnoTTugiiJtJv9MBJcQhF80dh3R0H4WVstOc3rGNFh7XsK+9MaFl511Mm0LZzACe2+j/vM93rRquXCnhDgZnFwSLS1BWk8TEJqztYtxFltQy2GkkJEOO2Zt0O81NKuVw6g/gtcTP3ZZCxYcRQLBiBSnSoLL1baThjWEt9YpZUBSrc8rghndVegf0XFeQnE20XlFT4GMb8QA5H8QDd4iTmxT9HT8WqK2RZzs0iVc90n95HFusA8OaFlaKK2txay5j78nmd+0l6Y6A==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 22 Dec 2026 17:30:41 +0100 Lorenz Barta <lorenz.b.barta@gmail.com> wrote:

> Check for NULL return values from malloc() in child_memcmp_fn(),
> 
> child_vmsplice_memcmp_fn(), do_test_vmsplice_in_parent(), and
> 
> test_cow(), and free allocated buffers on all exit paths.
> 
> Signed-off-by: Lorenz Barta <lorenz.b.barta@gmail.com>
> ---
>  tools/testing/selftests/mm/cow.c | 64 ++++++++++++++++++++++++++------
>  1 file changed, 52 insertions(+), 12 deletions(-)
> 
> diff --git a/tools/testing/selftests/mm/cow.c b/tools/testing/selftests/mm/cow.c
> index 3264a82857..2c0df7f625 100644
> --- a/tools/testing/selftests/mm/cow.c
> +++ b/tools/testing/selftests/mm/cow.c
[...]
>  
> +
>  typedef int (*child_fn)(char *mem, size_t size, struct comm_pipes *comm_pipes);

Seems the above new empty line is unnecessary.

Other than this, looks correct to me.

Reviewed-by: SJ Park <sj@kernel.org>


Thanks,
SJ

[...]

