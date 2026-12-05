Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3B8B7606A31F
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 16:42:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=brtlaCBF
Received: by kanga.kvack.org (Postfix)
	id 58B5F6B05B4; Sat,  5 Dec 2026 11:42:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 561C16B05B5; Sat,  5 Dec 2026 11:42:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 49F716B05B6; Sat,  5 Dec 2026 11:42:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 18E736B05B4
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 11:42:13 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id AF40714031F
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 16:42:10 +0000 (UTC)
X-FDA: 85510496820.29.820F7CF
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf27.hostedemail.com (Postfix) with ESMTP id 0392040011
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 16:42:08 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=brtlaCBF;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf27.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796488929;
	b=qqinMGJv0U3BpUiOanhYw0s3SIJ0rHkh5TeRXkOvvvWv+UBLS/x+1U7pgtV2POr371C/Ha
	4KuBGHCYpktrjajeImT//sgoa8oPLWt1uYGlzZy98XiM4N185A4OuSDmWLc5Na8eUkzHRp
	rjaR/SlOPXLXttHs3zGz6nwnxMFSJqw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796488929;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Fkpo3CQB2LtdGcWjUfmPi/uMYgFcJkkjbEYeEl1LSc4=;
	b=xICqcls2QsqPDfEkaxFFfiYHAXWuQnUnaMU72a2bU7QMIf9MXYGyMdK2sWeeJFRuEdDajo
	ZbVo/BrH3Td85lKNt//glIGrOmKKXeDfjj+kv88Zvx/9Rbt/onv6Pd97aWOaGumDJAmb67
	410OTEEhohJ0Tiazh8fNcgA9KLi/OqI=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=brtlaCBF;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf27.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6053C44E40;
	Sat,  5 Dec 2026 16:42:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E4AB21F0092B;
	Sat,  5 Dec 2026 16:42:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796488927;
	bh=Fkpo3CQB2LtdGcWjUfmPi/uMYgFcJkkjbEYeEl1LSc4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=brtlaCBFNZARzUM1twdKV1svLfwkPq0ky22c8guzCiY4NZMLf9T8lLp66h8gccERP
	 FxQzAmG6/13+vrF3ZvLM87G2XrLEZpBsKHAGR+UDBbJ94bMl7gcXU/YOJMUPYvlVub
	 Sy48sa/FDYSYxsZQYRsra/DMSpd8brunlMTFzzltGziBYow4KiumR7vUCWmaNDqh0l
	 KYHqrTMl1XQCdB4jeOSfT01dHSvEVVXrsJ/6qGjrVRVYcIZwUgGPsn4bvBMwu08Hbp
	 qpyc8GjMXTqHeIEz1pXrybfqqA04A0VHqlJEIpbhyHWXoUFIqIraCJkcEamSxehgxn
	 aKnuEtth+HpXg==
From: SJ Park <sj@kernel.org>
To: Kyuwon Cho <kyuwon.cho@skku.edu>
Cc: SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Quanmin Yan <yanquanmin1@huawei.com>,
	Aveline Noir <jm5905938@gmail.com>,
	sashiko-bot@kernel.org,
	sashiko-reviews@lists.linux.dev,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: Re: [PATCH v3 0/4] mm/damon/paddr: prevent address wrap in action walks
