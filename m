Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2BD9F606A32D
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 13:18:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=YSZoppRu
Received: by kanga.kvack.org (Postfix)
	id 5D1AB6B0837; Thu, 10 Dec 2026 08:18:07 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5A8AE6B0839; Thu, 10 Dec 2026 08:18:07 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4BEF16B083A; Thu, 10 Dec 2026 08:18:07 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 321B66B0837
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 08:18:07 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id B5BA1A0738
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 13:18:06 +0000 (UTC)
X-FDA: 85528126572.01.09434DF
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	by imf22.hostedemail.com (Postfix) with ESMTP id A8D1FC0008
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 13:18:04 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=suse.com header.s=google header.b=YSZoppRu;
	spf=pass (imf22.hostedemail.com: domain of mhocko@suse.com designates 209.85.221.46 as permitted sender) smtp.mailfrom=mhocko@suse.com;
	dmarc=pass (policy=quarantine) header.from=suse.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796908684;
	b=Cr9qc7n9hdYcJpPc1dd3C2+y8DOvJLG5rVrUoDmz/Jve+as/Q/7DfljLKeeSl/7ov13uxF
	NxWAsZ2xy5AySHXTQV7MquY3D/eqXA+04EJBbpLEiH6i7V9edaX8W/ADq2sowAclnxtd29
	0yGx1gTybIviyVcbJE7ZM0D6dmff6CU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796908684;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Ezi1UImVMve3ejsJnrgmeir5WNK18qNwKzfhd45T52U=;
	b=E6UCfEPRiY4XldSmEFIDt5ud3XrnDZSYM7bjrgJzBsmqDATis7bS7jQAPXwOKUjifm7vio
	DQpvmH8KZJstHTEfloRqYC5u8ge28hhq3d0GQ91rURbcYkOF94iFIRG69lFZ7L53pTgTq8
	4hkrB9kekthuX0ggOMmL9allDHFBzx4=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=suse.com header.s=google header.b=YSZoppRu;
	spf=pass (imf22.hostedemail.com: domain of mhocko@suse.com designates 209.85.221.46 as permitted sender) smtp.mailfrom=mhocko@suse.com;
	dmarc=pass (policy=quarantine) header.from=suse.com
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-48e47347279so1290320f8f.1
        for <linux-mm@kvack.org>; Thu, 10 Dec 2026 05:18:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796908683; x=1797513483; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ezi1UImVMve3ejsJnrgmeir5WNK18qNwKzfhd45T52U=;
        b=YSZoppRu13xg5RWBIYmfLAwKz906iTDvPd2/ioJrcuRQpl974kngPH+0fjFD06XRrb
         j0HLu/v4HJLzqWQzQaFBdjodnxQyXuFRRocg7mEC32W6U8VIJ1VZRv0MReTW5FAGmPQd
         v78UMl6+6VNVMimcD4M2Xd2sWf8lbCxVIHZwaCvPTU5c1mFziLOkqYXWZ+1U//ufjK5p
         /lphSjqnpg/+DyUvHp4qcv8PtBEv0Pu6YVlx8kf7hAfXShjc9qPpsR4siJwoaLftIV5f
         FQLH45v6THErd39XCwR6CYnAxxZwzVvN2Rpuh7Chn8/rRPO146XwtcJ125OjUz3dGTEC
         Rj9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796908683; x=1797513483;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ezi1UImVMve3ejsJnrgmeir5WNK18qNwKzfhd45T52U=;
        b=KTnHPt0p7tMWb5i9KSqgTFYVkAp8Gc5cVgYxqpv7Utc6s/pz5C6bMCAyn7mNvNjrOo
         AxXiULj2exYhTuh12+RYmnn7+c7ggKKcBOngPApqSunWPh05hQw7OgGcUCW+X6fXsiyl
         tj8hjdvTVfBjdif1Aaq2s6Ww98kuRr3BQ+PXjiWu61dG60/jo31/Hw1hF1XGlS69ValC
         +rFgbWlo5yEjBzsFqMx6ssN14Ax1dk4Z0sNoh2BVLLJJGRnjWtKrVidMLvbeR25AFWoU
         YnIXwfuolGTdZsJW3jznoFQdqbO8i/s9m5ZcW7xoCmkCTudGLn41i9bwwBLb9x2PuA7/
         u+EA==
X-Forwarded-Encrypted: i=1; AL+hErHYSjaLKeDQMN0QMUzi9/ti/aI8WsR0g6EZ2Q2tn815BJh+THEe6I3OH/LiXCaOT5c/Lh/8HmDOmg==@kvack.org
X-Gm-Message-State: AB4q+uEEOvi5SeaKyy/kL+wO5dz8AAFofpsmyJlzaZr9wVroO9Jc/lwL
	9B9zOHKo9BPtRjUd655gti3tpMSvu8jCwF2M42RvEqK3v75eIWsClfGnw6LfhkOE2GA=
X-Gm-Gg: AZFdTZcSrW749hdLwxOPPRc+xazD99OgqFBJ0XQkh7m1SciHmkvLrfl7dgu7h9D3gNM
	ktR9Ih6brBEQQUlkHK50d8uPMA/dBTGXBKmotw4dtimFmR13rk9HgFNreM4hINA+ECcP8MYt+rU
	BRWaCNOJtXaNJdLH6t/A7vPzw7CaRQpPI9kOEolOznktezSMHB27/PXm1xTmylX/v3nWPOuG1sb
	LOzF7g8rrjQnnggupYA2O/NYAHfzzRp44CfbpihDhgWEEl5afXwcpOykaamXaC52DaRlCDGs5ZH
	NmQnAYou17LsFuuBrrTf6K/cN5t7YWzRcREvLgBhbmtCpQKl6jlZSOKQpL5LLSpm3UU9swij4SI
	LHPg/AzCzCMvRDi+35O5OjWcyBN0mEAEt94CmC1eD6YKkJw8Zc9mOknSMZ9EzvpJIpJe95oO1t/
	pWf2fKpejH8jkhI4bokwFRakevPRIDJdbw8ngB4qLH9hubBfGsnpH7IagcVYk8iGaTym58vGtst
	2i7eBDkX7u5MM5tFrUTmfTfpl+7Ud4m562EagpPNeif8KxHSDWI7dWEYwZ44zZheO7ArhUK6jeg
	DSQ9Ph8bTduNIg8d7YEXmoqEbZ1rBrjP4b35pVUbbrc=
X-Received: by 2002:a05:6000:188e:b0:4a8:b60c:e129 with SMTP id ffacd0b85a97d-4e046db9a4cmr11952583f8f.11.1796908683252;
        Thu, 10 Dec 2026 05:18:03 -0800 (PST)
Received: from localhost (109-81-27-207.rct.o2.cz. [109.81.27.207])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e029006a91sm12276251f8f.35.2026.12.10.05.18.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:18:02 -0800 (PST)
Date: Thu, 10 Dec 2026 14:18:01 +0100
From: Michal Hocko <mhocko@suse.com>
To: SJ Park <sj@kernel.org>
Cc: David Hildenbrand <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Roman Gushchin <guroan@gmail.com>, linux-mm@kvack.org,
	LKML <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH] mm, memcg: memcg is tracking changes through a
 dedictated git tree
Message-ID: <axqmiapQMdRk-zYn@tiehlicka>
References: <20261207140755.25489-1-mhocko@kernel.org>
 <20261208013953.94048-1-sj@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261208013953.94048-1-sj@kernel.org>
X-Rspam-User:
X-Rspamd-Queue-Id: A8D1FC0008
X-Rspamd-Server: rspam03
X-Stat-Signature: s3ysaw3h7ump1tjqworkdfauu5jj1a39
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796908684-627172
X-HE-Meta: U2FsdGVkX19FggaPic/xB/bTAjItJwlF6qDWAochrUraqfMsodrwQoSOdBlQdbe7Lej+lXLFaQ/S8SyCIVoO9EQShUQ5NcJySQhKYvHYhPnLQvbXwPBaWu8y24JmLcgsnDnrBuSjsKxF8lR8o5ype8v6FxWQS8ZPKAQjNE0cpKALWVlSDiKWPbc0KMzQqur4WntR0W/JQLWSFUs7iJ4VbMf5uCVpoQ7LfpZeWbdke7jzQuCKp21A6VonhSXK2Lz69+J1HTlNlSdSlokqRVRbrwqnt0bhsxNrPJZn1N3XIyqT2gXoe68cWaNBOF/m0p6SIGIk1quvpJNC6pfwxPmvXkRWZDcwGuhSHPTS5bRs4t8wmZAv4AQgdZOh/oKli6pdLI/LJedevNKZIvwiZr8+5k7HlHx07tggQIvNATsiJOyQm60VowsjjjEi+R1ADeUlYdJhQ3FR6HUUoVzIoV8a9WikV986cfaqekGidwRdhFX2tXXE0+7ZQBfzI2MTN5fPbZgb0KNha0Jg/XobwsKR5d9KyRrDh88pjFji+CLt2hZZD3Q8MWg11bhS4ZS/20lAW6crngvvXVb0W1c+4AhS1OEnRX7mPSCfXjUqPWGeUS/4bd7XjnS6EWOlPDr+RzyKE7sI+6yqlisKUnqkHKMgNOnVGvC6iroiwfx5UDM2qdFGXthDItkke52L2l4QvRcY6G/6rAjgPQcZw7t7qSSdibwG5TvGXi5bmAJUfxjWgQK14DJ7ppHM+Tzk7zF1NsJ+Ff4tSbSa/3zDnW44CKVu0QwxOdDlGq1vf6yD1+SXa/DT7stggECe9/FMkeVoGVctSUmfAMufdmkQeOYea0kdZ2UXk4vPluuXmLCJCR0wbwXq2ZGe0WhKNe1ALspI7fxK/sW+Xiia86NwPs+jMiDdI1ZaVq/cwzvypIreEKbxG9Q41Fy2aMPvrJUsr6HIqfGPa9mf2286q8QWj1oItMe
 bibP3qtd
 71he7/ncpSY/g2jOf7p+RXtDr+uvERgA3QdUbgwC91OHJzG/4eqLPdKzRmZNBUYy8aLJP2yjvEvNondlSyKhd0ZRPndPAxik3UIDcYXQPJRv6ArKrwPJwB4Zdtc8fI1syTdq5tR8tdI1H3kvHuvCn07MBfiPxKosA2oNwi2JIzAskQhmVql6aGEnQSluVEHk5wEcz9QZDIGJ4MnmQaL6J20Rr17k88SVs9n+DEr+RlqSFW1MWlDB9zQARaFl6ItBwCN39oLL3aOnKOh3RsXSHgBIFSLeoOhMRLxJ6yMC3vHpEhx18v3ycztcniTrWhdFak2chs1tROkvVWxysrSAC3jOrAIg4BIsG4B/uxCI6FQN2AjFcoFTJHOOmT5iKhLO1nor95TojYreyLbMyQiGKddJ/xxZVpDmYHN1gX41MoT602dFPqw1adsvbMmM/+6G00HYzU//a1fuMi6EyOWWnILQ2o+KbRxOXSVTWG/GH471vz7uLtKOEsa0odb2fDvqZtM7hvlGsp2voj6UlPNpHQ0OgJJcijpdeJeUCCGGx1T5noa2nDBlrL+CkGCscBqhE0mOWo6PUMV++YK9BSUVOt5uIE6mny11+IHuY6MvBDTCQOndincJFSGU7oZfhJO0c54Y8ENCO64SjuxEPM2NMRm/+KKKthtL+Bf7v53Jkfh9nvxVeGM/8gn+Qr0Kw2EEZU+uR80XDGVXNtLGkOIMhzDbyZA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon 07-12-26 17:39:52, SJ Park wrote:
> On Mon,  7 Dec 2026 15:07:55 +0100 Michal Hocko <mhocko@kernel.org> wrote:
> 
> > From: Michal Hocko <mhocko@suse.com>
> > 
> > memcg related changes (those that are covered by "CONTROL GROUP - MEMORY
> > RESOURCE CONTROLLER (MEMCG)" MAINTAINERS entries) are maintained through
> > a dedicated git (git://git.kernel.org/pub/scm/linux/kernel/git/mm/memcg.git)
> > tree. PRs will then be routed through David's mm tree.
> > 
> > This is effective since 7.4 release cycle concludes.
> > 
> > Signed-off-by: Michal Hocko <mhocko@suse.com>
> > ---
> >  MAINTAINERS | 1 +
> >  1 file changed, 1 insertion(+)
> > 
> > diff --git a/MAINTAINERS b/MAINTAINERS
> > index 9b112419e48b..87fd8c40cad4 100644
> > --- a/MAINTAINERS
> > +++ b/MAINTAINERS
> > @@ -6870,6 +6870,7 @@ R:	Muchun Song <muchun.song@linux.dev>
> >  R:	Harry Yoo <harry@kernel.org>
> >  L:	cgroups@vger.kernel.org
> >  L:	linux-mm@kvack.org
> > +T:	git git://git.kernel.org/pub/scm/linux/kernel/git/mm/memcg.git
> 
> FWIW, I found most other mm component sections have branch names, too.  Would
> it makes sense to add the suggested patch baseline branch here?

Thos are mostly auto-generated branches for linux next. They can be
rebased so I do not see a particular need to mention them. Most of the
development should be either based on the last upstream release or
on top of other changes if there are dependencies.

-- 
Michal Hocko
SUSE Labs

