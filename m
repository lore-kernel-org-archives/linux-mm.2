Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4C30E606A329
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 08:26:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zRJ7A8g+
Received: by kanga.kvack.org (Postfix)
	id 338C76B05B7; Thu, 17 Dec 2026 03:26:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3105C6B05B8; Thu, 17 Dec 2026 03:26:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 226A86B05B9; Thu, 17 Dec 2026 03:26:23 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id EE6346B05B7
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 03:26:22 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id DD5A44020F
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 08:26:21 +0000 (UTC)
X-FDA: 85552792962.23.43D17A3
Received: from mail-pj2-f0.google.com (mail-pj2-f0.google.com [74.125.227.128])
	by imf17.hostedemail.com (Postfix) with ESMTP id 04E674000E
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 08:26:19 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=zRJ7A8g+;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf17.hostedemail.com: domain of chenwandun1@gmail.com designates 74.125.227.128 as permitted sender) smtp.mailfrom=chenwandun1@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797495980;
	b=HQejcPLlolitMFFyhBZN6MhMFq44a2ZqnCAaM8QtCYyj9H/H1cCwN3ccnR2Ja+ydo8SHVx
	9fto4F9qbVp/R2mpVEYQO/9gY4keNuI2A2Iq5bs78lk7nnT03uqKKtXuPP3pTNOrvI7P9z
	mxIgfKO4G69S4THJJbRYUeM1cuZ3bRo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797495980;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ILCey6IgaHfDMiCgdRAO4xJv+PPPYT2051vSc2NDARo=;
	b=t5J4rqjmRwIfd9PJdFEPUSCUouEDZEDwn775gp6meKwv8lflB+70GYiA38WTn25hk/GJ0s
	mIrlGWUljkkZ8WHovrwGCsOJH9La3qSOtF7fostNBvIAuO2PW/lgxbzmf0wx436lgMUEpc
	F/mT4xtxt8iuViSkTUGCzsIL100anRA=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=zRJ7A8g+;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf17.hostedemail.com: domain of chenwandun1@gmail.com designates 74.125.227.128 as permitted sender) smtp.mailfrom=chenwandun1@gmail.com
Received: by mail-pj2-f0.google.com with SMTP id d9443c01a7336-2f54b9ec1f1so2039035ad.1
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 00:26:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797495979; x=1798100779; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ILCey6IgaHfDMiCgdRAO4xJv+PPPYT2051vSc2NDARo=;
        b=zRJ7A8g+cHHaCrE/PJggIHaP+fQzIAeUHZAw/QcDwPcZPODxPoPqsUHCOJ+8p1DoJf
         rrwh6dRuWaVOdr6/vKYulSIGfNgxe08H6Gue93Pr1PJ4L0ZrmhDRr73sz9NolDEMB+vV
         NnbolNYfjhNMWAmL9g0njenw+okZVTzV/nj0cQ72/Vr6Y1RxahIbaVViIFy8+FWxN+NL
         2lF3Sf+D8sxo8iA4/QiL2h6xAK1PbJiOlQAMRaJwkRygPOPEZC+JO9YGmLL/uYmxLgwZ
         p7snWxL0XtVL+0XWWXUcf5KGvGf5kXFHBF0I+TuYOJh8xvdGoZigH6Rds9pSc5ODMXtq
         KQ3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797495979; x=1798100779;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ILCey6IgaHfDMiCgdRAO4xJv+PPPYT2051vSc2NDARo=;
        b=t56w45jM5ibM4i7Yp2FXPcV0El8w4ZFj38t65a7B40P6ZFSJnFoSqkkBc8cppnLU1V
         u9QMf9yYEHTak0dDYN577sMyakPu9WvTRwyqOwoBrGGQxmrkHmVGeDrwS0/lMzVEr+eH
         PHx+S6Ib+spkrvtRfb9ylv6UMEjy8+7XBIS+4nJRmLbeKKNVfEUNJhmQ3xs80AegF0od
         VzUAA2dKzZagcY/thbu3mYbQMsFdLAHRIRs5CpzJQISX/DmbRX0XZWKME7lNzoGm7lGS
         xShj6gW+gTTXGqCHd0XKNY1QnsCAZP7oLTXkUDyRYJxuB9sZepa5dm7QhEUOnWus9LUj
         jJGA==
X-Forwarded-Encrypted: i=1; AL+hErGDw3mL4m2AN6bZ/DrpK9S2x9XG8iqhyvlsrEs00E3yko/5sKzqjVRWUK7fS91j9+ewqukOVpOZ+A==@kvack.org
X-Gm-Message-State: AB4q+uEJKkXp7vzTyNCokxlWOSmGO/+7gG8TiZpk27tO8tVy0P69q6Pg
	ezu3+8XHc2csYpp7Hq4NrAqk1dqKMjDyOkWDOPICh2+45tWi3TGGrq3H
