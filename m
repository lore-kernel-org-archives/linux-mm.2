Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EE35F606A330
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 10:10:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=pQM59uLt
Received: by kanga.kvack.org (Postfix)
	id F3CB06B05B4; Fri,  4 Dec 2026 05:10:34 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EECDF6B05B5; Fri,  4 Dec 2026 05:10:34 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E03266B05B6; Fri,  4 Dec 2026 05:10:34 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id A06326B05B4
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 05:10:34 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 0D3BB1602D3
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 10:10:34 +0000 (UTC)
X-FDA: 85505881188.30.6188B83
Received: from out30-111.freemail.mail.aliyun.com (out30-111.freemail.mail.aliyun.com [115.124.30.111])
	by imf20.hostedemail.com (Postfix) with ESMTP id A46161C0003
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 10:10:29 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=pQM59uLt;
	spf=pass (imf20.hostedemail.com: domain of joseph.qi@linux.alibaba.com designates 115.124.30.111 as permitted sender) smtp.mailfrom=joseph.qi@linux.alibaba.com;
	dmarc=pass (policy=none) header.from=linux.alibaba.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796379032;
	b=66U6d8F4VUjSPZxzo1VOMeZT/Du2tkHm3o/Ae1huCpuauh1X9A2HMgX0pL9JsGsvq87uWZ
	Fz8kvnEhQlrvlD8Nb0Npd1J9niFrmYc4AJ36LIzfasGZfqvaxy/IOg1m6ys43B/zmzExHj
	R9EdWGcRhGIiaEVZ/RMz3mNYjOq2z+w=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796379032;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=vRXRZjxRpGKBS6cYiPQjCYejRTGwbgl/GlznjYrkO+w=;
	b=hMchKx2frwx0KLVCdWA3xDBoJObyy79X4DyCooNb4UY1lx7xeDO85q8abOAy81A/bv7EMS
	N15N5xORsK+0voO/ysFjbpmtooMoyJPyOUdld0pJiIraFyUo+tp5OdtbgNbmorhvEcCuoE
	EmBjBkxf4Q4YJ3X4Wk3nU5BPMV/8U+k=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=pQM59uLt;
	spf=pass (imf20.hostedemail.com: domain of joseph.qi@linux.alibaba.com designates 115.124.30.111 as permitted sender) smtp.mailfrom=joseph.qi@linux.alibaba.com;
	dmarc=pass (policy=none) header.from=linux.alibaba.com
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796379026; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=vRXRZjxRpGKBS6cYiPQjCYejRTGwbgl/GlznjYrkO+w=;
	b=pQM59uLtO9cifcuwIme0QtTrUuppCmFve6GIfWqUZ1DLp2OWN/y/RMvzRHHHcFbvAO09r4UzBU05Jg0MZVn7/LEmdf95yoiPqh7LKGyyXVzmpYWCzWvEbmHSgzmxe4R3o37uy34PnoOhve1R3MtJMkBlYE7VmCrHGf10FRNJiL8=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R151e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033040069076;MF=joseph.qi@linux.alibaba.com;NM=1;PH=DS;RN=7;SR=0;TI=SMTPD_---0XGH-20E_1796379023;
Received: from 30.221.145.247(mailfrom:joseph.qi@linux.alibaba.com fp:SMTPD_---0XGH-20E_1796379023 cluster:ay36)
          by smtp.aliyun-inc.com;
          Fri, 04 Dec 2026 18:10:23 +0800
Message-ID: <415631f6-e3d0-4ed2-baa5-5a6a96781157@linux.alibaba.com>
Date: Fri, 4 Dec 2026 18:10:22 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] ocfs2: destroy the jbd2 journal outside
 journal_shutdown_sem
To: Franklin-Qi <yusq77@gmail.com>, ocfs2-devel@lists.linux.dev
Cc: Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>,
 Heming Zhao <heming.zhao@suse.com>, linux-mm@kvack.org,
 syzbot+00969d07ff718daa64c0@syzkaller.appspotmail.com
