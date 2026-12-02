Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2AFAC606A322
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 19:44:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=DCZByReG
Received: by kanga.kvack.org (Postfix)
	id 837B66B0606; Wed,  2 Dec 2026 14:44:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7E8146B0632; Wed,  2 Dec 2026 14:44:40 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6AFCA6B0633; Wed,  2 Dec 2026 14:44:40 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 41EA86B0606
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 14:44:40 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 6D4784046A
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 19:44:39 +0000 (UTC)
X-FDA: 85500070278.19.26B63DA
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	by imf06.hostedemail.com (Postfix) with ESMTP id 37C7C180013
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 19:44:37 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=suse.com header.s=google header.b=DCZByReG;
	dmarc=pass (policy=quarantine) header.from=suse.com;
	spf=pass (imf06.hostedemail.com: domain of mhocko@suse.com designates 209.85.128.49 as permitted sender) smtp.mailfrom=mhocko@suse.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796240677;
	b=f07nQbd0iBCnt/utDszoIf9AaaJfUUAJQ3GJ61ER9QGVF1pjRJB3FDjrjSbXYmTUijgpLo
	/c9hRtDNpyxYNaccXSuT/yeSY/zwEodTOXB+UVOhEfYpe2mQJG6Az5PdV42IEfb4w4jRY+
	+25UPsdY5wCCNqVYw7UnCLb1TnBoV2M=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796240677;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=rWzlPPagHpZO1oxyVx3L7006CLiusBbH9aDOKiatIZI=;
	b=heYdoDfPKbbtY17ogEHNlIvTRQUc+DqElEzZ1bg/GPBuybpQICXIH2508Y3g0cTxHbV7Tm
	KPsWUity+i9YQNDpvGo363hNszF60mGJNGun9uq3tXGGWMMZAuaVj3Jz8pMCLQLFIxV3Fo
	ppPAxaRmtl53+2vpKw371Gus5KzPQgI=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=suse.com header.s=google header.b=DCZByReG;
	dmarc=pass (policy=quarantine) header.from=suse.com;
	spf=pass (imf06.hostedemail.com: domain of mhocko@suse.com designates 209.85.128.49 as permitted sender) smtp.mailfrom=mhocko@suse.com
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so108414625e9.3
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 11:44:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796240676; x=1796845476; darn=kvack.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rWzlPPagHpZO1oxyVx3L7006CLiusBbH9aDOKiatIZI=;
        b=DCZByReGLMxxpQ/jUf/phJNSmuF7HepZMWcnmShLBA9I6VOaiF//Vrds7KCh9EpmGf
         tcdH0eDPVhpOiHaNEL8YIYCWaHX2WRBljTf1nzbnkJ3xLOUmEoGzPZLAIuSSZIz2OhHW
         cn/ywtkVSPXQ6QXemdTVd6OxUHM4OEOvJzl8KjIL/0QmTx2Gw5j901/SQPsq16krPueZ
         uO1g+OPsQVmX9+uJ+frs4Z05mzoQknPii4oKhE2Gd9J3dlie4Q0Lzae8nJukQXU/B/b8
         rOHJCl9vNJeInuCg76RbDepjZnPcFbNTLcPhxj9G0eia36lrEPfEjXia5fYpuyUgSQT1
         XbUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796240676; x=1796845476;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=rWzlPPagHpZO1oxyVx3L7006CLiusBbH9aDOKiatIZI=;
        b=Z9PdRRMtIldMYtKpnQp/fdLXxi2QKy6yIAr+sxN9DKOtkEm6/GTSdjvRo00zFeQzDT
         B3Uj3ZoLo12E0lNTaKgAxs/4YwraWrISGit7T6yAGlJmrdukzg/sUU6I5bWpbhD5rAIq
         n7oZdSrA1fbnqjhWN4hA/JqGy9/Z1hAsnCmPDE0m+NRL94tgMuKeRjTg8CU8sZRw9W4b
         ooUKBvvarBYPblvdJph49yxwmtFp5cVNrnV6D82ziczt2xZa8fU8jBP2VY26UoxPYeMF
         D7xjRyhpmwo+32zTHY0M91SMjlzhgn/XGtKy7d7dnuAZ2UfZKsYXjBkInNvJznBT5/+k
         +ztw==
X-Forwarded-Encrypted: i=1; AL+hErGsVA7inde9Mbr/4CDK2MzPyq64BzWST0r7TAzC9AQcvpiti56gYpFZ7ebAcmI1x5BzzHZ/5t0Lmg==@kvack.org
X-Gm-Message-State: APuU4Z/IFDPHQRgmO4Pw+uKeRD5M3UG1SFOXWm1Ld7rwqdK7MqWy1x9C
	dq+HYAwDpFs2rgpJcxSfPkFO6CPL6PHzC6aXf+6/mdvV+t2hqRimpULYry8h16Lx2+E=
