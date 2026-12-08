Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3183E606A33A
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 13:12:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C6YgasOi
Received: by kanga.kvack.org (Postfix)
	id 5072E6B05B2; Tue,  8 Dec 2026 08:12:02 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4B8466B05B5; Tue,  8 Dec 2026 08:12:02 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3F48A6B05B9; Tue,  8 Dec 2026 08:12:02 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 1B04B6B05B2
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 08:12:02 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 6E8B380876
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 13:12:01 +0000 (UTC)
X-FDA: 85520853642.29.10921BE
Received: from mail-oo1-f48.google.com (mail-oo1-f48.google.com [209.85.161.48])
	by imf07.hostedemail.com (Postfix) with ESMTP id 9269E4000C
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 13:11:59 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=C6YgasOi;
	spf=pass (imf07.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.161.48 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796735519;
	b=hJl5cLhtxwIobNGTe8yxcsY1zTZ/Q3L83qeaxM1UipKq5HR+P/bMgVQ/HlyE7KZONxiNuQ
	dB4nheUwghNQVrNQPzDb3rQ/ztVNrzbi32ien8FY6hznq5Xfg7Dzp9UE2i3zuLpPxq2JVB
	bWrsfOWI9cKtOWtbzdALDhcKvKvZmB8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796735519;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=rnVq55QmWppCTbtqO2pKYU6CBU1/Iwj+EW98jcNcM+o=;
	b=b+9PRg9dSKWAuFBdsqx4E/mLh8kbpxXBmSxF7MlHoqpiYODKlam2HMcIeQ+md93WwpfpJt
	7ftM7hxLaopYYi0/N6jMxDTKtXUYnMfCqF/3l269RNggI89ZTAASG0F5ySi1a95cNVhoFx
	weGcasWHvb5LDdIx9n1fQoKDrdnlQag=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=C6YgasOi;
	spf=pass (imf07.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.161.48 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-oo1-f48.google.com with SMTP id 006d021491bc7-71bec1453ddso4364467eaf.1
        for <linux-mm@kvack.org>; Tue, 08 Dec 2026 05:11:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796735518; x=1797340318; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rnVq55QmWppCTbtqO2pKYU6CBU1/Iwj+EW98jcNcM+o=;
        b=C6YgasOiNBGQOQ7uTSrD0F11aKShSTVyW3xx6Dva+XGJu9syYHa3B5Mnp9zLeF0VNB
         AhdGeOz5RJawDxwHUBbh/cCKJdcGuokmSc5ae6Mo7iF/jEj+nfBiDwVtwcmI28WPtAa2
         HiSP9CFRh5NeAPbUbDYCN1wtPBVRmQb7UlVgPXsWHEOY7e10LjEWKveQOzIDtqm5q29N
         PHiT7wT8pCQ3Bev93OhLjU80syOfFq6njFRedNthRxTYRGxf5SgLpFJj/0txbpqoocaM
         NAgqrYTFdFcHjEtDbnHbWagRYs/BS8UGuMb/hR/aVKVBpBB0l3Wr4ZLkJHLFzTLIFl3S
         vxQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796735518; x=1797340318;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rnVq55QmWppCTbtqO2pKYU6CBU1/Iwj+EW98jcNcM+o=;
        b=hVnsYwPDuJJDfanGAuzM10E0x9APEOfqWiL0TNbTUb1en1cNDugF1MyOJxAPs4bKoz
         RwyR7aijurjTcn4+Y6JyRVfX5w5wCX5zFsy8tQBGvF6o7Zs47ORsjTqWxXli/PEdnf6i
         7fubYgSP2V32YzidtRzyU0m+mk9agCL2mBjVbaVInQ+6rPXjWD3w5+1JWt4UYM5m5aqW
         PXyH3R2e7u3XlqSHyMV4eH+YTH8+smRfuH4xjZG9K+MZYFtCPtss8bZTJ2adE6jj0Q9N
         ZkhGSCaBGIFhO2QBjNuuTdxxOaTdN1JW4wE8FDayLyLdMi/Br93kTg5BuwKGbVLcJXC3
         1mgg==
X-Forwarded-Encrypted: i=1; AL+hErG9fRTYIkE6b11UTiYwO2xAcDx6V6Yjb5caFA1FLFW7ky9EFII/+muWROzWB6dUA5++/voleQZDog==@kvack.org
X-Gm-Message-State: APuU4Z9gplVdvkpY+85qlE54A1LtOELQmSomv45vUXPh7Fv0+S0/xpFv
	gXlBzcD8N7xw8kKqgrGMBJFmoZlg00zXGqICmBcj50du7aJYq5Ztb5mU
X-Gm-Gg: AZFdTZeUstUwz+I7/7eVEMGwf+yE2YEboeeDgC9MY4yHF2CwkUHo0GrPze1nQZthzol
	KKap3EzhanU8S/1jxPoz7Pc0y27i3Eznfm4qlW80EzEyIjG6fUyYZBaymG6jzIYWueoz0OraR8F
	It6jCvdGwrF4RqO37WGdiOBrrwoLbouSdz42VS9O0deEIP4dcfFxE9g8IwbGsIzm/1yls9P2sts
	mKivcL0Yv29nbjbHZeq5AGKAW8hJncNX+jTGQj4Aci3T/5O73N1YCzvZu8x4J5SnnoRtu5lgTp9
	ZwwxLkTvVhPltf6zUzmC7aKb3dveB2T02jTEMea6m0gTkY2ClyoK+HLKyNFP2Njl7QxiuGfb3Wf
	a+CwGpnN6XtMxNfFzMyP+7DpsezdYhp+W8peBBFNbSOK8LFCm091SsGGY15w96v+1uUQilPXxiY
	9GdvEjRp1cgzsZ5ixQ/EIxRG4icyvkgyTRvnU92YmmAAP8fC0+08BOXuUT7YiM3U9VaVmsPUYkh
	AVdGRuoIZTWVw8AeVMv6BR5EqdHTMw8vvse63uJkLJoSVqD4jKRkg+zLmX5xDPBB8FjF6Hv5exx
	lTiQxF6gvI2IPR+6HciSHgw+zbn1nTXDfeG1vr9UUJwNKtV19R3kcDDUdbXcKRvwmz2rP4a9CBP
	qFNed
X-Received: by 2002:a05:6820:7098:20b0:71a:e798:d31a with SMTP id 006d021491bc7-71bf2071c40mr7475401eaf.18.1796735518528;
        Tue, 08 Dec 2026 05:11:58 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:2c::])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4e3a6e3dff4sm9627020fac.2.2026.12.08.05.11.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:11:58 -0800 (PST)
