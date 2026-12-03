Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 714F6606A32C
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 15:19:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hcJLe2oV
Received: by kanga.kvack.org (Postfix)
	id 48B796B05B1; Thu,  3 Dec 2026 10:19:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 43CBE6B05B3; Thu,  3 Dec 2026 10:19:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3797F6B05B4; Thu,  3 Dec 2026 10:19:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id C34466B05B1
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 10:19:55 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 5702940757
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 15:19:55 +0000 (UTC)
X-FDA: 85503031950.29.DFBFF8D
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf26.hostedemail.com (Postfix) with ESMTP id B47A7140007
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 15:19:53 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=hcJLe2oV;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf26.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796311193;
	b=3uEA5UZbEYwZi4noYBLqCQtb+KB206qBZyCraZZps/hv+xEpWRzn2lewmVHbWPJfbofGE6
	uTeMm1wozKAylcSPvw/8yl6HMv86Rgu+5Db0OXcAku7ZW0ngbbrzqzVpsGLQ0JMixglXzr
	ckDGN0IEa1zvHzk3xENVN8N1Dkur1Do=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796311193;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=aa3IGw18Y9hCzq9PKWLFg96ZuZcYLo+PZneSD3C28OQ=;
	b=nLrOhZwA7y3CsS6VqIJzPMsvaR0FCK8SOMETBt+uwxe9qpVenDghSlNCZg/EuIcejzS869
	SngU+vZM4miZvVWlMgYmD3/lrS7yzVegVA83zKuRMiqGEC7B6n+aSTXbX2i+0VNkUd+Vwh
	9DQ2/9WupMWjcsu1rrCLWgGtnwhDSf0=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=hcJLe2oV;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf26.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id DC5EC434BB;
	Thu,  3 Dec 2026 15:19:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D40B1F000C1;
	Thu,  3 Dec 2026 15:19:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796311192;
	bh=aa3IGw18Y9hCzq9PKWLFg96ZuZcYLo+PZneSD3C28OQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hcJLe2oVFM4Gtkfy+vQ/tweYbvWI09mInZc1FNXP/cAFIvb0urktCdluCeIBqRPNT
	 2zHXOo3BZ/TRP4R1sDnGrtooSf8yW9eu9c7Tqi+Rb54dq6ZONEM5PXVnwCFdSnUP0C
	 PslN8zohrZ/KyBbL077ZLzn2d74S3xR7R3GS/RzNWZXW0UxghtvAsJG3yfETI6pBCn
	 XHYa6rcyVky/H3WCgb3dNjSQ2ALhc1/U9LzJF6aWHWq5zZnjZB4vOpETaUoCrP9koo
	 xcC1zrBgrM6uPQivKHx6h+xctbXibFUZB6xVx0xcD6XzFltG71ojqlWZK2Stxn/Ige
	 i5zxluNnL7SNA==
Message-ID: <sashiko-outbox-248095@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/3] mm/damon/tests/core-kunit: drop
 apply_scheme()-internal filter tests
Reply-To: sashiko-reviews@lists.linux.dev
To: "SJ Park" <sj@kernel.org>, "Andrew Morton" <akpm@linux-foundation.org>
Cc: "Brendan Higgins" <brendan.higgins@linux.dev>, "David Gow" <davidgow@davidgow.net>, damon@lists.linux.dev, kunit-dev@googlegroups.com, linux-mm@kvack.org
In-Reply-To: <20261203150821.730276-2-sj@kernel.org>
References: <20261203150821.730276-1-sj@kernel.org>
 <20261203150821.730276-2-sj@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 15:19:51 +0000
