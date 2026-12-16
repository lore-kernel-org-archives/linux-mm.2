Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 10870606A326
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 15:37:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=trnXLkvA;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=08r1m7Ob;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=Ip8w/ke8;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=nR9bUxAP
Received: by kanga.kvack.org (Postfix)
	id 3A2876B05B4; Wed, 16 Dec 2026 10:37:58 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 37A346B05B5; Wed, 16 Dec 2026 10:37:58 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 268E06B05B6; Wed, 16 Dec 2026 10:37:58 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id E9E5F6B05B4
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 10:37:57 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 8C9CC1A0A16
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 15:37:57 +0000 (UTC)
X-FDA: 85550251794.15.5670325
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	by imf13.hostedemail.com (Postfix) with ESMTP id 2F13120004
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 15:37:55 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=trnXLkvA;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=08r1m7Ob;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b="Ip8w/ke8";
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=nR9bUxAP;
	spf=pass (imf13.hostedemail.com: domain of jack@suse.cz designates 195.135.223.130 as permitted sender) smtp.mailfrom=jack@suse.cz;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797435475;
	b=ZiQuMQ4uq8zYJH5/6F0akbqOX75RDWa3QFLnl+BiABsJnVgvjnon+OIBTv3ht241ueZ5tE
	LQoSuB+OyCukV7oYO40Whj9Ywe0ivh8YRDp3oMs1nH8Ttsf75WDpKWz6fwyPAsNKBr+KOY
	4y9GsMfftEtqszVQav7u/Nc8VF2cC5c=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797435475;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=GxF+9HZCVPG20nalikTLMkOTzQRkHpIi2CjY3OZo8ow=;
	b=njBMrHVdDfcU0ZKF9UH5Er8dfKOZLqNrNaqGrLRBmzmfRW4yhiZT7/SDki6llVqC4olflP
	DzCRwSw/xIbUPRhfOGmM59PWPcTI2Xt3oQbWL0f+IiI7TCL6Tl7D6oCU6ZaIHMd4f4oYk8
	RKBv5wOMGkkGm8/4wnuUYt1zyJkyzRc=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=trnXLkvA;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=08r1m7Ob;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b="Ip8w/ke8";
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=nR9bUxAP;
	spf=pass (imf13.hostedemail.com: domain of jack@suse.cz designates 195.135.223.130 as permitted sender) smtp.mailfrom=jack@suse.cz;
	dmarc=none
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 84A1C220CE;
	Wed, 16 Dec 2026 15:37:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797435472; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=GxF+9HZCVPG20nalikTLMkOTzQRkHpIi2CjY3OZo8ow=;
	b=trnXLkvAruhHn2TM1QpY1+lSRENaP/kv7yT5Wpp2RO8MFSjOXnYpdTrtuD+rum7WGGfD5b
	BawtevMkfMbhA6PLuUvSsBCqOoYRF/zCSFjBxFrh1FVwpaFGzKTMbtKxfeje9YtrsPGsqn
	w99EAjmio77idBNgwYpHzEvcu39NgxI=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797435472;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=GxF+9HZCVPG20nalikTLMkOTzQRkHpIi2CjY3OZo8ow=;
	b=08r1m7ObsEP9gC3XJmc6LZ61EnCQRaZbzxgEdCtcf4TYpRfu+0eq2GFcM6fMAlUuK/xVn8
	Tp+gdGIzdurQ+WAw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797435471; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=GxF+9HZCVPG20nalikTLMkOTzQRkHpIi2CjY3OZo8ow=;
	b=Ip8w/ke822Re9wikWKZkq1w/7lqDozFTDd6yYfWHx2/J9P8P9e6xMqCTVzNbc9IWuY3ARx
	meESvkMZ26+mhxEBq5cJ6zcvfonTiMpYwCdA10IPrm74iSMs7d9m3SDmRr3SUQtq8QJ/5J
	AOxxWzYGTUXRXw5M4oIoKu8L2jiPkh8=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797435471;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=GxF+9HZCVPG20nalikTLMkOTzQRkHpIi2CjY3OZo8ow=;
	b=nR9bUxAPOh2oFoeriuhWq8W4GzmqpOmsXlloBT7HnSXbCqZovYkwFisDc9LFHcpf6TDuJW
	0GmyPDaPgH8G4+AQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 7D1A613408;
	Wed, 16 Dec 2026 15:37:43 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id Ywp6HUewImtTawAAD6G6ig
	(envelope-from <jack@suse.cz>); Wed, 16 Dec 2026 15:37:43 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id 1A61513D9D8; Wed, 16 Dec 2026 16:37:43 +0100 (CET)
Date: Wed, 16 Dec 2026 16:37:43 +0100
From: Jan Kara <jack@suse.cz>
To: Jia Zhu <zhujia.zj@bytedance.com>
Cc: Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>, 
	Tejun Heo <tj@kernel.org>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	linux-fsdevel@vger.kernel.org, cgroups@vger.kernel.org, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] writeback: yield wb_switch_rwsem in
 process_inode_switch_wbs()
