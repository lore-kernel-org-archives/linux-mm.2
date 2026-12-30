Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CA3EE606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 15:24:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Hq7q8NSU
Received: by kanga.kvack.org (Postfix)
	id D770C6B05B6; Wed, 30 Dec 2026 10:24:36 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D4E596B05B7; Wed, 30 Dec 2026 10:24:36 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C64486B05B8; Wed, 30 Dec 2026 10:24:36 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 557B36B05B6
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 10:24:36 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id BEA2EC0C4A
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 15:24:35 +0000 (UTC)
X-FDA: 85601021310.15.8713F39
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	by imf06.hostedemail.com (Postfix) with ESMTP id 98D8E180010
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 15:24:33 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=suse.com header.s=google header.b=Hq7q8NSU;
	spf=pass (imf06.hostedemail.com: domain of mhocko@suse.com designates 209.85.128.47 as permitted sender) smtp.mailfrom=mhocko@suse.com;
	dmarc=pass (policy=quarantine) header.from=suse.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798644273;
	b=H5k8KJVF3tBnfntVa8sPYc1DSOqJyY39gs6X9dMqjd8UjxvIOsOFakg33MLvsi/K38j2uc
	Aiae6p8lBuXsoRTwrZhuUK8p710w8z7mLOrai2c3NNsvBYS+yjp367WxIU3iQETmq/43Vh
	8sXHBpgglvryCi4k2aEqUnZ6OYOqInM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798644273;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ayY07DjfX0y/JVg4NHZX6OO8bdoJ+BeMqh1rXiiMZtg=;
	b=hOZPBoAftYtb/2dGvkz2tUJFRABoDMySU4MrYkO2xBvmOk3avWKhwa+QVBIgDqCoDqV7Kz
	J4ueUcnczqKGgVBfIyl5a4lMhoYiuR84LdeU14QQnWiuR7BGDT2i8/w1YmhDaPNetRFz/h
	IybEelsQK2gaEFOILfNrnGbwuDX6xkw=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=suse.com header.s=google header.b=Hq7q8NSU;
	spf=pass (imf06.hostedemail.com: domain of mhocko@suse.com designates 209.85.128.47 as permitted sender) smtp.mailfrom=mhocko@suse.com;
	dmarc=pass (policy=quarantine) header.from=suse.com
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so67516765e9.1
        for <linux-mm@kvack.org>; Wed, 30 Dec 2026 07:24:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1798644272; x=1799249072; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ayY07DjfX0y/JVg4NHZX6OO8bdoJ+BeMqh1rXiiMZtg=;
        b=Hq7q8NSU0rZgKbuKolOfH8VTXnvDbydDkUWsdjHhnOWb2G5BHkErIe9vdI4YJxDZEt
         eMdGbywzbvASaWimYnUZKL5aGXRV2Qq3Rvm5hkfaG105ODB+2GGs9ZYuU8SicvTOR1bs
         mkv5olzvds4kyMzw/poEYuaFt2dwOiH6clCuHzsbdtw4Z+RHvxmPIYaYlslNumuFHVeM
         7PVOdinuPMEG0wNTX+gVAqNDd823IkOXnlXC9I6BeL9qKoJ9JxK2kDBWeCKwWdbYZGww
         uFq1q4esndRZTmfR56gHONUjjVN7IeufJizHA8BJ1p3ia4a1oGW6RJBwD1l/5EDFt8jS
         42Yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798644272; x=1799249072;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ayY07DjfX0y/JVg4NHZX6OO8bdoJ+BeMqh1rXiiMZtg=;
        b=aDd+m9gFm/hzfOvcQOsCMljFKXiNOW5VTAMX6CFDm1ehOSemfvoDpm+TMxwZ87Jr3l
         dohvZg++nbLAufpr+fBV7bw/ddLdh94wbPWRfkhECcikepJstSY6TJr5Rg1MJFKIS93r
         GBmDmTIlWH5CVFL8uiPGQBgstfRQ+XCOmP1eO8b59iRE+V8E/1300/52cKDmie9ALw69
         VEbFdoge+WM61ML7JMZnfGhCkY3bxfAKkFaYP/R77z4L7hYu6nlpziI210Z92rtIlPRw
         4G8A0qdPBh/w/5UR20bViV/zVs0Vt3/zqsTWGgwT0Nfkpu/JM7eo+fqP4HDKt0kTU4wQ
         axqg==
X-Forwarded-Encrypted: i=1; AL+hErGU35SwRIOEqK178De3uTXR3rJHoj+c96R0AYmWP2IG9K3nsr9j6vUiIVZeRyzw//2T4t6dXcZpRw==@kvack.org
X-Gm-Message-State: AB4q+uHEuVtwIn2MLxgENFs+1Swyq5RoB58J/BK/gDBTAYfeFPLmzhjU
	8Van82euYq9Il7J9MBcG/N4nKqQXABK2dMVV2p9vGIJPNOHmaMrsAVBu5H9xuCLo8mk=