X-Rspamd-Server: rspam07
X-Rspamd-Queue-Id: B47A7140007
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: 87ex7ik33bnsauz7979s9a1nfy3ipuwd
X-Rspam-User:
X-HE-Tag: 1796311193-24396
X-HE-Meta: U2FsdGVkX1+9PqYcrnlRB/4MCHvrXPw1nI32HQUJO/H9dT7l0WC7aTfgFqkKpCYB4Ava8p32PlMASB8OTmjom2Q5QSUeMZBwWVLNE2IgjfDruxt1IZuxkZlREcisw9035Vgq3FnTxvb1S1WFMEuBgEITu7QDLWcz/Wy2EJsx2gBwmA2h8VokOAwEGcxIyt56mNsyT4TGq6Z71hhha9gRf/bfDcRdFpSorqupmKa6ptVeJEOnr9YCs38NvsoawyChVmoornxEojklmOL8PqbC+lNddRDypB4/YJX+JXorwpl+bf0E42SI/qid0oP+tNKKNp8UkvqwBnAvSARk5wgythD9OKOnw+lFG7WnFgDFR5GNaLPLWULhgm0O7Fe0G4KZwmpoPE137NVlu9w7xHEQGVgjbAcuEF/XKtYnyTb2j9iM3WDD5VrEi+mUB6q3VLqHFoPy2GP90eTW33vJIAi5u8XaJsLx6lBU9flF6Zm3/0THRv98EaIP9AeJEk1zfUjP2I9iIKM7OoS8sEW6JtnjObVZLMfVwm9mJNQIwLIAGvSsoIkc9Q8mafdfE5EGTq0Z3kjNN6zFavZnZf+CzUBflkNjqUdLcQDOmR0399vAyKui0/YzWbGHyOhiPQc1XK9usI/2S1buVMPIq4Z9yXkXUfdmvHxCLlaKcbt7r/z7a9oE3YCqZuxj45tlgZtUlYmBcY8MJ0bjELSvNiHonj3BSqcRcMTFid8PirkBcCt2q3vgah0VMEWCRroGZiCWvL2OWSK5bHiprZLNT4HMnKtcT6je7ufbZ9O3q1zthR37JoJXebqVCPktby9IPqm4pqy+oz5NhxmSbmVcGyl2TGeHEYFHkWyIbciU2Tm7fy45FmMuJPY+rFRrjYXgICRT8QL4gNhVGUkanUgO7j/uCbcGcSDcDKG+WKn0LbHULh6IyzsMlv4Nj3Vc7Zi/l8MQoJS3tYUbY1B9Dvk6FFopw8w
 yeNw39NZ
 8HC7vby/Vo6Vy6cPgVrh81i/7wAgpGdMWBG7KIoDsCH27xBi2GnUnFgJ0otiVYw8cy/ETqH4EmWVeETPu1tEEEAGjDpztWonsIqVIsTezyggtpKjFBBC2QKclo1Nj4dnjxPmpqKQFalGbNR8wGnZxPw8eVIe9ukwUKie0sArn0vIrgk2ocadBUEUFHXHj50q1NRBKmsywQvVnBEX9N429IoRZmMGVER0JK5mEv3l5Cxote4638MpWzdzoYm4qUdAZ75rQ9pWEagMj8pllZgGWL7kH525nwnnxCF2au0qhH1yUihdk1wL3vmEeQe8vWNYSphLS3mGDMLYsOd5DU/6c4pAR7V6edDKntnWYwwDmO51i9FE2zISYZJPOvkwMU5xzGaFx9nZ6+NnwV6EzDo3tbKEyf6MKRHbf/HZvEaeCFbAQndRGLJit/gb5Si4tKs6mCMmWYrjsubwPBkDQtNdqR+4bYDaTljzEHN5bC7Q7MIRqPY/BZOO6BXFM1vtLdaLLh7Y1JqAVtKNFf6G2ciPz4b0b2+48Ox3hYvZa+tMq0SRizGidxwm1qscEzIsDNXQFWC27gtQlbsNJI9iStOaZiHmiSXGskUu89rxsgpR6NUBMuAlxrFVQGmOmXwqatmouqIFndR+MpJE18OMBFUZWAGOkegfGBWu3AlZYqpyR6vcJrZ9Ug46sa4Rgkm6oNFZX2/WzpJAMitDtHafWjL7/I9zsEwq21p02t2iu9adGoyW+Dz4ynDZoniiDEBdVfeyHsLgICUrIAqfZ5aWbFdoSivb9ud/rwkUjfMF6xBJjGR+Rc395BeNFPRIJ4PKcdE4RdP6i8G2GQI2grPUGdvmNhfjMjpApGZg9GNB0SnL5x2oCxkE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mm/damon: inaccurate changelog and lost damos_core_filter_out()
  test coverage
--

commit 883df66be28904c403ef8497729b0e102d93b4f3
Author: SJ Park <sj@kernel.org>

> mm/damon/tests/core-kunit: drop apply_scheme()-internal filter tests
>
> Two kunit tests that were introduced by commit 1c3352282063
> ("mm/damon/tests/core-kunit: test the size charged for a filter-trimmed
> region"), damos_test_apply_scheme_filter{ed_sz,_sz_unchanged}(), are
> arguably doing duplicated tests.  Those are testing core filter
> functionality in damos_apply_scheme(), only because the filters are
> applied in damos_apply_scheme().  But the core filter functionality is
> already tested by damos_test_filter_out().  Remove the duplicated tests.
>
> Signed-off-by: SJ Park <sj@kernel.org>

[Severity: Low]
Does removing these two tests drop all KUnit coverage for
damos_core_filter_out() rather than removing duplicates?

damos_test_filter_out() only calls damos_filter_match() on a single
DAMOS_FILTER_TYPE_ADDR filter and never invokes damos_core_filter_out().
Dropping these tests leaves core filter evaluation (allow/reject,
default reject, multi-filter trimming) and size accounting untested.

The changelog also omits that the follow-up commit "mm/damon/core: apply
damos core filter in __damos_valid_target()" moves
damos_core_filter_out() out of damos_apply_scheme(), which is why the
tests cannot stay as written.

Updating the changelog and migrating the tests to cover
damos_core_filter_out() or __damos_valid_target() would keep coverage.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203150821.7302=
76-1-sj@kernel.org?part=3D1

