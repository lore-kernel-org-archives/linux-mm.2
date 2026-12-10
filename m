Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 493D4606A33C
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 18:11:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=gMwGBsWp
Received: by kanga.kvack.org (Postfix)
	id ECFB16B0811; Thu, 10 Dec 2026 13:10:58 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E7EE56B081B; Thu, 10 Dec 2026 13:10:58 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D47426B081D; Thu, 10 Dec 2026 13:10:58 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id A89716B0811
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 13:10:58 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id E504C4046E
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 18:10:57 +0000 (UTC)
X-FDA: 85528864554.21.AB008E8
Received: from mail-qk1-f175.google.com (mail-qk1-f175.google.com [209.85.222.175])
	by imf07.hostedemail.com (Postfix) with ESMTP id 325CA40007
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 18:10:55 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=gMwGBsWp;
	dmarc=none;
	spf=pass (imf07.hostedemail.com: domain of gourry@gourry.net designates 209.85.222.175 as permitted sender) smtp.mailfrom=gourry@gourry.net
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796926255;
	b=jrnYtYk6osBMumu2j7KPc8ljVjzQf2y7jYHXktjrrxUDeAVUlOZP/spwuC4NHSSG0tOr1A
	9be03APpIxwdgTqID5vRDjEKoL7NJeZK8w3/ldab/gy2mZ3s8dPFB4NFSHKOubwPEBBbVF
	w15fDTiP+1EqmVaLEmq8w95C3Gk3XGw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796926255;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=uH/cyN6CPyKwbhz7bwSi786oA3NSCFZA0wdWJKQ1Z/k=;
	b=7trKbRJaAGiNTBW6GIqdLGQxqQX5HqUi9B7mj4opx6vZKqSQLILbJSTBePF4KMKoKfSuGy
	tTaXdC1bB9Q4F/e+WC4OdCzqyLUNSREwdWqnoEN17z4Y+4oF3uCbHKbbynNAWaBdw0VuJ6
	n/ukZ3HNyioPRGZaNBqYKI3aEXYE+sk=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=gMwGBsWp;
	dmarc=none;
	spf=pass (imf07.hostedemail.com: domain of gourry@gourry.net designates 209.85.222.175 as permitted sender) smtp.mailfrom=gourry@gourry.net
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-94965745d92so4820385a.2
        for <linux-mm@kvack.org>; Thu, 10 Dec 2026 10:10:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796926254; x=1797531054; darn=kvack.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=uH/cyN6CPyKwbhz7bwSi786oA3NSCFZA0wdWJKQ1Z/k=;
        b=gMwGBsWpvVZUsgjSN9jC1L+L686KzN4EuAYuDuYnI002XSgAVqc1A+/mCxA6FjvwiP
         UPdXERT4Jt1FQFtNddWp2XltriHd50lGk7ZId+WjFzfvi1Inhg/GhgaQ35DfpO4liaXY
         5OnFjJ1pJz0GraE1ObLbqVLmrHvZjmxZN2bUPgSoa9MhQrlz3iuJrTNaEtqqJqgh//wh
         BQ7nagiYnb2qaDgaPrvFe0eW5U4TRsXAU5tf8icVDuIr30k+ilHxhssVNXS+5nclLR3w
         V2KlFI64P9S8cKid/FMTjrTK85srLG6QlNn0GAdtVlBeO1IpGi70VUY+iboT+Wgrpy6x
         wWsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796926254; x=1797531054;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uH/cyN6CPyKwbhz7bwSi786oA3NSCFZA0wdWJKQ1Z/k=;
        b=WoUdI11alcvpmyXLOoZ4STUpa6H+wNl4sC4tRnfDo83qlw6jEcNFp+k379zJS5D4yg
         rqi+oSawflBR6Aa2++e01xSpo21sIW2Gb9+hILfuKbkATxxQiYiuDtyWBNXYLGApa/R6
         gZY9hhExCE8APcbdArL5GFYtGzUNhKwhqhZnEFqQCMAwJVKRM2aXT6WGCrHOeuL+cDoD
         A9f4Pe5pnMRn+eM9ku/wkJFZGlM0DJE+GUfeVv8hX1cB7qB/AY9imyLLQ5nnYLNcUA1k
         hwhsrhT2jZR013FH+FaGTTr6mH5wtyZWUWzynijhAYLg3guSKw4ZgKxu+wvPRigCcih1
         6U5A==
