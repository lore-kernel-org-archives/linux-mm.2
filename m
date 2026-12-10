Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3CFF8606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 04:50:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=jY9sx4EM
Received: by kanga.kvack.org (Postfix)
	id B690A6B06E1; Wed,  9 Dec 2026 23:50:27 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B19416B06E3; Wed,  9 Dec 2026 23:50:27 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A08D96B06E4; Wed,  9 Dec 2026 23:50:27 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 772126B06E1
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 23:50:27 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id D9B0816012F
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 04:50:26 +0000 (UTC)
X-FDA: 85526847252.21.B689FF8
Received: from mail-yw1-f177.google.com (mail-yw1-f177.google.com [209.85.128.177])
	by imf18.hostedemail.com (Postfix) with ESMTP id 0FC301C0004
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 04:50:24 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=jY9sx4EM;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf18.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.177 as permitted sender) smtp.mailfrom=chris@chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796878225;
	b=ffGCaZ1u9IltpsuiUdSdji+UGtQnKmoGLxkPU2+jYUl8m1qVHwJcEsRYF4vO7Ihy0Bsas7
	JJHM8VklL019t710ZUB4QyY3ATDp+WagHDW0ZKjF9CI22iP5gydUvJC0eUV3ZAQfcavtEv
	eH+8v2a3w0mGtHvUqjWVg7w/n8aNoeI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796878225;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=f+UcsNuMg4Yueaqy8xslzDAXYJR5HIy/+gngqmLcoZw=;
	b=FYiC9KrFuym9VIGukztCY11vSWlWXFnPNbFI9z46roCZPzc2wprS9CMYLuzEgBWcigHVeB
	2Lki5t+JlKuxvp5MlaLwtBoDEbFEjajX2u/fo6AAElG9jZzNJMSs02D14REeizK0P2Nv7h
	vTR35x5CqLt4XR1H3gBDb9N6ictR1TY=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=jY9sx4EM;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf18.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.177 as permitted sender) smtp.mailfrom=chris@chrisdown.name
Received: by mail-yw1-f177.google.com with SMTP id 00721157ae682-8b2d14968c9so12914307b3.0
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 20:50:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796878224; x=1797483024; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=f+UcsNuMg4Yueaqy8xslzDAXYJR5HIy/+gngqmLcoZw=;
        b=jY9sx4EM6nAZldiEE8vOOZvbyn4DfAasF+oaf8nepFMQcKsd30yf8gV3vTsLtE0afS
         5t+FbDuzf/L63dCChaDoavBQmErvDopaFIgK4TIWQNWZaOqpdGiv7YrTIb6eLXw4/3nD
         NCwaeynEjzoSK3PDfN1xYG6WdXpgBRCDMgL/E=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796878224; x=1797483024;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f+UcsNuMg4Yueaqy8xslzDAXYJR5HIy/+gngqmLcoZw=;
        b=PvClGCETSkwohEDJFNI6frcmhjlSMawX3D6uivrW2AsGhM9mrCiu9w/C7hw3n/hP5U
         +QJ8AUfZTJj46uSFpDrPPuyE6eIwH/tDzYleL11/DIJUJfTugqcc/7beiwXGZxq2klOj
         hgT8vqI4QBR0zOkOWExlOMQnPuKO4JCeG1Q5ch98GAInwK1mUcHq0SgZs7BC0ynNNFB7
         cmXGkfCfpWSJhiZErUs3AaxzlY1W4TSmEgym+wz47k49myvnTEIWFfuvCyaAB0207Uxz
         lBISTWak703xuBOyVMHz0V5jIk7ckmj8wpGua7e/K2Ie0GuxKGHx2MJfNhX9qHwFCHox
         uj7g==
X-Gm-Message-State: APuU4Z8VlP3xYdskECkYG6KWkxBwLkvOxZkAXXXVjcJlaM5S4kAfaLAl
	9LLX8p+b2qwvhus7XsmTqxcGb0oBUQNBbHsSb+1ptSLXk4npH8X3UYL4/E6sijHzm+k=
