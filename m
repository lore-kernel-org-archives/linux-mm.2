Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BE44E606A32F
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 06:15:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cBTuiboN
Received: by kanga.kvack.org (Postfix)
	id A2F0B6B05B0; Wed,  9 Dec 2026 01:15:08 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9DFCA6B05B3; Wed,  9 Dec 2026 01:15:08 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8F5936B05B4; Wed,  9 Dec 2026 01:15:08 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id A7A346B05B0
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 01:15:07 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 006C31A02F1
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 06:15:06 +0000 (UTC)
X-FDA: 85523431854.28.5444E7C
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf21.hostedemail.com (Postfix) with ESMTP id 5A88E1C000F
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 06:15:05 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=cBTuiboN;
	spf=pass (imf21.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796796905;
	b=MM1HR8t06GGYqb35upwPncM4ua/iuJlWPR7DWOBZx0o4/HleZY0QmA/hkdfNa/n/bpfyWg
	U9jizRKRY56RbG/hKqRbCTZ7HExstQEOHsk5pPM4N9pacgJIkfkXoqMvw6jmOHGVALaVuq
	EpwyFMRd6L0Q7yScQwchq/JrEK7fG4Q=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796796905;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=kvDb3u6Q4inJtR8tCAXxnD6x6wClZQ85tqzHZDaCXbw=;
	b=MIrwQ6M5mEQOjXeyshTPVqGC2QoNmfVaUgFGGcPK/Iqf8bwW8RovnELJ1QMiUjHsqD86mX
	J4Ff3aONUuVO086Ti+tA6G4qxiBhW9g9M9jhKoYILNQBrgScxFlGq/x9RY855V7MQNIPuF
	T3Ltb4xEObm5/p/WLVI9ZmQyKNuo5wE=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=cBTuiboN;
	spf=pass (imf21.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id CA24660DB3;
	Wed,  9 Dec 2026 06:15:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2767C1F0092B;
	Wed,  9 Dec 2026 06:15:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796796904;
	bh=kvDb3u6Q4inJtR8tCAXxnD6x6wClZQ85tqzHZDaCXbw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cBTuiboNWDMHd9vwbl41mrDHAcvRNydMw2pML45BkjXYe9GEfAZKTeHTjKS7BFCDX
	 YHlDupo2W71ucGkJ/HMx8c575DCGGqQuTWsnYiXS2J+T+sjnUm8qPXz/dLPPe++QGM
	 cSCpcLpYD+jJUugVqEFofMe/XZObacZlnVIWIS+miNGiyjEhPR86UFTGcS45HdxBUZ
	 x90MSQfChR36p4CvNC6HYCtpFEkvajCysiNf3nrOXcgN0i4jWMnz8NNMLCBwDZblZz
	 8EP921DGROe3NRpPiebWOpYQrUjBz8YkpeyiEX/ezEAdL8wyYE1mMf7d/lk1WCUQQn
	 q0mZSA19adEJA==
Message-ID: <sashiko-outbox-258099@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] selftests/mm: check mprotect return values in
 soft-dirty test
Reply-To: sashiko-reviews@lists.linux.dev
To: "Warren Xiong" <warren.xiong@ugreen.com>, akpm@linux-foundation.org, david@kernel.org
Cc: liam@infradead.org, vbabka@kernel.org, rppt@kernel.org, mhocko@suse.com, shuah@kernel.org, linux-mm@kvack.org
In-Reply-To: <28A603EA0DDD56D6+20261208061340.3146-1-warren.xiong@ugreen.com>
References: <28A603EA0DDD56D6+20261208061340.3146-1-warren.xiong@ugreen.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 06:15:03 +0000
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 5A88E1C000F
X-Rspam-User:
X-Stat-Signature: 3epoar67ejdq9xa49f7kg8tpqazoc9bg
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796796905-44405
X-HE-Meta: U2FsdGVkX19qhnes3ngKnXpiYL4v74vvuTXGzn5B7QqLPnwa4pJPtVfEGswRGV38Jpa6x5c+UwekgiDdn2AHWv1KkEasZXEC7iJe9w94hAO8wVDTesa2HMG7nbBwbNuSsJbYN9MND3axOsjY4LM46geY5DBOXM+pfsFr26O5iKn310bNLvbkTHI4xfB8N+LT/i50ydVJsc7kGwFrB/968a5nAzRB+8qa5L+x9nfH822myGHKwfwkteRoS0IkC4X2v7gkgZuEu1CTWW+CoEItbIp6ExbT7hPxp7aHAh5DatpAmiiYiK8dT8L+EeY7s83kPYIBRiLCkvzOyIBkotM26HNDSQB5O+mxo9Rg0J0+IslXous/DtY8bDkxun9383TBmsycuHsEX8Q5lqpExZMT24uyRzDQ6S7EQtkihvKn1GhFoWMSVq8Dry3bKD0VezvBZDUBn3ng8LC2eUDJg9uke9IqgTHd2fT6/qdIhtsn+SatkfH5KqN+dUp1wLiE/BzUqh8ycD/iC7OknCAFNsMGmp6Ept4Iny/vKPkYpXDqMLT6Y8++bwSEscBwnG+sWDzOfMNYIdLW7cQ4ue5IAPQS19lHO+FR27DNlO56NfvQbodSr5tBOOUap8s/r/G0X4z4ztheBCDDmAALQ0TQrfKhOA/Fyf8mquLRsRWNXckdxF9BPFvft1sk8ezcoGo4Z2Xg3FzX6x7pAvyJLfHV/yGK4GNrlWOCPAnY32b/iCu7y466mWcqwYM7HraE2EYvhoyJgcyD/DqlCTlGDknX9h5lYkqH3yunICHt2g2Pv/lVtMpmKqcazeMxXj9oifz1WSxGYJt8nLPxNrvgfWy8jw7kUoK52g2OXTQ8MMZRgvHMJmCt6wz2rIjrj+hy/QlsGISsVW0zQcqPxyzKAr96COaz1rX4IZt3AyIVc+1ub96U6VNzVcEt0Qps+MqJxaTvFRnUXjnhtfniyOQ0sRCE3gm
 TQ+f4aOl
 ttKW1JpF8gbIVklBMeRf3l0tdhn1YvDFjBmlv4R6VTGlA9n5FOm0+ZWMnenqnMJPT792/PG6iAceNXCZ480tluesuFYXtdRPVenSvCJtU80KgBBmQEoHrHodOPh86Nud+n1rCmug/ZCC3OKLqfN7YHKw6eQo+MiDQSdRmJXKuKGS4UzbWjx2Rwat/LJ3S4BJzEKrS/L1334zYLvvvd76x7ME0VcDKWz9iA5CeCo2E1F6lbNLjuU17xdY71i2eYtcqrnSrVux9pPj1Cefw2VcKsTqr0okNvtIKYtVf3y5MBagq4oP6HXaot4NTzqXGUP6vhjzBG12SiKcRYw9HtlVzIh6jvTdgamI2StrKfdUZxQ03eZcHcgHJn7E68Vyk+JkggTK4te3hZedTPd7lJGiAof5EKzn0ZoF1KrhjyqKAwCpEPZQbT8k/UqMa/dEc6/qODtcSCFKOob3XTvSg0w6RJUqKyCRRnmJv6LBNeju/ErD7rfSSKQAvmRtAL2Zpz/jtU4IzbRW06F8U/DBp1g49xRJ2Om0xvOUqDYIovPJjjUsy0PJy0+s5UGJCYvJCCG2AIlqYjiElmoYIsr6WjUQ2rfPwO8+rz/oJPZXIchVJmMcdXBWzSOQANEkgW7IHdhVbKh8b3u/zLg/K789Umc4iuD45coUzTnfdzCadgzCaBaq7Zz3kXnOJJdL18X6Tb2gWRKk2HfaVYeG0yXQtZiKv18WdccrDM4EF/BchR3ruGuBvLoQo/xDew84hRSWQzgcUNb0Sq/i2xO6fEvXobBno9pGczbLrqRwndWYXL4tk7x15E6k=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] selftests/mm: missing Fixes trailer for test_mprotect() bug fix
