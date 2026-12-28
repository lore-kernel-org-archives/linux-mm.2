Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DAA6C606A31F
	for <linux-mm@archiver.kernel.org>; Mon, 28 Dec 2026 03:08:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c1WFCr1u
Received: by kanga.kvack.org (Postfix)
	id C8E226B00EF; Sun, 27 Dec 2026 22:08:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C65DA6B05B0; Sun, 27 Dec 2026 22:08:28 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B2CD36B05B2; Sun, 27 Dec 2026 22:08:28 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 7F8C96B00EF
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 22:08:28 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id E09E4C03A1
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 03:08:27 +0000 (UTC)
X-FDA: 85591908654.02.6665A39
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	by imf17.hostedemail.com (Postfix) with ESMTP id 12EE140003
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 03:08:25 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=c1WFCr1u;
	spf=pass (imf17.hostedemail.com: domain of matthias.goergens@gmail.com designates 209.85.214.170 as permitted sender) smtp.mailfrom=matthias.goergens@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798427306;
	b=yYL3siO7/DNn2k9adXvpo8lmnq91uq7QnoVkC4wxacVaapxFbjgVJBjcFva3Tm/Q9BJ4lh
	KX+cKrIMpCx/egaSVZcoD8PKjfQwtpbYV/USTPlQABRmBPwB5WRujI2crDn8cx6qX0+MPI
	0aaPc2P44X6znVPo9d1L+VaQ99MQedA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798427306;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=YAV0w09AHe4lCfpOo/Uq/mp7HPoJkNxWIK0yVPYEatM=;
	b=QMLy/psDTl14sglXNepTynso9JdnKsSw4b3WEGYaYIbdg1+p7lv/dNZCJsaHgyMjRgcx2e
	zoBDLRJ0Z7d6b2UO2EsxzESKWD6KNdaAoAGi6iqtHUDipPwkmlIaaRJ1MRWWaEVsoyRvM1
	KnfadcUGaUQ4eckEE1/DplcNGw4bUsU=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=c1WFCr1u;
	spf=pass (imf17.hostedemail.com: domain of matthias.goergens@gmail.com designates 209.85.214.170 as permitted sender) smtp.mailfrom=matthias.goergens@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f59f770a06so27195415ad.1
        for <linux-mm@kvack.org>; Sun, 27 Dec 2026 19:08:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798427305; x=1799032105; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YAV0w09AHe4lCfpOo/Uq/mp7HPoJkNxWIK0yVPYEatM=;
        b=c1WFCr1uKXq872++Ksmm/s0Krjz620+ojxy0gdCzGlhsQjtfqSKdtQuslU2ZcePtF1
         VnPj/D8nTnPgug6okMCMd8xppUYO66NFdxzL6k89+ouf7H/juHj4Q+rMHLvj1MWk/8E6
         pbus7sSsF88S4U9CeEitvd6RPZsLBKIpzJqovu1S4R4rNXvjCa13H5D8Lhd8uePBCXU6
         kyuMFCmZw8XvPfIOfp4MlhrjTpY2MFzOXccGMn0G11ABtotLXRIjT11DwIYhSfBIe3i9
         Y0u4LAdOpazn0SXMVauqlQGbxQbNpxh7oQWbl2J8a/uhSNy4Sn1j8O8aa6YgA8xkJ60f
         c1tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798427305; x=1799032105;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YAV0w09AHe4lCfpOo/Uq/mp7HPoJkNxWIK0yVPYEatM=;
        b=A1SlGgaDCoIImGULRd8Bl6wmgryqEIBHAbv2fENoFB/XiGhKOtJFISVJxRYLO56sKZ
         p2C3E8AEV+3hqwp9j7QPGMwjlT9dblTw+x55c8uWt5XZk2+4n1/7D0I3U7ywVoUTpv0a
         ZkaPZl3oV9xOvUFEklZCj2Jzk777Q5Mj6PenrAhmcKcG1Q/mWzh40+8GayHZAa1lkrZ8
         ox4Tn+NalaBanxe779S7JTb3OkL1LM5xBsLUeCQZtkFBWsLuw9nSSaG1QYseRgrfQqW7
         g/4LSezu9JBbyiwVgvFAT5qhQ4UCL7XrV7WnLglh5aNFgOZohNOCzSWX26vw9Iw8VRu1
         AVsg==
