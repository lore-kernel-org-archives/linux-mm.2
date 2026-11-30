Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E3294606A338
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 07:17:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=kAUpjUy2
Received: by kanga.kvack.org (Postfix)
	id AD5B36B05B2; Mon, 30 Nov 2026 02:17:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A868A6B05B3; Mon, 30 Nov 2026 02:17:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 973966B05B4; Mon, 30 Nov 2026 02:17:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 7DF296B05B2
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 02:17:26 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id F29DE1208BB
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 07:17:25 +0000 (UTC)
X-FDA: 85490929650.01.356D339
Received: from out30-98.freemail.mail.aliyun.com (out30-98.freemail.mail.aliyun.com [115.124.30.98])
	by imf28.hostedemail.com (Postfix) with ESMTP id 44765C0005
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 07:17:22 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=kAUpjUy2;
	dmarc=pass (policy=none) header.from=linux.alibaba.com;
	spf=pass (imf28.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.98 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796023044;
	b=BRTzAq6dWxBZzAVhvCyvQ28FaljYOXlN7Bc9wqAMlNkzMVysov+829KA3GY1h2v++wjQsn
	CF4XDSpoNHz0c7JTTIFeNqfbSY5WL03kj0M7v6/7rkEKDyFnD/LciZJk9H02S3wTkEc7iA
	PCKh31j2yiKk3+gp+XslI8cPslGXqT0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796023044;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=YN49Xb+Tv7VRdVbxdHXtANxAJLSy8m0ui86HnDgP58k=;
	b=c3SoLJKEhm+eYhaEHTWO/KyYznP39jzmDvT9F5AokhM6zSdSF8RWya9WUmGJGDca7ezT/Q
	DH+neFRA1O6pd04TQJM20iHFbzyNGwzg51disrSQ/XLFkKQqyqTVOK0RQiCKnpMcXsupSS
	xn1RmQ9IEu/Zp3q4Q9tXSa5qB0s6zEw=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=kAUpjUy2;
	dmarc=pass (policy=none) header.from=linux.alibaba.com;
	spf=pass (imf28.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.98 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796023039; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=YN49Xb+Tv7VRdVbxdHXtANxAJLSy8m0ui86HnDgP58k=;
	b=kAUpjUy2EoXe3B/buNDZnsPkhePEJ6uBK/gvpNrBytyIDTIUSZj1DIrgMP32Y59iv7ezEBMPHtPmM9D8N7PAQ0WKazYSAbp+/nlsjGZ6nLpu/8P1sJM2KtVLRR8sr0+P26VZ6KoMzOxk7gdtpCvnxt2eih0q6w5VtvsY4k3Ra2Q=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R101e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037026112;MF=baolin.wang@linux.alibaba.com;NM=1;PH=DS;RN=26;SR=0;TI=SMTPD_---0XFgxsJQ_1796023036;
Received: from 30.74.144.138(mailfrom:baolin.wang@linux.alibaba.com fp:SMTPD_---0XFgxsJQ_1796023036 cluster:ay36)
          by smtp.aliyun-inc.com;
          Mon, 30 Nov 2026 15:17:18 +0800
Message-ID: <fa878fad-3936-46e0-8dc6-65be23d8dae7@linux.alibaba.com>
Date: Mon, 30 Nov 2026 15:17:16 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/3] mm/khugepaged: allocate page tables with NOFS in
 set_huge_pmd()
To: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>,
 David Hildenbrand <david@kernel.org>, Zi Yan <ziy@nvidia.com>,
 Andrew Morton <akpm@linux-foundation.org>, Zach O'Keefe
 <zokeefe@google.com>, Hugh Dickins <hughd@google.com>,
 Lorenzo Stoakes <ljs@kernel.org>, Kiryl Shutsemau <kas@kernel.org>,
 Dev Jain <dev.jain@arm.com>
Cc: "Liam R. Howlett" <liam@infradead.org>, Nico Pache
 <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>,
 Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>,
 Usama Arif <usama.arif@linux.dev>, Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
 linux-mm@kvack.org, Matthew Wilcox <willy@infradead.org>,
 Jan Kara <jack@suse.cz>, Johannes Weiner <hannes@cmpxchg.org>,
 Rik van Riel <riel@surriel.com>, Song Liu <songliubraving@fb.com>,
 linux-fsdevel@vger.kernel.org, stable@vger.kernel.org
References: <20261127091344.113688-1-azpijr@gmail.com>
 <20261127091344.113688-3-azpijr@gmail.com>
From: Baolin Wang <baolin.wang@linux.alibaba.com>
In-Reply-To: <20261127091344.113688-3-azpijr@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam02
X-Rspamd-Queue-Id: 44765C0005
X-Rspam-User:
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: 37pif16c9qy5ry3zuexhge47hwfz77pe
X-HE-Tag: 1796023042-583476
X-HE-Meta: U2FsdGVkX1+fmKcu2HZ+byjoq/0e17gwBaPI+kmXye1gGMmIj7LAYNPo1Q7M3grerfGgZSz0M1vooZGpVqVaa6/3V1U0/JPSDAZGfaYbBnNTs9hOG2Tl4ckQdSRTs3qoPxmYIFLm4jWg8FhfEaAdGxUBcM8DcBV+ren88cQrpqgkG/E6YV8sR/LRamxCuUYydMjfZgJTKfozcmEfQwgvWFxAMNijIWousWnaWTod7ykVFhGD/YSfCOd6fUqbfTsrsT3Cz5kVnanxZbbxJDR6I1jiEi9gSKuV40I3cA06xQ9+r7Z6bbFWwcMZRvkqNSAK0/8FOxNunxwGMgwlUm5uJ31hSPhaEji2R1OoDAuAGbg9NFLoYqaoAV1QJtfwXXBjxJOiCVPQD9VgzBWowsO0lCA8C4N/4yFMCpB89oyiEP0jiF3awVHEZwyzFGQKRtOQM9pJyws29kurG3Hy86cQqfktfHHqFi8ZoPBZmGtUAgSi4nCldDHVk08BGHtd9Q2PL/N78TvJUUfB4xL3r2w1HI8WElI0s1F8uxecz6sJZh8LwgCLs/jii/Q/jy6Df5knVK2SjaostAEvmtFuoPOKUiHCjVa66QEh1JXzcqCud//A4oVV9jsrW3JrWjCRiRo2610Az/inL7X41YectacBljTPvIO2zKDBUwthcIgFVvtTPrqrf7uK2iZW+7jrL7SvPNQCsOuO2nWuFHIODlKK7y3H2rlDLdO2VrgMiwAHeZd6eikil5T9heD/Y2Zqyf+6gFkveoo3Clvj3WnLjxhxY725JVbtQ30KzVOEBDLh/VG8D2ImrF7/p5cVWQHKqGVJYGQHK7piRF89OFPc1cUSOjEMpnjUEiHJOy7FjRqycUNkaSTktbVY6A7vxOpHlrqG0l+pEDCYPGjOfDVC7hJfeq4zT0R8tvnxtbtS1KsWl/knLdqMzbvnJD2vWCbweQgtFGfHqLs8SXc+gLQeLA8
 FMTYHoB9
 RapTjnWUalr0L0Rx47nDLZsEv/7Utgs79a9ijP2rV4cVhjgTDO3sLEfYAnhdMs4CARB+KAXiGb+BS8XFASjKOL0KFwMoK/J0AyvfQGjKRueFHDaDpIZ06RhlG06D9s0MfSvrS2stviPlMi4WsfheQ5fn1RfpdeTflQQjxZefi3UKPlbS9rLFdrkXIZRsl6NSB2Dog8c4V1OQg6bClvxr2ifwqxa+P1fS6MCV0ET64gjjjeYY+LVUt6VV7E4++zXcQtAK7XmXDj5IGDNAfdwllP0MRKP7VI1WmD9Oh5avvPrXtmj4riPsQIT9xBp2o+GYjKeyRWTB2+NQKllvblGvp0SopjWHj1w0wEcl4Xn+bKxXNpCPmj8eFTAS3nm9FdxUbzRJJJPpmf9j/dKSItD6YvBaRhDEKLm5CNdJP/WbQ5xWIfyC4hEnB70+3un2yACIeOOqD310JK6VR14KXnVnAqvCi/9A/vc5EKKN3zn8jTEjsDM60dTBLqJb7Sfg1NqwT3rMWDe0XtRFLel8r/yModoXP8hhgv3DakVF08tX4j1uHfLL6sRKdRkg+hZto02iwBlMB8pX+qCzZeWN89blxUvt8PfVci5yEGooEhQvhCUpT4w3UV6qSN43C1cW4ruFuHgfF
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 11/27/26 5:12 PM, Jose A. Perez de Azpillaga wrote:
> try_collapse_pte_mapped_thp() calls set_huge_pmd() with the folio
> locked. When there is no PMD table, set_huge_pmd() allocates the
> missing p4d/pud/pmd tables there.
> 
> Allocating with __GFP_FS while holding a folio lock can deadlock in
> reclaim. For example, memcg reclaim on cgroup v1 waits for writeback
> that may be waiting for the folio lock we hold.
> 
> Allocate these page tables in a NOFS scope.
> 
> Fixes: f8a01513f574 ("mm/khugepaged: do not fail collapse_pte_mapped_thp() on SCAN_PMD_NULL")
> Cc: stable@vger.kernel.org
> Signed-off-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
> ---

LGTM.
Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>