X-Gm-Gg: AZFdTZctQNEkZeDH1J/1KNYa9QxYvPW143OnIiVWKv3mCaG2nmamg5wmK6NfPpJyRke
	2jxXx5b/pTAyjTMYx96iXEch9soe0birNRNc1dkHex/fYWgjfCW3wcj5j3RR6QXJjWstseEBWrW
	CNwf6Xprryb8gFW7SbOVqdoCkNt2zQ4rdS7zF2dJuM3ynXqTCadjqxVvRxy7C8TIuuUGZGjzYcs
	AZwI5FYd1DfBCIOChkZeRMqu9ZDCmhvClTPGoR7q8CyavIh9bfLzn98M2Vf3YRWHDyfpAKugV2Y
	KeA40rOpEySFtfWRGx2q7s1+wXevxdM9sF/xje6ZfEeWP+uC4WMgrNZU5ntHkVWYpri5e2JPqIu
	eCm4IodSacO5u0IDW8Ow/p4MQcfXEgBCsdB44fr1Ll6hGZ8vG5sgLGGB/VhQoUL8mwOWvyBz1pp
	6kJ+6QtnpAhZnBJRSOgbppb3asDgY4/r40dBBSMbpyZ/xFdaLiw+FuO44KFGgxX149j0rmx02sT
	Q1Us64/uzTCXyVbBTby8YJCqDFcKwuicfL1I/kuHtUSKBzydOYl4msf/P8skoWaRs9KKqivh0hh
	YrMePXQVaXxIqg9IIRXSS1xeLsn/lGgw+nFVSeUc2Hm+w6rR7fm8oj1h2Vw4eSzND+Ip2Ey8vTm
	TQyiwX6kXQb8vzHFMzxQHy4s1EmLNziW5kLJpVETt6/qyTejCZyCJa5zn1/aIOhtp5rRChOQ+2u
	EmYX/IeEHV0H/xiJjqRcIM374CK5fP3jSIGHQmavABCOYf+RzFLUOFQ3SyGQh+T6aV83CuIBtr2
	C8lYeH8OXHXpRzPMLg=
X-Received: by 2002:a05:690c:4191:b0:8b5:6b8d:13fa with SMTP id 00721157ae682-8b735b3486dmr12732007b3.63.1796878224222;
        Wed, 09 Dec 2026 20:50:24 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b73665129fsm19837907b3.11.2026.12.09.20.50.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 20:50:23 -0800 (PST)
Date: Wed, 09 Dec 2026 23:50:20 -0500
From: Chris Down <chris@chrisdown.name>
To: "Gregory Price (Meta)" <gourry@gourry.net>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, kernel-team@meta.com,
 david@kernel.org, liam@infradead.org, vbabka@kernel.org, rppt@kernel.org,
 mhocko@suse.com, mingo@redhat.com, peterz@infradead.org,
 juri.lelli@redhat.com, vincent.guittot@linaro.org, dietmar.eggemann@arm.com,
 rostedt@goodmis.org, bsegall@google.com, mgorman@suse.de,
 vschneid@redhat.com, kprateek.nayak@amd.com, ziy@nvidia.com,
 baolin.wang@linux.alibaba.com, nico.pache@linux.dev, ryan.roberts@arm.com,
 dev.jain@arm.com, baohua@kernel.org, lance.yang@linux.dev,
 usama.arif@linux.dev, kas@kernel.org, akpm@linux-foundation.org,
 joshua.hahnjy@gmail.com, rakie.kim@sk.com, ying.huang@linux.alibaba.com,
 matthew.brost@intel.com, byungchul@sk.com, apopple@nvidia.com,
 ljs@kernel.org, surenb@google.com, shakeel.butt@linux.dev, pfalcato@suse.de,
 jannh@google.com, shy828301@gmail.com, hannes@cmpxchg.org,
 yu.c.chen@intel.com, yujie.liu@intel.com, raghavendra.kt@amd.com
Subject: Re: [PATCH v6 8/8] mm: use VMA flag helpers in NUMA balancing
In-Reply-To: <20261210022805.3519876-9-gourry@gourry.net>
References: <20261210022805.3519876-1-gourry@gourry.net>
 <20261210022805.3519876-9-gourry@gourry.net>
