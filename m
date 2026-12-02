Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 339DA606A322
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 19:33:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=PTyqR6l3
Received: by kanga.kvack.org (Postfix)
	id 4C1CA6B062C; Wed,  2 Dec 2026 14:33:07 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 472996B062D; Wed,  2 Dec 2026 14:33:07 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 387F56B062E; Wed,  2 Dec 2026 14:33:07 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 114F76B062C
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 14:33:07 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id AA63C1A0472
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 19:33:06 +0000 (UTC)
X-FDA: 85500041172.06.8989DEA
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	by imf08.hostedemail.com (Postfix) with ESMTP id 609C9160014
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 19:33:04 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=suse.com header.s=google header.b=PTyqR6l3;
	dmarc=pass (policy=quarantine) header.from=suse.com;
	spf=pass (imf08.hostedemail.com: domain of mhocko@suse.com designates 209.85.128.44 as permitted sender) smtp.mailfrom=mhocko@suse.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796239984;
	b=gw9ieBeooW1OIerUxb2vrsmkq1gxYrwb+f0BQXF38lbbn/sJXPKtQtMD8MJVjp3eSxhVfe
	qEGjLwYP7YC/Awt4KLFQ6bIdvwAt0Y/AirMPFQiDBiimexaCDOkUetU+hdAnAQx1Mo9C4y
	gf0zRuiJ3upo6mn4Bvi1C8vWsOGri6k=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796239984;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=vorLw+zxK/6OWTdQzK8aDYUjeQ6ABv2rwu1cJ+c6Sk0=;
	b=eaxRFfzdUi5KgTL4Vnhp1OtNRJb7tMcnzg7nEuob3F3hsPXE0blKQAKGl0kcX1+94fAlvR
	ogfvof8X9106nq8JLbesJQ4HAWHnNSlr0fks1qz+Yoq80dlZ8SdgE1Z2KhQTUDCbxttyF+
	E9Zn2YMualoDzJMoDRVsPb1KfzC9Obg=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=suse.com header.s=google header.b=PTyqR6l3;
	dmarc=pass (policy=quarantine) header.from=suse.com;
	spf=pass (imf08.hostedemail.com: domain of mhocko@suse.com designates 209.85.128.44 as permitted sender) smtp.mailfrom=mhocko@suse.com
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bb6886d30aso128571145e9.3
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 11:33:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796239983; x=1796844783; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vorLw+zxK/6OWTdQzK8aDYUjeQ6ABv2rwu1cJ+c6Sk0=;
        b=PTyqR6l3T/yEb0SWx61B7L3xSAqDvZHSmgVL4Fm0fIWhMYON99CmZw4cqiWdyKqSX/
         9ppDOOR6R0eFbxi/s4bmcGelnNG2L2cs3dMa9fTgkpmNLSJjy2v9jPqWkJvWRoux09kX
         N84dDKS7xgYyqz4248akDUCv2cObGDzyn5yGHu/Br8hsh+UduwVsqoYfvdfy54CLXgoz
         cQZ3nmJ4I8KIC8ss2lBS+u00WPIENBq4PirfAbzwaB/BU6kVMPJukn8plKovOfXjnMxo
         MJ/EiIjfzJM7EXDOM8OjpvGRS1oWmjwuefVOp6q3SosTfa3PbSsBXfwwi6m6n9zmr80k
         QdPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796239983; x=1796844783;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vorLw+zxK/6OWTdQzK8aDYUjeQ6ABv2rwu1cJ+c6Sk0=;
        b=NhmR9SV5d9bgEjMxUmJkrstSDnD9tr9l9PM1MgVhpgGuC27+HUGbE9ww7g0K4o23k7
         l1wcBM8flIwiLZpE9Mci1s6xHV040dOWj90TgkAtYGnhwfsQtng7y6k/XiCuVeBocGyS
         H7WV0NgsOi+An5C+fUjckD8K3X6rXM/mlyXzIh2wQdLm3FHmpenX0ljp1jfMYOj3OEiy
         8rdZIs5VHkTiziw5yuhgy0KxICNdNn4bgY7fmVyQJzA9I0rrUgzWyewGqjlNbu1hGHbF
         N7/FGnFV13eyyUFoaaNdR76HurbyR53gGA/yzjxfR6gARDqIZ6T/CGvtYNscwJpqL/Mq
         7Shg==
X-Forwarded-Encrypted: i=1; AL+hErH/30Knv9jLvTOtyAmXOSBnU696HVu95/KUr0JSURIVxBFn6nu97H7ShWip9ufdDA/T+HdLVgG5UA==@kvack.org
X-Gm-Message-State: APuU4Z9lo1ann5/vqitg0pSdGcAljws2dAavVrrvPelVJ+uR9sRYvohP
	cUW/tCZO65nAbweiKG5ol1GUNCKeFx5x4mxLjTsntz6JQESdWKjh6kIpwi4yp4R5IJI=
X-Gm-Gg: AZFdTZcEVJ/EZOtVACKUcUSI2dfefrlAogxE9Lrb4EZxc/H5vKve0r4QW+/+GRaoF8A
	VZq3JjDoUpixStQN8A5TauUNMJUsI6PeHyXY1bqdE88scmDqJe7ty+emA2gIeoa3BiQQ00VyGd3
	QzAqt4HVczt2ZqFvlmB30Tj0f0VSJLKVZy0ZSZYkq5F5HghQB34w5fVjFMFUpn5heWvlDQrpl32
	sKAF/W9/kkWnyU0kyUIVy2fDkd10TdhVRLbxrxu5whnpltad4wZrxr3ftwKZEnGAv2iqtcrIY5i
	zS8wgQyMlTa0PReXZmS9THVI8fE295dE10DFL5Ps3I8hPTf41Da/k7PE6mLEabgRNhKjrVE2TAX
	pEP2BjTDpKRxCbY4OTulPL6OGW/TA5zOv/2gXEnNF9yLPXLK6Wk39CN8DqBBIGk1K/h6wj8H6b9
	wL78wUfeIol7X/w7iREwyK+CG4u6CR120ZQRGBFrutCo/V1Roq7J/6A7SXt6Ka8Igsen5IIvLqZ
	n9YuMhTYZcEkRE0HmU63jQZnzY2Z09OnvS3F7i9M7gnGyGa18SIxKeM5VLPMRl53Emx4m6gt0Hj
	QlFGYe06YyXspDXTkMF3SwW8AwulLjNAgmfL9KI=
X-Received: by 2002:a05:600c:3b84:b0:4bb:6f45:2a6d with SMTP id 5b1f17b1804b1-4bb888074bbmr972051575e9.12.1796239982909;
        Wed, 02 Dec 2026 11:33:02 -0800 (PST)
Received: from localhost (109-81-21-11.rct.o2.cz. [109.81.21.11])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe0055483sm10653475e9.6.2026.12.02.11.33.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 11:33:02 -0800 (PST)
Date: Wed, 2 Dec 2026 20:33:01 +0100
From: Michal Hocko <mhocko@suse.com>
To: Harry Yoo <harry@kernel.org>
Cc: David Hildenbrand <david@kernel.org>,
	David Rientjes <rientjes@google.com>,
	Ben Gardon <bgardon@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org,
	LKML <linux-kernel@vger.kernel.org>, Chris Mason <mason@kernel.org>
Subject: Re: [PATCH 07/10] memcg, oom: wait for rcu_call callbacks before
 retrying reclaim
Message-ID: <axBybX-Y4utVTsrA@tiehlicka>
References: <20261202095450.296675-1-mhocko@kernel.org>
 <20261202095450.296675-8-mhocko@kernel.org>
 <axBt-bpsIh1CqjJL@thinkstation>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axBt-bpsIh1CqjJL@thinkstation>
X-Rspamd-Queue-Id: 609C9160014
X-Rspam-User:
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam03
X-Stat-Signature: 7gn7p6tercwtxd7kz47m3tfiryqdeqhk
X-HE-Tag: 1796239984-308316
X-HE-Meta: U2FsdGVkX1+o3FuGr9/DjZUGuTlP8wf7jPou1zHD043Ca9M/V0Eut2yklwQSbiPdCVtSQ/ONhPw8/yatEPWYE17kUI4ZoCoem+NkjOqRxarJraDPZcjG7wCYnn9ZKEuwOrR+AFYiDuBMBVAhb5DgFlt7y5jLteakZqD0ghi9vLDyNmbxOy9TcmgNuukYVD2Zd6lM7pYtt71mCeN/R84w1a1nsjimLyj+GbM3H7nj24+0b6DRvGEepa5JYYDtNnTl5i9picpGCT2QKrmGnLGvmzzrAKEYd7Xn71bukDHDd4faPJZWDbaGfQLc/4WhTNidRcqDUaXAIocH4Od+5lONpALJcTZqSeBs5pBSTz24mrjjRdfgNLyzznnSdChO797KAFEsRU3iSjPZJ0Mq1pc+MCm4Fyc+LGbl1QUgNk8UggeLfwDo10H9hglLCebob+j3TqyLP9xUyrk2j2IdisjaKufak1ZSXcAWl+0I7Yh06iVp0YrjIlZgxuVh5WPgBGp7ePEon0rE1+cmnLQ2AqbbV6rT1fI3+svSKh+zA1OGOgFPeiUIo9Z+20D2SEaomF/cCOjitCZh0IlCFM680PCuf/71aimQTNmKWfBvleCEcBkik6onXqkDUr+mmQM6GtYRtJVSt9Avf2uCZ8EMAripiLkc4tzL3bIe411BXXtQCAk6mOBZ4Lc0SdFmc6BB5/U5p7Zf/82e3xeW0nLVknTjdjDtNHWkZhgFo110Oas6AKah6tKy2ReC2/6rSP/olD/p22nszOZyMb6N4VQmoBe33f8uNSgIb4riE540GoFdNJtkc5TXL3u6tiSlqEAoIB3z2Xz4wAqQfmhW4LuJUce5dY76/X671M0/IynV7JdIPTmX1NPcNAux7BHFfDRr7iK1XuoOJmvtnitaCfOBvPymEWNDJdbXr3W9LO0IvLLJaWHe3PqdGHEwA7j820iuv1ChopdfkBWPabOhKqWuqPJ
 alhRNZh7
 83ZYAbyiTJWvJP7VBTOoakFFvRsJFxrXBkZSKZ9plseOsZPooNhtftvgRrbNebgvXKszZ4AeJE97DO2x3NQcqekGGm901phQ0e0XCIb0ryeI0AFyhzwEmTroX9KkpnpIbq+pD+7S9wzm7GCHDRYbMPJyEkSc+V/NSkNh4f9jsen+FdjLsvBrDYhlAenOry6IP4rqKgL35N/99HNRw3Y4vY6/Xz02FB9O8llXSAJ/WL6D8Rf2oVT5QoTtIstb6E/6hQp2pmgDKDBY0Yw2jAt+nMYaT1HgyLSM8teRZ07gmPymkdncXSdcfTFtYm7gEfoWUWQpWAIBupO4wzkagbWYBW/+WWL5OdJ+IaVGJUDTekELPGwnyRS+HGEnB/tJ+QDzQ7BRTB1nOP9epD+FfmAAbneFq2DuwjiVltRxFbZeF6snbTyBvSDLoGc3UD0eeT7jnZ0OeZBevr7+KC1/DBMlHNuXbhhTiSi08ZeNXa/HMmeuZmRkMP/ywQw3yXRBcSwV75EkTsbCmC5DPGP0my3l3E3y/vduRDv/a6WdPu3d2IHCsFYIJRXHIRrUpiYd5ZKn0q2i2116oy9nkuZw78VhxHfifclIz/ICgB9uCjelP5gTcXd+uWRikepisSPVHKX4UhiefMuI9RWSO0kAszjxYMroq+a0QlvpHs8W+xORKBFO8aheKBbeVG0hZ0XIRG/7eqdRfQ1awJ4RgKgA=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed 02-12-26 19:22:20, Harry Yoo wrote:
> On Wed, Dec 02, 2026 at 10:54:00AM +0100, Michal Hocko wrote:
> > From: Michal Hocko <mhocko@suse.com>
> > 
> > In a memory cgroup with a small limit, the OOM killer can kill a task
> > while most of the limit is taken up by memory that is already queued to
> > be freed after an RCU grace period.
> > 
> > Memory that was passed to call_rcu() stays charged until its callback
> > frees it. The task_struct and the credentials of an exited child are
> > freed that way. With MMU_GATHER_RCU_TABLE_FREE, so are its page tables.
> > Reclaim cannot free such memory, and call_rcu() does not throttle its
> > caller.
> >
> > So tasks that fork short-lived children can fill the limit with
> > memory that only waits to be freed. When a charge then fails at the
> > limit, try_charge_memcg() reclaims and drains the per-CPU stocks. It
> > then calls mem_cgroup_oom() without waiting for a grace period.
> > 
> > Call rcu_barrier before retrying the charge after unsuccessful reclaim
> > (slow path) to reduce this potential issue.
> > 
> > Reported-by: Chris Mason <mason@kernel.org>
> > Signed-off-by: Michal Hocko <mhocko@suse.com>
> > ---
> 
> I was wondering why we have to call rcu_barrier() for every retry
> instead of just once before OOM. Retrying memory won't free page
> tables anyway.
> 
> Apparently sashiko wondered it too.

I considered this to be a slow path (the full reclaim round to fail) so
additional wait on rcu_barrier doesn't seem all that terrible. Yet we
capture potential memory freers before retrying the charge.
I could have done something like
diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index a8dd933273c8..7a1e9afed685 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -2802,7 +2802,8 @@ static int try_charge_memcg(struct mem_cgroup *memcg, gfp_t gfp_mask,
 
 	if (nr_retries--) {
 		/* Wait for any potential call_rcu memory freers */
-		rcu_barrier();
+		if (!nr_retries)
+			rcu_barrier();
 		goto retry;
 	}

to reduce that to the very last run. But this is a bit confusing and in
the worst case we are going through more expensive reclaim rounds while
there might be rcu callbacks sitting and waiting. I do not think we have
a decent way of knowning and making that more directed. But if there is
a general agreement that this is the right way, I can go with that of
course. This would be really hard to measure without artificial
workloads which I do not want to really optimize for.

-- 
Michal Hocko
SUSE Labs