X-Gm-Gg: AZFdTZdIDjDRP7CvLvEn7WZhpbzH3LbkGcvhjSj52NUtlsJv3H99lyn/0GdV0EIWCo/
	AJi/LS6b9N/EmK4GczW1tFYr5+khvIsf+pv5KsCoMw7Yf2Ji/6hDMignztgZEOATWPBB7Lq9oII
	59FbHtIxcdDTUlMY8tx8QIFDyX8xlqXNUgbnNgP1eFLsv88T2RcJbUDTQ6yk/iingXP75wLohSU
	MVRBhBrjiBu447QjxbTdKW09imyse+co8KpHZVPcYbe+y1ly41dJsxoVBXm8/nWiYuBR1UKKLN6
	Siqs5QKVY9df+3bxvFbZewhKI12ydmDwtblOPQupx32ZopI0bQjCimGdWg6mRA0Cvk0hgizZsa1
	BJJbX/G35jWOJ1puGW56BTr9W5zkdSe2RY0ZWhStt3vhHZSERyKlcHyzfvF/Rsrk53xS2BCuajU
	zWqnYwhKo2Iw4HlvA2k2wUltfYBP177DcX3FB0XvRQ4ycMDNCC5Nd1Nj9J7dJzkx/r8CvyoW9/9
	tYjlimzi9kAgcM5o7QyiC7yoLQ1j6nVVk0U66fTmk571gC8FI13RDJHs3IRIIRctc28dE4DpWG8
	JB+duccK20o0EbOuoAOVXIteR+Z3wQk8c6xoOTZ3REMtZxMIBsmRVZ4G7N4F5XbhRwbhHEBDbzJ
	RsgV/9kI=
X-Received: by 2002:a05:600c:3f0d:b0:4bd:c97a:7e96 with SMTP id 5b1f17b1804b1-4bdcf8ba039mr370815075e9.30.1798644272114;
        Wed, 30 Dec 2026 07:24:32 -0800 (PST)
Received: from localhost (109-81-35-19.rct.o2.cz. [109.81.35.19])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2e93f2sm877702795e9.5.2026.12.30.07.24.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 07:24:31 -0800 (PST)
Date: Wed, 30 Dec 2026 16:24:30 +0100
From: Michal Hocko <mhocko@suse.com>
To: Alassane Ndoye <aloutndoye.an@gmail.com>
Cc: akpm@linux-foundation.org, rientjes@google.com, shakeel.butt@linux.dev,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] mm, oom: drop the VM_FAULT_OOM warning from
 pagefault_out_of_memory()
Message-ID: <azUiLuKkI2Lnrw5P@tiehlicka>
References: <20261230140126.36833-1-aloutndoye.an@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261230140126.36833-1-aloutndoye.an@gmail.com>
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 98D8E180010
X-Rspam-User:
X-Stat-Signature: h3tmp7dmxbxh1cbu5fbkp4ztywmywnb1
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798644273-51903
X-HE-Meta: U2FsdGVkX18UxuesGZjCrc7BWGYys4x7j7hxoaYMSIflQr23v9ISey5VaNu2uWdRHsXc/DjznVu+0BikQRK81+EOzOtl/e501sNrNpNe4pUl6sk6EfXhdPF1GZ58ia/6LDEsJYkQSziPwCQNHSGFvRzQrANJPHVuoVqKYRzQqn35/T5Y3tR/smiaHGOZcrvHu33iHUQDayHETbpvL7WIPUVZj+OFDzrurhY9hI2peL7Jr03ZYIIhQiabLmbUpvziE9FwACxtYx0HvvI6P6OlEwy7B5flYsLzWJf2smuLbZ2y0b0xSthbgmKzDxZvttFWe0XLzzVYvWfJDrqYCXssNNRb30DqsNFkqn+laeH4easlBWuHA/VZeFKjGS3mkVB0A7VmBuJ/aJ+2VB7mGOWXjkwuGGxQ0rMm7ttgtX1W5izWWloovsiJqNN6AlF3NeRpeWy+SibA9dC5UvgpFKiTZwcD0zKbW2DcMArP7PuAxHWAvQxlSY1KLLbQkV4RfA/toVY/C06gkMLlxXnQLYo0M22EJGVanixA6cSt9/2YKd1UtPLVo6SyDqUF9qiUA+0uvvk/SVIFpGBwMerRjcws+CF96PXn3sAp2R1RaNHyj4PK9nEIGdkdmrFq5+q0PakgWqTma9+mMZP99uaYXOxjt+hEDzFkWvUsaEsgY2Nj9rG/3EkIbiJPp1o7bJnYQveOoWI+amPS/1ayj4T8WCk2/Lkw9X23Y6IGJyvsDyyOLtMBUBKzNI7HDhc9jwZaD2655W72uONczuywmtcU8c6n3nIL2xptkpf86VE3C8706y/XOiHqRCCapRJ4P5qlyAN77ZBxnUUSTB2YPKZzC5JMeQuMRLPtf8dFji5woR/hTld9NMQxoLYJj5FhvSFKfoPzH7CVQHVYVdvKJBhuuoZARQ0cuo6GqV1zLoY3D2mpQ7o9lJEz6+nWB/V7/OIJfdf0KUb7emuQdrVKLi21m26
 onpy01Tv
 E76z/mG9tM9BhDBgot2BWTxmzHaugvZBNU+HgInWNe0V22GiKEmKjRGgmBU3LvxrD+Wyncyh+pqe6YjwrlDVZQ2SjicX177Sds1WgOdD+tIUuxydmCB7JRvmhQlqgVyEIuIkuOl/DTvyjdwSbO15PoQmodbkl9THG+ixmzHqZtO4d4CLx3fBp0r4qUdlppwMEjffHRQeokGPBmTo86bx+YZtATSlNhBbgLaAC+7+kV4KOgrfFiRkf+BvJDKyNEyYAWEZx2HjRYLAEFmzHi2cWm1qmFezN2gvTV8dfltR59t0gr5BrgBUITIzBGiv2+sxGXKGkmRLpppwNgjGzhLlclSNA/IZwbfw+SbDqjZdcFq2CgvlJtJU4Pv4Ltck8/riK0RBriduwg2mqo4BzMOTMmrgCRf4sw18TCDFR6TR0zrh5hkWf7oLBReVfktBvWlM5KrAWmmHnAxot/QWGP3ttGHtl8gtjSD/CCtWM8Pz8ykVlEw6Pl7N3hfMbz1x9nwnVcce9lelV2Z9qdtWjwEYJYWt1Z6q1bYseC/bzCEke4H3I2qw50QvD9cK7nbYHD+Atb0uZTJ/ma8pvKbE8ZCD/Mt8k+kr7XpPFY5S83WEbcL1HyCWj9UkQPh77TwV8wUnYD7fGj9W+JdP3kQksZjv7/RcmhOIJeS8L+CBiOHzAY2Us5Yg4ss/HsCoiF23vQ5J67UphjmkqHy/LzsdBiJj+89dsG6YcdMmqB3c4PnF0E4vOEdsgo5STBIt8TPlAFTfBGt8AfYDvmItwn90j2jILysI4yV0c/p+CVwpPaeR0dN0TKvA=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed 30-12-26 14:01:26, Alassane Ndoye wrote:
> pagefault_out_of_memory() prints
> 
>   Huh VM_FAULT_OOM leaked out to the #PF handler. Retrying PF
> 
> when a page fault failed with VM_FAULT_OOM and there is no cgroup v1 OOM
> to wait for. Commit 60e2793d440a ("mm, oom: do not trigger out_of_memory
> from the #PF") added it to notice faults that return VM_FAULT_OOM without
> a failed allocation.
> 
> It also fires when nothing is wrong with the fault path. If the only task
> in a memcg has oom_score_adj set to -1000 and the memcg is at its limit,
> the charge fails and each fault ends up here. The OOM killer has already
> reported that there is no killable process by then. The warning adds
> nothing to that. It names neither the task nor the fault handler, so it
> is not much help with a broken handler either.
> 
> Drop it, along with the fatal signal check that only guarded it. The
> fault is retried as before.
> 
> Suggested-by: Michal Hocko <mhocko@suse.com>
> Link: https://lore.kernel.org/all/azTn6LM9GN9YkXrs@tiehlicka/
> Signed-off-by: Alassane Ndoye <aloutndoye.an@gmail.com>

Acked-by: Michal Hocko <mhocko@suse.com>

Thanks!

I will give this few more days for a review feedback and will route it through
memcg tree if there are no other objections.

> ---
> 
> Notes:
>     As discussed in the RFC thread linked above. I am dropping the
>     throttling part of that RFC.
>     
>     Tested in an arm64 VM with a small custom config: the warning is gone,
>     the OOM report is still there, and test_memcontrol passes 19/19.
>     
>     Also applies to linux-next. oom/for-next needs git am -3, because the
>     line after the function differs there.
> 
>  mm/oom_kill.c | 12 +-----------
>  1 file changed, 1 insertion(+), 11 deletions(-)
> 
> diff --git a/mm/oom_kill.c b/mm/oom_kill.c
> index e025efb35..29768246e 100644
> --- a/mm/oom_kill.c
> +++ b/mm/oom_kill.c
> @@ -1216,17 +1216,7 @@ bool out_of_memory(struct oom_control *oc)
>   */
>  void pagefault_out_of_memory(void)
>  {
> -	static DEFINE_RATELIMIT_STATE(pfoom_rs, DEFAULT_RATELIMIT_INTERVAL,
> -				      DEFAULT_RATELIMIT_BURST);
> -
> -	if (mem_cgroup_oom_synchronize(true))
> -		return;
> -
> -	if (fatal_signal_pending(current))
> -		return;
> -
> -	if (__ratelimit(&pfoom_rs))
> -		pr_warn("Huh VM_FAULT_OOM leaked out to the #PF handler. Retrying PF\n");
> +	mem_cgroup_oom_synchronize(true);
>  }
>  
>  #ifdef CONFIG_MMU
> 
> base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
> -- 
> 2.54.0 (Apple Git-157)

-- 
Michal Hocko
SUSE Labs

