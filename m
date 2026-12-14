Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5E6C7606A32D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 10:38:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=PCMsA7kR
Received: by kanga.kvack.org (Postfix)
	id 4393C6B05B5; Mon, 14 Dec 2026 05:38:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 40D886B05B6; Mon, 14 Dec 2026 05:38:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 324806B05B7; Mon, 14 Dec 2026 05:38:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 0DD9A6B05B5
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 05:38:51 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id A733716031D
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 10:38:50 +0000 (UTC)
X-FDA: 85542240420.20.A3629A9
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	by imf31.hostedemail.com (Postfix) with ESMTP id 8700E20006
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 10:38:48 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=suse.com header.s=google header.b=PCMsA7kR;
	spf=pass (imf31.hostedemail.com: domain of mhocko@suse.com designates 209.85.221.54 as permitted sender) smtp.mailfrom=mhocko@suse.com;
	dmarc=pass (policy=quarantine) header.from=suse.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797244729;
	b=DGW0Aihm0vZ7mR/YXkITAFsL0Tzsz22z3yvkewU43epqFfeppoWJ0YYSV7K9wSRGWH/eLy
	1Drv6yQVN073gC135rv74736coWfcWb8Ak36Jxc7C1sqSHfJ3SD4+LrqzRptGxo28wiWsE
	y2bPqs5MZ8MV491isMwljiiwP3zU/VM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797244729;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=EZE/F4KjoC3T8BW7jFHFbgofy8NMZqOjItVChFV4O7s=;
	b=X5ih/5dsSDSg7h748/jEbaLPVQQi8h6hptMcFgfgHn/lCy3cFJeGpF5tO3w3bL7zxt/Sds
	eAfF3MTpsApURZHdYNNwYzsLlfwS9OQ/ha7fHnb4foRVttKz6pfWfci/faaQKyDJR61QMf
	6DNkNwraYIG2ZDHqufrNDBW4u5R7YU0=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=suse.com header.s=google header.b=PCMsA7kR;
	spf=pass (imf31.hostedemail.com: domain of mhocko@suse.com designates 209.85.221.54 as permitted sender) smtp.mailfrom=mhocko@suse.com;
	dmarc=pass (policy=quarantine) header.from=suse.com
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-492fcbfaa88so1865885f8f.3
        for <linux-mm@kvack.org>; Mon, 14 Dec 2026 02:38:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797244727; x=1797849527; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EZE/F4KjoC3T8BW7jFHFbgofy8NMZqOjItVChFV4O7s=;
        b=PCMsA7kRDpDC10fLwi1I8xzKY2qkn/4NsBaxD+s6SLRCdus0ijcQAkqjthOXrL4EMe
         AXTZGZtNYh23ayrMiOF+2b3N9Erzn4P3ulufXlxrftzHsTzg9G0oEQnOoFsO1JnVpQCe
         DP6EwuwzWDdDclTc9uE6LMPEmeq3BAm2GuyKva3N8hnWPglCt25Zr7OgmXmaZ9CLeIwg
         w2qGli0MwW9Wm0uibG1sVIOcuHszGl2WwRFzqn0lYF7unqyPXEsaqlhGUUkcyLdFB1aR
         /WOLPykb7nxeQ2S4MLSb1PNZc8XfcF9PpvJ6MBf0dXa1ux5xIN3vpdvJfpQCC8Y16+8n
         hE0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797244727; x=1797849527;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EZE/F4KjoC3T8BW7jFHFbgofy8NMZqOjItVChFV4O7s=;
        b=HbKlWBVvYiKi/mXDRxznsUYM3fzBZG9DGrKrO6TJoplkrydYEMLcSZyRwiEDDf4gYs
         8QJVrjumHhxgISBh9f2urTzpNUJGJYWnYHpBZjV28qzF/sPwbmHxjVe6XdEXRau1oD7f
         YueXnZeZfE7QpzK/opVZiHdf5l+wR8sTAvhmo0YD6EaxzxVBtujbwthACFZUl0Qo8I5L
         4CCGvFYGCnlTMfq+pL7NFohykzOaBz3oILehxtqme0XkbtWUVmplftwSVc2wMIx47xdn
         m/etOiwCL2x1j7vu/lGpZGElOe5oC0ZHG5C/50DiIBRvl3bTvGSOboIWn5pWQRuiXXkq
         Y0kA==
X-Forwarded-Encrypted: i=1; AL+hErHwHpylhCZJ60DbVBu8mEirdkm2G9VuatcwTHXre0eBkt6Ls0K5Uh+9xB2LmRuWckToPHTKtvWXRw==@kvack.org
X-Gm-Message-State: AB4q+uGvJSr5P8RE4Fbw5pdk5AfUeapGHYlC8g9x4th4rXTnbPWjtrj5
	syXndJbbiQJTkLA0o4KqhdPp3M5IDGAMknKGBrM+PXTpnKW19aBqwtJctfPGA3qXL0U=
