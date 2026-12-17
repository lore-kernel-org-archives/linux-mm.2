Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 612FC606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 21:05:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cw4jkyHi
Received: by kanga.kvack.org (Postfix)
	id 159246B0658; Thu, 17 Dec 2026 16:05:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 12F926B0659; Thu, 17 Dec 2026 16:05:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 06D636B065A; Thu, 17 Dec 2026 16:05:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id D18B86B0658
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 16:05:10 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 4F89212043E
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 21:05:10 +0000 (UTC)
X-FDA: 85554705180.10.007215C
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf17.hostedemail.com (Postfix) with ESMTP id A1D8F40002
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 21:05:08 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=cw4jkyHi;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf17.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797541508;
	b=2xN+HbBWqH7oBr9evLpCVY/vT4NYcCSHAAFouCRnwANnALIdkMxn983qAYEb36xsraD5J5
	0BBKwsYi1rsiF0jnvItQo9Qi48txy8rdm13hagbAxb9k2agDgwblXlYRR2Yfz5zGPhn9YN
	lXEFaYS8KQbXJZcSsCllnX6/mSjRhlE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797541508;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=QE9rOL2J98d7e9C9tTYU9GBnaWc2xzoeV7L3YLA3U24=;
	b=ZLvtE21kCdMi00mAUi+dqu5UiumNkAI2slCaw/33zc2cPjAxNLofrlpp0gIO7AjfHBO3Sz
	0jliIR0e0YEX390yuxUfmqhWpDstvD2J/DCNsKywULg5RL50urCR2LCCNOyvqr7gpucH+t
	EggGdCca3UGeThmBTN61IfuQZv/8cIc=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=cw4jkyHi;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf17.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8E22341204;
	Thu, 17 Dec 2026 21:05:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3CABF1F000DB;
	Thu, 17 Dec 2026 21:05:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797541507;
	bh=QE9rOL2J98d7e9C9tTYU9GBnaWc2xzoeV7L3YLA3U24=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cw4jkyHiDC8tmEaV7YH+JjTmGTySZtmp5sWyK7tF1y3Qbe2U23LkhYJ4BjC3Vo+W2
	 cC7So0s2lEXVjuRZ0mj/VssuXcicG46GgYfCt99yQQeNHgy3RcGiek5sAlgGcZKX7u
	 XmEw/wpO7hJpPUXrPKThrgFAxmxWbawbDeuxNfOj/rLmCon3fT/Wb7H/twGanWozKL
	 KLIRzejhFkmOOWISAwwv2tkAvi6vlXPpunSwfaWtqFdrmL5YNrxqq3bVtowWwk8KZ7
	 Z4tJozj5R67W9tCtI+cCfhKkGwuS7c1QajAiP0sCEzlZbRHQ4AIUXXOHgh5qxIw6xQ
	 Y1Z+2U7KIEJ0w==
Message-ID: <sashiko-outbox-276218@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/4] mm/damon: expose busy report submission count
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ravi Jonnalagadda" <ravis.opensrc@gmail.com>, sj@kernel.org, akpm@linux-foundation.org
Cc: damon@lists.linux.dev, linux-mm@kvack.org
In-Reply-To: <20261217205845.42772-2-ravis.opensrc@gmail.com>
References: <20261217205845.42772-1-ravis.opensrc@gmail.com>
 <20261217205845.42772-2-ravis.opensrc@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 21:05:06 +0000