Date: Sat,  5 Dec 2026 08:41:58 -0800
Message-ID: <20261205164159.91929-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1796405525.git.kyuwon.cho@skku.edu>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 0392040011
X-Stat-Signature: khq8nuobggordhgybug1311xgqs9hdni
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796488928-427719
X-HE-Meta: U2FsdGVkX1+Lotr4L+KB/Qje45njvd38/qikzYPGVr6hnmL5ht3z7wybolWqLtOwENuJpF+tSyW/RjbbhAx/6eYNYnq6RmDf5uPQZlq9kNm+MigU65IH9v1JmxS2RbdBX2G/oxn/nO6aaaZZGd3lIYqYoPUhAxtva6I4DiJLthjqFsTpWDbW6pCB0+Wbz3Z+64WeOBj+hTFD0tKlJcffX9XWIVfepcdzQVf6lzInppgSCCcgZK9yw/1pU0GRkAJWqFwq25eObogdjNpCXUR/Zg2qXmGT7AmVd2bboeO6qniGHdA3k2NN49JqHa7+duEa3ZJy0ziFICDPdtG7GEv4j1db2A6SYBjBPDaFoMaXk8W9U/arKzzCmbj6PZ3Fq9Y+puqWFFYhVOOz0sib4+RqHlC4C87VEMBXo+bRQI2GyznxRQ9OPaJtXW/QdwRUyP2AdP5vGzeSi/nDG0rKh8ts2WJFDZeW1M8f//m04TFC+rX4ecjUN1Wxc2PEvcnpbnXmqQegAbdYR0ltlkAVlfXQ8J1pOLLiQrxgESL42+gkpXXFJzSDo4xfBLb+SApmaFEIwbCT5El8tPU+g81BQU+uR479WiB7VHbstkFYXWfrLNCs8ZRdan6JLoJEoJGpBY95HlfE65o9KrdJ1DnNygx5OSZBD+vI0THfc72tvtmn+/syICzMHKB0qCNEORbiAKhLsQgD6g+5skk0jzp4FPGj94fbhELt1uEqHPcF0tCKSw3NPA8St83oxPro4zW/SQ17HhZ5OnuNNXFk8yjbtOVDkSpxOnE31QKEmBcxhrZAJxEbPnMI0KrEudPvYqXzslHYNy0N7+wciFxNz6AVjl/AZUiHhvMIoKHDmner5Dj45ztLkKGSY/coopxL4EnbynC1h9XDppOkViVly3yn6fGJWav/HI/Huv8t3Nbz2WSOC4SMmx7VNtoPfVqw72LtFTZUOTN33QO5a9hNwB4a5JJ
 0UOpPRS0
 F4PbxCv04H4Hqsv5+a4b0t5UfNeu52+gjQFMBdhrTHqXl8wBR8T/ouDhgmhClEZ/xVCNAz+uYa2ielj1XhuVAQSlebz+uxbkDNBfYNKjbb4UsiYcUAtO54yNPCNR0aW4WPzfBoYWPFaSdIXC3TG13kKGkaxt6PL2SbO3JzCpH6PITTrYUTHpmPs8i9x6p0ER3KsDcz3pB6vM97qXLWhogjIWUiq0AEkledyFXLQWMjWunkoWEbZkpa4jRxuTECLSfnVhosbY0VJExYq45qFDJrlAB0vTbtId9OUaruD8Bqix8DaFQ8U7J6/Ae/6pkt+m7ChXxx9PHi92BA+hjvP+wVLSn7uF6TxVtXykBLmNxMzGKadwCmfCgJ5kulHx+1GnsBzsO+EPcqDKgEVr1ZDExPq/xIfQFyJ1ZIz7IBkwiyY3upRaq6t0JapWfXfG4fgAkdIg+b5kelV2Txtm0wdf3NhJJ3cmRHTM73Uz1GnIQrBnRNtwR5nLjP87K9DS/rID5W/Jj
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat,  5 Dec 2026 10:52:00 +0900 Kyuwon Cho <kyuwon.cho@skku.edu> wrote:

> The four physical-address DAMOS action walks advance a page-aligned cursor
> by PAGE_SIZE or folio_size().  If the physical end of a region is near
> PHYS_ADDR_MAX, either addition can wrap the cursor to zero.
> 
> Depending on where the wrap makes the loop restart, and on the folio
> states and sizes in the address range, the walk can repeat multiple times.
> In the worst case, it can be infinite.
> 
> As a result, kdamond can affect unexpectedly much memory and consume
> system resources.  Users cannot stop it because the busy kdamond does not
> respond to DAMON sysfs input.  Regions ending near PHYS_ADDR_MAX are rare
> in practice, but the consequence is severe.
> 
> Calculate each converted end once before its loop and saturate every
> PAGE_SIZE or folio-size advance at that end.  Keep the fixes split by the
> commits that introduced the walks so they can be backported independently.
> 
> ---
> Changes in v3:
> - Restore the impact description, including the indefinite repeat, using
>   wording suggested by SJ Park.
> - Hoist each end calculation before its loop and fold the separately
>   posted endpoint optimization into the fixes, as suggested by SJ Park.
> - Correct the Fixes tags after SJ Park noted that the pageout tag was too
>   new.  Aveline Noir identified the commit that introduced the pageout
>   walk.

Thank you for doing the revisioning.
> 
> The separate endpoint optimization can be dropped:
> https://lore.kernel.org/all/179636379461.1106205.7227742056101745798@skku.edu/
> 
> The v3 plan discussion:
> https://lore.kernel.org/all/179640027323.1616253.15840107925779563493@skku.edu/
> 
> v2:
> https://lore.kernel.org/all/179636379461.1106205.17118044826561378975@skku.edu/
> 
> v1:
> https://lore.kernel.org/all/179614474316.1073623.13833808548597202010@skku.edu/

From the next time, please add changelog for all previous versions, like the
doc [1] suggests.

> 
> The issue was found by an LLM-guided test generator that we are
> developing as a research prototype.

Forgot saying this to the first version.  Knowing this kind of context is very
helpful for reviewing.  Thank you.

> 
> The sysfs test case was posted in the v2 discussion:
> https://lore.kernel.org/all/179640027309.1616249.12163670586345074790@skku.edu/

Appreicate sharing of the reproducer, too.

All looks good to me.  For the series,

Reviewed-by: SJ Park <sj@kernel.org>

This patch is applied to damon/next [1] tree.  I will repost it soon (~1 week)
as an mm.git merge request.  So, no action from your side is needed for now.

[1] https://docs.kernel.org/process/submitting-patches.html#commentary
[2] https://origin.kernel.org/doc/html/latest/mm/damon/maintainer-profile.html#scm-trees


Thanks,
SJ

[...]

