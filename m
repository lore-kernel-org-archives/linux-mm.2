Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0BE6A606A686
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 16:44:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mI+cZ3mc
Received: by kanga.kvack.org (Postfix)
	id 0EF3C6B05B0; Wed,  9 Dec 2026 11:44:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0C6DB6B05B1; Wed,  9 Dec 2026 11:44:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id F1F0D6B05B3; Wed,  9 Dec 2026 11:44:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 8D2B76B05B0
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 11:44:47 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 1A2EA8047E
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 16:44:47 +0000 (UTC)
X-FDA: 85525018614.04.5923F65
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf24.hostedemail.com (Postfix) with ESMTP id 4EAD0180010
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 16:44:45 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=mI+cZ3mc;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf24.hostedemail.com: domain of vbabka@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=vbabka@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796834685;
	b=DcdKd67zml7x7zM/dkGxgwVVNWZ3RP345cGQDohGA1Zlb/MxbGxSnc1PyDjvWeZY7ttc1o
	YecJlLzp3zYvVNZ63cAfZYEl7LpijPRPuno4nQG18K/oyKGPPO5YOouHPrtLQ+fitTaEF8
	WRKovFiEPQEcK/jsYGQFHkPqW2toJaQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796834685;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=BzHJNKAco5Pv5YlcZcFeXoBwUxzYYrtPAZekMT8PHCg=;
	b=5gh+sLINC91efE1RUc6v3kT1NMXpRgHtVdwOVy7p2q4O9bmpkIzaPM210RrmEQEbJPnWF1
	3bjQNPTt1KLQfYnNQEUQLG+J+pXRuL/vfBvl3XAMr0dL3ZavKwUNkrH33djxcEk7WPqjKB
	GVOMsIZ9FromPD9OUKMeamtB/ACm6GU=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=mI+cZ3mc;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf24.hostedemail.com: domain of vbabka@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=vbabka@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id CFFD940C02;
	Wed,  9 Dec 2026 16:44:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 985981F0092B;
	Wed,  9 Dec 2026 16:44:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796834683;
	bh=BzHJNKAco5Pv5YlcZcFeXoBwUxzYYrtPAZekMT8PHCg=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=mI+cZ3mcMwD8/x8SXUpayOiyXCmIsZ5kq3Fj/EX5GgUo8nfkTV0ALKKMJOIZDP3iV
	 M3V5UiOlMLsz0lxvGci8T+r48v4f+GZzPQh3N2vxF3eTtfxQI0hAg21oHCBNfqR4On
	 gbxVxDcmTE7RRw780drhsOdcRf6VuuLMLqIEbscQPcgBAF8xA8shr9ROyT69ir85nD
	 9KfZ+sEevWzGKs5mxS7h2EUwRxOTVMBKGYz0YWEoFPieSqsNFH6w95QLP/UW87XV6c
	 rat2dgrX0IwNHQ4Q457mmmSSNTFq7TK6Gi+9N45BDjkcmHnVVoipw+MVLz+L2Ar9c4
	 2aE8Pt38NOVlg==
Message-ID: <76a137cc-5695-4219-892e-1e0f7afdf14a@kernel.org>
Date: Wed, 9 Dec 2026 17:44:39 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm: page_alloc: add no_partial_pageblock_steal()
Content-Language: en-US
To: "Kiryl Shutsemau (Meta)" <kas@kernel.org>,
 Johannes Weiner <hannes@cmpxchg.org>, Zi Yan <ziy@nvidia.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Brendan Jackman <brendan.jackman@linux.dev>, Dev Jain <dev.jain@arm.com>,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, kernel-team@meta.com
References: <20261208222127.3297234-1-kas@kernel.org>
From: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
Autocrypt: addr=vbabka@kernel.org; keydata=
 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
