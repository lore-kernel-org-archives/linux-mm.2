Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7D8E2606A336
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 06:39:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=wdWAi/2p
Received: by kanga.kvack.org (Postfix)
	id 6AD606B00EF; Thu,  3 Dec 2026 01:39:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 65E166B05B1; Thu,  3 Dec 2026 01:39:28 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 59B546B05B3; Thu,  3 Dec 2026 01:39:28 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 38EA96B00EF
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 01:39:28 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 210831A05AC
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 06:39:27 +0000 (UTC)
X-FDA: 85501720374.10.BAFBFE4
Received: from canpmsgout05.his.huawei.com (canpmsgout05.his.huawei.com [113.46.200.220])
	by imf16.hostedemail.com (Postfix) with ESMTP id C983E18000E
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 06:39:23 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=huawei.com header.s=dkim header.b="wdWAi/2p";
	dmarc=pass (policy=quarantine) header.from=huawei.com;
	spf=pass (imf16.hostedemail.com: domain of linmiaohe@huawei.com designates 113.46.200.220 as permitted sender) smtp.mailfrom=linmiaohe@huawei.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796279965;
	b=eaDC0GpgoZ4NEK3RW8/jhY4sZeg+iOBtkMjI9GavdbqZDx78aF0DCJtiwB2SmTjNAsh02Y
	FS3VA1Ww/gIjXPeHk55unl3F257RaikmwF3Ef9t3mo4GqXImPRxaOvT7nY47gjV1U63uUU
	EPZwtN8VifZ6AD3tsrqwj3QeP2arK4U=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796279965;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=h0E7gtvwDlU1s0XQQG4E9CfB3MaDFbZYJBgfnFlzdLs=;
	b=C9Aa4yaLhNrxYNZrF9Y6HUtkAx99AIVsT+aUghCS4/6P4L8OsvJN8wifKao8gS1oK55UdO
	XozlEu4JPZxszY0A3RHeip2t6w6ZknfFCtKZjjmrAJY+ISIejYNDVFMoOgo7ObWq/vn4fK
	Hix1uMeLtiBR1QEjiWk3bLm+sDwdM88=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=huawei.com header.s=dkim header.b="wdWAi/2p";
	dmarc=pass (policy=quarantine) header.from=huawei.com;
	spf=pass (imf16.hostedemail.com: domain of linmiaohe@huawei.com designates 113.46.200.220 as permitted sender) smtp.mailfrom=linmiaohe@huawei.com
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=h0E7gtvwDlU1s0XQQG4E9CfB3MaDFbZYJBgfnFlzdLs=;
	b=wdWAi/2pUXzoSlbdjLQT+MIqc6iUuPK2rRmnFgoqMGQMUUYMbCBkDQIkvShkw39+BUgM2XiCU
	ADibDmnIn2ijz8bow9tH+w2UU88nbRnU56My5aGHAlnXP+hH4L5aRCZynPAfqPaLeTlUtoY6NYB
	qbL9LYbluSxDZJmr+Cu6L6g=
Received: from mail.maildlp.com (unknown [172.19.162.197])
	by canpmsgout05.his.huawei.com (SkyGuard) with ESMTPS id 4jg4hQ3P5Lz12LG5;
	Thu,  3 Dec 2026 14:38:30 +0800 (CST)
Received: from whupemk100004.china.huawei.com (unknown [7.152.185.74])
	by mail.maildlp.com (Postfix) with ESMTPS id 0D60940579;
	Thu,  3 Dec 2026 14:39:14 +0800 (CST)
Received: from [10.173.98.163] (10.173.98.163) by
 whupemk100004.china.huawei.com (7.152.185.74) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Thu, 3 Dec 2026 14:39:12 +0800
Subject: Re: [PATCH] f2fs: let memory-failure remove poisoned page-cache
 folios
To: Kurt Lin <lylin1023@gmail.com>
CC: Andrew Morton <akpm@linux-foundation.org>, Naoya Horiguchi
	<nao.horiguchi@gmail.com>, <linux-mm@kvack.org>,
	<linux-f2fs-devel@lists.sourceforge.net>, <linux-kernel@vger.kernel.org>,
	Jaegeuk Kim <jaegeuk@kernel.org>, Chao Yu <chao@kernel.org>
References: <20261202-f2fs-error-remove-folio-v1-1-645aef601439@gmail.com>
From: Miaohe Lin <linmiaohe@huawei.com>
Message-ID: <45aac4ce-c2f4-f513-4f2d-958c729b0db9@huawei.com>
Date: Thu, 3 Dec 2026 14:39:12 +0800
User-Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:78.0) Gecko/20100101
 Thunderbird/78.6.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <20261202-f2fs-error-remove-folio-v1-1-645aef601439@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Language: en-US
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: kwepems200001.china.huawei.com (7.221.188.67) To
 whupemk100004.china.huawei.com (7.152.185.74)