X-Gm-Gg: AZFdTZey+oFQfc8UmuAoj9v3cigDAtwtPvVwW/TNqedVyjPjEVWxmI7fGg4inxFLD/N
	IVYELOI/NMQUEb8w5xolV+AzWmNvxR72ltZGSRO2eQOTDoNmq35h+mThAB8XKweXIoOoXI8fflt
	MWY4XjP5zIoXpQ4/vJbKEaQPyco09wjjKKpQbexxrZvZ/B0RzgC/8CGCI6o0uQRd5DqykUNGOwr
	m+S4Ok9gGVpaWSFGYnD/0oLlogsx+osUGPebeqB0Pft3SM3VSYDmfbdTf3GCnOwP4UFEHbmVe8X
	UvrXRH1nXP016Vx1C7SscNUF+jgpRSuUXlkSU0SoeUFushtXUlOk/4PK3zNWUlrVefiv+dHHG2D
	3LfzBxUwJQwGN9cyWhFIo/cdYGkHLxrf6jT9OUKoMJ9vhPPCLppQHl40xkIpxv8E69ENQu51kJp
	VB/+wuNV8rfoUnt6CeG/KQY4oJpsH99OXnACXzswqXjM4U+bH3FWuZdshxJ4ofzFpt3iQq5We27
	Q5En2swcpbs3KAPOfVUCLdrzxTduurDZmhBgau4r9JPnUJvYJzW78QKxBxJn5jOsyf3zZ2bGNst
	y1UoXgLsX2s5PyrjYP6CQ94uIWzNOO3OnTEymhuUUN05a8tl3g==
X-Received: by 2002:a17:903:44c5:b0:2f0:ea79:1278 with SMTP id d9443c01a7336-2f548c72a23mr8132125ad.24.1797495978593;
        Thu, 17 Dec 2026 00:26:18 -0800 (PST)
Received: from PC-Lenovo ([122.11.210.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a563a5sm72394945ad.28.2026.12.17.00.26.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 00:26:16 -0800 (PST)
Date: Thu, 17 Dec 2026 16:26:00 +0800
From: Wandun Chen <chenwandun1@gmail.com>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: david@kernel.org, vbabka@kernel.org, rostedt@goodmis.org, 
	hannes@cmpxchg.org, akpm@linux-foundation.org, bigeasy@linutronix.de, 
	clrkwllms@kernel.org, hughd@google.com, Alexander.Krabler@kuka.com, liam@infradead.org, 
	rppt@kernel.org, mhocko@suse.com, mingo@redhat.com, peterz@infradead.org, 
	juri.lelli@redhat.com, vincent.guittot@linaro.org, dietmar.eggemann@arm.com, 
	bsegall@google.com, mgorman@suse.de, vschneid@redhat.com, kprateek.nayak@amd.com, 
	surenb@google.com, brendan.jackman@linux.dev, ziy@nvidia.com, 
	matthew.brost@intel.com, joshua.hahnjy@gmail.com, byungchul@sk.com, gourry@gourry.net, 
	apopple@nvidia.com, shakeel.butt@linux.dev, pfalcato@suse.de, jannh@google.com, 
	riel@surriel.com, harry@kernel.org, lance.yang@linux.dev, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, linux-rt-devel@lists.linux.dev
Subject: Re: [PATCH v3 0/3] mm: avoid migration stalls when accessing mlocked
 memory
Message-ID: <ayOcXUJWS-kO382R@PC-Lenovo>
References: <20261216041725.3378564-1-chenwandun1@gmail.com>
 <ayKeXJm8JEflohvJ@gremlin>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ayKeXJm8JEflohvJ@gremlin>
X-Rspamd-Queue-Id: 04E674000E
X-Stat-Signature: 7azrb1p97sb4tguoxcx6d19si74wfgb8
X-Rspam-User:
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797495979-685063
X-HE-Meta: U2FsdGVkX19vhQhchRZSAQJEsDOsAl+/ybAep8PtzJIBujbYwzLPaikpkcOajf4vYigynfGMDTpEyWsACfutsyIjcczdOZ73Kf4NoMxqJ/ISOVU83D365raJPF+W1XE8sFcEiv4oSbWU5yN0fPURqkkkNjT8nXHjy8K7LuuEuRL1D0E5kRySTc6cifLsvJ7CpiiJImVfsz0CAEjOMLCmLVrpJF+7yFXvS4KS7f0lgYUl38NcnySccDe1KhURrY47k7VHFQLFjk0YbmEdEtLhed2sLPnjAFEB+N9N04dB/Iug6LMHHPM9U3dXWVotAt5H0vVfR3Ct2EizqibyuJz4qpCFeD60luytqC3ah0vCYhSqfAtWrupWBILtQa+kGzyTIOSxziCPr4i/A02rNsxSMSrW1NsDPSWLXQNBtRMgYo+lzaKnWbrwZRWHa+NLvH7EtAf8C5Lv0DyNyQKcpGDSd68GZp6hIJRPol18Hgf6XAODPOjQtcMjiZ0GBEaeT0oJjp6UejGA44MEDZYGbQiwopfRcONReuimjseX5zD301OXv+ZgAca7DfS0pslixEOg5KEpWNS4dzoAzAgbngr3uJlDWZ0Ds1dF2OU6WvhzfMPPiuN+zEZOc4SrAbJBf5Qpg2Mv+LkpLQQvqkfbCtTtwbXcmGekH70NIctSQH1H2tEEztyeyTfgEDyKPxCdXG19jqbdvqw+QMvvIprN7NI7cYvsFz0+dioKRgDv79cRLL3Y+ezRM9Acqv1CzBsPBu04gOP7DzEMhBKCuhsnNxlS9I7qccnGB46O0/evTF+gSSreaGDP++Nnk3T2sp8cdBjxNwtJjInT8b/F35CvfXokF0gZfX3rF2I188vWTWjzagjkCjD96otmqSbZNBdhMs3ptByvMnN/BRhRSwQmNTdpd6zMUqe487/P2cGFDBD1wQx/t9Bdq48j6vgKyYwsv26kZGOI1UTxYI+GDDfN82L
 Tb3Ebm3d
 4x6HhifwiXwteqfYpPayt6RcvZxDVU6W78jSBAZjGRWwo6oXc1Tr+6WT4WbNWoOdm03c3CvoRd0LGDZ9pOsllQcudHFEMUfEzaA/vQY5moaUtUbAUZXPdToub0mNcEzawbZl1A7XFZiKVI9fHrIGRUGPNXp+A4NElCqaHFA8MuTZKO7lzm4D5Gtetdbn2FvxzQiY5u6ongccbUB4KxdVNyU1fJBiQ8FCuDB9O0+4+wfYFp3vm9wQoUFdK5P45KhnbqPdj+APxhcZ6VpCBrcOpIM7+7V4JaHpksGEfxywCdkDtgLHWG0q1+tlhOoaFq47JHcKkBZ68sUQir/YKk/WqA0XIxN4vHh1OXwlZmyubQevrIzqB0pw+1MYI7J6o3MNoVFDUwR7SqZqjxuHCjKHLRkBSJscFRe2rL64CU5fAps5z42xuaKkyxIIjDyfFizD0mu2C9cUftdaDfaDBfo1ThPkH5/fnuuyXI944ooKJo07V0sNUo/EhCsGowr4vb/lZ9BW6ZAw3gTx+O7mOIb/QqfhuWmLguuvwvh0YlUxOzqyUn+TfjHEDAPDPc2mtdFgoFEBnd90aE2pZ7HjGRW1bGiI/6j5FbbwjGukgL3i6RqbaYw1zddeHMMQjG/QXbuDs1OzWso5//pNdgEidLav/DZH4sce1OzYeCAU3QFjUXPcGLfuZxsBmezdRyTMmkttmG9yRheTUERzqW0jU4B2OOK27xOgWgT78w/Q8J+S9QuS67SeCf4FwD4HuqLa3ApaXwBNXGdVPqIcpnRoX2rt49iKNkBn3HdinrmR2c3n3uw0S4dcL9NBFzBDxfA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 03:03:33PM +0000, Lorenzo Stoakes (ARM) wrote:
> Sigh. NAK. This is annoying.
> 
> Firstly, it's -rc7 and the v2 was last sent in July. And it's right before
> the holidays.

Happy holidays, Lorenzo.

Let's continue the technical discussion after the holidays.

Thanks,
Wandun
> 
> Secondly, you don't give any numbers or actual use-cases to back anything
> up.
> 
> Thirdly, I reviewed the v2 and asked for a bunch of things, and you've not
> done them. That's just really not how you do upstream, Wandun.
> 
> For one you've kept the sysctl that I argued against strongly (...!)
> 
> It feels like you've just gone off and reworked this arbitrarily, ignoring
> most of the substantive community feedback, and given how limited that time
> is that's very annoying.
> 
> The fact you talk about PTL locks somehow implying VMA stabilisation
> also suggests a worrying lack of understanding here.
> 
> And getting Claude to look at this, there's a ton of problems too,
> i.e. this version is just broken right now.
> 
> As a result, please read
> https://docs.kernel.org/process/generated-content.html :
> 
> 	"If tools permit you to generate a contribution automatically, expect
> 	 additional scrutiny in proportion to how much of it was generated.
> 
> 	As with the output of any tooling, the result may be incorrect or
> 	inappropriate. You are expected to understand and to be able to
> 	defend everything you submit.
> 
> 	If you are unable to do so, then do not submit the resulting changes.
> 
> 	If you do so anyway, maintainers are entitled to reject your series
> 	without detailed review."
> 
> Either way, do please refrain from resending this until next cycle at the
> earliest, and then only as an RFC _with feedback addressed properly_.
> 
> And ensure you have your own end-to-end understanding of this work, as
> above, I am concerned that you do not.
> 
> --
> Cheers, Lorenzo