X-Forwarded-Encrypted: i=1; AL+hErE4c2iDfNubhxbDqk/xXCh86LhVgVmIc0NKxCCV7l4j9TZp9J5XXSpH1OQQuY50tZLGVeI9GPMtiQ==@kvack.org
X-Gm-Message-State: APuU4Z8rWhRdNPFjkOo40gz91pSdSY+NP3QhzifMhEpNFh4uZN5yfUuk
	4OlVDA5OvIOUNpkQs1HIxcRP4Saoze2/qqnlyWWz0TDNlifHV9cxvvGWMtEMY6fQ4cmYNTYx4CZ
	QCmOG
X-Gm-Gg: AZFdTZe9rH1F/qc5dlkAAuJ8b46rqwiXX/CFXd070TEY00PIjFmsULBBOn6roMs0yYv
	1jyxbm0CplPAh67YwwaXiI6La4E607VKuH4vq0dQUkq4cT3Col3CNyZ3B1dbKnUP53EYr1iLQEN
	L1gQC2xhV2oZGbnM7K9c7GqBGdHOqD6cCzbANH4Rt5QAq7tzj3U747ZEI0CH5sxtoVytGQqAzqe
	qGeXeUeUzEKmRaEFEvQGX8JV2D4b0Ob/TRjNVPrFCJgk/cdnz/w5zpiJwZplbHXY4+PeBo2Fwom
	AC6mZKnghqdUkh2TzALuMC2UEAqeVj+noI9wZVWG3zZeSAoV7j73EX0Isg1lRYqs42sgAgo5Kz+
	YjHBwaUJT60gCOR16ucFXZHlDVUp0dPz1e/ch2l0nIhJwzjgjg7iQMUYnypuKbcYfLHqhuk4eXb
	ZolLkMg3RDNp6ReKSZ+njXG0YnjWrUv7v//VIBoSVaXkzWgAh3nw3MleNvBfLp4twcDP6Piha0E
	PAMYsWjK6CX4bTffchRHWaeOjfPnCcIqPmAVQJChb2aeHO4jQeXfcs2AuYBYbj+j/Ej4jtbCeOA
	+7bqsuEtyYX+R5BgGbCvcQs+WPLKGa/OKAIavM5oG6uN+z/DwJNYLmvS3qgcPDYsMOkwiKRjywu
	xq5ewUuo=
X-Received: by 2002:a05:620a:4510:b0:949:569a:a3ed with SMTP id af79cd13be357-94ac2ebf635mr1199174385a.1.1796926254289;
        Thu, 10 Dec 2026 10:10:54 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ae50f31a8sm20056785a.34.2026.12.10.10.10.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 10:10:53 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2] mm/slub: Respect MPOL_BIND when taking remote
 partial slabs
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: Andrea Righi <arighi@nvidia.com>
Cc: "Gregory Price (Meta)" <gourry@gourry.net>, 
 Vlastimil Babka <vbabka@kernel.org>, 
 Andrew Morton <akpm@linux-foundation.org>, Harry Yoo <harry@kernel.org>, 
 Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>, 
 David Rientjes <rientjes@google.com>, 
 Roman Gushchin <roman.gushchin@linux.dev>, 
 David Hildenbrand <david@kernel.org>, Zi Yan <ziy@nvidia.com>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Rakie Kim <rakie.kim@sk.com>, 
 Ying Huang <ying.huang@linux.alibaba.com>, Jan Kara <jack@suse.cz>, 
 Quan Liu <qualiu@nvidia.com>, Lee Trager <ltrager@nvidia.com>, 
 Seth Forshee <sforshee@nvidia.com>, linux-mm@kvack.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <axq5d65aEZqFoiWs@gpd4>
References: <20261119160430.1113397-1-arighi@nvidia.com>
 <179519202192.412063.10960263756664574511.b4-reply@b4>
 <axpWoaMu4f2TbPHV@gpd4>
 <179689504791.3270528.16745644462893659237.b4-reply@b4>
 <axq5d65aEZqFoiWs@gpd4>
