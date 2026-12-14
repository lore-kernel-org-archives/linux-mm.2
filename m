Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BF3E1606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 15:50:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DlUN5et+
Received: by kanga.kvack.org (Postfix)
	id 944B76B05B2; Mon, 14 Dec 2026 10:50:43 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8F60E6B05B5; Mon, 14 Dec 2026 10:50:43 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 831AA6B05B6; Mon, 14 Dec 2026 10:50:43 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 659AC6B05B2
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 10:50:43 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 7F1AF802B3
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 15:50:41 +0000 (UTC)
X-FDA: 85543026282.07.2B86BED
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf12.hostedemail.com (Postfix) with ESMTP id D94D74000E
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 15:50:39 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=DlUN5et+;
	spf=pass (imf12.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797263440;
	b=grSfwO8Mo+giF5fhPI+XuzQGtyZAw+N2kP2hHiIf5ujI4ibM/V58R8H5WZLOznLuVYkSjH
	+akmLSWPL5J7pgZs2Hj1AFCcRKg6/QLfBGEWGwk8l7Z7F3oT9iYKB5tIZxfix15DEIqJq5
	LEIr06uSrdr50ySe9VbbxMtLehxe/qM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797263440;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=0U8QSUdrY8Nt6rokjTAAQ/xlqeZcHD+5leOqVr6w7uw=;
	b=x0fcbawNNBmCGy1n1IHa4V2JpSrOGGd03SDynlIwxLApj7Gco2vr913OFMb8biOI6+4CQ/
	lzzJm2KSWVUIDDOwYEnYn+QKJ0KpSW55OVO1nXa+cZEG+oqSm4JF77G05ohM7Vn4c38O13
	H5rkWrXnxoezi05WjJOG3BwTyH1Pu1c=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=DlUN5et+;
	spf=pass (imf12.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id CD3EB4386A;
	Mon, 14 Dec 2026 15:50:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF8921F00936;
	Mon, 14 Dec 2026 15:50:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797263438;
	bh=0U8QSUdrY8Nt6rokjTAAQ/xlqeZcHD+5leOqVr6w7uw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=DlUN5et+2S6qTWFZ5sGbMgS8Bclj/pqteH4RLZyu5K2H1WtwHHKriibq760NmpB3j
	 tL5m/+k9eh2i+wE/xGR5yeWu/KnRfu4b/D7RmcKcvhjIicNG018lv4z5TxsFnPmEfx
	 rHWlopLF0YvZM2UeMTlQmmFzmJsgDazdMO6p1l1XJwQ4HdNqPd1LtDYFA8fC4PVGp6
	 hQ3kVpEJsRrFWaVpXCRF7ku8xOQJ0gecpeKqE/CLYZGwGCRCcCH1qXZwNCQTfRIyQG
	 NWCq3XN4TA6yS79xIaWbslt6ydxfDaZx5ErLjPbwY91I/ujNZLe25XxfhFtDYLiIqS
	 vBm+BJPh2OZzA==
Date: Mon, 14 Dec 2026 17:50:33 +0200
From: Mike Rapoport <rppt@kernel.org>
To: Gyokhan Kochmarla <gyokhan@amazon.de>
Cc: stable@vger.kernel.org, Andrew Morton <akpm@linux-foundation.org>,
	Uladzislau Rezki <urezki@gmail.com>, linux-mm@kvack.org
Subject: Re: [PATCH 7.3.y 0/2] mm/execmem: keep the ROX cache huge-page only
Message-ID: <ayAQSUMuGCka6DRn@kernel.org>
References: <20261120174745.3785179-1-gyokhan@amazon.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261120174745.3785179-1-gyokhan@amazon.de>
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: D94D74000E
X-Rspam-User:
X-Stat-Signature: upa8pgzoaajpqsiq6da53oqtd8s8rw14
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797263439-487974
X-HE-Meta: U2FsdGVkX19EFsjyNEO1+vf2wkf1ZHrpDVfjBPIjbjIrO61Vn4UmJrhpm2/xkMCl/GBguGVkdFyOC2Zkhlwm2RjR3b7WnM5CaLjzQ5ZYvRZgIUl+gTEx5ZDIaoxnm2nMSBaRRye97L+3XX+2UCtUTu8NHJaEPcRi8FuaMGgKrv3NNI7UJwfnKlPOXTUshLrlwNvgO4BkqsecQMXKV1dee9SDHgNAKxdMs2B3vFwKhFWe/DSPqxjBUhvfAmgxux9I+2joxtKvENEOOChe7zGeZWl1gXhgtuCtA6rg3K8UNqOjIxt2YUMqw8dtUq7GddcHHNNNlzK6ZJMZxHXpd/doShr5XimsDCLV7LDCh42yVILBIwEOCyVOgg6KFYMRQxnUO3dj9AwEtaqdVUyXEUeuA2D/wG+EzwH1O5vPRzvWuqZA3DR/Y0ignXPigcrjTXX4soVE1wUgsXzr3Cbkc9h+KdF61Cpgt0wip9TaaIdTHS/k7FXx1o17s5mvJp/kaKhlPSDW1rxsvLH/8QPmyAZY7f35TD3TRfPFOkqHpjsbXCOxzLpBRjmodRvufVPnMdKbayiGkpRvPbA/35D66NbxmTDIzoJ7zQ5lhQeeiAT2QvmIWLtUIIfhdhfftXX0v7EZJdRvxN0GsMjLt4X68joVI4/EM8wAv29vF14tZUQgJczb26YGWgfsUug89GW7S4R5uobvoQGeDcZJQmL1P5UgQGgKF//tQbkq7AEff/nkR+cH/jR9I1fhrRzs4xperB2qOTV5/PpFxkDw+NxLs96eLNXLTuhXTHrtrvET3a5B3n2JofKKXSPhjd60BFKZJBXsnzMWfxi18svUHBCBxjZbN1jYbxTRaerO64qj/b9+MzZLVDpI/KRvcwb3DAtvlIP3Yj40+ekbID60fy4wCeIMLiexMSrWoMEW4DCyxgsvvm08C92ol+IhyqS3fVCkghRYbaAG3l5pdSbG0m9PV9v
 gMW+QlNR
 fY9E/VM7bC7VGmXsMbT4XnKBGnKMp7Caj6iAnTVvrZEWJeZwx/vuegaEukrHKl1c6MIF2KumEQWroN5IT4qZZ5SSDrWcScjjukeDouuCDuLHHYCNkK5wvn3zx+GEtiSqbSQvKe47gkkhyc9/Q0fRoQiq/UmKKPHHexjuA0AA5HYqe8aH63ZZuzMl8y9gsa4UD7nSTZq0WUwEjYnrd1jmZFucLdThN39rMoye+pkJtVrF4mqB0vsDrmyyA+2HXKGC78qxMCcvwKZ5JRGVmWTdwi6EI/htNdorggGq981dcADL26g9J5fdWu+htJlNCJa7juTiQBwP8izPDQglbl13CCSaeE6WPpCBSH6JSgG6LIK/uKXbvy76o7NEYZgg3/25l89HgMpYTbb4SmM9A0INIdHH9Q9bqAZqBkVISnXdg36RbCYDeQioThvzgGaWojC8iiN4ygcLNM224YVYEL/v+ZBfZMq+t1SA1TPg4ngugByWrjt2+Tq55yw5hmw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Nov 20, 2026 at 05:47:43PM +0000, Gyokhan Kochmarla wrote:
> Hi,
> 
> Please consider these two mainline commits for 7.3.y:
> 
>   d80773cedde2 ("mm/execmem: handle potential allocation errors in the maple tree")
>   569db54d8b7a ("mm/execmem: make sure ROX cache always contains multiples of PMD_SIZE")
> 
> 7.3.y does not have 4c4b2ed5b783 ("mm/execmem: use
> VM_FLUSH_RESET_PERMS for ROX cache allocations"), so both patches keep
> the existing execmem_set_direct_map_valid() handling for cache chunks.
> The uncached fallback is freed with plain vfree(), so it uses
> VM_FLUSH_RESET_PERMS like the non-ROX path. Each patch documents the
> change in a [ 7.3: ] note. Mike, if you would rather have 4c4b2ed5b783
> backported as well, I can send that version instead.

There's not need to backport 4c4b2ed5b783, it would pull in set_direct_map
API changes in all architectures and execmem_set_direct_map_valid() does
the job.
 
> Gyokhan
> 
> Mike Rapoport (Microsoft) (2):
>   mm/execmem: handle potential allocation errors in the maple tree
>   mm/execmem: make sure ROX cache always contains multiples of PMD_SIZE

Acked-by: Mike Rapoport (Microsoft) <rppt@kernel.org>

> 
>  include/linux/vmalloc.h |   1 +
>  mm/execmem.c            | 109 +++++++++++++++++++++++++---------------
>  mm/vmalloc.c            |  15 +++++-
>  3 files changed, 84 insertions(+), 41 deletions(-)
> 
> 
> base-commit: 988117cc1bb17338c586a4e21ade88b5397eac33
> -- 
> 2.50.1
> 

-- 
Sincerely yours,
Mike.