--

commit 5c623bfa1a5df1c5c8c55dce25e99089d3c431d8
Author: Warren Xiong <warren.xiong@ugreen.com>

> selftests/mm: check mprotect return values in soft-dirty test
>
> test_mprotect() does not check the return values of mprotect()
> when changing a mapping to read-only and back to read-write.
>
> If the first mprotect() fails, the mapping remains writable
> and the subsequent soft-dirty checks can still pass without
> exercising the intended protection change.
>
> Check both return values and abort the test if either call fails,
> matching the existing error handling in test_merge().
>
> Tested on x86-64 with Linux 7.0.0-44-generic. All 19 tests pass.
> Temporarily passing an unaligned address to the first mprotect()
> call makes the original test pass while the updated test exits
> with failure.
>
> ChatGPT was used to identify the unchecked return values, draft
> the fix and changelog, and design the fault injection test.
> The submitter reviewed, built and tested the patch.
>
> Signed-off-by: Warren Xiong <warren.xiong@ugreen.com>

[Severity: Low]
This fixes a bug in test_mprotect() where both unchecked mprotect() calls
were originally introduced.  Should this include:

  Fixes: c942f5bd17b3 ("selftests: soft-dirty: add test for mprotect")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/28A603EA0DDD56D6+20=
261208061340.3146-1-warren.xiong@ugreen.com?part=3D1

