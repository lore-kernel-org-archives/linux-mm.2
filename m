Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B27C7606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 06:43:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=RBxLVlsK
Received: by kanga.kvack.org (Postfix)
	id 407586B05B2; Wed, 30 Dec 2026 01:43:52 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3B1246B05B3; Wed, 30 Dec 2026 01:43:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2CA306B05B4; Wed, 30 Dec 2026 01:43:52 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id B6DD06B05B2
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 01:43:51 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 1F01C1A0ABF
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 06:43:51 +0000 (UTC)
X-FDA: 85599709062.25.9FA054E
Received: from out-164.mta0.migadu.com (out-164.mta0.migadu.com [91.218.175.164])
	by imf12.hostedemail.com (Postfix) with ESMTP id E576340008
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 06:43:47 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=RBxLVlsK;
	spf=pass (imf12.hostedemail.com: domain of muchun.song@linux.dev designates 91.218.175.164 as permitted sender) smtp.mailfrom=muchun.song@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798613028;
	b=guIM2iHrlql6lbIODCslNkDoB3mv2SNBlWQDrWZe9GcQ4Th9sF54IO0Uigh61CiGeGEz4d
	oYyPXsEi9ULPTSyGa5CuJEtPxs/cl1BThsYv5hr83/F22x02+atMIU5pUI4A3714Gm+3Nm
	uxpHz4Cux8tX3tqPYc3vQQiXToA6DVo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798613028;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=e7eWh7MGjLAgyiDe2X/dX5wh3K1mfAPwT0dpKgWt16Y=;
	b=oTzhYHqKLSgfPggnczVw7I2NWJQaLM0ioNbbhzwiksQG5Iq0+i1kpDf4TxpkwGO/OMA9s5
	oL8nNxKsMQm7l+p5wXAhCW/aH8Fx0gtjlLASVjWzklSAiEfBcTsIELKhxMFx+KmBdH3S1P
	Ay72dcvBZQsVilMscXRXAK5wkixOjcQ=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=RBxLVlsK;
	spf=pass (imf12.hostedemail.com: domain of muchun.song@linux.dev designates 91.218.175.164 as permitted sender) smtp.mailfrom=muchun.song@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=Sv0kkgs2a64hvZ5QR+cW+jbup3Jk9c7qGlTfNRtjX1M=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798613024; v=1; x=1799217824;
 b=RBxLVlsKxEPca6KfbXg96GxSlWnDsK+dJL3GFWAUfvSRrQ2fXlokMsSsBedE5N5AYHE1NZlV
 S4D1RhDsjAk6fqX0bmPr2nncQXd+48q6EizgY9KmRIeqiKsqT2Ydwd5AxvLixI8NeOipeB657RO
 CKDRAzcxa5w7oVyrN/mbNaV8=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 8e4e190c7a430129;
	Wed, 30 Dec 2026 06:43:44 +0000
X-Mizu-Trace-ID: 8e4e190c7a430129
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=us-ascii
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.300.60.1.1\))
Subject: Re: [PATCH] mm: shrinker: fix typo in shrink_slab() comment
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <20261229014918.2637623-1-liu.airalert@gmail.com>
Date: Wed, 30 Dec 2026 14:43:28 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 david@fromorbit.com,
 Andrew Morton <akpm@linux-foundation.org>,
 Qi Zheng <qi.zheng@linux.dev>,
 Roman Gushchin <roman.gushchin@linux.dev>,
 linux-mm@kvack.org