X-Forwarded-Encrypted: i=1; AL+hErGckqnOb/N+92HIfspnSlnf1oG4F6q8SwLJkcV3R70DtJxCSptHNVWbEE9yfBKrvd+nQJQyKJOuEg==@kvack.org
X-Gm-Message-State: AB4q+uGEy3MOTevzHHlNFyyMCcErunzeEnI19enUKMHeh6+Ij4+YbhJz
	dAHsy7Ljfn9KcmKt5r3RqaIcSnIhlXQM4IGpzWZdw0tx/EO588x/MCU7
X-Gm-Gg: AZFdTZcFHLNOqTHCUcncS+CcP7dnHgoeYa+Pk0f61O9Iq3t5hZLfcw6rWPpZ11FfX5M
	bFXuTHWp7Tz6P6SQYRc7uBzTwI9oQv9reDSy+LXYxBljzeyOo7palgorxrXcCj/v06QqFU4mKyt
	bKY6sWRoQTSe3U3b9d+rrv8ogAn00axBDCPXR93zBkR8/7F2MyKWhqymNScrRHiAcc4Xxakq3pw
	sgra3WKKL53ge2sYEMrtlzHY9d5g0ougKu0kKCcPkr0f0Z2NISkRP/n5CL4CERdB4QM7lO25cVO
	NLYUE8Q+Cl4WOh+8KtaDlyvtDZYJi6HeN1bcYZdgnqtZLUEogwnKVAy+UlSpmGOgts6g5VKzlmN
	Ozvu+55ml8bozth0WDcaKQafG8mvRkKxVn1Fsm1/a5Rkw0bwKud4Sfw5FfbruWIu2z1Kg2jekpO
	m0fxpY0EPw0rsymhW8cvwJCiSTVi/Av7Vn5OVuzsdGGlIjqYJWoExx5IOyeykZvTZ5AjP9kNzBs
	oGq3msmA3c0x37Wi88K4t4bzFtIzkVo9eumIX60N4iJggTJtYtAw4FK6MUN/0wgXw0fEAZ6Zy8S
	VCtXfjzDEG+TY7nRz5KVD+OevGOze/Vp0ICg6oqQWO3Dd0gBh0EZCQupDULnA0UoklGhWP1FwLq
	d5WRZu8AIiszotMglZw+n403dfJy3alvnidAs0NGyFzxt+fEWbJh5tUfucFnKA5dLUwd34MjSCH
	hj6rvNCQbQ5B645N/ZzkKdtdLHtDjHzbb+n0vCpK2W4IRlizbp0blfqwWB
X-Received: by 2002:a17:903:1a4e:b0:2f5:4756:5aa8 with SMTP id d9443c01a7336-2f77210f67bmr131094415ad.23.1798427304696;
        Sun, 27 Dec 2026 19:08:24 -0800 (PST)
Received: from spider.bream-herring.ts.net ([103.6.151.236])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f76c346984sm121307265ad.43.2026.12.27.19.08.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 19:08:24 -0800 (PST)
From: Matthias Goergens <matthias.goergens@gmail.com>
To: riel@surriel.com
Cc: akpm@linux-foundation.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	david@kernel.org,
	ljs@kernel.org,
	liam@infradead.org,
	vbabka@kernel.org,
	harry@kernel.org,
	lance.yang@linux.dev,
	hannes@cmpxchg.org,
	mhocko@kernel.org,
	qi.zheng@linux.dev,
	shakeel.butt@linux.dev,
	kasong@tencent.com,
	baohua@kernel.org,
	axelrasmussen@google.com,
	baoquan.he@linux.dev,
	baolin.wang@linux.alibaba.com,
	minchan@kernel.org,
	oleksandr@natalenko.name,
	bgeffon@google.com,
	steven@liquorix.net,
	suleiman@google.com,
	yuzhao@google.com
