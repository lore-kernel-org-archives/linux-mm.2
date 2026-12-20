Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BF327606A31A
	for <linux-mm@archiver.kernel.org>; Sun, 20 Dec 2026 21:59:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ke/uZXRO
Received: by kanga.kvack.org (Postfix)
	id 8AB026B05B0; Sun, 20 Dec 2026 16:59:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 85BA26B05B1; Sun, 20 Dec 2026 16:59:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 771666B05B2; Sun, 20 Dec 2026 16:59:15 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id F10A86B05B0
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 16:59:14 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 767F2C081D
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 21:59:14 +0000 (UTC)
X-FDA: 85565727828.22.E6A67F5
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf25.hostedemail.com (Postfix) with ESMTP id D0698A000E
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 21:59:12 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="ke/uZXRO";
	spf=pass (imf25.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797803953;
	b=nJ9TM36nwTR+ShyY9FaGGmyWPFzxMXtJl9Afm2jXc9+bbSSRaID8RBsJgT3r8CzgclKHpe
	5FDNeambNXykbpCt442F0RsFOEgijvIiTCDgc6dUk0v+uTNWCzCP//QgWEW1UmEIrAkJ68
	GYBj9QKAIT1DJJBA74uvx9YQPJpPZSo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797803953;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=8ORiN+0NylSWEEuzh6kZUIeHTG0+xBlzLdKCTQ1ZbiM=;
	b=Q49z+m08MiLd33+lMdVk0nMK/9uM5dOYnHGDBZ0pV7aIdOoi6XwAXsET3MZHXrYOsPp7/x
	Kbwi9aRwe1Ft5kmBXSrcL4YK9hEWU51QRsFp7SZDga3evVeXhXHBIidvMoO4LZAaC4sUFc
	Gm8lVXpGVcffbBTEIOskzfMlqVnUeuw=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="ke/uZXRO";
	spf=pass (imf25.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B633644234;
	Sun, 20 Dec 2026 21:59:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B0181F000D9;
	Sun, 20 Dec 2026 21:59:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797803951;
	bh=8ORiN+0NylSWEEuzh6kZUIeHTG0+xBlzLdKCTQ1ZbiM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ke/uZXROkPRXbe5x+M/Yw0BhF9ay/n61P2QWpa4+krXpGmvhXRrRAPbawkGA/9sqg
	 x1tFu7pJlW1of4cb6lxWDJ7wmW2QTLOWEMgaGERcqU8c6XK7dukuF6hDADrNhGvz8O
	 3pccPt2wT1rwku+tYShHTYpux9YfxcVm8m5l5zuqBPNenMp0b44DB34uGJdN12AkI2
	 GQAYCgGdHBnBlkrN8b0MFYHtmrS3XMtNVwAcpTWax7ni08/N87qdY6LJZjQnar6WBm
	 ebKfUePkH0quzJEAqXVaHaIsc6YK4MummbwX9hswMkPMq3et7ElTzkEOSnrNMFmFLN
	 mDJUO8Df2O7AA==
From: SJ Park <sj@kernel.org>
To: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
Cc: SJ Park <sj@kernel.org>,
	akpm@linux-foundation.org,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH v3 2/2] mm/damon: add KUnit tests for report queue behavior
Date: Sun, 20 Dec 2026 13:59:03 -0800
Message-ID: <20261220215904.111284-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261220193713.65239-3-ravis.opensrc@gmail.com>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: D0698A000E
X-Stat-Signature: 9syoir9kyeueuwjybddg9drmma4bq8nr
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797803952-432106
X-HE-Meta: U2FsdGVkX19KCyIqtBBIktqudB8DMX9UIpxJ7icJ9UtZgsImrQWiUnlQ/OsBJl74LwKu+otgheeXZiLNytapOojZeFViDM1koILegDRKOq7ZxhTe6o1fHHMFHG5KblRjG5jccJ+YpSg8tJDo7EgfwYz+SwNl5RFWAcA+R7FsRDVNJXe3+gMpbrlVALm12E1G6gJyNmPJYaU7puo4iZp/2jtyOqg5oM+/t6qzEZgnFqA/JOxLtcqqdhjT8NxqmCv38Wcc6/IRmFe+l/uP5pg1OBpReoTlsANbv/Nley1vd+E912DKxMVOs5dbmax4I6v2t2vd74r7TBIaw2jjsC88BjPMwA3mEKhbFSAM5FLriguxFLA4HJ3hmqIsa/YvdZspeU0LQYnVa+D2v4TKhpVtziv4yZgjXvrP+aCT6tSGPBdbRC2ZVfsRL3XjQkwXn7AtVwFIolPFp1tfwGbgu7MNgeVpMOnZVcSJRU2bJrYGGUqdNzebSvLClAi6hds3dPpHHk9RI9BW6PVzGrg8xQ+F3IxThOmhldZO2b7oyQUSXjKkQ2Q++Sj5/mg/9Hx5NPvF7n8yc/msxCNEFfpnudQLVt9jtR/ThHfiWmWMFDpk8ohYmlVqJWuQxXP7Pu+m4JpQqSsbCRCC0CrhUZbMWB2ITG+5GZ+JylHelWnkxIuJQ1Wb/X4mBRIKEpIFsLC1AkHx42J37LTex25+a3KNfmMTCQW80/j/sHPL2RQ55q0r0//rJQ0rOx3V6GcBqVFPbpebSeT6IXqyu+VIqBopi8Nr0Bsulqq1+3TJJ3D2C5lUJSPMeeEL+vAcyMkQ2tKDjYTU5MVZct9wOyFmWh5IY2Iq8R7HU67eN/o//Mb/jL/zeo/49F+0eX/DLsM9q6nZ4ialpAf4gpl2RseIYWkKEU6EEJf14txhPfLlcDfmedND8VHOme0HWHH0Jux3ASYq07XxvSHWKBNXEyTUxomyivH
 80Ozj+Fu
 gW0rTLoGDjeu5Xcx9aXJt2Ks6gxjsm1o6yAHavtyr1kasC95bGwaVUKeHglmhvCtlMzY/znJ004pxmKXOEmt+Tn9wPGAQ+ZX+3aUio+pZsziuhTJJ9zLPJlbQUvIwx2bDOU8UHbUB2BliJtFcom0ipDVzcNqQ0HOJ6uc9LBMY+aI8nTi58pYojNQy43b8OTKZTUr/J3cl8+bcdiNzq84nspwy7k3zv38xijJPxAk7Kj63DCNsbNXvV6BTS6buePHpbcq1SsXgVBS5k93pOzRULDtYjDwdx+1CpGG6h39d6LNILKl+6LatyLer5WdTGyTEdNTmAK8NmNVowruVpJnHmKALspTX2VQdDoh8LlGP5lPfZnr+oYjMJGcUGqsOCeYw92BBzVDvesuJLIDYM0hrC8ZI65H0vyrzkp+5jPbCHqxFD88U0Rb+dBEpZvhRUt5oICTSwrvJXIbwQ24X/NOt75UZHmlmDxuUUlJTApqm508jE1P1kZHw2Lr0FtCETX1sniu5jVCFCCu3/snVWtZ9ts4aPw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 20 Dec 2026 11:37:13 -0800 Ravi Jonnalagadda <ravis.opensrc@gmail.com> wrote:

> The report queue lacks unit coverage for timestamp cutoffs, ring
> wraparound, and busy submissions.
> 
> Add a test using a private queue to cover zero-based ranges,
> timestamp cutoffs, replacement of the oldest report when the
> queue wraps, and -EBUSY under a deterministically held lock.
> The private queue avoids interfering with active producers.
> 
> Signed-off-by: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
> ---
>  mm/damon/tests/core-kunit.h | 44 +++++++++++++++++++++++++++++++++++++
>  1 file changed, 44 insertions(+)
> 
> diff --git a/mm/damon/tests/core-kunit.h b/mm/damon/tests/core-kunit.h
> index fdc2ac51ccbb..323bb0280404 100644
> --- a/mm/damon/tests/core-kunit.h
> +++ b/mm/damon/tests/core-kunit.h
> @@ -2556,6 +2556,49 @@ static void damon_test_phys_addr_over_4g(struct kunit *test)
>  #endif
>  }
>  
> +static void damon_test_report_queue(struct kunit *test)
> +{
> +	struct damon_report_queue queue = {};
> +	struct damon_report report = {
> +		.type = DAMON_REPORT_TYPE_USER_REPORT,
> +		.addr_range = { .start = 0, .end = 1 },
> +	};
> +	struct damon_addr_range first = report.addr_range;
> +	struct damon_addr_range *last = &report.addr_range;
> +	unsigned long first_at, last_at;
> +	unsigned int i;
> +
> +	queue.reports = kunit_kzalloc(test,
> +			4 * sizeof(*queue.reports), GFP_KERNEL);
> +	KUNIT_ASSERT_NOT_NULL(test, queue.reports);
> +	for (i = 0; i < 4; i++)
> +		seqcount_init(&queue.reports[i].seq);

Seems this patch depends on a patch in mm-new..damon/next.  The patch is
unstable.  Please reabse this patch to mm-new.

Other changes look good.


Thanks,
SJ

[...]

