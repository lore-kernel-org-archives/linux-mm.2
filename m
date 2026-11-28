Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BFABB606A31C
	for <linux-mm@archiver.kernel.org>; Sat, 28 Nov 2026 18:04:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NVdRX15g
Received: by kanga.kvack.org (Postfix)
	id 9D0656B05B0; Sat, 28 Nov 2026 13:04:45 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 980B16B05B1; Sat, 28 Nov 2026 13:04:45 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 896BC6B05B2; Sat, 28 Nov 2026 13:04:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 175596B05B0
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 13:04:45 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 9767312072C
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 18:04:44 +0000 (UTC)
X-FDA: 85485303288.02.0BBB6E8
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf02.hostedemail.com (Postfix) with ESMTP id F1A1880004
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 18:04:42 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=NVdRX15g;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf02.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795889083;
	b=rwPiU+xKhUjZKHcBTCjc3ukk7u6rMIRzjaorMBNQTQg4azlhyAp9SZxgtvEuvVdPuXytnI
	AEWVkzGafcQLQvBvkVCzh5KJQscoJHiQLFcZu3VZ2n4fAcBZbm3bZINYGJckdTYolcGJ8g
	Jj5FTkQWZH8pTOLi9/UwFpDuotGzWoQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795889083;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=JlxDhLKhtrIT3khQfBzmXV4SytzON7ZBSCrq9E1rsrg=;
	b=viEGjsXaJxy1JjROD+FwyRtxmPB9LfdC9zSFXOZaxzocSlDXpVb8Rr4+lPaG5NvLkAWOP7
	AeD7E728VOfTYoBidCl+mAKtlqTymBNPFOzZLOG0j//7JNEYYNMMYDXrucybTqOAPi5faq
	BzhgmwrHQjd6IugCDgQaenFp/YSBK5g=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=NVdRX15g;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf02.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D699B4026B;
	Sat, 28 Nov 2026 18:04:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7AA401F000C1;
	Sat, 28 Nov 2026 18:04:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795889081;
	bh=JlxDhLKhtrIT3khQfBzmXV4SytzON7ZBSCrq9E1rsrg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NVdRX15gvYIlsCPbthbxgUaXqWZUbcu1XNKtW/m1m19T+hQb87QWeqQ4SPasN8/QF
	 RjO8MoM5PemRP5w3NC51KA2PMByM0SIABSewprdh9Wm0SYPtJlJstFjk4dRzDHnALu
	 C+UeBscoCx//6nYru3nykeYhHNWwJKMDZNtH+tdDsyiHWFRp//FrLtbXGBl4GHK/Z0
	 VNhMJx+sSry6kdvWPBOIJLW2Bfq/7cDkXdS41xLRg4N5NpFNHPV09rvzwJiIusoqi6
	 /BGCW6gNxAJ9OheY96jDHW0/GyznoKXCpzi4lP7NX5MZ9TWTjORn167abs4pGwCVzH
	 1EOUv/31nVa5A==
From: SJ Park <sj@kernel.org>
To: Enze Li <enze.li@linux.dev>
Cc: SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	Aveline Noir <jm5905938@gmail.com>,
	Lian Wang <lianux.mm@gmail.com>