References: <20261204045133.110057-1-yusq77@gmail.com>
From: Joseph Qi <joseph.qi@linux.alibaba.com>
In-Reply-To: <20261204045133.110057-1-yusq77@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: A46161C0003
X-Rspam-User:
X-Stat-Signature: thmpzgyxoae1amfdkssauk3fzdbomgpy
X-Spam-Status: No, score=-25.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1,USER_IN_DEF_DKIM_WL
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796379029-589880
X-HE-Meta: U2FsdGVkX19fgeeWoL5e5exKWW5vr+H29AroQDCxA93co+zdnF/1V9hwOcH6ByeU+RxkaGSEd2ay4k9ykga97F+P8VnXQBPQrUTTPgvtcz1s/ENltjIynO2hn1gHlm7KfEsi3gEj54OL81ykdgErgFLwrjiiTckcrPMDYtlrVzNpxsfXK4Sc0L4u0p5rKQQuHHmfMKAxCyKZSzYCpWcNNjJ+hyQTpmv89RYlmiHh1Ze2WryqtCztU2x+hdIpjnJR33L6LKYskjNn7aUK+V1g+KCtSdInhwJ03qO34/RHYt3EXFokOIyECkisahClgtFHJkOQyvupUCaj08NEfyrxvDUyYTziDmFYOEPJf8o/DVzsuQy4/Lb4HyumfP3gdpJkuytIJeOLeaUefsar97Ah+oycHjCYrnk7DZIumq6b5jQficZMGZRkxo2LUi9iH+r1mrQO+DFT7mQLxR7g4fs/LcnpzntDD4aghBGwc41Pf5amBbk0mniZ/Ybca4HAP0qCq1vDd4AaFJNoEgIB7DODUp8sDgM0wDttD/+dwGSxpYW9tyJ3gvYQxnfFmm7yYaolqgk0253e8WJcwHlKl57zLAcdjFliTzWmjBeusW2N+7n5hLrt09uMMzinGI7JbzLhbN7IWS2ejRVDEWepU442r5VGj4R9UMppuRQ5pDZZSST3IZDdPwRBNu0diPbuDMiteKpzsIRyqq30KcHS4scgua8N6GGB2npzDJAweGGz7DOac4se22W3rozSbUhX3Eyq7qKdJZ7IpPYJbaJuXdniQmRVMeur5MQb7A/cGAt29ljwfyOi3EPaTmJVMd3SKelYBqG0tWvIY8t3SkW4KgqX9a/zssf2u27VJJoTrmoz0SCzIZJgSgmb4DeiuEGzhkonBWDIGoCFQstZ4j5gP9rY71rUHftPjrk+kOyAmTuLsANc0MpHjbT2pOC/4WQRUQ7DJD+mNRSSoQtLCDYH8Gw
 QG6xKM6J
 NuEpnf7FJLAYnhCTsYvb+Ht0rDmkZqjmkOZA7JKkRCzLPhWKuhzjQZtSX2zRqzIcW6+9tM7NjFD5uNMCfgN3E6cJn3iZltacINQlx5x6s24L2oDQjLak0c5BsLskldBXiDZ9rmDR4crePcnB2gqpDA75pxl1pXhLNs13xoi9H3yK5kQ0RhkG16eTzq1CCGa9HP9A3EhHAXsCzXI8g4gpjAdxRCvQjATQxgap1J5M3qqfghnb5Y6FAAR0/rPYN0pP8SsIuySwmtQ7IYkAUnehjC61gzpX7jNLtOUDHF+Jw9Emvl3+Zm4iNSbB6rhdAtcDAw+XLKeJGvGXISPCAX84UuokjY0v5XAnrGGtzhOcCp+aXnMi7wNTDc3cihGNBLQYfFclABXnOQ+4y7qogGNky/PEeWBovAy8YXIRmlNWWkoE92tnfxxF/Zpb48bgcA1gg+heC6G9OQl69ZOUq8Frr8fz7ix9Q8hvVM98BX/2vF7medxpBxlM+q4WAB7cHsuOTWWsQT1BlhxaZpNsQA4RD0himFnwH6JU2UfTnaerxKBTvsr9HsF2DDfk3TSQEzY9chlOde5d8/H+ISKS0Cpn1UMi+5HHsYB/ReTvomZ9TI4tCNu441eBvNWhM+glC0+rE4uRTqMMAq9yJdgcUVMYbYsTpcstI+Ej5QYw70bampeMd1EOQScT5sVwsOjsmmpOUYT/GYeq0ijjzuXt1IuGL3unfjSDBdNu+pYnfus7Qv5jhbYHSMxGLKoU9GuBEvnAsWw+slnLg28wA2Lx5DNaygg+QWCf+59YkEZGUunf+05l6/Pq6NX/vTxG6ZQrzlLJ74KkUm00BBbKxYfrpfKDOJEhZFk0m0J7lI7hwI1VgM08XuG9f8F2VW4MMlzYIpszQz6YrPjEkHc9spZvBNFX51IZRQzIcgU1Qx6L9YdDZXrP/qzWIj89/Gbf01A==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

It has been fixed in thread:
https://lore.kernel.org/ocfs2-devel/920f7558ba0e4458b74cfb107e9dd77f.1@linux-foundation.org/

Thanks,
Joseph

