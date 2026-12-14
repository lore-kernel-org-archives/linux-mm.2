Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C1219606A327
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 08:52:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=apRrrPa4
Received: by kanga.kvack.org (Postfix)
	id B168B6B00EF; Mon, 14 Dec 2026 03:52:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AC7026B05B1; Mon, 14 Dec 2026 03:52:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9DE086B05B2; Mon, 14 Dec 2026 03:52:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 80A5A6B00EF
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 03:52:24 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id EA813C0257
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 08:52:23 +0000 (UTC)
X-FDA: 85541972166.16.643AC33
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf11.hostedemail.com (Postfix) with ESMTP id 5D5A24000C
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 08:52:22 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=apRrrPa4;
	spf=pass (imf11.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797238342;
	b=DPL+UFp23TEFvkSfb6It/qMhpy+gT7oF5y+vupfCt5gVvX0fwIPQUa7ay6kBGAZ9VqUaWU
	w0tdv3H2slPxKjZubD5nZYurwnD+anhm8K95Q1YafXu3eI0TX/039IFhIV+eV4aCqGWypV
	4Bpkf9YT9nl1v2mphGxyhaY8sV+h3Ww=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797238342;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=j0rCrVZe+xMNhsd6yJgzaOmGHyoNXFpvdnC1J56IT3M=;
	b=Cyt/DCFpUIDjm0WjdZ9davTgh/WcxjHDkos5a1S130GaxToxvSjBP8+PoUjsFGVo90o7Ep
	PTazXgqxUWWtt+q/7GhzNTmC08xgbk8Q4BNBNXOuO1+GchCBbPFmH51jXHsHKy2LcCkQvP
	un+KsU472vpnZ61Z/d0O4xd7n5FfJvI=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=apRrrPa4;
	spf=pass (imf11.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E2F3C4194F;
	Mon, 14 Dec 2026 08:52:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 52E331F01563;
	Mon, 14 Dec 2026 08:52:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797238340;
	bh=j0rCrVZe+xMNhsd6yJgzaOmGHyoNXFpvdnC1J56IT3M=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=apRrrPa4KjZJOU5kBjIMw0eFk/QUKv9QKX3bkRl5OxnWr6u4WFNp1DygCM9cOpLeQ
	 zXuA/rRvftrdp2QVvfDU6cTCWVtvSl7PPuMVtx4SD3V3OQNNMA0YjOIP9T8rkZoscZ
	 NhSVCFbORpXy8GV9l2lf8jrIpBLbJQt6UHBiRVWxNRYhxCvzTL8IX959SEpZaC/r/1
	 0p0pDZwQjA66wWrLNbxFECQuaaFqR+VEyYY4bpyaRwUnHC7Ikagf5luHTrnI0MVC+B
	 oaiFex6HxtnL19AZjLJY3mebaN8q1pAU0omsoavW8RFbGxQfpayKIKDKzX0XKQcpWf
	 y6swzWI/yxomw==
Date: Mon, 14 Dec 2026 10:52:14 +0200
From: Mike Rapoport <rppt@kernel.org>
To: "longwei (I)" <longwei27@huawei.com>
Cc: pasha.tatashin@soleen.com, pratyush@kernel.org, shuah@kernel.org,
	akpm@linux-foundation.org, linux-mm@kvack.org,
	kexec@lists.infradead.org, linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org, hewenliang4@huawei.com
Subject: Re: [PATCH v2 1/2] mm: memfd_luo: pick up seals added after preserve
 at freeze
Message-ID: <ax-uPmVcmqiNYUeP@kernel.org>
References: <20261130023247.2728481-1-longwei27@huawei.com>
 <20261130023247.2728481-2-longwei27@huawei.com>
 <179716038181.3624414.4279812146678345240.b4-review@b4>
 <268789a4-4305-445a-991f-33c36ec09c1f@huawei.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <268789a4-4305-445a-991f-33c36ec09c1f@huawei.com>
X-Stat-Signature: zx79qyzooa963yewtwyjhaybtgbz7ue6
X-Rspam-User:
X-Rspamd-Queue-Id: 5D5A24000C
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797238342-30924
X-HE-Meta: U2FsdGVkX1+O/iBxJRJsthSe2Qw11q4z6RzJfNlqlKsI2yG9KnEYlLUA0pUxtWxv/kcCEdgNrX7t38EpEM8ofn1AHfV2JDKC14ukMMk6k7AdQaHbcAP9eGLpesQuEtfbMX8Lq1RAAtO47pW7lhP0GpL6xrc3+ryVmeSeBfrAO3bv5AFSdpiFk0wQNuYMjE7rL7JEbNsU5qPc6fpzVsuGXHjP45rDMIweJmRjdoPYeLPIwDNp/4Mtan3IXuJ6PvRJNWKUJKLTHqTLlhXJ8rxnwnI5G6kvBT+BQfY2zLyYepmTuhHsVI4MhEg93rZXCoT3mDEFSE+BxHUWYIHpEA5COZanEiQNPJSInfOrjY3nH56npifIE7xw98Vuu1zLaOjJZQQqsMFcZL9NTNuIhwu/jMKJT7TcbnPAn9AUPSpFs7GqvI9jNq9TWsbyLfA2+K3iePkaPgTt/5nSi0kWoCfTM8FayutdKqHZa9zRZxdwAIbmLf15+uwl+OwdjI2t5+PrMRlwOtvDvSOkSRlR/Myhhx38HYI7d17aHdn08Qf+q2KnDIjnKvnQryMPJv9ZrLa79wiml2N9xVxJtmpLfGmmCIhJn4NfffmlHZMG2UXZvAxPVJ1Sl/Xtv7JBqvfnHO4FoqdbGWlzURuf6moSRIR7oqQI8L+gsvT/CFZ9Dukg+aR8lJ41+DNyIQHWfT7tZ7Eu6/hvc61alVSMWhfUZ6iDybpFbUOyDQRnAvUmrLvYU0dscem/nmUZoWE3djbQZY1kvHl4mMil4KFPtSkJDOVea8itI4QrMlrOi+5xX/VYy34PJ9xNgBLsXrwdJzzdgbQWpwHywRT4E0qGKQ+GUBjdkhaUg6aM1kssIisLQvQDG191Dr4cTZmUM4cdFGqmfpdWGaIbvzg+jzscJXn1+KLqSOHZe8wJy/pVdNWk75LuktaX+70E6EDQcHmhCLUUCPQP2tJldf82mAlUtlN4lxP
 yYCbT382
 bgtEVt+QZyC6AZI0UtSrvZ5RzqmqTA/Ecl7VfPm51kM3hdBipS7amZvZoXl1WgdF8wxl4xLRR0I8EzD44fCtdvmGi1A2hUcmRlS3wyINVjEB+GN5LsvjJrvfaJRWzPAJ+DCFlysOke/v6v6Db1G/b4CydgESKkvA3PKJFIyPtJOEbwe/VYX6w1t9BBDfTft4IS66t23x26IIstjuua/jKfmxWsu3r1VlhsWvid4Lr4369dTot2OGJAHs/pQaXdLct3B6efnTRD1M/AhjycDnanLvQLjc61KcvqQEe/46at7+jrfb7mvDaOKPvnkwxSQHKTY8VD1wEz7/eol47d8UEI3ntTq/0ECu0DhWQdGkcei2DlXzlnIyYYPx3XZe23wIpf31vnKFjaJ8d+r4vKf8zsYIMEMR2ZYP8M2dQtGmQBGr8cYQPW+EefD8r073otN6TS2rz6+RO5I+Qlw4j50bVw1w5/W+Qp+lxnXaPJ2RT+vrPcunnp4GHFXUTJ5ihZwCtS0Pw2y4ct3KdfmTe/zQg1y+wsw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 02:37:35PM +0800, longwei (I) wrote:
> Hi Mike,
> 
> Thanks for the review. I agree with your points below and will address
> them if we keep the freeze-time re-sampling approach.
> 
> However, Pasha suggested a different direction: disallow altering a memfd
> (including F_ADD_SEALS) once it is preserved, which would make the
> freeze-time re-sampling unnecessary and remove this class of corner cases
> altogether. I've replied to him separately to clarify the exact scope and
> errno. If we go that way, this patch would be replaced, and the points
> below about the freeze path would no longer apply. I'll wait for your and
> Pasha's input before respinning.

I agree with the direction Pasha suggested, let's continue the discussion
on that subthread.

-- 
Sincerely yours,
Mike.

