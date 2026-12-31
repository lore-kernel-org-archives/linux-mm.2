Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4363F606A695
	for <linux-mm@archiver.kernel.org>; Thu, 31 Dec 2026 03:22:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=BvLI1V/t
Received: by kanga.kvack.org (Postfix)
	id 57B126B05B1; Wed, 30 Dec 2026 22:22:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 551986B05B2; Wed, 30 Dec 2026 22:22:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 48F3F6B05B3; Wed, 30 Dec 2026 22:22:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 2A1F06B05B1
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 22:22:53 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 919F81603F5
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 03:22:52 +0000 (UTC)
X-FDA: 85602831384.07.B3348A2
Received: from out-106.mta0.migadu.com (out-106.mta0.migadu.com [91.218.175.106])
	by imf14.hostedemail.com (Postfix) with ESMTP id A91C4100002
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 03:22:49 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b="BvLI1V/t";
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf14.hostedemail.com: domain of hao.ge@linux.dev designates 91.218.175.106 as permitted sender) smtp.mailfrom=hao.ge@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798687370;
	b=zqFyrm1zzl6bP5m/YYULrz+n1W6vBmI2iVaKOrQfrrMb6JYTZpGiBhpPI0+VDiz+LxLQOr
	C303OMDVo9KJBwXZitueYGTIvsc5SF7BqoKrTkv9ERIfYZdfcciE0WXBoVTkNW8oDOTsie
	ggCh6nxlXac2qsRSgQlu+W+yWKyGSQY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798687370;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=AxSi47gVh3Jq8Kie2dLV3tuNzC4EhKA0p5ZJmAxUPOs=;
	b=GnII6hGf1YY+phxVCgPn+VtucdeCbbnBkUYOdyBpebLgstjJhrN5r6t3tqrzLlqmrJcLwG
	Z68plGP7ZC43OwbLzUa+N3jHcpSX/zR+43auHfLbT/Pjqj4fWeqhxj/7ao305a43SeSXP8
	awdxaetoD+Ssb2TKTBl1d+NytuTvvpA=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b="BvLI1V/t";
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf14.hostedemail.com: domain of hao.ge@linux.dev designates 91.218.175.106 as permitted sender) smtp.mailfrom=hao.ge@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=pfZdIODVbuocDcGAemotrWoIsBHIkBFzHY+t80z6yW8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798687368; v=1; x=1799292168;
 b=BvLI1V/tO/ej3uJbTaNDaZ5Dolp44mGWp4TQPRT0LDW2doQToGjIHLIgxXWcg7XGzfrh6Yq+
 CkPxbJd5EO6fENJX9XnhWc/0fe/67rxO0wZuPjTEFkXmQzydyOlHsbgc49LmNAiWUVxn6jimLWs
 7Lo+ndMdikpNHRTmwlVcM1zQ=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 73b00636f6eec52d;
	Thu, 31 Dec 2026 03:22:47 +0000
X-Mizu-Trace-ID: 73b00636f6eec52d
X-Migadu-Flow: FLOW_OUT
Message-ID: <fa3d4a0c-577d-4e91-a664-c1d57dba1ecc@linux.dev>
Date: Thu, 31 Dec 2026 11:22:35 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm/cma: use debugfs_create_u32() for order_per_bit
To: Xiong Weimin <xiongweimin@kylinos.cn>
Cc: Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 linux-mm@kvack.org, Andrew Morton <akpm@linux-foundation.org>,
 linux-kernel@vger.kernel.org, David Hildenbrand <david@kernel.org>