Date: Tue, 8 Dec 2026 05:11:57 -0800
From: Joshua Hahn <joshua.hahnjy@gmail.com>
To: Chris Down <chris@chrisdown.name>
Cc: Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Andrew Morton <akpm@linux-foundation.org>, Tejun Heo <tj@kernel.org>, 
	Michal =?utf-8?Q?Koutn=C3=BD?= <mkoutny@suse.com>, Muchun Song <muchun.song@linux.dev>, 
	Harry Yoo <harry@kernel.org>, Shuah Khan <shuah@kernel.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, cgroups@vger.kernel.org, linux-mm@kvack.org, 
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Vlastimil Babka <vbabka@kernel.org>, kernel-team@meta.com
Subject: Re: [PATCH 2/4] memcg: uncharge kmem folios with
 __memcg_kmem_uncharge_page()
Message-ID: <20261208125840.3155944-5-joshua.hahnjy@gmail.com>
References: <cover.1796670031.git.chris@chrisdown.name>
 <0e52b84e08a4691c9512e09cc0cede1b06484731.1796670031.git.chris@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <0e52b84e08a4691c9512e09cc0cede1b06484731.1796670031.git.chris@chrisdown.name>
X-Stat-Signature: qjcfrc7rncxccc3r7m6ux9ks79ufoyos
X-Rspam-User:
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 9269E4000C
X-Rspamd-Server: rspam01
X-HE-Tag: 1796735519-857663
X-HE-Meta: U2FsdGVkX19Qk516anAJbFg66b1fGIlMZp4/Wo4rJNK4EOb23J2HqSWzEiJ5l1CntrEdVLc0nUhAZG1pZ4NlbOVhd+Ocv2vF5CTfq7Bu2PV+KhB0O5KNZUHuj/dEmZYgvKEHltZMChfrgO1pNDB+lSMIonNltSjeGdopVRNl27f6TdWtoGCPOSxZINmOVUfj1jqmb/A5uasKT3VwdiwsiTzsxU/ARD0TFX38fHctXU3o6mrmHP6V+Fwkc9JBVZRzN54kwH4P63FzZ+BdRD35zD8F60Xv0QpL2x6StOFJkG8TjgnAKNctlYkUQuRxkLAo8K7bHO3U8dM6sKL+9l4//AlZjV7HSx3XsyIbjAl9/pHAEq1yLPdAjgzttCc/QDKb2UUOkz7QvDLljYl2PJOSzSnJkhtBacvEjXWCuFcZlPswURAsc6ExQFQkjA4iF1/YhkYmmgbDkDJ2DSBWUL3HxkJXSid4tGKTl/7M8I6RO5WxSmqs1sUKQM68kX22mZppYkl7/XO+RQWFgooMdzveUeFzsqD8ZjjfEvZJvUmR6BtiGt58wCQ2G4ZLN9mfZAY1xYMVc2C0HYKq2VHtpQOT8UUbh8QxDOceAY3Ihc7MtgSCYoXz2SJ6cd2QlkZzdrN212KjHE9lTiWsY0vSqfmhotRmh5VLdpCx0zJ0IzrwEmbjSm8a9HAH6rTN8U0Yo40zgkFHOrhEM6YH7u85XFZc/KSOuQ0dQVUN4khJwcS+mM/IO0ZYXLE/howuU7e6LkN2pet819A55iuPfaSWJLfmydFaVYziZjeC3LLNpHc90ydQybmU7oJ0BaPQX0j2qCfgSiCUxvzjdPMoQtV/WxBwYY+bbVeMNvMm2t9Y400MySVODYvMl79hIMDJefvy7jhJJ6rQO5OUJ8nMN4e/1E5par5NZsa3Ln00AopG1q7huxxtIgJEVllZjW33kxuhg98vGzdiecsPg2+HfbUl74Y
 iyISAJuN
 nIQk9vZqQEImtRew665/i1WREeEYaM2D769jJyOBMeSKuEwUtoqhiITXmc/z2DvYzEgUxdqdNEQYiGeGWs0ZjaWzlL6W88QpLdNj2bU7JI349kmrnfdBOzueJ50FKhjEvAWSDHwpLd8Zy3n5LechS2kxAxkb+6RvqPa4B+mPDtO29bJYn18lcqBVO2pcS5U8Jcy4AwoEfwEKpELzZWnZZN3es3rJYaiL8DIZ4UA1/pUQzJ2o/GHikrjMvumWmowgpAzTUd8g2vHYit+CUCsh897+vEV5mMWFRzItMzuRmq6c8WlOneDrOufwE8TUCXkE0sSd9dt5Qe2UQPLDdR91ZwET1+k2skNthtsfwBbj+1914QVslujUuuJdGkRPDtGQ4AjeRJohBirJGEeSP3qTQ4FHxwEHSYx0Q/Q7ZZI77K2DzrfVqy75sGesBzKgZRTtQj2UfycpcWV5D7BJrOWTic/4mEY6YGQbWVUO8YpJgS28JLeo59RpbGqgp1XnHRR5beNCuazsRtlzQi06X+vzqD0HlG3e7XG+TCnahdrVfL90H4kjduh1/GDmT8o17L95/UwAn7bJvHed6cARTjU0e7Q1Yb3yQZhbPq88bCPzrR6DcbMLTHClOqaE7lV80cjLffcNSkpAg6cvA8SQLQ7c4OS2TXRwPKPY/jXY7s9owjMGmtnQ3VWKyO4eafKqaP1VZdSxwJTjRxYPRBcls+YwA078bv3RSV/SVyyh9+kZCb3fj0Bvn1wphgD9XQqw+uq3jf0wCZd5NTdDhxDBzeb5jxQNRr6rJXWu2bF8iqnAT5vtPdxdtmQDQfD8FfhRIxXKX1R6T
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 07, 2026 at 11:05:08AM -0800, Chris Down wrote:
> A kmem page that is freed with put_page(), such as a pipe buffer, is
> uncharged by mem_cgroup_uncharge() in __folio_put().
> 
> uncharge_folio() has a branch of its own for such pages, and
> uncharge_batch() then uncharges the page counters directly from the
> current point to the root of the hierarchy, whereas other kmem pages are
> uncharged through the (much more efficient) per-CPU charge stock. By
> comparison in our case put_page() uncharges one folio at a time (so
> there's nothing to batch), and tasks in the same cgroup unhelpfully
> contend counters on each page being freed.
> 
> Let's improve this by handing kmem folios to
> __memcg_kmem_uncharge_page() instead, as free_pages_prepare() does.

Hi Chris,

I hope you are doing well, really cool series! I spent a lot of time in
the past few months looking at this path, and it never crossed my mind
that there were two ways to do the kmem uncharge. While I was reading
through the cover letter, I was thinking to myself "wouldn't this all
get batched with the gather struct anyways?" and then realized that they
would all just be batches of size 1 if going through the put_page()
path :p

I also took a look at the history to see why we even had nr_kmem in the
first place then. It seems like it comes from 5e8d35f849b1 ("mm:
memcontrol: teach uncharge_list to deal with kmem pages"), and at that
point page tables were batch-freed throgh release_pages() and could be
batch uncharged.

Page table freeing doesn't go thorugh release_pages() now, so I don't
think we're losing much here.

> A couple of things worth noting:
> 
> 1. These pages no longer count as cgroup v1 page events or call
>    memcg1_oom_recover() when they are uncharged. But that said, no other
>    kmem or slab uncharge does that anyway, so...

I guess this is user-visible, but I think the change is not so big and
seems to make it consistent with the other kmem / slab uncharges. IMHO
this is fine.

> 2. The root's counters are also no longer uncharged for a page whose
>    objcg was reparented to the root, which is how every other kmem
>    uncharge behaved previously anyway.

I left a comment on the Sashiko review, I think this is fine too.

> Here are numbers with gcc 16.2.1 on an i9-14900HX. In my tests I fill a
> pipe with write() and emptying it with read() in a four level deep
> cgroup (numbers in MiB/s):
> 
>                               before  after  root cgroup
>     64K pipe, 1 task            8800   9526        11011
>     1M pipe, 1 task             7052   7758         8527
>     64K pipe, 4 tasks           5999   9597
>     1M pipe, 4 tasks            4822   7426
> 
> Signed-off-by: Chris Down <chris@chrisdown.name>

Thanks for the patch!! Have a great day Chris, feel free to add:
Reviewed-by: Joshua Hahn <joshua.hahnjy@gmail.com>

> ---
>  mm/memcontrol.c | 26 +++++++++++---------------
>  1 file changed, 11 insertions(+), 15 deletions(-)
> 
> diff --git a/mm/memcontrol.c b/mm/memcontrol.c
> index 3d040fea074a..b2bbc1c0fef8 100644
> --- a/mm/memcontrol.c
> +++ b/mm/memcontrol.c
> @@ -5529,7 +5529,6 @@ struct uncharge_gather {
>  	struct obj_cgroup *objcg;
>  	unsigned long nr_memory;
>  	unsigned long pgpgout;
> -	unsigned long nr_kmem;

So awesome