On 12/4/26 12:51 PM, Franklin-Qi wrote:
> ocfs2_journal_shutdown() holds journal_shutdown_sem for write across
> jbd2_journal_destroy(). Destroying the journal frees its shrinker and
> takes shrinker_mutex. That mutex is also held around GFP_KERNEL
> allocations, so it ranks above fs_reclaim. ocfs2_evict_inode() takes
> the same rwsem for read from reclaim, and lockdep reports:
> 
>   journal_shutdown_sem -> shrinker_mutex -> fs_reclaim
>     -> journal_shutdown_sem
> 
> The journal has already been flushed. Detach j_journal while holding
> the rwsem so ocfs2_clear_inode() skips jbd2_journal_release_jbd_inode(),
> then destroy the journal after dropping the lock.
> 
> Reproduced with the syzbot C reproducer in QEMU (PREEMPT_DYNAMIC, KASAN,
> PROVE_LOCKING, 4 GiB). On 007722b8211f, lockdep reports the cycle. With
> this patch, the same reproducer completes both unmounts and does not
> report it.
> 
> Fixes: f277230d002d ("ocfs2: serialize inode journal access with shutdown")
> Reported-by: syzbot+00969d07ff718daa64c0@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=00969d07ff718daa64c0
> Signed-off-by: Franklin-Qi <yusq77@gmail.com>
> ---
>  fs/ocfs2/inode.c   | 10 +++++-----
>  fs/ocfs2/journal.c | 17 +++++++++++++----
>  2 files changed, 18 insertions(+), 9 deletions(-)
> 
> diff --git a/fs/ocfs2/inode.c b/fs/ocfs2/inode.c
> index e225a96d3753..8f8db3528414 100644
> --- a/fs/ocfs2/inode.c
> +++ b/fs/ocfs2/inode.c
> @@ -1318,13 +1318,13 @@ static void ocfs2_clear_inode(struct inode *inode)
>  	oi->ip_blkno = 0ULL;
>  
>  	/*
> -	 * ip_jinode is used to track txns against this inode. The journal is
> -	 * flushed before it is shut down, so an inode cleaned up after that
> -	 * has nothing left to release. Hold the shutdown lock so a journal
> -	 * found here stays allocated until the release has finished.
> +	 * ip_jinode tracks transactions against this inode. The journal is
> +	 * flushed before shutdown and j_journal is cleared under this rwsem
> +	 * before jbd2_journal_destroy(), so an inode cleaned up after that
> +	 * has nothing left to release.
>  	 */
>  	down_read(&osb->journal_shutdown_sem);
> -	if (osb->journal)
> +	if (osb->journal && osb->journal->j_journal)
>  		jbd2_journal_release_jbd_inode(osb->journal->j_journal,
>  					       &oi->ip_jinode);
>  	up_read(&osb->journal_shutdown_sem);
> diff --git a/fs/ocfs2/journal.c b/fs/ocfs2/journal.c
> index 9c4a48887c9a..f11bc8967a6a 100644
> --- a/fs/ocfs2/journal.c
> +++ b/fs/ocfs2/journal.c
> @@ -1067,6 +1067,7 @@ void ocfs2_journal_shutdown(struct ocfs2_super *osb)
>  	int status = 0;
>  	struct inode *inode = NULL;
>  	int num_running_trans = 0;
> +	journal_t *jbd2_journal;
>  
>  	BUG_ON(!osb);
>  
> @@ -1116,13 +1117,20 @@ void ocfs2_journal_shutdown(struct ocfs2_super *osb)
>  	}
>  
>  	/*
> -	 * Exclude the final JBD2 inode cleanup in ocfs2_clear_inode() while
> -	 * the journal is destroyed and freed.
> +	 * ocfs2_clear_inode() takes this rwsem from reclaim and releases
> +	 * ip_jinode only while j_journal is still set. The journal has
> +	 * already been flushed, so an inode evicted from here on has
> +	 * nothing to release. Clear the pointer before destroying the
> +	 * journal: jbd2_journal_destroy() frees its shrinker under
> +	 * shrinker_mutex, which is ordered above fs_reclaim.
>  	 */
>  	down_write(&osb->journal_shutdown_sem);
> +	jbd2_journal = journal->j_journal;
> +	journal->j_journal = NULL;
> +	up_write(&osb->journal_shutdown_sem);
>  
>  	/* Shutdown the kernel journal system */
> -	if (!jbd2_journal_destroy(journal->j_journal) && !status) {
> +	if (!jbd2_journal_destroy(jbd2_journal) && !status) {
>  		/*
>  		 * Do not toggle if flush was unsuccessful otherwise
>  		 * will leave dirty metadata in a "clean" journal
> @@ -1131,7 +1139,8 @@ void ocfs2_journal_shutdown(struct ocfs2_super *osb)
>  		if (status < 0)
>  			mlog_errno(status);
>  	}
> -	journal->j_journal = NULL;
> +
> +	down_write(&osb->journal_shutdown_sem);
>  
>  	OCFS2_I(inode)->ip_open_count--;
>  
> 
> base-commit: 007722b8211f7b34fdf21b1e6a9c32497633ea29


