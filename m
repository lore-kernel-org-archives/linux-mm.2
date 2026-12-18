Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 84E1E606A31D
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 02:37:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N+f5J8X7
Received: by kanga.kvack.org (Postfix)
	id 5AB386B0778; Thu, 17 Dec 2026 21:37:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 52DA46B0779; Thu, 17 Dec 2026 21:37:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 41EEE6B077A; Thu, 17 Dec 2026 21:37:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id CC6B56B0778
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 21:37:41 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 51ED21405C5
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 02:37:41 +0000 (UTC)
X-FDA: 85555543122.29.F01D88B
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf02.hostedemail.com (Postfix) with ESMTP id 9D9E080011
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 02:37:39 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=N+f5J8X7;
	spf=pass (imf02.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797561459;
	b=m3RgqeKWffW9KGx4EfNKufGEio8hYqRD6wjp16XRn2T1kCj0lfgsVnshDC+mOCCoL5/XP4
	MuswvZP3eO29vbc+7lg2O6wSFbovC7JO1M21cmM9mwZLy2ewpICwWJeC9Gteb86SkVn2S+
	szvEpX0E6KVXCqopWNRrR6dsWSJloek=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797561459;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=9iUzS2UItRr0uOq89w+V+ofNgi6w7iS/A9Ot3lHOoiA=;
	b=WY0uco+3nYTnlYT6JICBjevL/ULA9CmCDF3Tx/i6pwWlR5I00LEUjAkohqkyR2E34ebv02
	ds3YC4VdHWXQTu/32+rkS6Wn7v6qV8VpeYHW4WjzBlbX30xjY7rWGuW8kbPi6tKxtz7a+5
	3wyqLSqmBXuOj76gjDZdFADR4wvAh8o=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=N+f5J8X7;
	spf=pass (imf02.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id CED9643596;
	Fri, 18 Dec 2026 02:37:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8399A1F000D9;
	Fri, 18 Dec 2026 02:37:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797561458;
	bh=9iUzS2UItRr0uOq89w+V+ofNgi6w7iS/A9Ot3lHOoiA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=N+f5J8X7AqaU/wxEFTDaPpZYnx00JhrcBFssnbTH/Ro/fV/YQOXZGmO4XLoQ3KZz8
	 YRJ0rDRTlYOfu0NKmV1Odc553vBm3t09XV0bv7YOdRzA6W6eDeZ4wHZO2XkQYECfwb
	 VzBsYXatyo/o8SSGmmlI7gAvHX3mccH0KPYE8Vf15NzE5Tge1citBSYAATzJWk8Yvc
	 ZiWIgl4rrliUVfhZLXqTy1UZL5CjfkRPq+/+ZR5Wq4n0WLeuM6tofji/Cwp6aFMOra
	 9NJX7YBAKhKCGueXS2hZ/B4JbfXGXHv3tCGUasKfST9CfmSJrs8h0BY3RA2x8jE5BR
	 GGtOtLxXFNLUA==
From: SJ Park <sj@kernel.org>
To: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
Cc: SJ Park <sj@kernel.org>,
	akpm@linux-foundation.org,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH 4/4] mm/damon: add KUnit tests for report rejection and queue behavior
Date: Thu, 17 Dec 2026 18:37:31 -0800
Message-ID: <20261218023731.183145-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261217205845.42772-5-ravis.opensrc@gmail.com>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 9D9E080011
X-Rspam-User:
X-Stat-Signature: zg5pr5tuxuha3ucq5s66fiqtezosfeom
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797561459-452274
X-HE-Meta: U2FsdGVkX1/BrQjvgLiU+1Kvp/M2Xl9p9AMMCWljqarpfwP/Oxr87uwJic1sdaPloI8diDXs1D1sIgXpGcBek6UH3R2QtjXYZbqBRXYFCJ4J8jby37VAt4DEUDsGZjGfr87SHkydH7ZXWdhEoVW9yv7sNMPfDueeqx6KmYOqqlEzX+GPE6W5rP1KgbSoPJS9P2V48SKh123G5sJc/jbhJjc15p1EaGOoZOOj8NcSvw/gHv4RNL2Odext4zOwpwkYOhYC2ABDs2IQQWa9QvesjnDWOkhJyMgwaugMZm6XvAJ0lR5bAKDQwVWwtD45obwPdBk0fnWXZFeAOf/3XvjC+CItHVMcNI7nT6F4+69VJNgcimyH/vTpl7u0yQphu2x7tiuj2PHug6VnAFsCtT+CoDP5vm5QPAxUpunCctWr8h5jIV93K+GHI+axy2UvZiuTT8CxAFn/qgW4JxMD4Liwlja6cXMAkUurIZA2EinHcz8gmaLI0nbUfKNBn6eR4arN+iZ93xJIwjE60x5a7FOphSG+sX8Re74y/Zgser+Nes0sLq0KW3cWzYQOHxtPIMw3nxGlOkj5hnaGi0nuHxInPEZVeWLgo1wPxUkiA4eN5mjHurDxc8UIfujFATQC7Nm8zd1o2a26qov3pCb+uItBt0PmsIHRYl1/u3vO7CYpiYqSrVFiTWCLoPA2QMeyMA5/xGONOQc6MJIA5fFAG08aJvv+BzBo2Mkivaf5iWDaFNdO9V7bVZgFrJGLYmJjLGWsCGz/jVrIGZevmmPGXkjcdVpuhCIVhiFANFKUBI7xysMG4C5E5+G4xIUqlJo6xcr6YghXCr2/azjOSV3oqg1MwL37269aenV+TMnr6deSOlAq6X+Eqf5Fu1TM6cZsYSoLmcjyZYMLKimlZDT3G9q6+T3SBeQgHDKmn/RgX11toO6twExsEKPoGidYE5PqDzT6w+/V/svEKpGuC/5QYm/
 2j2c9qoa
 x1gFrU8yYL09zop71EPQ10vMKip5pUl9ChCUbiPBAkOskR2H0fWLGaaZmz7m63ybS7DQ0TUtn7xmzIXsQu61ubIUuU58EjU/VHXblaEihs7DjVaullMZBmWibhnutJEJQrPMqKMhuqCDFNeUURFAmvjyfjoH0w1+Gf9NeV7eM7Oi3kEwFUW+w9W5jr7GTafoUGdUBKAGsSM1YPn5JW9W9XLZldPE2CIXG2XkVM1VguooNX6WRAQCaOumrfiRQkhcTTkOCJ3gSrwAExl9sM1HG+l6RhJA0qXOxYlXZZqum16m6uv7xrE2ucdwxAUX39ODLIHLPAj7LvyhQSgAlBOKaFlf+7+DpgcQbyVasex3gJtCpdvTFYJjB6D8DO0XBSKakLg1wOVihV+vL2qOLoJaBTHD8yHbIgChu2uZWOJJFFN+uVej2pwwJZPgBTRiI5bSPSc+ABGOAudEno2q4Y57zbZcWTohsaRNlIhEwskB0jQn4ql2gEFguUZwEZ+YSPKRfBtt1BF6RyfFqL2XzMcBkCHL75w==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 17 Dec 2026 12:58:45 -0800 Ravi Jonnalagadda <ravis.opensrc@gmail.com> wrote:

> The report queue currently has no KUnit coverage for range validation,
> timestamp cutoffs, ring wraparound, or busy-submission accounting.
> 
> Add damon_test_report_reject_ranges() to verify public API rejection of
> empty and inverted ranges without altering timestamps, and

As I commented to patch 2, I'd prefer accepting the invalid ranges as long as
it is not causing real problems.

> damon_test_report_queue() using a private four-entry queue to verify
> zero-based ranges, timestamp cutoffs, ring-wrap replacement, and -EBUSY
> drop accounting under a deterministically held lock.

As I commented to patch 1, I don't see real needs for -EBUSY accounting.  Hence
same for the test of it.

> 
> Signed-off-by: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
> ---
>  mm/damon/tests/core-kunit.h | 72 +++++++++++++++++++++++++++++++++++++
>  1 file changed, 72 insertions(+)
> 
> diff --git a/mm/damon/tests/core-kunit.h b/mm/damon/tests/core-kunit.h
> index e7cef4792923..ed5efa05233c 100644
> --- a/mm/damon/tests/core-kunit.h
> +++ b/mm/damon/tests/core-kunit.h
[...]
> +static void damon_test_report_queue(struct kunit *test)
> +{
> +	struct damon_report reports[4] = {};
> +	struct damon_report_queue queue = {
> +		.lock = ATOMIC_INIT(0),
> +		.drops = ATOMIC_LONG_INIT(0),
> +		.size = ARRAY_SIZE(reports),
> +		.reports = reports,
> +	};
> +	struct damon_report report = {
> +		.type = DAMON_REPORT_TYPE_USER_REPORT,
> +		.addr_range = { .start = 0, .end = 1 },
> +	};
> +	struct damon_addr_range first = report.addr_range;
> +	unsigned long first_jiffies, last_jiffies;
> +	unsigned int i;
> +
> +	KUNIT_ASSERT_EQ(test, damon_report_queue_submit(&queue, &report), 0);
> +	first_jiffies = report.jiffies;
> +	KUNIT_EXPECT_TRUE(test,
> +			  damon_report_queue_exist(&queue, report.type,
> +						   &first, first_jiffies));

I'm not a fan of tab+spaces based alignment.  I'd prefer columns as much as
possible and let Vim's auto-indentation to decide how to wrap/indent, unless it
makes readability significantly degraded.  On my system, it suggests below, and
I think that looks good enough.

        KUIT_EXPECT_TRUE(test, damon_report_queu_exist(&queue, report.type,
				&first, first_jiffies);

Same comments for below.


> +	KUNIT_EXPECT_FALSE(test,
> +			   damon_report_queue_exist(&queue, report.type,
> +						    &first,
> +						    first_jiffies + 1));
> +	for (i = 0; i < queue.size; i++) {
> +		report.addr_range.start = 10 + i;
> +		report.addr_range.end = 11 + i;
> +		KUNIT_ASSERT_EQ(test,
> +				damon_report_queue_submit(&queue, &report), 0);
> +	}
> +	last_jiffies = report.jiffies;
> +	KUNIT_EXPECT_EQ(test, queue.nr_reports, queue.size);
> +	KUNIT_EXPECT_FALSE(test,
> +			   damon_report_queue_exist(&queue, report.type,
> +						    &first, first_jiffies));
> +	KUNIT_EXPECT_TRUE(test,
> +			  damon_report_queue_exist(&queue, report.type,
> +						   &report.addr_range,
> +						   last_jiffies));
> +	KUNIT_EXPECT_EQ(test, atomic_long_read(&queue.drops), 0L);

Unless we agree to add drops accounting, this would need to be dropped.

> +
> +	/* A private queue models a held lock without disturbing producers. */
> +	atomic_set(&queue.lock, 1);
> +	KUNIT_EXPECT_EQ(test, damon_report_queue_submit(&queue, &report),
> +			-EBUSY);

Above looks good.

> +	KUNIT_EXPECT_EQ(test, atomic_long_read(&queue.drops), 1L);

The above needs our agreement for drops accounting.

> +	KUNIT_EXPECT_EQ(test, queue.nr_reports, queue.size);
> +	report.addr_range.end = report.addr_range.start;
> +	KUNIT_EXPECT_EQ(test, damon_report_queue_submit(&queue, &report),
> +			-EINVAL);

Again, I'd prefer simply letting the zero length range and just serve as
requested.

> +	KUNIT_EXPECT_EQ(test, atomic_long_read(&queue.drops), 1L);

Again, I don't really feel like we need the drops accounting.

> +	atomic_set(&queue.lock, 0);
> +}
> +
>  static struct kunit_case damon_test_cases[] = {
>  	KUNIT_CASE(damon_test_target),
>  	KUNIT_CASE(damon_test_regions),
> @@ -2583,6 +2653,8 @@ static struct kunit_case damon_test_cases[] = {
>  	KUNIT_CASE(damon_test_last_region_quota_reset),
>  	KUNIT_CASE(damos_test_sz_ops_filter_passed_last),
>  	KUNIT_CASE(damon_test_call),
> +	KUNIT_CASE(damon_test_report_reject_ranges),
> +	KUNIT_CASE(damon_test_report_queue),
>  	{},
>  };
>  
> -- 
> 2.56.1
> 
> 


Thanks,
SJ