Message-ID: <y3onfzhqnnk6a35tcevapycl7la57cralb4aksi7j6jdlxt7xp@lsvtcyhhysa7>
References: <20261214124906.60735-1-zhujia.zj@bytedance.com>
 <20261215141252.22749-1-zhujia.zj@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261215141252.22749-1-zhujia.zj@bytedance.com>
X-Spam-Score: -9.30
X-Spam-Level: 
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 2F13120004
X-Rspam-User:
X-Stat-Signature: w56uyguw6tsrsb8tr75tzkrypo9a38nt
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797435475-438962
X-HE-Meta: U2FsdGVkX1+/f94iyHEtBXbPsHZjt5RynUFTrtKWA4N/QQKI2M9KD0ukpnT39nV6kT6EzzWnpU1y5R5w6enGu3lHj4qskyAINV3qtWd4cLxhI/w/ykVJlMFlYSAGt7mygCffZFvSz7A6fzqr/l8TFuEadMLA/y/wU/316DOyjvdYS1UEet9uQGiN5NRDWe+fNS//+y+k5YtGkmfARkslIkjBhNakRmVuPFCeoaHl227VP1i3/zFqXX2PuU5LwNOEOEvyZWqsaAcwT51q9XmzJIqSfKNMClBACC+yII6S/M2B/OMvZ2D/9ICAaLpCWyc6V1whnl4Bz1s1XWzLVkOdcdWB7Jn9bDOOM3OGL0+f22CM9K3z/JZEBSq7ia2e6+4gR6sTJGhsZP31dInFNXqg2sf0uzp2baeW8cTZ/HQW4NOMhWADGM7x7VAo+15FpEbY5H6jmH2LKXcgGrNalLq7Xrlt0oAn/C3AEG29GwRdQqsMiE4IzsrDS4N7Jkmz/KgF+LSsI5WnTPp0AopUSW7i5jWzDO1PJKAPctdyCUv6juvRNxXWe5a/UWequcG8LwA+okFmFx6ihTzkgcXd1l/nCwJnIcpQYkgcKQDRt6OAZGPlTM+J3a9gF6KJbSj36ef6CrJDcWJyoakfjx3wOsMmgnc7EmbQw+2trGI7EzU76IXJssxKRAuSx7NY1INSgdkUWgWEOQDsj4GOBBHSdHUQf1q28xM88OQ4l1geF8/QR8FmZkeOffL5LW0gEsZUSen8zI0kpmw2q2I/8I2BlmeB78CqeoNDuISKgz7oA1tybxe9Qzi/VJqf9Ue1j3v+0xf8PNoNC51OgqvDbXxS908kH7S9X0wP+AIVU8glXj6m7hhYXFe3yyn0cpHyywLSmByq40mgfrQrXNFRX2bxBLUNXZH36+8gGsRLXm90CuCgDZfExJHv2ZbLWgRTi8JXHId80KQ2tBmGHG2APJbbfd+
 EgSVCv1M
 1+Ui+m3u43oPHJtCocWVhm3nLY0tpb0CxZYKebLgrVXV/p6ll2TFpCHHNV2WIaB7wS1aJmgcCPAVNRPVZl0PzTy/JKn4piWJDgQL8iaDeeERMGdnVNzKMnMMocVjxuVUGLwNDewZrp8CPQap4aUWdGvrh8ggy4katFPlWTuweaZlqn7dsj8WyFea+WOIwP8LB/7vkprRBwVdrvoKpHzTPTRWicDo2ZFeVCViC4iP2mxDXXc7TCMDn2fer3IveXl3R03fVmoSuEPMxq6Yo73lG86mPoTqmDZN0osT69GLbQowAzA2jjLvIfjjM79IFHFlWTD5yJ6UPrXRgGfqtdYOIQCpxHPQgZM9qdo1rT3fFzetb1O2trZ1ysjoSR1e7y8+oD4/mAmMm3KCfTkZhRwlIz4bMxstR7M2tmA47EAdeLhW2KV5bURuVUqHRSFeGqyjsokFh0g7knVnydI/Ukn3dpXdHm30nnaAW0yi857fGZWjtJVnbxO/Hj2PJDDrIOM+tloNd8vvjJRtLT2K7ZNT07efHT2tC3Xc2ay5Q
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue 15-12-26 22:12:52, Jia Zhu wrote:
> process_inode_switch_wbs() holds bdi->wb_switch_rwsem for read across an
> entire isw batch, keeping it held across mid-loop cond_resched() and any
> preemption between unlocking the wb list_locks and up_read().
> 
> On busy storage/container colocation and short-lived container hosts, a
> batch of up to 126 inodes with many dirty folios can be rescheduled or
> preempted repeatedly while scanning i_pages. The accumulated runqueue
> delays keep wb_switch_rwsem held for seconds, or even trigger hung-task
> warnings under heavy CPU contention, stalling sync_inodes_sb() writers,
> subsequent switch workers, and cgroup_writeback_umount().
> 
> When need_resched() is set with inodes remaining, break out of the loop,
> drop both list_locks and wb_switch_rwsem under preempt_disable(), and
> cond_resched() before reacquiring the locks for the remaining inodes.
> 
> 4-vCPU KVM (PREEMPT_LAZY, 8 ms dm-delay, 8 CPU hogs, 10 ms syncfs):
> 
>                                         Before           After
>   sched_switch holding read lock            51               0
>   wb_switch_rwsem hold p99/max   4.7 / 11.4 ms    0.5 / 0.8 ms
>   sync_inodes_sb() wait p99/max   3.5 / 8.7 ms     11 / 181 us
> 
> Signed-off-by: Jia Zhu <zhujia.zj@bytedance.com>

Looks good. Feel free to add:

Reviewed-by: Jan Kara <jack@suse.cz>

								Honza

> ---
> Changes in v2:
> - Defer wb_wakeup(), wb_put_many(), iput(), and cgroup_writeback_unpin()
>   until the full batch finishes instead of running them per chunk,
>   avoiding redundant flusher wakeups/refcnt updates and mid-batch iput()
>   blocking while I_WB_SWITCH remains set on unswitched inodes. (Sashiko)
> - Link to v1: https://lore.kernel.org/r/20261214124906.60735-1-zhujia.zj@bytedance.com
> 
>  fs/fs-writeback.c | 33 +++++++++++++++++++--------------
>  1 file changed, 19 insertions(+), 14 deletions(-)
> 
> diff --git a/fs/fs-writeback.c b/fs/fs-writeback.c
> index 15260cf2a29b0..de1ba8dbafd50 100644
> --- a/fs/fs-writeback.c
> +++ b/fs/fs-writeback.c
> @@ -524,17 +524,13 @@ static void process_inode_switch_wbs(struct bdi_writeback *new_wb,
>  {
>  	struct backing_dev_info *bdi = inode_to_bdi(isw->inodes[0]);
>  	struct bdi_writeback *old_wb = isw->inodes[0]->i_wb;
> +	struct inode **inodep = isw->inodes;
>  	unsigned long nr_switched = 0;
> -	struct inode **inodep;
>  
>  	/*
>  	 * If @inode switches cgwb membership while sync_inodes_sb() is
>  	 * being issued, sync_inodes_sb() might miss it.  Synchronize.
> -	 */
> -	down_read(&bdi->wb_switch_rwsem);
> -
> -	inodep = isw->inodes;
> -	/*
> +	 *
>  	 * By the time control reaches here, RCU grace period has passed
>  	 * since I_WB_SWITCH assertion and all wb stat update transactions
>  	 * between unlocked_inode_to_wb_begin/end() are guaranteed to be
> @@ -544,7 +540,9 @@ static void process_inode_switch_wbs(struct bdi_writeback *new_wb,
>  	 * gives us exclusion against all wb related operations on @inode
>  	 * including IO list manipulations and stat updates.
>  	 */
> -relock:
> +again:
> +	down_read(&bdi->wb_switch_rwsem);
> +
>  	if (old_wb < new_wb) {
>  		spin_lock(&old_wb->list_lock);
>  		spin_lock_nested(&new_wb->list_lock, SINGLE_DEPTH_NESTING);
> @@ -558,19 +556,26 @@ static void process_inode_switch_wbs(struct bdi_writeback *new_wb,
>  		if (inode_do_switch_wbs(*inodep, old_wb, new_wb))
>  			nr_switched++;
>  		inodep++;
> -		if (*inodep && need_resched()) {
> -			spin_unlock(&new_wb->list_lock);
> -			spin_unlock(&old_wb->list_lock);
> -			cond_resched();
> -			goto relock;
> -		}
> +		if (*inodep && need_resched())
> +			break;
>  	}
>  
>  	wb_io_lists_depopulated(old_wb);
> +	/*
> +	 * Release wb_switch_rwsem before enabling preemption so a pending
> +	 * reschedule on spin_unlock() does not preempt us with the read lock
> +	 * still held.
> +	 */
> +	preempt_disable();
>  	spin_unlock(&new_wb->list_lock);
>  	spin_unlock(&old_wb->list_lock);
> -
>  	up_read(&bdi->wb_switch_rwsem);
> +	preempt_enable();
> +
> +	if (*inodep) {
> +		cond_resched();
> +		goto again;
> +	}
>  
>  	if (nr_switched) {
>  		wb_wakeup(new_wb);
> -- 
> 2.39.5 (Apple Git-154)
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR

