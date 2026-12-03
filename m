Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C3CB3606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 15:36:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z0gx9YlR
Received: by kanga.kvack.org (Postfix)
	id E9CB96B05B5; Thu,  3 Dec 2026 10:36:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E4D536B05BA; Thu,  3 Dec 2026 10:36:22 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D3BB76B05BD; Thu,  3 Dec 2026 10:36:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id AF8E46B05B5
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 10:36:22 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id D3986C0125
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 15:36:21 +0000 (UTC)
X-FDA: 85503073362.16.125C956
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf07.hostedemail.com (Postfix) with ESMTP id 1639940006
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 15:36:19 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Z0gx9YlR;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf07.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796312180;
	b=FavY5JOGG0/ScXKw77vbaA5XV63gZYhfxCVNtzC+1CP42bA5egtyjshKmKl/diU7tTihST
	V11UM2eXWy8N3QL54UV1f/TBLdEBzTJNTNLhmmeqajRdZrDhfOg9uyeHiBFAQ8+q9utFE1
	WJ1ImuQkVvgUcePgTDWdmnwBmCsY1fg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796312180;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=HzFBzZl0tFmyA4MshuoWzkeSDeisJFVAiYV6vzJJXsc=;
	b=4aEwDCPLzjnl0fujTFmdJcOPBrunkWQvxTs7iR2MtmA5uuzG8zijvCHw65NWwzp08EAn/x
	mZZPIhcPJa/ZDw9LMaOKS4w6Cf/AswhRJQSDuR5Y0MOBEAXHTOaWquVsmDx97N+N9DNKrG
	ZZDOq4YdQaZRlJMapYfOSmERnEuxsVE=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Z0gx9YlR;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf07.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 45687413A0;
	Thu,  3 Dec 2026 15:36:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D8E351F000C1;
	Thu,  3 Dec 2026 15:36:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796312179;
	bh=HzFBzZl0tFmyA4MshuoWzkeSDeisJFVAiYV6vzJJXsc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Z0gx9YlRsPmA9Pp19akxiJw5E66LLiSNZbBt8BP6WMroglygx/hBBBpJZVti0eAz3
	 g4wRvOgCeRD2dnbuwGhXbaInauUrFYUGbBSupeLRaJasX+trM2nAces97pcT3AawZf
	 tY85JX2rY8LNfgZe5jdRQ+P2VB9+7Iy0kn6uA8MFmHUSrmddfKAZuSwzzHbYuk9BOT
	 csbYfjpuelcyS+KYHYUhGvM5lcv4CDhj+TJs0xzCj87dPAsdqe4sle5Dhr5+8VVzFL
	 ZjqSxtyqqWIce9pxa+U8e5TH+9sZhjnLV9Xr5nZ/0qUYsvveGzdYizmTSGqzo+yeS9
	 6CGbBVYYyveUQ==
From: SJ Park <sj@kernel.org>
To: sashiko-bot@kernel.org
Cc: SJ Park <sj@kernel.org>,
	"Andrew Morton" <akpm@linux-foundation.org>,
	"Brendan Higgins" <brendan.higgins@linux.dev>,
	"David Gow" <davidgow@davidgow.net>,
	damon@lists.linux.dev,
	kunit-dev@googlegroups.com,
	linux-mm@kvack.org
Subject: Re: [PATCH v2 1/3] mm/damon/tests/core-kunit: drop apply_scheme()-internal filter tests
Date: Thu,  3 Dec 2026 07:36:10 -0800
Message-ID: <20261203153612.733455-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-248095@kernel.org>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam05
X-Rspam-User:
X-Rspamd-Queue-Id: 1639940006
X-Stat-Signature: a9x11nsamo1ocjsw31j4tdznb1zsgkud
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796312179-725691
X-HE-Meta: U2FsdGVkX1/rqkiXGosjKDyAwEoyPCvoee5PqfsHTGzF8K2KED5R8c+9qweJNPtbKA7VIgXS2prjrCY6a7lC7dCeVNUoNT5akVhFWucptJ9P/8TVwl++T5qSU0hOLmXv39AhX/yhfN1SWi4r+iZPtDTqaVyeDqOuoLQxZC2L6jSeYCf2ZWIIRyed2Z/3TVHsgw3eflRzQUYxIM2tX4MCHxFh6HCmODOcDAbc80w4etrzbIlaIiDnLT8gk3bYG5rhX3trIGMEc/4+kGFPuj7JGLyMdo4xcNt2e3VZi5Pfi+BPx6BehAfTCM5ueX+b0M7hzvlYe2ifWnJZY/4vkdlIP1ysRjOIEn2cbsM/qMYKu+JbMycq3I20HJr5QLJqg5qC0FuXWxqmeu/6jiPKUy4Ydtf6CsJOx87ejPMBQj/g04kyWW1UnJSgpnV3oxilcE7QWkLoRSbRncV7hoSyoX1X29iuF3V8nFcrPnZw9zInixWodkd+BOSk8xSGtsprb5D0k8rtUY+cMbplYEfLmjCEeg4vCdczHtB3/htQcYiWNtFUfqQmeftidKsXxP/pJbozPmPbGmLXobO+nLvQ9XoxSIvlz372KxXuvwQrqW94j55kV8dHxHpvIDbYpl6NBeooTTnAKPPBRD+AbsrK/yI0WJcc76ZbAqviXpnFdEjE/BHlnBhxWRYXucPx5jKzd+hzjtN5KvIiAc1JFz3Eoe3Rb78wdOkwrNJj55y43XHsb36sgnefNfeQYE4cdmvK082nW8iu/GGymj6VMb3CxSsbhVkrFld7VNOCmuxflQqj3KX8TQbw2MlhkZHMJ/V79x+kvNNH7czXdDSeiehR4oQNW0hWcCId9h6srQFNZK3F2AKwbJW1SoEt+l5vE3BSCF2wOq3SwUkuIOgQL1/f+SkLJPgCvWtzabogO/nvBmSSzlBJLq1qC3Ghnn3xcQnm2GOC7a/5NbveIlhN7+TLpjc
 aEY0ly9o
 wXrsQkvxm685chs0TDIXUrWrOE5dTGAAEk0SZm8h0my1OO+OqLHkw1yxm7YGWflugqQt8xBBio0alD3F9u3N1TfxJmENQHaRZnmjruvd1FX/XUPZ4D8Vfls9FuWk7H3C8B1m2AA5X1ywVa3Q7XpxiU9a3I/Ol4Udr+pwUMBHMKelLrehODeWHbNGZX/FnzIOVQgKPspKXALFC1cfLujgDHB0ygN0Vb13a2vq/fCR6IwrS6Lr01Sb+e6wmHLFJ/qPm+l2NYI6f1lkOmgHbjn/REtFKi8CpMXBQj81sTeRMmUdI5hK/RlRkvWu1f79EJSC0MqhJIhEbn2GVCG3l3bAeoEbXlel6lNqeuYDvInNQCzax5TIEK1VJMkB3GZZL8mPXInDsP3uybwfvgyGNjKGutSrHR5jKxCvtM2+5GgAp99QtdeiSSiDeSi5gG4zr6BlZWe2LR3x+L6MGOnJVh5KzJD/TkZwhzH0arjvqpLUJ4+sQE3+PJ6U5nfuejirx5AS/Ne48ggaGeDDUQSxpFidYK2halHHs/eTVuSdafbU9GYcU0Swimwi9E1oQWYPSuIzi7/kfBIGX9+Y/rQjmcbew/4LWaBBckC7Xgg+U
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 03 Dec 2026 15:19:51 +0000 sashiko-bot@kernel.org wrote:

> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] mm/damon: inaccurate changelog and lost damos_core_filter_out()
>   test coverage
> --
> 
> commit 883df66be28904c403ef8497729b0e102d93b4f3
> Author: SJ Park <sj@kernel.org>
> 
> > mm/damon/tests/core-kunit: drop apply_scheme()-internal filter tests
> >
> > Two kunit tests that were introduced by commit 1c3352282063
> > ("mm/damon/tests/core-kunit: test the size charged for a filter-trimmed
> > region"), damos_test_apply_scheme_filter{ed_sz,_sz_unchanged}(), are
> > arguably doing duplicated tests.  Those are testing core filter
> > functionality in damos_apply_scheme(), only because the filters are
> > applied in damos_apply_scheme().  But the core filter functionality is
> > already tested by damos_test_filter_out().  Remove the duplicated tests.
> >
> > Signed-off-by: SJ Park <sj@kernel.org>
> 
> [Severity: Low]
> Does removing these two tests drop all KUnit coverage for
> damos_core_filter_out() rather than removing duplicates?
> 
> damos_test_filter_out() only calls damos_filter_match() on a single
> DAMOS_FILTER_TYPE_ADDR filter and never invokes damos_core_filter_out().
> Dropping these tests leaves core filter evaluation (allow/reject,
> default reject, multi-filter trimming) and size accounting untested.
> 
> The changelog also omits that the follow-up commit "mm/damon/core: apply
> damos core filter in __damos_valid_target()" moves
> damos_core_filter_out() out of damos_apply_scheme(), which is why the
> tests cannot stay as written.
> 
> Updating the changelog and migrating the tests to cover
> damos_core_filter_out() or __damos_valid_target() would keep coverage.

We could add more test cases to damos_test_filter_out() as a followup.  The
coverletter is explaining why the tests need to be dropped.

So, no blocker in my opinion.

> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261203150821.730276-1-sj@kernel.org?part=1
> 


Thanks,
SJ

