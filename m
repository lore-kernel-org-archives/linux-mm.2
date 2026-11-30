Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 47DA8606A320
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 15:58:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ISWCzt9V
Received: by kanga.kvack.org (Postfix)
	id 6D92F6B05B6; Mon, 30 Nov 2026 10:58:01 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6AFC26B05B7; Mon, 30 Nov 2026 10:58:01 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5EC6C6B05B8; Mon, 30 Nov 2026 10:58:01 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 3E3806B05B6
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 10:58:01 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 58CD64088B
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 15:58:00 +0000 (UTC)
X-FDA: 85492241520.29.6792D11
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf31.hostedemail.com (Postfix) with ESMTP id A75752000C
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 15:57:58 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ISWCzt9V;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf31.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796054278;
	b=gU3alH1aS67YLUKxLDx6Z7TLdJ22FUSKJrRtNlYhHWD+ApxWFc1OYrYGsXmrEFgVTAqga3
	DZ7UocCvQlETbqSh41ZdwktK1zyqQcPlI8Zh6Y4bs7G/bF2j5ewPRY7HxUTjNEqlhkwN/R
	tKFxnQoFAjpsOB/8zMlA6J3kSKt5CnA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796054278;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=zkgSQ+rEGfq+P3t3IP/Z/D3ZPC6UMqJEFf5ibCqEbLA=;
	b=mLOE1aD7FWKBD2TbRZgX9a7ReEo8S06h0GzdjetFnD973CEKmwl1GRzXwrUZ9C8Nbdaufy
	USKBEEPVEHeczq9MTt0VgpCsklFPtMM9CBZ3yftiSUbBOP2zop6rHCOtpKqczCTiq8BEG1
	NkSE9FeJVZNAq+MSbwMUDkwFKJnx8uE=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ISWCzt9V;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf31.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 242D5621E5;
	Mon, 30 Nov 2026 15:57:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 87C091F02EF2;
	Mon, 30 Nov 2026 15:57:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796054277;
	bh=zkgSQ+rEGfq+P3t3IP/Z/D3ZPC6UMqJEFf5ibCqEbLA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ISWCzt9Vz0xhXJUUqfEjHv5AeOL3rieyAztLa+O3Hxat1Nnlv2gYC0gb89lxRdhL7
	 ooi3hdejrGbyV315WCDCFN27mXx36/N3KgfeLazeIaaXyM65kbYalclqBBVOoHeGDk
	 KXWYYfG6pL20m4XisRVWqO3ImIRig6Bfnv9xWsJE/TMT29z/LpJmug6OiGe2sSjHCA
	 ukiktd2XPeXCE6foI8JCeHky4zYUGwwWWQaZhUF6k8GAvkCkHuqqK5xuE8fHzl6Z+B
	 BtqR+jqb/clVq+ozAWWNWdz7zL7EckcPTVhBACyoE0UX5n5zFujOBIgZ5eHDGDP0fv
	 agYJMHYtaDsog==
From: SJ Park <sj@kernel.org>
To: sashiko-bot@kernel.org
Cc: SJ Park <sj@kernel.org>,
	"Andrew Morton" <akpm@linux-foundation.org>,
	"Brendan Higgins" <brendan.higgins@linux.dev>,
	"David Gow" <davidgow@davidgow.net>,
	damon@lists.linux.dev,
	kunit-dev@googlegroups.com,
	linux-mm@kvack.org
Subject: Re: [RFC PATCH 1/3] Revert "mm/damon/tests/core-kunit: test the size charged for a filter-trimmed region"
Date: Mon, 30 Nov 2026 07:57:48 -0800
Message-ID: <20261130155750.108630-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-241501@kernel.org>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: A75752000C
X-Stat-Signature: 9o3dqbb5qh41tq8rx7s3nftddt1o8ugh
X-Rspam-User:
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam07
X-HE-Tag: 1796054278-925295
X-HE-Meta: U2FsdGVkX18EotXjx5MxV8euSFnJTHkZqgWyc9v0bbDYrXQfAHChyC2sbnOmFkdsgW7RGiLSp9B1OyMRhyv8XM+/c5zRpxugqOcTEySDxCrb1vdVM4IiIw20BTLn1z9JhkbdiQgk/GsqJKeoSNLL+ARbtvZz6uwdFDcEIqIge2aJbEFEfTmvreOPC6keMtGdPBAoZchjg/3FKZVGPMi6MPqkmcRLY8oVMnNTbFH7n1NSgX8JIQIcidtYzWHk0rdooDwI9PpQVHOfEOhWTTqPi2i3XP+55RewyOnfbBcr/bVYqxsZNpzTfj8MMOQ889ImSdqHpmRPJDJ9q44KmUu0iFiRvn+ydZnB0CLivCDhqhBn7jD0RhLTRqxa+iY0zdwIhhMGFt59IiEDgqdWRmv+6abJeu09hIJKd/ZCx4VjV+oOhjSbMsMEGhFxcUrtJ8BKeO28qqc8YLDwhotq2SBu6oESyH4eoFuVVgcrsAzWyjP/VO+kOBzIUnVuIaJAwoLfH7/N4PY4W7DMOYM4ZNHHwUy2NgFaH0NRGqtKRRxm4QUXdj9BmVPL6zLomZhuTofvqKmQT0e/I7RoSUwRioTHC8vrlL6TUKQ2DnIXTgG3FID96LZYl7+vVF6agqRsTIbqbw6zQeHicA04xYTftQFtAwN7cxCjCg8IfeQf3KfsGCJHmR4K7ViS8N6b5CY5IcQ5yAWFtrgmqsJ0SV2FLjJg80xtNIx1h1k6EB9D1JvBVSCee62xwAfXtJ+61Muw+Pwk/sK/FqQ6QKexQ9NnfwsjPD4ZPml1upYf39k6IelaEOwk+YJvRul9Oo/qPSXI1j5WB7l+nzsa0hQgR27UTkhMhhcXkib8y5LzOEF9Mi5PQ34j1/tcvGy152Os6AFcv8LeQz9U/l+h+zhZYJ+RFoLjsrq8RZKsGhtNVVIBM8y452mw5gh+5+LJz3V6gFTGhhsnC/heLiaWf4MgFl7wBp0
 1KFyS0vr
 WTHSBq6pi/ntMwNnN5cWwe9c1s2NklOLyCYFk50xwMZ7nCy/iyyq9cg5UZsCriPhkvGg3WN0lCBZ3T1uc9OD63UQuaRFCHBCdJcaraVfS6GYuJamulSAaK75XqeQrFMRmogSH0DgZeO4dFpJUXPPjBX0Z0PYVtPEaRXFUB8z2M5PDjVdCZZ0ZhPOGVyRwRRnezer1jNRPxE3w+6U+Pm/YoTWDJdXqbGq+CyqX94Sor5tcV42Dm11lns1XakeDE1DX3+CuJ8entA1XFmgVFRUUpQmaRw0KXul+CntyFfebQpP9ubKJmUjQiQJhR9u6tcrY2rTLUzT+j4Dr1zNqlSdto3zGgGac8PIT5KcNzkdXmVC/NL57EOIPEGOATVTVPhToqN7fOd0ZGXUdylHiUcMdf5kCy5f91A0/TMSNmN1M0LP/qgDU/AmlM1xAPSgQL9eFP75NJw66mfMreHfEIPTiH/eWhzcH5jhuLhU94dePaP53LW3o52EMT+2cbeA1pS2lbZhRWAwO3bq+foPHi9oCwV1m64DLtGN6T5SMI3xKvbSOOIE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 30 Nov 2026 15:32:49 +0000 sashiko-bot@kernel.org wrote:

> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] mm/damon: revert removes quota KUnit test
>   damos_test_apply_scheme_quota_sz()
> --
> 
> commit 4862262ff70f1be1e1a5ee23327f2295ebc0c57d
> Author: SJ Park <sj@kernel.org>
> 
> Revert "mm/damon/tests/core-kunit: test the size charged for a filter-trimmed region"
> 
> This commit reverts 1c3352282063 ("mm/damon/tests/core-kunit: test the size
> charged for a filter-trimmed region"), removing its KUnit test cases from
> mm/damon/tests/core-kunit.h.
> 
> > diff --git a/mm/damon/tests/core-kunit.h b/mm/damon/tests/core-kunit.h
> > index 73c3bd6a96125..5244ac0ffc285 100644
> > --- a/mm/damon/tests/core-kunit.h
> > +++ b/mm/damon/tests/core-kunit.h
> 
> [ ... ]
> 
> > @@ -2780,9 +2467,6 @@ static struct kunit_case damon_test_cases[] = {
> >  	KUNIT_CASE(damos_test_age_ms_filter_is_core),
> >  	KUNIT_CASE(damos_test_age_ms_filter_interval_changes),
> >  	KUNIT_CASE(damos_test_filter_out),
> > -	KUNIT_CASE(damos_test_apply_scheme_filtered_sz),
> > -	KUNIT_CASE(damos_test_apply_scheme_filter_sz_unchanged),
> > -	KUNIT_CASE(damos_test_apply_scheme_quota_sz),
> 
> [Severity: Low]
> Does reverting 1c3352282063 ("mm/damon/tests/core-kunit: test the size
> charged for a filter-trimmed region") in full also drop
> damos_test_apply_scheme_quota_sz(), which does not test core filters?

Makes sense.  I will drop only the first two tests.

> 
> The commit message says 1c3352282063 ("mm/damon/tests/core-kunit: test
> the size charged for a filter-trimmed region") added two tests that
> duplicate damos_test_filter_out(), but it added three.  The third test,
> damos_test_apply_scheme_quota_sz(), uses no filters and instead tests
> damos_apply_scheme() when c->ops.apply_scheme is NULL, when quota.esz
> splits a region, and when the remaining quota is smaller than a region,
> none of which damos_test_filter_out() covers.
> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261130152242.90137-1-sj@kernel.org?part=1
> 


Thanks,
SJ