X-Gm-Gg: AZFdTZfv2jK2aLVRd3+bfqX0LcrLef2++8enuwd4OvPxfO3sdqL0yYng/cVaI/7yB0g
	Yso2BNxm1qZqjDQIsJ8c0ba5GnLgNn3nFhi5tLhu+fOW9O8nvFURj8JpGwnA7DjoNQ35oBjPSDH
	BEVIwJv2LR/yHksGej9sVYT1GA86dMnSnLyXGWD9A3ugxXKkfblM5kyRJPQzxMgopyajtQLHbVf
	seJReGSDEQ3mcBHy+c2iFL47nrH+vfqegNao6qDuh/MTqKo12qSkUJ4v15zpmhtLSJPowpc3bou
	wZ10WvjJU5ICss4U8HGMevjckB5McRisH+TvlB6VNcZG2QjzsOFl2UFWOV4E/jGc8RXrNtvjeTW
	s8ZpY4ryIcm5kIKEGNIclB38VvN62PUNh5D6veTGzKdHLO7ieoDtqC48eonntdxRQA57CbbbRV9
	zVNQKPkjv+6XYmPfZb39qYr9GewBKSitqLi9bUgZg4QQX565jlP30zCQFFs33P3Uc29Qjp02YYS
	4ptnPRujKJIfvuH4xM+xygKQBWx9b3vJNBLMPn/8KokfSAUayFIyQO5UXVvsQE2fzxq/RyMFWWF
	UkWHMXIQZApIbuPSTNL7B58sLgOJmCwzSupU94NrP1Y=
X-Received: by 2002:a05:6000:40cd:b0:4df:5f43:cdec with SMTP id ffacd0b85a97d-4e5590ce6camr9064529f8f.55.1797244726620;
        Mon, 14 Dec 2026 02:38:46 -0800 (PST)
Received: from localhost (109-81-27-207.rct.o2.cz. [109.81.27.207])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e873ca1ed7sm161992f8f.19.2026.12.14.02.38.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 02:38:46 -0800 (PST)
Date: Mon, 14 Dec 2026 11:38:45 +0100
From: Michal Hocko <mhocko@suse.com>
To: Chris Down <chris@chrisdown.name>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Muchun Song <muchun.song@linux.dev>,
	"Harry Yoo (Meta)" <harry@kernel.org>, cgroups@vger.kernel.org,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org,
	Tejun Heo <tj@kernel.org>,
	Michal =?iso-8859-1?Q?Koutn=FD?= <mkoutny@suse.com>,
	Hui Zhu <hui.zhu@linux.dev>, kernel-team@meta.com
Subject: Re: [PATCH] memcg: mark the CSS_DYING read in memcg_is_dying() as a
 data race
