Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4AEBA606A323
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 00:50:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N4HEe4r6
Received: by kanga.kvack.org (Postfix)
	id 6DA216B05B0; Sat, 28 Nov 2026 19:50:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 68B3A6B05B1; Sat, 28 Nov 2026 19:50:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5C8696B05B2; Sat, 28 Nov 2026 19:50:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 442D46B05B0
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 19:50:21 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id C0C671C413A
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 00:50:20 +0000 (UTC)
X-FDA: 85486325400.27.5B2BE99
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf22.hostedemail.com (Postfix) with ESMTP id 353F9C0005
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 00:50:19 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=N4HEe4r6;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf22.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795913419;
	b=q+AcUTA//NDgw2IlmCg7rsOYOAoSsACeosiUcv6mP0iHxY1ATVyW6HzTjTyuuwUzpeuSCo
	Ww4Rx15HqtOcCMdBBvCvCx1Q8+v/PhHWtzVRUgY36C+JrjOt2GVc1gNdmyHUQ942lhfPuU
	8V4sMSqebjnGdSjjqO+Rfmvd8c+/Dnw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795913419;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=EWo2iAq+rmwJ4YgnikTqSlGec7mgm5VoEBC5vAxRdH8=;
	b=SPw7Krh3gsiNx7/W7h8HdkikO4p4dLRS+ZQwMtdy6zsEe2DMNEbMyKJV2uUDuCtSajV+vg
	cWTM77rmgo6DeDomvo8QUfa//YfXoifl8VhKeVBkW5OL0QzFgsNnBVdu0z6I45yYz3CVPu
	oO+9+8SwRCBCBPZh76VsfW761o1ErBU=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=N4HEe4r6;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf22.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 56CEB42478;
	Sun, 29 Nov 2026 00:50:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E51161F00897;
	Sun, 29 Nov 2026 00:50:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795913418;
	bh=EWo2iAq+rmwJ4YgnikTqSlGec7mgm5VoEBC5vAxRdH8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=N4HEe4r6G7mCjQohI/P5Oq3NBrIkoRT0OAJBQU70hxec4cFMjvU9LiX8HblPt929Q
	 c4/89wtRT75Ytc+lGNkofKFV26SrLsD+Udbp0vpbIzq0QQeTnGyrbdbtgj2xW2OZDO
	 QUTW+8qFFj0IxpnUxhRj/gyNdL0B1bq1yUlumkO9OldJg60TONPuqtvizpE7sFahur
	 XXstIBB7x5wfeJlkNgmEx2TgUdIOIBjgzKWSPe4sykfh7tOAkontd9BBo2hqjcU1Am
	 ELxaXaUT/KVF5FpCg6o8GIoYbCg6XPY9rh7RpOlrHmQFbaz0JFif8IjsbWTiVVGQmL
	 RldbALLggzoxw==
From: SJ Park <sj@kernel.org>
To: Enze Li <enze.li@linux.dev>
Cc: SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Brendan Higgins <brendan.higgins@linux.dev>,
	David Gow <davidgow@davidgow.net>,
	damon@lists.linux.dev,
	kunit-dev@googlegroups.com,
	linux-kselftest@vger.kernel.org,
	linux-mm@kvack.org
Subject: Re: [RFC PATCH 2/2] mm/damon/Kconfig: clarify kunit scope of kunit configs
Date: Sat, 28 Nov 2026 16:50:09 -0800
Message-ID: <20261129005010.157174-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <dce12ca1-5582-4076-bccc-bd8a0bb9ea9c@linux.dev>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 353F9C0005
X-Stat-Signature: 7rwrxaqd5z98oztdhznubaz13jakn5t8
X-Rspam-User:
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam07
X-HE-Tag: 1795913419-262033
X-HE-Meta: U2FsdGVkX1/FeEfW5blor+1uSO9FcFnWukuW+6fILqX5yyItamzTxiXfm0hgK2UbNefbUoFT3r3I0X+/kvYdu3mQF9i8jL9ELDVW5ywVlnI2qzj6kMZtqPSa4z4iCa5KVh2syl/sgwLGip14IRaFeAwD87l4IBF+Gdv92UqaDakr28lMDoUu1lbZ3fLfkjWIjkbyfL8GaofDdXS2nJKNLulPMgTqrejrbR7zs2v2HsoKzv+N1trrQ3lDXDtOUx9g0EQt88E6eVLyO+3mKVAKk9fgDjHYo7rBcfTDmGhvKyusVL5OIi4MOU1hj9tB8WZ5RQNED/bdR8fvocV5jZRfEKdjdvBUxoUj9jjI1okDbDAH2FH4rstwKSNGI6nCcnFITYl0ZXIepDNee2wb/ST3teQFZHrJsYwTXQiqaRukd649NKyQ4lQqec/YzYzX3q6aPEAz463bDSvUvd9M/IZwjnkhzjbCRpXQeacaH1HBu6jz0LyMno7hxQkn0A4fEb+jGf6+vwGNyvj+clMaMuQ+TmVy/Cs5FYn+kzfxmY8K6MKma49oxE2DvH7yBBVkvIRC/WRWZOSannU30jR6CdbOLi/T85pVipPQS2Gd9+vmMgZDevehVx3fXg7cRoft8VZfXAckZ6nbh4waJPWTOPk//9FNe5GjOTGrwQ2YfYVK638iIzh41eTQivPHdTEkabHgHxAHN5QWOx1jE9iPfAg5nrQFAIRK7D++a88s+0/wlf2qU1xcNKlNFWUat/vEMz6i5q1MuEr7KELBgrsh0ziRxLVIgaHVUg0AaVt1FcliNFKsx8tfP66GNWK7FnrG8CZVxHzHH1qwRqUefXCt7dlo8AVdGz2nf160tDy3r8rneRqaWQBYLqsBKDjXPbfjy0LsozkMGyCgD57D7y03SjWeMBBE90l7crY/RL1bc2ppQ3td7VISLBSq9smbDxsZBHxF4KQeaI9DHvezkNnGjPq
 p/sHQ2Qe
 SaqFnYsdWtQmgjsTdUQB+se0G0IS1T7UxzWHDlDY2yIZPfcMV/rB779cuzHzeUSKp94TrMnC7h1liQ1XUPysxJ/HILfi3XsACwA6U+HLJ4BUDUhZUkbYyKY0cftS4gpgYrS57D7ebDi4zU2yn4Fvq/VBGOyBwVbSe0TY23qFdfCcBhhcXcTPLoR/tOPg7snTC5GC+fyyNgoTJITOLM4PwCEq7S+aRzrqTgoeeD3Vj6eBa3oG/CCF9mH2PvrDWzEZ5Cs6YHGHk1G33MbQOnsGibxEayDUSZBnXhwaNlmsor/JTZHxFz5e4EQbq7Pf/Ix2hIlM6M8YuAFzgpBshQfH4zYHlAvJ6wBsWo0bmnsQ0cl5CKaxz2mxz1IEisHlyGe5bO32DHoBXDwKNyyY92fkrkWed2Dne26RupbrAs5PF6pFL6fYgIihakvhvqA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 29 Nov 2026 08:37:32 +0800 Enze Li <enze.li@linux.dev> wrote:

> Hi SJ,
> 
> On 2026/11/29 07:01, SJ Park wrote:
> >  config DAMON_KUNIT_TEST
> > -	bool "Test for damon" if !KUNIT_ALL_TESTS
> > +	bool "Kunit tests for DAMON core" if !KUNIT_ALL_TESTS
>             ^^^^^^^^
> 
> Just one nit, "Kunit" should be "KUnit" -- the other three prompts in
> the same patch use "KUnit".

Thank you for finding this.  I will fix in the next spin.

> 
> Other than that, LGTM.
> 
> Reviewed-by: Enze Li <lienze@kylinos.cn>

Thank you so much for reviews!


Thanks,
SJ

[...]