References: <20261231023059.1446106-1-xiongweimin@kylinos.cn>
Content-Language: en-US
From: Hao Ge <hao.ge@linux.dev>
In-Reply-To: <20261231023059.1446106-1-xiongweimin@kylinos.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: 9ksbgs36srcje4dewtuuffu6eho5xxrq
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspamd-Queue-Id: A91C4100002
X-HE-Tag: 1798687369-721729
X-HE-Meta: U2FsdGVkX1/TDD2zUVsToS9Y/wspBGKZjgw3lTEVLK/6n8xhaD1iRkEPs7GiqFsojJa4bIOHyRB4B9oyhey0LqA37UQNZhq6uAPLrWwcr8JhE/RDALVrckbp+PphVvUmb0GbUKM0QdarcTM90ZlCBGLuiQsZYCmFPTggIfDBDKxLE1R9Xlhl/EgYo6SpKeDtEbdfIkR+a/fMzazEYnJ761U9HS5FFPNnBwwtaptKqEK9NGd0o95XttD4F6jxGcXk5CeBjELEDrXbMd2/wUzhhCrwkLH0S9xqN3HwP5U685wT00bwaACrSm5KmTqH/A/3xTCy4UXyZUQvV5bsZNFQeIFf2edYkPECt4JYaz/C1jelhvCo4eqe5BGXbQ9wNZ35bEAKmyo5FrCSTkDDWhaX5z8Uum2xHJe1tdFZpNfi8OJ6cF2Rk9VYu8d8jnYYGHCM5Z2uxqk9v7lfk6pWAnbfSxR1MPkZjty0JmWyounYlZcR1C1z80DP0pcuwdvjpxKVwV+0AsHIWWvVvYI+vzUKD4ZZRv8RIeVBWBtcQrRINGIs+sJEl1zC+TQ3TQ3B13yUciWBW/1HNQ5Bx272N36xR4LyUiJUxoiIKzF0eShg9za2yCfAxVtmXFxWMSnwj9MaauJ+tkj0zbKqOgddwXtTcK8MFsMUETrVOJbKwBb2xpvQXnO0qWkJ/a2wCAV8QaX/qrqV7PPeMLs2h/c1mOipVGlnRtovv0qDn3gjbz1m1Uu3JpzhTPJd8VA0jLl+644RU6OHYSNmugmtoldm43wAvB1UmOpHHhX6Ov32vobP3TfybIhqVyE944TKcmlWXfdOnfkVn0pgxaYbhGY32565PYk/ZENoB6B/zWYL+VYeDOPUoNQBGYq/LZDlABJcw7N4n7dzz+vTpqCnceeq7HjePLRVL8P0K0p/IR7fwK0psJiEHZtcM3VFYA8UyCiMjLl30ITzvSLQ+NBNKk5MMwq
 ywxr8/dg
 uksE7DBz0XSl5/Gv9kjoV4rW4sbnwvqvIRbMz50LRgZEheDUgpM/7794u/F+IXp2F5LblfcGye5FVvshWBn8Wc3Dk5d1P+f27+2awH3ZhCvArHDOxxzca5etgbl5AzkxTcMs2LAKchpnmu/2RGWoFgTWZtLjupgNVmLvMNf0xmgjyyz1AjB6KKCK9lIHbV7pRnoweGHjk3dEd/oEELfF8CnQt2ikVz5oCxd8Nxja3DZsykgp9DlFC1rm4gQ5J3jB3iRcruYCddlzQLxcegHhlXcNsdDArkx8R3J6dMCQGPILlV/zI48Hr7hhZkjkRwBGWNeEC6Njq3QpzCXQ5GqSfb6E+dlC49/UEihF1kEUBh3SCJT6BAyZbw/wwu1Sfsgpg37/Knu1BUKUgakNJxdJQ4dLDPCLSvmmxAcsK/UafSrSJ17AA1S4j6GcVYk1mBG19iRXd1c2HbD8RMhn3KEbE04mQTk6I+KCuVsNK32p48pU+ANqP2ueNwslVJFGkh5efYq99WkUONtvl3hwU4Y6n4RdH/g==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 2026/12/31 10:30, Xiong Weimin wrote:
> The CMA debugfs getter reads an unsigned long, but order_per_bit is an
> unsigned int. On 64-bit architectures, reading the field through the
> generic getter can also consume adjacent bytes and report a value that
> does not match the configured order.
> 
> Register order_per_bit with the u32 helper so the debugfs read uses the
> field's actual width. Keep the existing file name, permissions and
> decimal format.
> 
> Tested by building mm/cma_debug.o with CMA debugfs enabled.
> 
> Fixes: 28b24c1fc8c2 ("mm: cma: debugfs interface")
> 
> Signed-off-by: Xiong Weimin <xiongweimin@kylinos.cn>

Thanks for the patch. The same patch was submitted earlier and is queued in mm-new.
https://lore.kernel.org/all/DM5PR20MB213466DD20C3082D6CC7BC2AD25E2@DM5PR20MB2134.namprd20.prod.outlook.com/

Besides, it's holiday season:
https://lore.kernel.org/all/78c81b25-b867-4825-babe-329090390415@kernel.org/

> ---
>  mm/cma_debug.c |    3 +--
>  1 file changed, 1 insertion(+), 2 deletions(-)
> 
> diff --git a/mm/cma_debug.c b/mm/cma_debug.c
> index 523ba4a0f9f7..c25ed495cb73 100644
> --- a/mm/cma_debug.c
> +++ b/mm/cma_debug.c
> @@ -170,8 +170,7 @@ static void cma_debugfs_add_one(struct cma *cma, struct dentry *root_dentry)
>  	debugfs_create_file("alloc", 0200, tmp, cma, &cma_alloc_fops);
>  	debugfs_create_file("free", 0200, tmp, cma, &cma_free_fops);
>  	debugfs_create_file("count", 0444, tmp, &cma->count, &cma_debugfs_fops);
> -	debugfs_create_file("order_per_bit", 0444, tmp,
> -			    &cma->order_per_bit, &cma_debugfs_fops);
> +	debugfs_create_u32("order_per_bit", 0444, tmp, &cma->order_per_bit);
>  	debugfs_create_file("used", 0444, tmp, cma, &cma_used_fops);
>  	debugfs_create_file("maxchunk", 0444, tmp, cma, &cma_maxchunk_fops);
>  