X-Rspamd-Server: rspam07
X-Rspamd-Queue-Id: C983E18000E
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,NICE_REPLY_A,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Stat-Signature: mhb9sprxjxs7enoshm9hxr6grcyg8t6q
X-Rspam-User:
X-HE-Tag: 1796279963-215524
X-HE-Meta: U2FsdGVkX1+sJWQueQlv7qdKKarzHbZ2sLKfSIyW0E1PpCcBeEBPvDGXa5R6nr48Zh/h0xuGnUqlFuYamSLv73rtAHSqBzrb7T+tNHDHNIntO8L3/jcAXYg3Nvi/1AJiYZO/wa9Q4Y3NUz78F5unhcFTSkCDTcTetEs7MSpgaQcEP9OnVWkVIdw3ZWPBYDMPwuWLfmUauJvNdwynxzytLztYam5ZfYymJqRMBYtZdJXZXds+Ic2H6WDwKc8uubXx01tHBU/h0UdZHr9NUbBL/vp11v909GFN3z+enev8NVmvf3DjkRfbePsYOeGQ1h/cZ0G2QMwFcJV/FYrMIYMUlt1JaPt5wACDugYzXfW9zQ8bkloFGlhVk5iSClEFeUXYTZtVWhg/p6GxH1t/f5fj56YokavdKyjnvruYmErBykedCHUiq+w7uWcUPUAcCABSomEmYogaLJhLWC6+YRfTE2F4fvhOyTnJBDIFbkwoYOt67HBuNUVEire/gQC3bQh3eNb4snRJOVI5AoseQOOIW1oDdkHnMmAAZV19kzxAd6iVvd+C4nTNCGUtSgaKhPzv7UKFrLNWS0cig4ngjL46c6J0C1nNVxOxE3xzUqngCaj4m/6dJrioYf1EpyPPxBbEOuH8r+Hsoy8BoSkFv5dqWXcCKKBLbomtoDl1gtIfXgG+FuiNYoNmV0LUx8FeFQ5iXpEuZtwJmZ2zxppQjFP+shccD7LrHMv1a/D5re2yjZkS6BUL3NVbiyZk40yEQsviYU7WcuCik334dfsaa0MZRkkkJyob0Aid/JAY8iNU1eefQ8BTMB1WnrOQUZq/Vd0EWeN7xI3W0nLUAHkU8lILxpzgGRaLxLfmYgF1ZdyTAqofcMVg/cmmixdVgG8LnPVLh9NcSAwLAR/mC1Mv6P/gdkTPsYEkCjzLe1rW7C03GEupy3VNklIT9H4aDdB0avbn3zFWZzAn0+OGrkq6a1l
 g6ivaAA/
 zGuCZNmnS7um1cHXXW6qPZJqkKtW+PtkeyOdDT6glyZu8H4880lEqRn5RqqJJacSj0bFVVoFGP6x7PiF3DwIABvzAfnKbSyarUiU0wP/rdM6q7hmcxG9Num4MLi/jUGRJBFFx24g0pzh/dn7tedvqtKsyBGxkpIoTdATw0Dy+S7kDd2b6V6ox2wrWcu/zOgsCsxc7jXs/qogwmD4X65nCUh+U8MF6ZDJq8qeKEGmjnJIgNUTh/M/p06sqobMfXPOnsMEIy7snP7TWiVZ6gPHYw6Gyrgd9yxVVIHxmXhwPjZffqHqmwS+nik8ajN7yXFo/PGPLV1xUzzpN8LbYdLHwMURPkXEVQMs5G29XtMCOZ2RokXyxkqTj3/Q5/RCnaEYCLc0t1CcGKlAIggztxBC3rgu5244EFVSC48JDivCplGp/mxDka+5PFMgAUPNqNy6ZDFlbvS0WufkvBQBA3kooSPzy7SqXoTr98Ev9MvM1RJsUwXORTXRrOJ8uwY2vsRK/9rshGfChBa2SfW3rls/ClWpXLcLjr8HptZ5rgSvXBLY4JHk=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026/12/2 1:15, Kurt Lin wrote:
> f2fs_dblock_aops has no ->error_remove_folio(). memory_failure() then
> falls back to mapping_evict_folio(), which cannot remove a dirty folio.
> So when a dirty f2fs page-cache page is hard-poisoned, recovery fails:
> 
>   Memory failure: 0x6289: Failed to invalidate
>   Memory failure: 0x6289: recovery action for dirty LRU page: Failed
> 
> madvise(MADV_HWPOISON) returns -EBUSY and the poisoned folio stays in
> the page cache. read() keeps returning its contents without an error,
> and the next fsync() writes it back to disk before reporting -EIO. With
> a real memory error, the kernel keeps reading the poisoned memory.
> 
> Set ->error_remove_folio() to generic_error_remove_folio(), as ext4,
> xfs, btrfs and others do. The folio is then truncated at the time of
> the error, and f2fs_invalidate_folio() drops its dirty accounting:
> 
>   Memory failure: 0x742b: recovery action for dirty LRU page: Recovered
> 
> madvise() returns 0 and nothing is written back. fsync() still reports
> -EIO, and an atomic write with a poisoned page still fails to commit
> with -EIO and is rolled back.
> 
> Found and tested with the help of an AI coding assistant.
> 
> Signed-off-by: Kurt Lin <lylin1023@gmail.com>

Reviewed-by: Miaohe Lin <linmiaohe@huawei.com>

Thanks.
.