Message-ID: <axovjIOy0SSpjLbU@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 0FC301C0004
X-Stat-Signature: wm1zhmwaukzyapr68od97nmoqfgssk89
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796878224-329136
X-HE-Meta: U2FsdGVkX19LD/0SsTHi3YDDRN7HOQVSTXRUi4co/FZmVY26R/9Muhbj2CHw08uWtcOog7aDWkwEj7hNmw7HcNzOxAUQpquW5t21nFuXQ+R2XtZl3ympkHsPfgi+pClP+idADF33QjtYmDDrE7ou9DXdnDep8nCS73PH64CskPN/nrXeazV+RgCg7NbjhFYylVDnzWVBxvFypK0/FgyOa0T4EGMRIlH0bCDqc7rjDZ3u3liU01/tmHQ3S6N7Ff7IV3sqPXxGC/SfRtuKTM5VYwac09iws+Ybvy8O8+M4c4QKl64+Z8WojexgjULthxLIjukbxGw1tY1E3pEFnkTqwGHWpEKDdb6Hf4fqVcleJGxg/6Z3jQKsw4h4o+l7e8wp+eEFLmcnac1icmfNv4kJt5bvmACYfZ1xnbBckRcR8wjacHnBpN4xBfDGji2tLE8GQ7+GZ/mfHsHgWOgoQBtgLrJLPDgV3+TLnoMg1+xnTX3RFCKPlu2wYxWqb7AiYMMHLTg3ij0KdCpvqI5yoq7S2zBleo2K0F+GvPB9h5z+euT43cMD95a64NsPc8ordmGxYpVt9WGw3gym7Fk3gkRaski1iDPFjXIcfvcAgGKJf5p6OnzULvY1Ei7LfntVX4e2xCGvsgh9QfVowgyy8Jytfgrv0g/5rjPaHtpXLmmRWlp9AYGlGFmfM9gYRy2DHJfZeE7byGfTdWnxcFlXNkOqMNjMmwadwByICg6QqQmUdT4Tnsn6ttsdi+QV7a8NErWZKQDJrna395Bbor7gVX9xfSc2Lwbv75/it/8DSzJ9BOylhvPdEGkpjwqguj5wUjr7iTPi7rGQCNKuRxn3xkH2fdjxgegMZfEPd954AM2be4vpdfKYhV9hgzqWIoZ/hp7ig9fOUI1ITs2vhJpcw4lcoZYu0kT7XfXM2lBUBOxy9jMI5jd36O2kcp/HRxroT3P2nNEbxHrIhKfRg1mfOe1
 XYCkyo0K
 y2GTOHUbLOadY/FzaGk+ouJ9Di0p8gbpDLHgt8giqcGWTo/BcN6dVtfQHS2JxBtrJuCG7ZAmqf3odlKq4KGP1zR5PHO/jdUEZfIMzVLqC3vL4cyhXXYdyTdaUwHF4hoGq2i55lP4ERkNSH02f6mJsvG9nvpOBnNYyzVLJFPz7o+Lafv8he/samkSDwtBkSJfYAo4UfG7OQtJUEED7K71wIB2eFfPH5HIFfeB+fix86TVObV/OVZphn2MCKaCS1GfBQKN31Iv4Jh4cPnob+TPS5LW45TivDmpjyz4kq8Tm2FYU2Wkj/Ym9XcHxvxvZ3MW34QSKZlomCFmwFuII44VWnGCuqExBk6cCnWP48boaR+mbS1kvaOVF31tSSH2d+4wkzShA5qOttMKT1FvMdzw8upwNlfVQF4l7C80/7lbc7Y+ig8Ru0RQVvLYsLRDcmGGK6UTmQl+2FfZ6OAUypvap9R9TBRe33JIflRa1ejWV7Fzvicea7y1W+2iyyaqpSGhor06zTpVpez5uu4CeJOF6ln+G9XIXzi0JzlrTG4DDpOAkvsiEpHK/XT4HGhfgtM+xaV2vO860IfIP68dorKMnATKLcvQFcGSrFHeZs+AyKNJQKcUgxBCYw4gwaQOCiF1NYx2MgJpVOrnGqwSwCWTyeHZPDYYLOTbGpMkV6LnJsNr/EJiNpYqJj9sp8sUmpchEYkhgoN9xVABCx/ELdMfEyOF1jPOuoJzngG2ZRcqOeHYtsii6PSnplZd5Hlp2W0WoxMjniGhCajtFJnfuwWGevmylNDUV8G1v6oGXFzNnXCrDRwVJNwkbhSy9oYabnD4DxcY6rUrUN/a4Jya9PO3B0PqOHg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Reviewed-by: Chris Down <chris@chrisdown.name>