In-Reply-To: <20261208222127.3297234-1-kas@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: 9frzreygowxrh1zxz4u1qzg7odkaq3zw
X-Spam-Status: No, score=-13.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 4EAD0180010
X-HE-Tag: 1796834685-209392
X-HE-Meta: U2FsdGVkX198WBSOY1Bl8gAnCYeJDYqGc8hccpU9NW4VMC7fFUaKnq5pTKtDoeaDgS+3OxrgHgJ/lMKtq5V74TySjXlwYHPJF+ahNKCoLkWeCrkNgXOXFN5dUR+stFcRsMd+u7SrRg/esJByA7XhdCp7TqzhNnWt+FmoUjCTyfyqVitpqKB+VCKCxOPs9QxhPh0FoVY0l2uVyTfsRAKAPS7jcQUToDn8gLYyxsWLYsIeXWgKNtWva2mro5chP7laV2isqT8HEu36qIpHLGCJXAXcwPk44ptA7EpFc/Im3sZj+V2hecVhc7GM4msMgkEIM1ob9XJIq+txxG815UyPlqdCH02aA6qD4VWu83v0FofSxiGNiFNzAoIU5ttgj59F1KmMajxLKPd9iiQBqCpYyuWiltHfLKp3XGvaGBPAkMzO47r8L0b0AiRM4QJwnMbDdD60AqoXLQnk8c0AsmSGPtUcpoNK4zB2d3gsoBVXarjd97wYLk69RI8BQRm0I6+bbEEDjoJVZ0sPmZZk+OCnJrprMIcS1zR6ui30oOcnrq1jOwzCbO8LroX5HJ4c8Vi5Vl2CMkRb+PlVMxWoFytpeqd0tlN8nhUFFvAU0AjMLSSkeuHPzZ7OboAqM0rE/wiHE4wA6o+Ytg7/CzDcWCDUAR+2FD0IoVMtlnSbzGea6f5v8yCz9dv7N7X2ExXdgWVi0kmt9JUxwcLNnLp4sa4IDjAPOt1GHFEhUmkVNxw93XaRnkMu7uHfqLzvN/PWJzqTlRa2VlxYHJnWaJn1nGCMNrEArRby+qxDpZw6+/7X3hNZ6wExtLYtp/KplymcK/7O5H2nVtoA+q5UAsg4Nw/EPtcVQFdVWPcmCxBpZiwR/1XJCf/bFlnJysgSfJLb23L+30rlrB+OZJSPurk24yjZc/8T4XmStf/+3jGrsNBG/r7y52zJ7Al7k2OZny3E3Urvux4QMZa5pLlqs1V8R1n
 6nGz5PZH
 CcJ+T/U1pOyRFiPVvbg0PloQMhivoVcOhGyRxoOgq1YRxQH8sxrrLLFFjKEACgyMrdeBOjB2Y9ifyWW41avJ926R4pYJ7iIQYR4xRQ/cnb640ORE2f+7IJCcRJoE/CjgLxRRcIixmo26TU8zCdBdgedLb2CowLOvssO/i7ikvI7VXXxXHIJDOTsJh5gzPHIYTjsx/HznCn7dHjKyEp08WCXlW/8sQzsU6bHbFq8ImCs+/e7yN2tfygZfA8R8UMLDHBDwlW03YCKuVdl6LiAPc6hwxVn466N3zpXbmuTfiVjxVCpIfHWTow0LtwlayN2QjbBvf0U6LdCXDJB+HPT7L43NaOgLHJchTzcVk6A0vy031rTh2MyhfTagICzjwtLlhbUBS4n80ALQe+Hp5ll7XKQTslNQJ4luiLkf9m2UevmU6/31H3oltZ2NufjZhLVZI8r6zVJ9/iSf0Kg0o+aW4JtOdtFKCfke7aeZZXnTAxHMBZj52vcPVyHGXtkqksqOqnSp11xzKCTrPi6aTJDlAKGN1/huF3e43qEoK3vDeiQFtGx6BDJQbZiuLLB+58Sp2jTp5jV0NvBhoCZ8=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/8/26 23:21, Kiryl Shutsemau (Meta) wrote:
> __rmqueue_claim(), compaction_capture(), __compact_finished() and the
> two watermark checks all open-code the same test:
> 
>     (alloc_flags & ALLOC_NOFRAGMENT) && order < pageblock_order
> 
> It is one rule: under ALLOC_NOFRAGMENT, a request may not take part of
> another migratetype's pageblock.  Give it a name and document it in one
> place.
> 
> No functional change.
> 
> Suggested-by: Zi Yan <ziy@nvidia.com>
> Reviewed-by: Zi Yan <ziy@nvidia.com>
> Signed-off-by: Kiryl Shutsemau (Meta) <kas@kernel.org>

Applied to page_alloc/for-7.5/defrag_mode, thanks!


