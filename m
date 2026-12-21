Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9A330606A333
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 15:13:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=uWJcMNAb;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=p5oXClhl;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=rn9AT66l;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=EUnO6HQM
Received: by kanga.kvack.org (Postfix)
	id EFA246B05B2; Mon, 21 Dec 2026 10:13:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E83976B05B3; Mon, 21 Dec 2026 10:13:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D24236B05B4; Mon, 21 Dec 2026 10:13:33 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 966AC6B05B2
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 10:13:33 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 0A56F1A13B6
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 15:13:33 +0000 (UTC)
X-FDA: 85568334306.18.F139778
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	by imf16.hostedemail.com (Postfix) with ESMTP id 54D46180014
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 15:13:30 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=uWJcMNAb;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=p5oXClhl;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=rn9AT66l;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=EUnO6HQM;
	spf=pass (imf16.hostedemail.com: domain of jack@suse.cz designates 195.135.223.130 as permitted sender) smtp.mailfrom=jack@suse.cz;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797866011;
	b=kAA4ShaBdDN2ilOxpx/wJzJJTFVsld849dbr31ozQXrEk4xayF2mWTyF1cVmlhvBiyzRrS
	VJAf1+HANCEQ1sFgbZi+oAcVb/RK18QeXQTfewIG5ZjuVOSfiFi9Cvctbk44ZplPH+ATro
	eFMSebgqAu//7tjgVBm2DRSThArJjR0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797866011;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=PJG/NN8SliwCjP6+JL2TtCZqPZdaycyhAbyVB/0EJtE=;
	b=eBPs7nrUBSrWHOM9smKDZV1zS1wnX/MZuI2ttms3ttcy1y9Xn0tTxdOUfmvxzel1GaJCSI
	ss2y/qqxNm+td0AbaWlpe00/txvKOz3KeqjV2VIy/2HRzLWp33XAXhe4BFXTopfgArWG4O
	SIpg3QtKhVL5efRrAA4F5VWqtl/fgbg=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=uWJcMNAb;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=p5oXClhl;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=rn9AT66l;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=EUnO6HQM;
	spf=pass (imf16.hostedemail.com: domain of jack@suse.cz designates 195.135.223.130 as permitted sender) smtp.mailfrom=jack@suse.cz;
	dmarc=none
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 4852A226C9;
	Mon, 21 Dec 2026 15:13:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797866007; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=PJG/NN8SliwCjP6+JL2TtCZqPZdaycyhAbyVB/0EJtE=;
	b=uWJcMNAbZJKiMmSSBlrh2ursHTWyROGZ9JFmSkNKM7Jxz0/lafDgci2IwCLpwo3zENWvoh
	Ok8/Kd9w2PwS2NSPEbbh8WReR68nwwYxin5j4LcTqlUsqdhCFdhIjlqEj0cyngvoC4KcSP
	4FEkaqPZqJLOPdo8iAboUGAPb/7kVPI=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797866007;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=PJG/NN8SliwCjP6+JL2TtCZqPZdaycyhAbyVB/0EJtE=;
	b=p5oXClhluiu+8TEYoiNEMtDSMiJa8RZUBi5v8o32wyFn+eFAHM3pnibCdhs3JE2UEHDhN7
	NVGuO+ildX4fh2Dg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797866006; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=PJG/NN8SliwCjP6+JL2TtCZqPZdaycyhAbyVB/0EJtE=;
	b=rn9AT66lmQNGg3z52N9AgZ7XSuaq5d3wbywJcaHEzFgqerLn6JDboAeTUKmfGqqvjjTSzE
	/yYd9vTrY1S5aL6RnAzV7HbkNz1dFi5e/GeEZuaYdNjru0kAEGyd309l6KiOTbURu9fyCT
	daf/m+l+i1O0jyrKJA3+wN+0oUnY0hw=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797866006;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=PJG/NN8SliwCjP6+JL2TtCZqPZdaycyhAbyVB/0EJtE=;
	b=EUnO6HQMFGhLBnHcsF0DvgztNuzyyTcZcTOzvu0qI4SGTkgVtBH7HSsfwanYbJVZDHlEdc
	nDGRLWwUDL4PrzBg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id E9242134B1;
	Mon, 21 Dec 2026 15:13:25 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id lW2INxVCKWuIPAAAD6G6ig
	(envelope-from <jack@suse.cz>); Mon, 21 Dec 2026 15:13:25 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id 839D3192644; Mon, 21 Dec 2026 16:13:25 +0100 (CET)
Date: Mon, 21 Dec 2026 16:13:25 +0100
From: Jan Kara <jack@suse.cz>
To: Julian Sun <sunjunchao@bytedance.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	David Hildenbrand <david@kernel.org>, Tejun Heo <tj@kernel.org>, Jan Kara <jack@suse.cz>, 
	Jens Axboe <axboe@kernel.dk>, Johannes Weiner <hannes@cmpxchg.org>, 
	Shakeel Butt <shakeel.butt@linux.dev>, "Liam R . Howlett" <liam@infradead.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	linux-mm@kvack.org, linux-fsdevel@vger.kernel.org, cgroups@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] backing-dev: convert cgwb_release_mutex to
 rw_semaphore