Message-ID: <ax_HNeXnGLGd-sa_@tiehlicka>
References: <801e4a5faf956d31f851f91f11804f0f85534c93.1797189982.git.chris@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <801e4a5faf956d31f851f91f11804f0f85534c93.1797189982.git.chris@chrisdown.name>
X-Stat-Signature: n6wx7ntf6bg1hrordpk7zqrenbn84xdu
X-Rspam-User:
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 8700E20006
X-Rspamd-Server: rspam01
X-HE-Tag: 1797244728-9909
X-HE-Meta: U2FsdGVkX18PPgg+YlbxisJjiCciei315FSiBtX3NgP+aZrvYi8txOv+ZCagzghjK2dCqX3aMCHhSCIhOkWXBpV+1j1Q3exfaqXVdfywfxXnLrIOlDIpedq2wWzkKoGix1OBdktCqc/cN/OD2HjibfDWj9kzrQLG74jcOb1E6d4cviMORA2z9yVzyT6jaMC74/1HND9tf2w7o9jgGt4SebCpFiaOgdvT7jjmqCxvxSDUXSX8M7NVY7DwQ+WZfqMJLUioOydgIwU+/18S3S06VrykasNCx1vKpRzvdzsYElY5mx1JD44c+m7IeWCRoyOTFm8mI+s/U+mWMAt1yaJLFfRrZmMraiErAHUY9PFwZ0o99GIrxmv3svS0oxVde/eMeHOkMo1+2tdFHGFAHjnIjDcXJGGcKlBLgi7UiBaMu8C/fLEyEpvVKjvESFDNAXMQ9HMd0+TTe6gJaC6smP1w0lw7AgRBMOEWnICN5mBq+87ejFypTQTOrZnlStaaVg54yLGVUgI3EY/vi4ZhbWQmncA1HYLyBBzKjwSx7Nycr63hu9FW2at6FCXIYqsd9aOvRIMfJCBk6DVycLS/AqICnnlbZynx9GmF4sFUkMHufQk3Y0lsPMNTZle6Wzg3OM3K+to8VW9EY6o8eVzRYvH8i4ZsagNBmRG4+GBLg/sFc/p6vPFOawKKK1qW6ze1ZIPaIq8xH8prZYgTFEwsY3bLKW6iAy/O6aDcueuDYoCLariZcHAfin5CIu1+2qH+mlz4ozi602rC84Wi9DF7v1ksvXsF9PahPnCX6LczD8t1aDqHsfQcEomLqxXCZOEaI/JVt35qM5Ovcs67KD8sYbsAdMO7Tc6xv3Nt/6nu6mMw+TKd2ouw6jO7fmO4+uaFLonAwcZx7cliVfN8FvnM7tJ4xszq1luPB0CLrao5seyPPoQzIECL9sz+drP7/1JuMbQC1BmxNeifrVSz4wTrV5r
 ady1oran
 Gezy33edMM5LQLOwuYfxnpyK/FnoD5B4I1cSZgqE6Sl6WhHcv3+UWikhYTTpI5LRDeKG371YfWzkE4n8dbb/IGMsgmtWbinHprdhhabvb/fOn96uW6EzU+yuHLkFx4g/XvEsOO0moj/wCX+Gk0Uw4/ZdoJM4MvHYNMosp3p+SB/bwJqfNrS6zJfRKpm/3I6Ta6TS2QZI6vZAq0Il9R5F5ng7qFZsi6vFcVHcZaP2U3Q3zcBvdyYKDpYnntssDoMRmGqRMcvitkwahNWG1hIy3Enay0zzMb5sB36VNiUjVcIYnVSikgT7uLKiE11iJvrmJ7+fh3/w/PiCqUt4sDc7NviNHOeYkT8yitVKaI+eyOhts5KW97V/XwkQj1GSZjBqij234WJ7WSI/nL08Y8Px/l11ydmbGE0z/k6qZ1l4BOO+TFOPlKbosp8wJHCs6f/aY8PkazgiIeki/frELfkWmkGBCu+Wq7z4FpPo1gnKR9lUuvDrI47MgQ/yvxXu5qWQcNQEcljywEHc+kZYZefC+mxotPGqlkScKDOaGLD41jvvMISr7RLlCmE4bshhV4ZpC/KROGkZTTjCKw0GzJwcjNLrJH8xnebBuqk193r0gLRX6HBvLukno9KlncVAaXU6zuDkHtY6PsPmuqddWt3lGPCPcEGNlAsaBnwOTnsTFGk28+T8=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun 13-12-26 20:26:52, Chris Down wrote:
> While working on another patch series I found that freeing memory
> charged to a memcg while it goes offline can
> 
>     BUG: KCSAN: data-race in css_killed_work_fn / mod_memcg_state.part.0
> 
>     write to 0xffff8ab1c029df4c of 4 bytes by task 87 on cpu 0:
>      css_killed_work_fn+0x76/0x320
>      process_one_work+0x59c/0xc50
> 
>     read to 0xffff8ab1c029df4c of 4 bytes by task 161 on cpu 1:
>      mod_memcg_state.part.0+0x66/0x460
>      uncharge_batch+0x17d/0x2d0
>      __mem_cgroup_uncharge+0x64/0x90
>      __folio_put+0x12f/0x220
>      anon_pipe_put_page+0x15e/0x170
>      anon_pipe_read+0x2b6/0x6c0
> 
>     value changed: 0x00000012 -> 0x00000014
> 
> get_non_dying_memcg_start() and __lruvec_get_live() check it under
> rcu_read_lock(), and CSS_DYING is set at least a grace period before the
> memcg is reparented, so that doesn't matter.
> 
> Other callers only use it to stop retrying a limit write, reclaim, etc
> once the cgroup is being removed so it doesn't matter.
> 
> Signed-off-by: Chris Down <chris@chrisdown.name>

Acked-by: Michal Hocko <mhocko@suse.com>
Thanks!

> ---
>  include/linux/memcontrol.h | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/include/linux/memcontrol.h b/include/linux/memcontrol.h
> index 968789451035..e58506977552 100644
> --- a/include/linux/memcontrol.h
> +++ b/include/linux/memcontrol.h
> @@ -571,7 +571,8 @@ static inline bool mem_cgroup_disabled(void)
>  
>  static inline bool memcg_is_dying(struct mem_cgroup *memcg)
>  {
> -	return memcg ? css_is_dying(&memcg->css) : false;
> +	/* lockless, callers must be able to cope with seeing CSS_DYING late */
> +	return memcg ? data_race(css_is_dying(&memcg->css)) : false;
>  }
>  
>  static inline void mem_cgroup_protection(const struct mem_cgroup *root,
> 
> base-commit: 91c799b464eac06d46db68f7c03fa1d05ee49e72
> -- 
> 2.56.1

-- 
Michal Hocko
SUSE Labs

