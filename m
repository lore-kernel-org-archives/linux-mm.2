Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7FACD606A327
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 12:42:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=sD4yP9P8
Received: by kanga.kvack.org (Postfix)
	id 1FE1C6B06FE; Fri, 11 Dec 2026 07:42:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1AF356B06FF; Fri, 11 Dec 2026 07:42:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 09DEE6B0700; Fri, 11 Dec 2026 07:42:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id D271C6B06FE
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:42:17 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 53D14120A09
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 12:42:17 +0000 (UTC)
X-FDA: 85531665114.18.6FCD766
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf05.hostedemail.com (Postfix) with ESMTP id 50FC5100008
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 12:42:15 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=sD4yP9P8;
	spf=pass (imf05.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796992935;
	b=Rtg0sgLgMihUkXOVNGPLt/v6TcoxorIF+EMvizzzJcE7JU9huADpNdsfTdJCpbxtoa0W+R
	CCcqKLJ2dnAx4obnusqY2X+gRtZj/nL7QlRyiGWZqcuNh8JhkOXih1ameS59snt6RvkNqv
	iRWVWMtsZ3P8idQDJK31kv5V8Ddkpt8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796992935;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=HLnFDN7zMWJ0gx4vBIBB9Vd+nFDJ7YuVmxCxtUiV+Lw=;
	b=javan+oiFUcPvccnmCswg8Ki2tUTZBwrK4MslKRP+q33MtW5AiJXiqFL46jcOx4cQAVT8M
	E3I0PgJLVejJObFzLgFIuSq8l7AbZjAajbfpvViWPnDkkl6ORkS8JRYt3HOpDFUx6wzO8x
	o6sEDK0dwM0Fb5uVDM2GYqSas9FP3BY=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=sD4yP9P8;
	spf=pass (imf05.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 68ACC1476;
	Fri, 11 Dec 2026 04:42:11 -0800 (PST)
Received: from e129823.arm.com (e129823.arm.com [10.2.213.3])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 54E313F632;
	Fri, 11 Dec 2026 04:42:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796992934; bh=vMxwiAkqFUpSA8pK/Md9k7xtGQq5ZviGTJ4eGCdKUD0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=sD4yP9P8yc6Obeib48YjOoLjh+PWJIOTHl8UZedXhiDSsNVX+1eqwBD2MrJwxU9Ei
	 w9CvgfFADyHFfAdkOmnJzyXRv2ZLHbLYZVFdlQCqWANkL7s20qH7HAYxgpmNgw5NwI
	 ojEj7X2anT9B99mBZtXSmYXgXF08k36p+7DCK/Gs=
Date: Fri, 11 Dec 2026 12:42:08 +0000
From: Yeoreum Yun <yeoreum.yun@arm.com>
To: sashiko-reviews@lists.linux.dev
Cc: Yeoreum Yun <yeoreum.yun@arm.com>, Jason Gunthorpe <jgg@ziepe.ca>,
	John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>,
	linux-mm@kvack.org, Jan Kara <jack@suse.cz>,
	Josef Bacik <josef@toxicpanda.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>, Jann Horn <jannh@google.com>,
	Pedro Falcato <pfalcato@suse.de>,
	David Hildenbrand <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Harrison Crosse <harrison@crosse.dev>
Subject: Re: [PATCH v2 4/4] selftests/mm: add a test for populating a page
 that cannot be read
Message-ID: <axvvoD4uk4v2fif-@e129823.arm.com>
References: <20261210-infinite_mm_populate-v2-0-e895230d07d5@arm.com>
 <20261210-infinite_mm_populate-v2-4-e895230d07d5@arm.com>
 <sashiko-outbox-262963@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-262963@kernel.org>
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 50FC5100008
X-Stat-Signature: g6f4mjgipc4uniskxhk3aqdm139g1pqe
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796992935-182804
X-HE-Meta: U2FsdGVkX1+X5brkUybjj8/huA8TrqEKXUARStVtCFhR6B9WIP2927YrzkxVC/rQ/V5cReSmvhRRqdIUNMdJdB8uRDFJpJ/UumVoDzHKfPj6tHBNdaK0XXKfx+ZsFEYRVsFcsX/cZiaggIFY1wzYNlxe08Iy+UffmvBa2jna7xvjjA+MC7slgkgtoywjkLwzkrxN8OccRQtaH8LeAFC8NzoHaS7+n5Li0+vrSRBZyZqS8vWGbwXhHUpUKcC0bWbODSvxXFVScguSVDzqTsVT0dwdliTZXIERmcBH/kyawBHSv73H6wRwJEYBjTIlZwfd/YjnKCsLIMwXjLtl9sDdfmk5Tuox4dlAHxwhX2b2eby3obRifFl5cFF6jlM49L6TpS6HVmX/iznaOxCi8wqlgA3QtUqIdD1Zc8tcXYODxIuWCoi5Y7LQ4KHwvEUzHda7evkEknNrbUqdRaczigzGacHZqUVOamjGMUSgg35rpxfp8IGbxVb/zoxIY/FZBrgRfYejJweNEzNa6hgYsTrnSl/8WJ7frSDiWvhEl5P9dvs+qxXobn1cdvLL/PoaH41ZHJlAIc+w7rIvTlYB32wM3onyVYbTyQCRToWoZQcP9k5QzTls+xn4Gh3BClLMjIIHEJsxgQtkNUsW6d4pmOZtPDlm0No0vHTZdyqw9k411cIo08etQ7CRsb2UjsBlih3GFalTYAChb9ysACghmoZS6zT83TnmJjez7by6dFdLu9ywFBwVnyj4s/I7Cue3D8nJNueAOr/SN0uztSgTBKiedHjabwuQeNcIE81LR5n/pTh00JYrmkz+ZEg4Ld7Tkg74+KUHQOhFdgkSpQJlV9qn7FzUBhoRpyyhYA5rzz7jR25GWZV8Au7Qbl1pJ5OBlKfsXQVjtVcJ//Wikr3N0jifpZzjr0AUgu5kA4KWt7V0BPd1t3+IGMQEtz5yIT07OpsaNSBbhJzeOxDbJRRYDgB
 kgMYtSKT
 jgPewPdkScvrd5mWNau0EUVfaTFxlspj78gjfOh2gIsvGI0iRftg2Gy/7/dZitJrDntmXwy9wjqQhyHyCIGvJGPE7ezGo8+v8qEdxZQUWvSeYXibqdsoqCGlY0Kf4yQzMaByP1+1/C8WlPP5YvYOZx+RdVAtdmpVhJBNQQYN9y9sG0ozBiJTqPF/DlPnHrAIRQxK0gIYymPC1nhm3HipnBcx3RvAQ5RyL0taFkiiNvknWKR/4NAqtMa8Ks+crxPmdPrZxApyt5wBXZ2iJDlWdcrs1X2TsztT7Izgm2Z2vC7Upax9vLw6bY7Vq16I5mu9HpoAaLwObJ3Dq40hfQqalSNRLi4rcrEkcZvyYDZ2mTWDd08wIjZ4cqsKPOB1EZcKh4TCW3lby5DyVLBoq5+PEISAF0DpTMK0n/SVSzF/MnhwjzyW5SG1YfjDGN2kELYpBzVe8HbX8YTJ7h3YcpL7UxCDvPDSkwS+ogLp4uloWIe48Wx/KsaEM86FX4wrZ88fq59e/+/CpwMB+0ZwFC1z7yxoUCrOexd0DurtVvhs1e4wnTH1Stj4w7uvFQRazUKVyULm2BjThGBAxSiiHf4Evflkr+BrEcTGb3mXCBAJl1Mp70W6972ZdmWyW6nUsLsf4ZNtScIIDcMqO4LXfCKF71YeEZg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026 at 09:09:41AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Low] selftests/mm: commit message misattributes retry fix to previous
>   patch
> - [Low] selftests/mm: check() reports EXIT_SETUP as test failure instead
>   of error
> --
> 
> commit 15299762538ab553714fa5ba54d577794ee25c4d
> Author: Harrison Crosse <harrison@crosse.dev>
> 
> selftests/mm: add a test for populating a page that cannot be read
> 
> This commit adds the populate_eio mm selftest, which runs a minimal
> in-process /dev/fuse server whose file fails reads of one page with -EIO
> and checks that MADV_POPULATE_READ, mmap(MAP_POPULATE), and mlock()
> terminate with the expected results rather than hanging.
> 
> > Without the previous patch, the mmap(MAP_POPULATE) and mlock() checks
> > fail this way.
> 
> [Severity: Low]
> Should this reference commit "mm: gup: handle fault retries in
> __mm_populate()" instead of "the previous patch"?  The immediately
> preceding patch in the series is commit "mm: gup: make mmap_lock
> acquisition in __mm_populate() killable", without which the retry fix is
> already present and both checks still pass.

Okay. I'll reparse commit message.
> 
> > diff --git a/tools/testing/selftests/mm/populate_eio.c b/tools/testing/selftests/mm/populate_eio.c
> > new file mode 100644
> > index 0000000000000..1099bd7eda9dd
> > --- /dev/null
> > +++ b/tools/testing/selftests/mm/populate_eio.c
> 
> [ ... ]
> 
> > +static void check(const char *name, enum call call, int mnt_fd, int expected)
> > +{
> > +	int sig = 0, ret;
> > +
> > +	if (!server) {
> > +		ksft_test_result_fail("%s: not run, the FUSE server was killed\n", name);
> > +		return;
> > +	}
> > +	ret = run_call(call, mnt_fd, &sig);
> > +	if (ret == RUN_TIMEOUT)
> > +		ksft_print_msg("%s: no return within %d s\n", name, TIMEOUT_S);
> > +	else if (ret == RUN_SIGNALED)
> > +		ksft_print_msg("%s: killed by %s\n", name, strsignal(sig));
> > +	else if (ret == EXIT_SETUP)
> > +		ksft_print_msg("%s: openat() or mmap() failed\n", name);
> > +	else if (ret >= 0 && ret != expected)
> > +		ksft_print_msg("%s: %s\n", name, ret ? strerror(ret) : "the call succeeded");
> > +	ksft_test_result(ret == expected, "%s\n", name);
> > +}
> 
> [Severity: Low]
> Should EXIT_SETUP report an error with ksft_test_result_error() and return
> early instead of falling through to ksft_test_result()?
> 
> do_call() exits with EXIT_SETUP when pre-test setup fails (openat(),
> non-MAP_POPULATE mmap(), or die_with_parent()), so falling through to
> ksft_test_result() reports an environment or setup failure as a failure of
> the behavior under test.  Note also that die_with_parent() exits with
> EXIT_SETUP, not just openat() or mmap().

Fair enough just change with ksft_test_result_error().
> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261210-infinite_mm_populate-v2-0-e895230d07d5@arm.com?part=4

-- 
Sincerely,
Yeoreum Yun