Message-ID: <crn57th4wt47bfd6njnehjcbbbdgrfywor3vthjsxlaek37juf@lubmu4v7gaoe>
References: <20261220114842.3175722-1-sunjunchao@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261220114842.3175722-1-sunjunchao@bytedance.com>
X-Rspamd-Action: no action
X-Spam-Score: -9.21
X-Spam-Level: 
X-Stat-Signature: t3kccyjpbhdkh6fuz498rjyyk8magrhp
X-Rspam-User:
X-Rspamd-Queue-Id: 54D46180014
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797866010-183741
X-HE-Meta: U2FsdGVkX1+6N4ReV7JU6VuknynUlpL199lD08JwAxtsAyuBPwF2qKbt4fYUOmVcxy24XDPPvusRlRY5x5T47C3JmouvesSWg26U+bbAokXs6vRDrA7dHKjJmL3U3tm5mJIuwROTS74zriR9Pyq0xJCR05uXkORAC6BCOHuGcWVEvgOMiJfSzr9BRltyO40OaxdVVSLUqBVyOaSwAlojFMeNSp5ZeiUR4yi6W/GC8zmdH0YxfUROAhAvPjXiFrw4yqW02CQmRA4hXyPByZcuGaFjFtR+zKoLYLbO6QKQp4JiU6+TU9L+8J01304z9bIhUraT+LXXEdKlkRdDiwXfAbry+AI7+L0C9rg8+d6D8eU/qzvsQemAiJK96kJjD1xaPLRpNBR1LpBt7X9iVC1U49/6752+zdeobKL/KS6kZycgnr4YkWozTXbXTgDRRo5kmzg8M8055HhWcYBRq37x29TYV1dyCKaTDIV5gjCoA5zi7UkFvfskaioNjh2+S677DSjKsQhxLTpWc5tC+kxWH6Do9VAQ06UEFFE9c4HkM5N/1nUw16UZmwkgxEzzjvpb4cMzAMhBsyulGZbP/ey/sQZzP3F+cAqOuTABkWOgoGW5ia4yLn1//NS0VcEfBoiO7hOOnPusMpyO/A/NCHEjI6rSFqCKf3TnPM93JgeABmWizsHJLpFU1J+WSbgC3NWdbj6eUExMsvGglRLYr2DQ/IlDI1TxY872fwLKWJBMXsqLat2wLW6/OJ5HJTeObqhpYAAiKZ3oS6db1hQpcDsHTe6jgezRsfEG3MTszWxwlUBlbhvu4T2xp8JEMExaGJJ1+4RjYZVaqhi4kcG/Qgs6pXofvVP79d0XVI8Gx+GA1k/g2fdpu+2kpz2/dODDW4l8HhCEX4FNMOz86N2QT0Ue9B5MDEjSuo7nSo93TqgkfI9rpTh4vzXbAh4OensO316sPPyojHC06oOtcNZSXhU
 sW8uomVd
 DPovM8icpH78ddCVdRsux/YBRznqVcMrOxBz2laEzzgkZcA3PxBYXiJ6tDDGEyWkJwqJ64V3A+JSr6JrfG8xq1jbaXr/k1Nzgo/XtSK/kj0sjjc/sXFJmBbtpgB0RfMFaJYgH5uX/ylPChvayx5SNM7l0JYvkmtzfrNBjIcpqM4DTOqSoSTFqJJWMC72DiWvNJseUWMVCN0jnXUzaasFLjb7gfj76794vYFcnTIWHwP87sp9qTlBh2ds+pOMufN17KTuhZtywHI2WvA7atsOLGyoYUDA5Exe70An9je8wNMe8xmgdpvK9p0CnhJWLgTcPVBgC0RQyB2ZEkA0+QWqW8nX5RTcM3VKcFanI96LkAQxgCEwLXjeKyigUj8GnZXqbwvyzS2YoraQMuv0JT+gg50Sve/d/A2Iz7IyNzhW7uAfRwym+L581bnYKfln1e4F4VnSssvMQJYdfn7WM8ggbt2Sp++tfm59pd/wdj5y3SJL7Bks4E55DFh/DOS2v60t1edxlH0qGgclZeDA=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun 20-12-26 19:48:42, Julian Sun wrote:
> Commit 3ee7e8697d58 ("bdi: Fix another oops in wb_workfn()") introduced
> bdi->cgwb_release_mutex to synchronize cgwb_bdi_unregister() with
> concurrent cgwb_release_workfn() executions.
> 
> Because cgwb_release_wq is a WQ_PERCPU workqueue (max_active = 1 per
> CPU), multiple cgwb_release_workfn() workers for distinct dying cgroup
> writeback structures on the same bdi can execute concurrently across
> CPUs.  Using a mutex serializes all of them: if one worker stalls in
> wb_shutdown() -> flush_delayed_work(&wb->dwork), all other
> cgwb_release_workfn() workers on that bdi block behind it, delaying
> memcg/blkcg teardown across the host.  We have observed this in
> production, with multiple cgwb_release_workfn() workers blocked in
> D state waiting on cgwb_release_mutex behind a stalled wb_shutdown().
> 
> All operations performed by cgwb_release_workfn() under the lock act on
> per-wb state or are already synchronized internally (wb->work_lock is
> per-wb, cgwb_remove_from_bdi_list() acquires cgwb_lock, and css_put()
> and blkcg_unpin_online() are atomic).  Only cgwb_bdi_unregister() needs
> exclusive synchronization against in-flight cgwb_release_workfn()
> workers.
> 
> Convert cgwb_release_mutex to a rw_semaphore (cgwb_release_rwsem): take
> the read lock in cgwb_release_workfn() and the write lock in
> cgwb_bdi_unregister().
> 
> Signed-off-by: Julian Sun <sunjunchao@bytedance.com>

Looks like a nice improvement. Feel free to add:

Reviewed-by: Jan Kara <jack@suse.cz>

								Honza

> ---
> Changes in v2:
> - Fix bogus From: header left over from a temporary git repo.
> 
>  include/linux/backing-dev-defs.h |  2 +-
>  mm/backing-dev.c                 | 10 +++++-----
>  2 files changed, 6 insertions(+), 6 deletions(-)
> 
> diff --git a/include/linux/backing-dev-defs.h b/include/linux/backing-dev-defs.h
> index 4f1084937315..0fc4f15a3e14 100644
> --- a/include/linux/backing-dev-defs.h
> +++ b/include/linux/backing-dev-defs.h
> @@ -197,7 +197,7 @@ struct backing_dev_info {
>  	struct list_head wb_list; /* list of all wbs */
>  #ifdef CONFIG_CGROUP_WRITEBACK
>  	struct radix_tree_root cgwb_tree; /* radix tree of active cgroup wbs */
> -	struct mutex cgwb_release_mutex;  /* protect shutdown of wb structs */
> +	struct rw_semaphore cgwb_release_rwsem; /* protect shutdown of wb structs */
>  	struct rw_semaphore wb_switch_rwsem; /* no cgwb switch while syncing */
>  #endif
>  	wait_queue_head_t wb_waitq;
> diff --git a/mm/backing-dev.c b/mm/backing-dev.c
> index fad1495d3b20..7e413483ff7c 100644
> --- a/mm/backing-dev.c
> +++ b/mm/backing-dev.c
> @@ -614,7 +614,7 @@ static void cgwb_release_workfn(struct work_struct *work)
>  						release_work);
>  	struct backing_dev_info *bdi = wb->bdi;
>  
> -	mutex_lock(&wb->bdi->cgwb_release_mutex);
> +	down_read(&wb->bdi->cgwb_release_rwsem);
>  	wb_shutdown(wb);
>  
>  	css_put(wb->memcg_css);
> @@ -623,7 +623,7 @@ static void cgwb_release_workfn(struct work_struct *work)
>  	blkcg_unpin_online(wb->blkcg_css);
>  
>  	css_put(wb->blkcg_css);
> -	mutex_unlock(&wb->bdi->cgwb_release_mutex);
> +	up_read(&wb->bdi->cgwb_release_rwsem);
>  
>  	fprop_local_destroy_percpu(&wb->memcg_completions);
>  
> @@ -836,7 +836,7 @@ static int cgwb_bdi_init(struct backing_dev_info *bdi)
>  	int ret;
>  
>  	INIT_RADIX_TREE(&bdi->cgwb_tree, GFP_ATOMIC);
> -	mutex_init(&bdi->cgwb_release_mutex);
> +	init_rwsem(&bdi->cgwb_release_rwsem);
>  	init_rwsem(&bdi->wb_switch_rwsem);
>  
>  	ret = wb_init(&bdi->wb, bdi, GFP_KERNEL);
> @@ -862,7 +862,7 @@ static void cgwb_bdi_unregister(struct backing_dev_info *bdi)
>  		cgwb_kill(*slot);
>  	spin_unlock_irq(&cgwb_lock);
>  
> -	mutex_lock(&bdi->cgwb_release_mutex);
> +	down_write(&bdi->cgwb_release_rwsem);
>  	spin_lock_irq(&cgwb_lock);
>  	while (!list_empty(&bdi->wb_list)) {
>  		wb = list_first_entry(&bdi->wb_list, struct bdi_writeback,
> @@ -872,7 +872,7 @@ static void cgwb_bdi_unregister(struct backing_dev_info *bdi)
>  		spin_lock_irq(&cgwb_lock);
>  	}
>  	spin_unlock_irq(&cgwb_lock);
> -	mutex_unlock(&bdi->cgwb_release_mutex);
> +	up_write(&bdi->cgwb_release_rwsem);
>  }
>  
>  /*
> -- 
> 2.39.5
> 
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR

