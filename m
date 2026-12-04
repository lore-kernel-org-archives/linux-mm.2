Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EB797606A322
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 16:19:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=O/9qWOpZ;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=DniQjmux
Received: by kanga.kvack.org (Postfix)
	id 26D726B05B3; Fri,  4 Dec 2026 11:19:58 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 21F4B6B05B4; Fri,  4 Dec 2026 11:19:58 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 10E0B6B05B6; Fri,  4 Dec 2026 11:19:58 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id A3C3A6B05B3
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 11:19:57 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 40773A7FCA
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 16:19:57 +0000 (UTC)
X-FDA: 85506812034.24.A44357E
Received: from cvsmtppost106.wmail.worksmobile.com (cvsmtppost106.wmail.worksmobile.com [125.209.209.79])
	by imf22.hostedemail.com (Postfix) with ESMTP id 904D5C0008
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 16:19:53 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=worksmobile.com header.s=s20171120 header.b="O/9qWOpZ";
	dkim=pass header.d=skku.edu header.s=naverworks header.b=DniQjmux;
	spf=pass (imf22.hostedemail.com: domain of kyuwon.cho@skku.edu designates 125.209.209.79 as permitted sender) smtp.mailfrom=kyuwon.cho@skku.edu;
	dmarc=pass (policy=none) header.from=skku.edu
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796401195;
	b=z9m89iI3c9Gp3IRn2llkR0iZtEsk3BCCCERv2OmIDVWQJMclGuX2kIUaTJu3jTpXHc25LW
	3ARoxNOt3W36E1n60hyQkaalVRdeZ4Vu54QcWNiBMzs4RdBEy+DFgayUBJVTkVbt/kV8kS
	iOinUG4xwsF2QfcwGEmnpFc4mXoTyDE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796401195;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=IbQHwFmr5535OS28agbfVTNoJSNj25qZfvobtkOX/Eo=;
	b=FxMxt6SOutgXMUP2eU7kG84orRQ1+yTDkjCZDVdTxjheYuZj9oEOgA7EcCGtLcvroV5If2
	AoYmq5y1lR6W5t5MsufQWZpm3WDxJlMHi82ZNeBosjKK9L+wWDDvFg5uEMxD3DWHGqsiMu
	BgKKX+lJct9yPCS+RZtL02MtKd3idFY=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=worksmobile.com header.s=s20171120 header.b="O/9qWOpZ";
	dkim=pass header.d=skku.edu header.s=naverworks header.b=DniQjmux;
	spf=pass (imf22.hostedemail.com: domain of kyuwon.cho@skku.edu designates 125.209.209.79 as permitted sender) smtp.mailfrom=kyuwon.cho@skku.edu;
	dmarc=pass (policy=none) header.from=skku.edu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796401187;
	bh=rDabPJ1MVdg7e/D9kL2Y+sooe6gXBtK+dh5F0DAAyYA=;
	h=Date:From:To:Subject:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=O/9qWOpZmxJ8pefgKKcsXdLO3yoR0sWEXXo8eBdrP9bxE/XiqYGbsktzn6FVLx9qX
	 nGLloYf7KUT3EzbJzwIULzFOQRdSBRUy3kQx2xPgC3FzLV/VjypT5LzS4GMiybVXpE
	 YPzLOSROerxbwVCxfySeokIUYX6QRSzxz0Tme50WBZPGo/Vh8zThzs8xz1wW4B2aL1
	 tkyv9lvUk/j3pBi3gKOjUO/qhVaq8n4xFc5yrtJh0UNKClTYsy/ZMWYTOjQQioMQF8
	 cC2qyAmHgVr5BLR5d/nF4pZ6MGMV4qJAzAt1D2yYXaGxw3m9CURFQkwfOP1HdkuNn+
	 64oPuZvTUt29g==
Received: from kr1-hmac-real-1 ([10.174.201.129])
  by cvsmtppost106.wmail.worksmobile.com with ESMTP id pR-rGYtBShKnkvH1IMqeXg
  for <linux-mm@kvack.org>;
  Fri, 04 Dec 2026 16:19:47 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796401187; bh=rDabPJ1MVdg7e/D9kL2Y+sooe6gXBtK+dh5F0DAAyYA=;
	h=Date:From:To:Subject:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=DniQjmuxs8u2mFngNrmPREhzFOkygoN1yhZdDCTD7rgW0ZlKcXcH+kGz9GL0DrBHa
	 GjS/S9fVfYgQ35Y5/9lExrdhGH0IdQ4qivw5+casxcik0EdrtflPalELJL4Jxc5QYl
	 MUNHA0Ne0eB6Bi590no+y9bg3Guq6O8WLADYXucecAXgayr47mxoi6gv33nUb+zV0o
	 LysGuyat60SipBlvlb+HAffS20CuZCigQZdfNPHx7A4MBWKHylkt8W4cG82fqNTDcX
	 bKE2xltCty7sWhsFpqCh31EgKRmFJ2BGb3IU3n1xu8xDLnrWOwkf3rhTlT4PoR0/4D
	 7AjXZbP9BhTAg==
X-Session-ID: NZnd3k4TQgmiBNH7R4-ECQ
X-Works-Send-Opt: wlbXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjACYKxM/axKmKo2rFBwYjAg=
Date: Sat, 05 Dec 2026 01:19:47 +0900
X-Works-Smtp-Source: grnrKqMlFqJZ+HmXaAb/+6E=
Received: from [172.21.0.2] ([115.145.173.180])
  by cvnsmtp104.wmail.worksmobile.com with ESMTP id NZnd3k4TQgmiBNH7R4-ECQ
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Fri, 04 Dec 2026 16:19:47 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: SJ Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 Quanmin Yan <yanquanmin1@huawei.com>, Aveline Noir <jm5905938@gmail.com>,
 sashiko-bot@kernel.org, sashiko-reviews@lists.linux.dev,
 damon@lists.linux.dev, linux-mm@kvack.org
Subject:
 Re: [PATCH v2 1/4] mm/damon/paddr: prevent address wrap in pageout walks
In-Reply-To: <20261204144750.581395-1-sj@kernel.org>
References: <20261204144750.581395-1-sj@kernel.org>
Message-ID: <179640027309.1616249.12163670586345074790@skku.edu>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Stat-Signature: yurd95aeddz8h59ygzhs3tzxsyf7z9xm
X-Rspam-User:
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 904D5C0008
X-Rspamd-Server: rspam01
X-HE-Tag: 1796401193-961814
X-HE-Meta: U2FsdGVkX1/ogxgtMM/fs/YUqMV4KkM9eR6POCffPz1BtyeGk9+QG5rSu4z9uCZoyRfrqW70WARpPmZ+07AdPqdq0PPQQEYQN+BapTKOMWH0aeKdJyYxOg9KDiRWiucNs6SUWGjU6z3DnVq1bBhNEYjzzsISbv5Es7JzkBzqHwN//a4rtY7BML435BYKXvhA2yFssErF4TOJWI5eI/CshSI3zMlr1yNhdJd4TBveKMcfNuk5aO+xZc4x2RcfHSl82Z+bb4dQDrRrn/po6saFbgHeIUNhD7BA2Vo1Ga5/+oH133cU/7rfhaJIsUjO1Va84SGZ9kuHLDvjnkRsnQzcjHrYFZ/YOgdi2TtZZzgv0fEBpznmIvcMEXFKs7m8rXRDOYwgtVFC6VH0r+KplnbMT9uYwJEhup7u4qYQBxeZbJ00Sw0r8eJ7wPJKGs70/jfvvKkV14y6bFj+MQhAKcAtxHHdnOUarwQ40t9bWJoZh/oqzVIiWnqZe+pnxF6NNTo+ifJAWFgurpFg6n0+gw1gva+rRfWm8M5VqMwuGDOdGwqUXvaBUxVrL0yytTlictrl/9+nUHLxDCXehWhjRpLC+JOESGFscwJLCZSIAaIu4y2Vth0nEXTvbWFFCjDXu0sGIle3ombTkKt6VyRL80YENjUE/V0P1jgeZTzfpMd50Bf6qCW+ehvMx6rj+uLh2hpxf42vQij847pXIEQ3isp2aCxoGLNeRxbrv7g3pPJgZcomtRHe6f/FBA3MHRoNRoiEy/cusSbEf5YVmIBoLLrmGVoV8Sfzud/UHBAeCWv3haMmLtSjV6nGyP1QxwVrF+ImvzIEWhPmO+pRI75aHZRgmP1B1d/x6k3LycGK79hSPUt1iwNk82khQ5MH6m2mR+JBgWVn0ZOx1mMyY+pRvCIMvY0/5ir6IGMvDXB5TIQPmvnU+rZmh53JnLMWFhdbf+c7/uZf1FbRzRLfSgpgMIm
 L6Zq1OcN
 VSfZd8TQ4h/DDT1wfFPWK8K+VSC4kOKTV0H2vYWcOvn1Fv6VgnqU0SWqJ5TRAxr+h3rXVfHmZfWpPmTW96V01ZBcNljRyb3/w4cnxa3rwP/m0x9e6g0BYLGr8v2ijxTsem3H5i3ffLbdj3uYuxL2Nbr3UG1j6e9J1baltMageU8vG9EUBwHAYslUmv6+i749Pd4h3mUsOxNtvQcd7j4vPoxh2jRsFkxkf3BCo4XTnkF+T5KlOJBggU7rYh9zeVhqGbua7AfbGKCdcSROORabSqs0mMGywveYF7MvX/DZ/lJgULrqhzZ8mJM1v1JpAx5Vp/j6clWyQsHbbcNOBgvztvl0NiXFw0Ue80tRrtUxq4s6yf8SOWODDYQKLV4DZU696/QfQU/ByormNtX5aUhpJ5/W3l4FUgdglSbKo3f3TOnKZq5bvuXCj4HIp4xtOv5BAc9WmAUZQY/yU6y7zBDnLerioCM8znB1808j+1aRWGaU23b+BhTtdUXWWhIRKELfO8nay/z3AVX20eXxYiRokxVq//u6lmh2DtHLMo2Ht2PG5jFgFksE52torD2BsQisMf2CsOOc0QIiWZ8M6HJ4xs0PVjsT3WolGZumXxI3pctgwMLuuBp5Aus9seIa/1sSZWfEi
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi SJ,

> Please add a user impact description.  Also, walking the almost the
> entire physical address space is already bad.  But I think the worst
> scenario is that this could be even an infinite loop.  Am I correct?

Yes.  With addr_unit=65535, for example, the region units convert as
follows:

  281479271743488 * 65535 = 0xffffffffffff0000
  281479271743489 * 65535 = 0xffffffffffffffff

The cursor starts page-aligned and remains page-aligned because both
PAGE_SIZE and folio-size advances are page multiples.  It can never
reach the end in the final partial page.  The final-page advance wraps
to zero, so the same walk repeats indefinitely.  Other wrapping ends
cause one additional near-full walk and then stop.

This keeps kdamond busy, and a state=off write blocks in damon_stop().
I will restore your impact wording with the indefinite case included.

Here is a minimal root-only test.  It needs a kernel with DAMON sysfs,
paddr, pageout, and addr_unit support.

cd /sys/kernel/mm/damon/admin/kdamonds
echo 1 > nr_kdamonds
echo 1 > 0/contexts/nr_contexts
cd 0/contexts/0
echo paddr > operations
echo 65535 > addr_unit
echo 1 > targets/nr_targets
echo 1 > targets/0/regions/nr_regions
# one unit: [0xffffffffffff0000, 0xffffffffffffffff) in bytes
echo 281479271743488 > targets/0/regions/0/start
echo 281479271743489 > targets/0/regions/0/end
echo 1 > schemes/nr_schemes
echo pageout > schemes/0/action
echo 18446744073709551615 > schemes/0/access_pattern/sz/max
echo 4294967295 > schemes/0/access_pattern/nr_accesses/max
echo 4294967295 > schemes/0/access_pattern/age/max
echo on > ../../state
sleep 2
echo off > ../../state  # never returns

Without the fix, the last write never returns.  With the change I
describe below applied, it returns right away.

> In this case, calculatiing 'end' before the loop and reusing makes
> more sense.  Let's do that as a part of this patch.

Agreed.  I will calculate end once before each loop and reuse it for the
loop condition and the saturated advances.

Thanks,
Kyuwon