X-Stat-Signature: z4x1se6us13pp5a9kfpz8hqoi1sbcsti
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: A1D8F40002
X-HE-Tag: 1797541508-376964
X-HE-Meta: U2FsdGVkX1+0Z4xyrjKr0vXEn2QvbyGADBtDQQZE2NZwNlE4RmcovqP9RgmhCrNO1a3TM9Jub/huJCv0Es8attLIlOT2nkHLhS+DxOws/JQ1kV2HCNjJ+ZrZBiRf74eltfTG9lngUJ6hjNdxCJUJgYABT0owZl1UEiTFy9PccUrWVtA5+juDQQqUYjwP+aro4o6bSmicrWjNSU+S0mDBlPhPKlJhJ95y+/OCyUcVzJooKBgqGI58488LE2MHk5GA3RqSZXEUlbWG+N2tuxaOzrNr5T4lrXVo9bQO4F0A9ngA/qQhDjAk9KkwUd2wm9zD+EkqqsNH2OiRYfO8RtSiZO7bN9vwkYzQmwrwjWYxp9uQNpoZEiJ17d6x38Z+r76VKCxIzMfRXIRf5RLc99k6fxxxNYQ8NBDxgzIVAjLvh429g3erwUPj9OjASm6vvtbduRQ0YZSrBG+9CScLWV0Uf/HdFGTkMOwbawCSGWGmTi9K+3nfb5O9DnJTXHe5mTI7cRXx6fBoellNLMT/J+Us0pmN/Q88ldVsYfOAFJ6zdTqafEpk+5cnkCk1iL99KvCOiVjjul4U4qqQjUaCvH4fwLZyg7fwIPVPcgBQoATjKydVuSsfZvuWjz2iBnVC04YjyYqlKx52kuIXKdDhJbsnKriF2PYl4xeyAZtnQsI503rvg+V7P4+Z3HXiYutr/egEetwO4ZtD8YnBQlJZXVGrRahO7Yxq8vw4giz2geuwywH8W0oyTto3DRZ+IjF4u5+4LIefLHc5JjPeTL+c1LnwvPMyAuSqFoXt92JxXsSmhuNLfnxMXLEEX6sYZbjp7392m0/8tY4K0uorHA7r0HLNJ27p3MYVw4gHlkmY9XqoOXryJp5fe6Ln/AOvWM5Ycap1jXOcjiMn+MgSRqrZthqDFVleIdSCN4/yHxkjewNEH8x1/Hxt70TnrUWFvaRhepyMSB2bGLJ+TcFkflx30h0
 ZgIXWHBN
 N++HWtkYTemsejdYDCUWYcEpUYG5ozbJOyLX9uk1mwYDb4dnJJlK6ko+IrsAj5Kt7rwETrja1Eoc8gahUnbwjxWXLHr49Kj9guTsdKS5R+8FIZ1Y7V2yl/kmbEshrw7WuPmAOXP3Wpj0qKdCgtWTDWOTQ4sArRSIkN2QVwVDR9IaWhsK0/lmibvGngp393ecLTvimHJwBve8kB7cjpHw5TlqPiOu0+tGIY7QMv4Dqdss6Q/ORkbKCb+uZBdWAro50HIEW/wNJrIMeumu3jCTwMGyPEXa8Fi+ZN3eA8NsazFTXRF/hnslnHxM+kZbz+4tMGWEwX5J9ZoiWj5kMPqYtp4m2y+lmxDDt0XsH2GOOVmWg9ZOlk4kbOHSHgevLWqb/O++6rmuD/F2nFMKT4wgN1JgZybnt/W2M/FaxxBtp5ls0iRzxvW/kASM4x0Pu/FfSDailDQ1QTxkKsUYThDvxR0xbHrsJQDCvaWLb+nFaHLwEdnf1RS6/SJu8P2AEdUtJ7Esk/Ln+usuZNr4lVfRsEUQYsehLdpVuV2Jl0nxu+wAu5EimePlprsmO09k5G1Uv8G0GfEKlD1hj+eBf/92bxL6TTv/N706j+8tZoMStdPe/hDC9rtwzW3C0CT9p2LoE2Sxk3a16UJvtAJLu9njKWdH0nCzPGtF7454EB9o06ltVQ1tEX7mF4Al90jiWqUHgzjnAYUzsk/vX1ciR0S63I+ZYi/g+BrHvyDpLOAgW/zUgJMffnxt0Hsrn5j09qrGTc5HQnke/ojf25WxANTlKB9h5qmohOjsWCYs7rFHL0LovmeV5j56uInpaoWrbONQZ7cP6WiUkYyxo23ywC+JnKC0HZ8hxz3rP1bWZg2aSx93hXj4=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] docs/damon: omit reports/nr_dropped in usage.rst sysfs hierarchy
--

commit e2e664fb58cf0f48e3f4d9964afb160b9070ebd7
Author: Ravi Jonnalagadda <ravis.opensrc@gmail.com>

mm/damon: expose busy report submission count

This patch counts busy DAMON report submissions rejected with -EBUSY and
exposes the count via /sys/kernel/mm/damon/admin/reports/nr_dropped, along
with ABI/usage documentation and a sysfs selftest check.

> diff --git a/Documentation/admin-guide/mm/damon/usage.rst b/Documentation=
/admin-guide/mm/damon/usage.rst
> index 9312db5973aeb..ea4aa0c65fed0 100644
> --- a/Documentation/admin-guide/mm/damon/usage.rst
> +++ b/Documentation/admin-guide/mm/damon/usage.rst
> @@ -740,6 +740,19 @@ Please note that it's highly recommended to use user=
 space tools like `damo
>  <https://github.com/damonitor/damo>`_ rather than manually reading and w=
riting
>  the files as above.  Above is only for an example.
> =20
> +.. _damon_usage_sysfs_reports:
> +
> +reports/
> +--------
> +
> +Under the ``admin/`` directory, ``reports/`` directory exists.  In this
> +directory, ``nr_dropped`` file and ``producers/`` directory exist.
> +
> +Reading ``nr_dropped`` returns the number of report submissions rejected=
 with
> +``-EBUSY`` because the global report queue was locked.  It is owner-read=
-only
> +and excludes both reports overwritten by later successful submissions and
> +invalid submissions rejected with ``-EINVAL``.
> +
>  .. _damon_usage_sysfs_reports_producers:
> =20
>  reports/producers/

[Severity: Low]
Should the Files Hierarchy diagram earlier in this document also be
updated to list nr_dropped under reports/ and link to
damon_usage_sysfs_reports?

Right now the diagram still shows a bare "reports/" entry with no files
after the slash, which leaves it out of sync with this new section and
leaves the damon_usage_sysfs_reports anchor unreferenced.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217205845.4277=
2-1-ravis.opensrc@gmail.com?part=3D1