Content-Transfer-Encoding: 7bit
Message-Id: <0A6EF6A2-FF4B-4BB9-B2E0-6867F36F0619@linux.dev>
References: <20261229014918.2637623-1-liu.airalert@gmail.com>
To: Xingbang Liu <liu.airalert@gmail.com>
X-Mailer: Apple Mail (2.3901.300.60.1.1)
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: E576340008
X-Rspam-User:
X-Stat-Signature: hxo6iurp3d7rikm89p6cp31cfd5nsuxe
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798613027-132570
X-HE-Meta: U2FsdGVkX1/Tg4ZcQy0qxk9+toZuiA8J3fkQIeTXBuBYycKuaqX3F6Lms/HttQqQUZG6KNQktOB7VfZ8VugJ6QTekt8UKOcRJy74xHzq0v6TX1sk7C5JHdxEsA1L2whwZ1y8OwnM+hM2SaaPuOyndJtMx/Kl4mHSpMbM1WVPx+tpbuXL7iGjgQAA/+oRqBeJJmPombKzIt7XKQXm5xruuXSpnd4WfDhg7h3JBnLIoKdAbuYeTNEL+iazpnHgHSV2QNeh3kMG2oBL2UWkrimmQZNXqdvs5nT5TZ7lT9qoG2k4OLQZwRMZ2BZBokWcB7EToOuOALrGZI91gv3IykE2Y8I3o7RVAG5RYAcO+2QhqZ3mhIvvoBGHglYRsvUQqV9vfXjvAE/t99u7yyFHa6MdNlrqeE8qugzAHMwlcCWStKlyIMW8U038NBRs7ITmoK0Z4TRDzVNB96t4mXmbLLlE3Nbz5R+Ja65gGACC4H4aYN1o/qjFcPDIZ+8GZvcYJ6N2vfzydUAkSvHD5y52rP2ZkKeIZVnuKdvNrTkSCO1xAYHLlSKvqDGocJy1cEP+qqvoYVD9sWytA5oXRvJkRQTn/+EZ9nDIsa5RM+wzXlEhEmnBXAnXGGc6LlNgPzmkwhOxD3uiMX660xHH43CjFPAapELsGt+tErvLAeWRqZReDBSfJBBVvx4O8FCaKZMpPeEcKvQcE6bQ7fzLtKu9YgvSRAuh3SCpXxF4sdckJhs8JyNm/wWN9HWE5w2uh9+DsTsex8mPxEjt05rMYokyB0jiaGGOVIElB4Lck2mCQKGJR69gQVOtdlco/r+AMfM2a6RtzrbLzutG6ppREqm+Z6pazUcpOg/aA8iMlr3VzEVa74812OGF51su3J/73fER9a8LuLAg28IR1hcRyVfN1mYU8/cUo3kt/SOCfEjJINtqrNGid9D2hjc6TQG+VWB6nT0ZV8u1/9B+63ckdX4gc9K
 GUYECGc5
 kI4VIpUlEwu2amRKbYeubhXie+qifYXZRiIP0XOJ8PToglVspc0RQL4uX6QMJIM4eXlexgLEkosAEQJKmO6+7IFvgiIbZPVVKo9q0MfR5DR7Od1PSLsf3Tsvkg+g/ExrrsKUsBlTrpk/Mdbwo8sy8l0ol1e4k5pHo3W3AIx0XgNDz6wT1TOeKiE4ykvepCj9gSeLWu8yR3EhyWvfYmHaDeLh+3NsY2tGU0Feg74hdTNs6dwbv9MyTq7a5oMsM1knnYEWla1psq+T2T93dWDfai4Rv1Psfg/1v6stots3PYvvYelCvW3B5hnRmWP8aMJ6S+ajjIXYikvpAvCWVgL/9CeLeJYStfKK4YJPjRxtzIBDdWa1fwuWZcVi3TP1dIkj8Pb8LrX/gcrGzNxusJLYkkuDU6UN2SZ1M2NyFgtzTrUwe1SFsQjOiW/ErA60Nc4Go7g5FUjiS5Hj6+vmKkUcPJWj2uUyS4/phmT680a2h2ApuE+1yJ154ObjuW0Ro5woWbSGoDzj8c/lnezGs0bCxYJSbid5xdBVgbrpiiN+Yw5sf3iKjmI9LwNugWw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On Dec 29, 2026, at 09:49, Xingbang Liu <liu.airalert@gmail.com> wrote:
> 
> Correct "setp" to "step" in the comment describing shrinker
> unregistration in shrink_slab().
> 
> No functional change.
> 
> Signed-off-by: Xingbang Liu <liu.airalert@gmail.com>

Reviewed-by: Muchun Song (ByteDance) <muchun.song@linux.dev>