Date: Thu, 10 Dec 2026 13:10:52 -0500
Message-Id: <179692625292.3270528.7214820295321107161.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: 1smt83hp8tfo7rf8m3dobq3ohbjtsdon
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 325CA40007
X-HE-Tag: 1796926255-530014
X-HE-Meta: U2FsdGVkX1+l7ma6W6kHV2vq7at7OWI8sL/IroG4kZ9Z6nBHRzqeL1B27TNrM1aujlSP1vJtYmf6vT4aaYomLbfWlwD/LtQsdngKg0AAdg+raVjpDAJy/40jiGZFT8wQsBv4xyN51l9fvMrBNIoAgooeU5Dmt7mHW+HE479S7d7qxNYaKqcPo7GSnz40FW4GHO4G5f7QaM+s2d1JQrYfKNEktqtKaSrPLuoSWiQ2fvMlL1JPzKdxvAUTwlPZKcDaFiDjSyEB6E0MgP94ppSHsMA45mxscSfkQ3qi9eLqTky0hJgMRzkNUo7M28goytgR9DJ4gcEJuJzpFXiLfu0QvVW5u34XsWrDAaCfmb9uLSbeMSaW7etLY8HqOE3oiF2B38X7KtuULjcJCdbn7foSwNTlvB9DDulsBz7osTA8mlmYRB0q6iwUGImct4nPKl1aKh6BRiOR1U3EcSENOwv2NW3d3+6BOxO2YGltIBh25wSyDRgH+rXQCbaZNDlutJcwal9+2sFkxzh5FqxX64uC4LGbVUdW7AVjvt7LVKeSEtEx7LfXwuu0MLYnNBc09f99mJQ7K543HbZN7yHh05XpMK7CyIeRUrXZcq4t5lPuOyldqENVw+BdurOTQepev4xEbMuKi+Wfwfnj5FN/PxptvTun9v9rEHM9IZRjidpaNR+i1kQ9LhwxA1duh4LeFyXw9bmzuAz2dxiCaWupk7b4L9P11OQBAaQB9CGkdCnIRe7Iz+Er+agpjcVK+6OBprPM7pJ/y7kvheH7RqLHzZuBRDn8cJvdLEBuFPKGsR8LopDwisj3u0oOvDCrK8oUIYhZPPj681hFT/u35P9A+Jc09NFl/trQm2fAdT57pX8cV1sv4toQ2dgpguD4NgLkJSN6x5pOXg5tn6M+BTKzCIynkOEIN/r9qI2qJjSzmXIUCJkjxih+nnYuYCIzG1me4WLH1Sb42aLVjUiEOjvGpoz
 dgzNKAQX
 nCBlo1eBgyQln1TwPTRnQTLKet0tJiUM0n6cxwlPhnHd6hhL6BuAEvUw7jx1uS3kmSuG/ghbWcRvnRfo3REwURGKp14bNLi1R2H2Gzi9sps6byXWqYPVirv7LVgwcuYgmLuc8dlma4W3MsIsUxb5v+cPKJPnwH6TGD28xDXc+fFh/60SnT1vb8D9m9jjmVvB+PH9DM7Sr63GXCCkRA2M+tlWbwZPuncIMxwRAuV8enMVZLZywD4I0bF8xTPFmxc39Guy6XJONDzWn8cQGp+Q2+zn9V3AD37IaGVZsTw6FbhCajMn8WtQUFy/rqt3IUl58lEA0IWLEJgTTLYnDHPulJZXZszNTw9rR/+aCyEz8aEOBRNSqTkxAh/YAEmmBXbqSMrJwHJzOIDYaDk2vqlNWP6PXUAW3/mhSod8/rI8HEHjWlaGV3O1/zN7eAidflYyHRyerIr3zIwYb2Nicv/lPtTEawFRYOmf++yKhgfHLTGZBAYnPPBZOwFDzVH7Xzkg1cqGiTr8ucQ+egrcrAs6u90IqyCaJ5vPwLAfsDAOI8OmBz6fWNCJ1o42zHQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-10 15:38 +0100, Andrea Righi wrote:
> On Thu, Dec 10, 2026 at 04:30:47AM -0500, Gregory Price (Meta) wrote:
> > > 
> > > Whether this should be default for MPOL_BIND in general or only with
> > > slab_strict_numa is the open question from Harry's reply, I'll follow
> > > up there.
> > > 
> > 
> > this all seems reasonable to me, but i sort of hate the interaction
> > set_mempolicy() creates here.  At the very least we're externalizing
> > fallback logic from the page allocator to now slub.
> 
> The ordering between partial slabs and new slabs can only be decided in
> slub, since the page allocator doesn't know anything about partials.

This is a fair point.  I think don't worry too much about trying to
solve my gripe here, I just thinking about how to avoid 10 different
fallback solutions showing up in the future.

I've been finding similar issues with zonelist walks elsewhere, and
the answer might be addressing it at the zonelist level.  This doesn't
need to hold up your fix.

> the "try the preferred nodes without reclaim, then fall back" part could
> live in mempolicy.c, next to alloc_pages_preferred_many(), and slub
> would just call it. That would keep the policy/fallback logic in one
> place. Do you think this could be a reasonable compromise?
> 

Eh the fallback logic is really in page_alloc so i don't think that
makes it much better.  

> Also, this was reported using numactl --membind, which is what most
> users rely on to keep a workload local, so it'd be nice if that worked
> for kernel objects too (when possible).
> 

Maybe for SLAB_ACCOUNT / __GFP_ACCOUNT?  That can probably be handled
in page_alloc.  for non-accounted objects, we most likely do not want
to use the task mempolicy.

-- 
~Gregory