Subject: Re: [PATCH v2 20/27] mm/damon/api: introduce user_report report type
Date: Sat, 28 Nov 2026 10:04:33 -0800
Message-ID: <20261128180434.168990-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <821ded57-8755-43d0-b35d-88296a6a56d2@linux.dev>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: F1A1880004
X-Stat-Signature: uc4py9kdkhgbnd7uohweiq44znr78rqo
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1795889082-471790
X-HE-Meta: U2FsdGVkX198Sm9A2UnJgT4NCJy/1pRx4WabeLIZjwyz6JUgbTrRrGq62+Y+lFN9LW8FmlIpsmt2N5x/YrvQRAVuFsUaVjziKsSXDXpZPY1+BuLJR/wQZjLjwPV4z0E9hAqs1n87WHz+3Bpg64KU9sdY6xzMtlLR08LlMj2vCLrrmEKQabXIl4HOwfO8QqrbXiGjJmrg90ieqm6Sk4peDz2C9NPDkzqFs8HdMwPi1b0dTBjtldNoTpId2j2JZazqjVklac+kcZ1bLeuIqaXLRQi9EQM+8Gg4+i3MqRY2O56kg/XmMZoPg+C5rWAYVs0oWVY9AePhuNDKFbxHWxVioFYQ7XxQZ7PG/Mlv8GWINhOjuAK6TH/VCMM1+OeYI/8hykgLV5U1enxRzjfoxovWakoEUPcuqnl/Cy8saUJa8P/5/eLs/QyhbVLizmpQk6yafGj3sF/n/TSBYklpK6IIfoVF6WFDGBun9SYGlNuxHwkhpzhM6e0jfAEpXO06qrf7q+dOk/1tgKmTDrCMrOYF4Kej/hy8ofBNTI4bXU24kl5BB7F9ddahhUCCL8d2XrbOm56mtRXxUbVT2CAflUhSrCMcIKoj+mdGxx5Iz+n4a6hrGdKcywyjxjSeF3XmD0Qm8vy97xN4tNfBAJXLpBTmxFjzUnEGahadDh0ojnWJeepWDj2QfNvTMDoJ/J/3mGI0I5Yu4Ra5opV9Nb0ESf5x9J00bELg90GlSN3o5sPj4xoH7P0ouOpjNtsQrlu/QSq0CPWKjG2ppOa+7zTjwgNgUsphXOqHCBvDbEUDMFjZ1P74yx4F+yEln3hN87ZgERR1xH3PndPp2cWzpuiloeYDlhMT+oLaTARTx6qVgS939xAEEqYjBjAjSwnSIMJ9OtZ1mU3xaDdLSz2MLJwa7cy7u2DqzUtH8j/qaVvSnOr4K3MhANWh689vwTXdtFmhNQQ+5n+EDHSsfJXeoZn6EJA
 ArxoXq2s
 ic0JwOLDDJcGam6Q7+qhRr/R47H0qEHDbSQGod2EjBIDAyN3dHbhW6GA1r77vqyPToNupMfvepaOYRaIlK/RKpxGGkxBNLNgvP15sLG4I1pknyb40Vm5wZFcwk+Yet98HdKvHJnz3xXxEcVoi4Zhv1jgSshQPIMEj5toDRQJp8PJHfuhzrIDm2xARUmI252kh5q1dYM8FICyKRr2xQCCAp0qcwQu7BIg6f9m0/Z3KIXA7MfkGjlXI3gzVln9Mf0lZYtnwIlKs415iZUo8Rf5a2TvKVjkoWd8okUJ2kYGq01izRqbHSBL435QXjBlLHE6mtw+7ulSCFKOFjzZcvTNMmmhdG83T+DT82RJNE+UqUvFk4w4o8y/wcyee8SEkNJtW6IaKzyRHfotN8Db5bFJgDPtiLbk6O3ahjzyZbe29nzvjzrJoaJAVfB+0dTGt9chEUunKXdPYYX0TpIKg1lnZeyKZ4pBSlmV78RJ9eSQYwKvwbWvrhjpykea5fssOrS1EVH1pFifnvHtxofQkf3OHIOvR5CtnW6MvdeUzUfteavOmZigaNZhRuHCVi7B4BTfltPln7zIdFfkdptVRfzxwSwvP0M/1Semo1I7G
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Enze,

On Sat, 28 Nov 2026 23:20:52 +0800 Enze Li <enze.li@linux.dev> wrote:

> Hi SJ,
> 
> Small question on this one, mostly out of curiosity.
> 
> On 2026/11/24 23:36, SJ Park wrote:
> > Users could know some data attribute information and willing to provide
> > that to DAMON.  Introduce a new damon_report_type,
> > DAMON_REPORT_TYPE_USER_REPORT, for such user-provided reports.
> > 
> > Reviewed-by: Aveline Noir <jm5905938@gmail.com>
> > Reviewed-by: Lian Wang <lianux.mm@gmail.com>
> > Signed-off-by: SJ Park <sj@kernel.org>
> > ---
> >  include/linux/damon.h | 4 +++-
> >  1 file changed, 3 insertions(+), 1 deletion(-)
> > 
> > diff --git a/include/linux/damon.h b/include/linux/damon.h
> > index 38efa41b3d1ab..45c82f536da59 100644
> > --- a/include/linux/damon.h
> > +++ b/include/linux/damon.h
> > @@ -759,9 +759,11 @@ struct damon_intervals_goal {
> >  
> >  /**
> >   * enum damon_report_type - Type of &struct damon_report.
> > + *
> > + * @DAMON_REPORT_TYPE_USER_REPORT:	User-generated report.
> >   */
> >  enum damon_report_type {
> > -	NR_DAMON_REPORT_TYPES,
> > +	DAMON_REPORT_TYPE_USER_REPORT,
> >  };
> 
> Here NR_DAMON_REPORT_TYPES is replaced by the real member instead of
> being kept at the end as a counter.  A couple of other DAMON enums do
> keep one, e.g. NR_DAMON_OPS and NR_DAMON_SYSFS_CMDS.
> 
> Then again, quite a few DAMON enums like damos_action and damos_filter_type
> don't have it either, so I guess there is no strict rule.

The rule is that if something is unused, remove it.  If it is used, keep it.

The rule is sometimes forgottn and therefore we need to do cleanup.

> Was there a
> specific reason for dropping it here?

The reason is to follow the rule.

> My guess is that nothing needs to
> iterate over the report types yet, so it would just sit there unused.
> 
> And if more report types show up later, would you rather add the NR_
> member back at that point?

Depends on if we really need and use it.

> 
> Just asking to understand the plan, no strong opinion on my side.

No worry, thank you for asking the question.

> 
> Reviewed-by: Enze Li <lienze@kylinos.cn>

Thank you so much for reviews!


Thanks,
SJ

[...]