Subject: Re: [PATCH 1/3] mm/vmscan: wait for a contended rmap lock before giving up on reclaim
Date: Mon, 28 Dec 2026 11:08:17 +0800
Message-ID: <20261228030817.3021023-1-matthias.goergens@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <9e716ce19d42018a90b4812cc8cf22becf120b0c.camel@surriel.com>
References: <20261227122107.169580-1-matthias.goergens@gmail.com> <20261227122107.169580-2-matthias.goergens@gmail.com> <9e716ce19d42018a90b4812cc8cf22becf120b0c.camel@surriel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 12EE140003
X-Rspam-User:
X-Stat-Signature: act9k3uem5rhn56ahhrka9jjto9y5kxf
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1798427305-241530
X-HE-Meta: U2FsdGVkX1+SKobqCu4BWkuclMUR82WnbinqxdlkhUAYbzEMOlbHu6pM7DyYNey8/aidZqgrwDrwNDGMEo5Ap6AnkVoqrH8LChuDR7o8Uqwy/FyUGjNi4ZoRTMhNQS+P3Z2Aw3WSaF+3g7LwLB6pa353aENGzZxU5swLvhB0V0jvqVKouen/YhRnh6h/MSyA5OGbut65c+/6L6d+Hcb5UJObp9vcWcuMR1dSNNj1AJhB4iH2MiiClsIo6EO0ezW3uG+lZp6jmTLqG+86UJGWHddsgDQyGjI5SyMDmoQ+lSVEjs7sgBqAT399ecNwS60BiAYVo6/fvbZ6lOBUUfRXAzI7r3ytap4IUXP96XRs1y8N7qTqwUtu2MQhTOKEA0IQ8PmokSSlYDAEIKb7eqKR9WOZnVDgWnhsKdUmJLYffso2707hHPJk3igq4A4dDtLk3+vW86JVerAg+Ctn+jllV9rSsvCtL8ZQNsvZNVPrQKmSCFOvwZNrR6q3yoxJKlcnkMng6MpCJwo6NNBlVfWOTvIyk2cjC4vtuVaupiCeV3RP7+AX9hy04Q1CzRRTLeSIjPjtFa2SKKVtPIOjoYvYlVKg67TTUl4cmzff04OrJav+qDA5979mStZNGpjwtXG+Pg+sLPnRmEprq+fhpYXdSNT+cU/h9kb8phMmBbqIEOSNO+Xq+YS6gxb/d+qqRL3OANv4NAcgXZpMoYA4yJFqhFvGeO35gPWciwnyWxW1+UyKVzLo9wDbHGM2RKzsSgFes5MUwtC6tkTQ6m1c7zAeE7bKzbmzOqBeuWytrIs+q/xqsZPkaEHJqjyGRnT1CO08oBaqZv4kPzOdqNpa++mlDRsIucVbXKzK039R12acTsoOaZ1phoNoy3Gvq71vm2lPto0tiShdaPA1YjSPnNNzmLqx9vbQ5PcRqr2xJj/965Bgtoe3Cr/XHHZU9mKW7G1qnkfEyx9FvUdgMDTp/wF
 9KVLJ+4t
 sikwHGhbPswH/IndXL5IWGkzZAcQIQd3neFL570dyVDkt7531SQO6d/3A3+SQllZ0IvZbrSTZXOrBrsepJMGtYAX4BADEwl0BY2vSv4vFaKbfdo7f0XeqSbO+ln2Tw2/w9+caFATBB07Prv0SBpUTaYPi3VBZiHJ0nq5e8OSCafgMZvZrK4spslvJE6HeIJdkWCBjnrSYaesr1hu8s1lQk2LRia65C8l0h+NbfvTGLfiM2jnjpXihN0rel+otLAUfCnZ7F8eaVnTRlJpb7yWCvCwLIU6wKmMLWnnqlOaEKYOvLZA+TZycqNH+3LB/BfqncC9PBcuhGO0Z2i9TCqVJ8Vo9o4K1+7zgZrI7FgUqbT9aFVb1/0xe1IxKb6c3VPHkmly74kyX3oP/6xUGY0nooT2ZiVhPGvKZ/agIZIEesKjnKCPeBfLdny54z04Q2OannDtViN9VnFZ0O6u0y7xZfW8CGDxPohkwXgXyeJ7bMTWqwCRFYzGk3SYCxGHmbndz2oS5tmihUGT6991xHjtRFRgAOyxUtjPxvp2WVGRUtPxLrqp2ACXvaaVkQLqXC/6pCMWa1xiGewiv/kdz2B8Dc06AnHDUAWXwF1uwA7vPRT48e0oGfpmTE+gq0rHg6rFbtUGJWsa2My3P2ag=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Rik,

On Sun, 27 Dec 2026, Rik van Riel wrote:
> I wonder if that sc->priority > 2 thing should just move
> into a reclaim_can_trylock() helper function?

Thanks, I'll do that in v2, with a more general comment above it:

/*
 * To keep reclaim latency down, skip folios whose rmap lock is contended.
 * Only wait for the lock when reclaim is about to give up.
 */

> What if we're looking at filesystem pages that are behind
> a contended mapping->i_mmap_sem?

The change covers those, too. I'll mention that in the description. My
tests only hit the anon case.

> If we want to go one step further, we could also
> rename rwc->try_lock to rwc->skip_contended, and
> the function above to reclaim_skip_contended()

I don't mind either way. If you still want the rename, I'm happy to
include it in v2 or to send it as a follow-up patch.

Matthias