X-Gm-Gg: AZFdTZfDPl/vkhmn47NJBzNVf6/y59P68z4acHxGO0vXCq2jNEHoc0sI+o3RfKQgyhB
	0lhHRiUK3PyJBq5M573Ukw/yMCDUX708tC7voEInQOTGsEzXhYhKWUQmgrcEFQFsAESz0pXLYiZ
	OB8BVCfmowLjs5+BKHN/bcmZguZ2sJCHQqMobz0dsOQP4Y/HBZci7OdPX6Y0lgKFxUx9WvWvRh1
	J/PcITPLU8o+7o2u1tCW1KP9bwa+mFQT5E2ldfJQxRWuV49YxH7tohlcGqzzDCAkX+v+V3MZzWK
	FR65RkRX1hddaUzaeUrsDcQuQbDOcqaRnjjP+MfpdyE6fCgQUuTqREYZNiXrzr0ctWF7BiwKYv7
	mIpDS6/IXyyi39kp6JPB9r6BTQNocUrxwPrwhgJJKIOBuMuKbBZWb1+bTd1rLQFa7o+fda34lMb
	WwkuBD3WafmKDJjiuiUU99CEDtJE4AXLsEc6242TJ2+tK5kjq9xzxwb026OJ/F7YoWiaAMngrg4
	ZKtEfBXwcKdinys+e77MOiWt8qx6960Ru28rlUeVdFi+skxZsFhwnF2hxRKnyv2NeCbhh+6hq0p
	TUMl/L8OXrgmcWZx7/X0DHpeArT1iBUpLbHIk0g=
X-Received: by 2002:a05:600c:3508:b0:4b2:3c81:d1 with SMTP id 5b1f17b1804b1-4bb88826921mr838768345e9.5.1796240675813;
        Wed, 02 Dec 2026 11:44:35 -0800 (PST)
Received: from localhost (109-81-21-11.rct.o2.cz. [109.81.21.11])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb90660cb4sm1124499325e9.2.2026.12.02.11.44.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 11:44:35 -0800 (PST)
Date: Wed, 2 Dec 2026 20:44:34 +0100
From: Michal Hocko <mhocko@suse.com>
To: sashiko-reviews@lists.linux.dev
Cc: David Hildenbrand <david@kernel.org>,
	David Rientjes <rientjes@google.com>,
	Ben Gardon <bgardon@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org
Subject: Re: [PATCH 08/10] mm, oom: wait for rcu_call callbacks before
 retrying reclaim
Message-ID: <axB1ItfYo8kyyO_i@tiehlicka>
References: <20261202095450.296675-1-mhocko@kernel.org>
 <20261202095450.296675-9-mhocko@kernel.org>
 <sashiko-outbox-246218@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-246218@kernel.org>
