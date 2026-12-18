Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id ED329606A32C
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 02:22:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lpKruJ6l
Received: by kanga.kvack.org (Postfix)
	id ECF816B075A; Thu, 17 Dec 2026 21:22:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EA7656B076A; Thu, 17 Dec 2026 21:22:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DBDCA6B076B; Thu, 17 Dec 2026 21:22:23 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id C020B6B075A
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 21:22:23 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 535F516052B
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 02:22:23 +0000 (UTC)
X-FDA: 85555504566.07.DACBC94
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf03.hostedemail.com (Postfix) with ESMTP id B397E20017
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 02:22:21 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=lpKruJ6l;
	spf=pass (imf03.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797560541;
	b=A+RniJn/drXq0lPNlgB3DYPcJJnhY75LRtDxyGlLHjHx/3/FnPpCRmW2Q/tvkAaBLclHbk
	OWhBuAB5BKYkkoGaqNcKKjL80f1gWh1nW/GXAcl8HT7x5ewNcXWv0TPQF1dCXL1CdvlK7a
	D+REd/Vr11CHl6QDx/32YPdP6q/qRCg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797560541;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=6UfE6azOnRj+Pg91RpkWr8Y7omb4XghaK90FT46TVTw=;
	b=lcN0Cf+ea/3aFZg+aIsRsMG/bUmq+Cplw34mGdhTw1u8NEtpKrhCmZlbBUOuKy1f5T/9v6
	a5FyvDK2InHLi3G4DfHQ04idinn4u2wfuscwx7WODSY/ZVhZVa1STMW0FQu7RezNgae3H9
	tF+eDO5qmlNeohIHkwxZykFiEz1Q8qQ=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=lpKruJ6l;
	spf=pass (imf03.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D5C9041536;
	Fri, 18 Dec 2026 02:22:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 88E5B1F000D9;
	Fri, 18 Dec 2026 02:22:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797560540;
	bh=6UfE6azOnRj+Pg91RpkWr8Y7omb4XghaK90FT46TVTw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lpKruJ6ldfKY2AFhXR9AWM7IBqsC56YzGkfgv5jvitegASUBYQfyoaoZMBHmTNKEf
	 SYRxVR6wA1KAcUdL/4vm18iHn/EiZeH4xMv8pVVT+1H2OUplM4zlZaq9/ZW7AlSYMs
	 DETo7r89xwXpsZDf4ZDdKy1+JqvUi4uNEjCODKb+AceAtzGBMGhOVofd6zZin137PN
	 rx7X8cVUvdqZg282SYZAbBT9pZdVwnmKOyWrRTvjecWhYwQkJBTrhBcZ70yZl0jpsq
	 UCFkZFmdDukKNxDcTj2o9i73DIKzJtp0gqAQpsv3lQ7QMr8tYVrQO8ubp4Kza1PvgV
	 BWfew1/RriTug==
From: SJ Park <sj@kernel.org>
To: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
Cc: SJ Park <sj@kernel.org>,
	akpm@linux-foundation.org,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH 3/4] mm/damon: factor report queue helpers behind an explicit queue argument
Date: Thu, 17 Dec 2026 18:22:13 -0800
Message-ID: <20261218022213.182914-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261217205845.42772-4-ravis.opensrc@gmail.com>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: B397E20017
X-Stat-Signature: 598gi453gwcb7os6am8cinhyzg318q69
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797560541-176982
X-HE-Meta: U2FsdGVkX19HdQLdYmYw2EjFAUxryhJYrAwsarTEAZadPtzdOHxWVEwqJMA8OusymNRh5zHuG3/nlVFKdcL9+pYpzK7r8hP09GzcnIsHh9EKH6/lsBQSfoFjtJCeeyl24+u0SxS5C78DLCGmM95fYmi7GHLPkJInS95YH9u46tfP6nW0BBXNtlqfUA84x1w9MsNuvCOWnNLPli1U2NQap+Y5/JlUTEJkWT6SdvAxjpYSxRmkF3kX7jUAdsQYCz+hE6/9b7m7vn5Qm8B58ytplDUvdyCiuPBQNmPS4fBGwe56rhoLRRg52MbhZchoPciU839yvP8XalJGASnGiW8ba7dwt+ek39EccNqRFJ0tiEHPfSIk3c0YL9FDC1jjdv2ReQjkLPxWujYhBuW9qnbNwJ+ZU0nkxG7aGoxhHf4eUGjJeRU7ICmVib2PBmsrUMntEF9l/ABv6s5BvizRRlsk25G49GygOoGIVtuGEHu/ck0Q6zYxXAx0B3LTde2ys4IxphSsY4HvPvQERTsTzC5M6m1H1XZyNMWHqxSaDS+JVrfn+OnlBlqGXFg50xw8cl4YkzUmeUItJSHZT1+1zkM+rR2zcBcp8wz0efBDKCS+pgVloomRDR6cedyXs5Aw2F3qtzf+9ci38cMubGpEB50PIYkriGLpsruAOtU4T9x3LH1vzXJpXaPedEDJdPedUx6l6rs9Mo0rkapJ7ZxzJM/PtKRynhFwUVt66W7o44FfbfggEqT7hJykK0fv3VXCU/blZFkSku9GU+jdga9UvI5Tk2JeJ2rfAkiEd6FgvWBQ1w9CDcVCksGonRg9EXmLp8rAkHxaMR2gPUFqUz0qHrBYJNyVgTVgdWHDymE927FSxyZ/0AsFlJ2oB6LyTWS5sFwbO86dFGtBhI111gfXr1L+m6jdXoDBTLF+6qd6b2m3FBA+unuxl60IHhAtnBVU7lLW7CYJf0t1L40cDBRGTGQ
 jLTnTsWl
 DJuEHrF6tUlbbaTxIQ4ZENrzlEGORwpU9RL6pKTJPCJNaNCgnH3cH23Y2b0m/yVC0itUmzKsT+r1CY2Hnx9bQgI735I1mHpGO57P5DpfR+340QN5jp3GpxHPjdJR6/qGmCgEufdvRGfgcsmzLzalEN7fbVDrMBHD5C6yDam/BOVchVwI61P2GDAgfxostq9jK1CYms9VzTegRJlhlfrFUK8jfuDrraS4JRO4COb07UDumllPBMFAoxL1kMVTsnRHhdaizxJZZo1qrMNeZo3yv1meLV7JU0VcrrTW82z5oznBHpkbbW7Yv+ltwke1Had0ZXFKzpLiJc8ilzkDiolg5FXE6m3sFqYPI2ygEE+qQxS2fuakDURPNg7cXZHhecUtFQEniPYPgN5nuWYkG2bFidwp9KtvqMEwt6x2xJ/yqhMwbAUNSXuQ4szE2wChnrGCrg8oDfA7kECuAy7SwHQhysOt+cM9w5m6tAxvD6HHcWT2Y+8zMY4BSElFKJrMND25Jf0tQejwNC6EpaifZJ3aSwmimMA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello Ravi,

On Thu, 17 Dec 2026 12:58:44 -0800 Ravi Jonnalagadda <ravis.opensrc@gmail.com> wrote:

> Report submission and lookup currently operate directly on the global
> damon_report_queue instance.  Unit tests need to exercise queue
> ordering, wraparound, and busy accounting without disturbing active
> producers on the global queue.
> 
> Extract damon_report_queue_submit() and damon_report_queue_exist()
> helpers that accept a struct damon_report_queue pointer, and implement
> damon_submit_report() and damon_report_exist() as wrappers around the
> global queue with no behavior change.

I like this change overall, thank you Ravi.

> 
> Signed-off-by: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
> ---
>  mm/damon/core.c | 60 +++++++++++++++++++++++++++++--------------------
>  1 file changed, 36 insertions(+), 24 deletions(-)
> 
> diff --git a/mm/damon/core.c b/mm/damon/core.c
> index 9e3dfbc54753..6f098a60860c 100644
> --- a/mm/damon/core.c
> +++ b/mm/damon/core.c
> @@ -2365,23 +2365,14 @@ struct damon_report_queue {
>  
>  static struct damon_report_queue damon_report_queue;
>  
> -/**
> - * damon_submit_report() - Enqueue a given report to DAMON internal buffer.
> - * @report:	The report to enqueue.
> - *
> - * This function can be called from any context including the NMI context.
> - *
> - * Return: 0 on success, negative error code otherwise.
> - */
> -int damon_submit_report(struct damon_report *report)
> +static int damon_report_queue_submit(struct damon_report_queue *queue,
> +				     struct damon_report *report)

I feel like I might not be able to quickly find the difference and the relation
between this and its wrapper based on only the names.

What about __damon_submit_report(), or damon_submit_report_to() ?

[...]
> -/**
> - * damon_report_exist() - Find if a report of a given condition exists.
> - *
> - * @report_type:	Type of the report.
> - * @addr_range:		Address range of the report.
> - * @jiffies_old:	Oldest jiffies to find the report for.
> - *
> - * Returns true if the report is found, false otherwise.
> - */
> -bool damon_report_exist(enum damon_report_type report_type,
> -		struct damon_addr_range *addr_range, unsigned long jiffies_old)
> +static bool damon_report_queue_exist(struct damon_report_queue *queue,
> +				     enum damon_report_type report_type,
> +				     struct damon_addr_range *addr_range,
> +				     unsigned long jiffies_old)

Ditto.  How about __damon_report_exist() or damon_report_exist_in() ?

Other than those, looks good to me.


Thanks,
SJ

[...]