X-Stat-Signature: 55i47cpi1fihzryuetgxfgrobxze5o47
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 37C7C180013
X-Rspam-User:
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796240677-143125
X-HE-Meta: U2FsdGVkX19OxKvzG+VkB99q7wR0nO3CzD6OQCeBjhjAfsC1B0LPfPxNDNPqPu20bCIJGuNyO2k4k9TqxBpY8OEES8C8OnZbK2IzYbV0n7xqLf6Pz9dVZwQnXNZ7da0A4ZpZ/LkPZMtTUS2wE3m6fbT515AgWgIHKQyIVgnGVzUrlWWqlhIkJSnfk/XmhNyF5mVeniH2MdcAVjdTUNxtGinBUadF4K1uFUkj0CmThgYbgGL/XYXzITDH0yUuRDnwZ/QzAJeJezFZczX2fa0UgPQe+L7F3iONHSQnSM/NwJy/OFCrEqoVk1pTZ6Uo1/RBmpJpSM8IiQQXiLdUqITX689hAA/GAYRW1EsHruzJaS+wdQBtdmZfF4TB/8wHWNgES0rVU+J0i0TUDZyF5n6LcFH/2wqxOaSJCgAn6LtTXkSCSF1UXmCoKaJuQ/gNvo1bgaNcZBM64tdZdx/xqkNAdTBgCaQDLKJeaRVhISr7p+xfB2xLBK3eRx5C88i0CqjoRawBIcqIvQtyK97WTO2njB44hqYWwToV+IBxNl/lO1j2Xfd9fhZQKujIxASiURNABZOcNFOpBZo/k65JC2514OFo+3alo2QMlNR5IB9Z4iWng+5ItOKY0/Lhf2D6lwr+SK8IFp65Yld4UmChVXiiduYbxpQuXIp5U5Xj2szxfVK1x8d9S+HcJLe3MlQhh/+Kj9rTVPFvoUzP568XheKkr3lv5dBubDfiYg3YB0RNzst/kHFAuu68TuzZaf3KBkOoweq89YWUvnNdNO/u87gipaIKUTdcobKb0o9LmfilW+B09im/HXvmAT5UgaUo5BBpZ06Kq22mqxanAIUhfnUfu/ni7blsceSj4SccHBtfZzX3YthR7+xiR9Fdp0ymhLyH/25PtTdfzi7RAMTOO6kh/Rj4iIyJtzgtjIeOrgCW9RmwPB0XHkLfDMO+U/jBYMPnb5l5U4GwNKOHyx8pE3Q
 25PtT/CP
 8ox3WfMjEDznoIBeVeVGJZJATxKDqHDEusUe1tKzEV7a8xPCw88VBdlHVCy2VRpbzfZtRGQYc8QnAju9IuPNsBp/mrEjao6F2+eAruQYG6aU+3SZG5UTOFQeLUEalTBfq0nJ0+J+NF5dx/wJz4fjKWZQWU3L+9adyaUq9vL9EpO7pDEdDA2k8hsaOr3Viu8+BisBCMaZOGVuba5y4RD/++FlwgcE+STNvnKRtLuPnLYNDQZFhTNEuVssruvnnA/IFmhekvTLa4CfR/qep0lHdnXbM+Gii8T6k9DY18MQf0ufo5hYNvwB+zd4xfO2aoHN25FwHbuhvT2yPh1pdO8faOgzY/XK2gevja8Hin9wmJNfzWnPQhlgxDfy2IHj3ij1s2MsiUaV03PzBZU3U5Gg9Hse0K+Rn3xgA2y0wsq3IDTSwId4WZ5EtIRuf66+WPYogp1gXgHhHSDh9Bt2+fgZ8YcEzh1bvmFCFWVP0oBqQN3/RBFeF9fkM5ksZwSLSdlneOQrq5u6Fc/kteDOLbuywqm1/mm00kY/RWjOlUzZv48xpmIGtWhbYN6TlBASoE3beYJ3l0mCzBu2bM1TszhCEI9wM+T3HhMMiCwMHvoQZZrnrFbhsZEoci25bGOZb+QOEQfGQ6ilwQ/8vlq1K/DcOSuSR+47hHJyTDUh8LLXqRGSNfRjt5qgk91Y2QNAK5QkqF0eOIjEFR8oMn63yu6h8H5pCO3stTYvknfCbfh4DJZT5phi4i0OKT55ImMhZfyOhAybImbYvvlq4w6ury0PHMCUIJ3oHIYoNLmdg
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed 02-12-26 16:31:02, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [High] mm: rcu_barrier() in should_reclaim_retry() runs after zone
>   watermark check
> - [High] mm: should_reclaim_retry() calls rcu_barrier() even when
>   reclaim progresses
> --
> 
> commit 80d44083709f0dc6896c3ee8f1c5829f534bd7fa
> Author: Michal Hocko <mhocko@suse.com>
> 
> mm, oom: wait for rcu_call callbacks before retrying reclaim
> 
> This commit adds an rcu_barrier() call in should_reclaim_retry() to wait
> for in-flight RCU callbacks to free memory before retrying reclaim.
> 
> > diff --git a/mm/page_alloc.c b/mm/page_alloc.c
> > index aa1ed599c7c6b..c4dc421e7edf1 100644
> > --- a/mm/page_alloc.c
> > +++ b/mm/page_alloc.c
> > @@ -4713,6 +4713,9 @@ should_reclaim_retry(gfp_t gfp_mask, unsigned order,
> >  		schedule_timeout_uninterruptible(1);
> >  	else
> >  		cond_resched();
> > +
> > +	/* Wait for any potential call_rcu memory freers */
> > +	rcu_barrier();
> >  out:
> >  	/* Before OOM, exhaust highatomic_reserve */
> >  	if (!ret)
> 
> [Severity: High]
> Does running rcu_barrier() after the zone watermark loop cause
> should_reclaim_retry() to return false without re-checking the memory just
> freed by the RCU callbacks?
>
> Pages waiting on call_rcu() are not counted in zone_reclaimable_pages() or
> NR_FREE_PAGES until their callbacks run.  When remaining LRU and free
> pages are below min_wmark, the loop leaves ret as false before
> rcu_barrier() drains the pending callbacks, so should_reclaim_retry()
> still returns false and __alloc_pages_slowpath() proceeds straight to
> __alloc_pages_may_oom() instead of retrying the allocation.
> 
> [Severity: High]
> Should rcu_barrier() be skipped when direct reclaim made progress
> (did_some_progress is true and *no_progress_loops is reset to 0), similar
> to how commit "memcg, oom: wait for rcu_call callbacks before retrying
> reclaim" only calls rcu_barrier() in try_charge_memcg() when nr_reclaimed
> is zero?
> 
> Calling rcu_barrier() unconditionally on every should_reclaim_retry() pass
> serializes all multi-pass direct-reclaim threads on
> rcu_state.barrier_mutex, sends cross-CPU IPIs, and waits for a full RCU
> grace period even while normal reclaim is actively freeing pages.

Fair point. I will think about some more. I have to admit I am not
entirely convinced about this patch. I should have probably marked it
RFC.
 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261202095450.296675-1-mhocko@kernel.org?part=8

-- 
Michal Hocko
SUSE Labs

