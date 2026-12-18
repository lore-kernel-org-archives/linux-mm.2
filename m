Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0894C606A32C
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 02:13:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LH7JNpwy
Received: by kanga.kvack.org (Postfix)
	id D3CF36B0759; Thu, 17 Dec 2026 21:13:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CE6006B075A; Thu, 17 Dec 2026 21:13:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BD5BE6B075B; Thu, 17 Dec 2026 21:13:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 483B26B0759
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 21:13:47 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id B75EC80567
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 02:13:46 +0000 (UTC)
X-FDA: 85555482852.08.04344F8
Received: from mail-pj2-f1.google.com (mail-pj2-f1.google.com [74.125.227.129])
	by imf04.hostedemail.com (Postfix) with ESMTP id EC83D4000E
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 02:13:44 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=LH7JNpwy;
	spf=pass (imf04.hostedemail.com: domain of chenwandun1@gmail.com designates 74.125.227.129 as permitted sender) smtp.mailfrom=chenwandun1@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797560025;
	b=nAJkxC+VXQ/CdiXmr73lt8kTczcekLdDSd9KhvdL7sL73Ck1aQA1qAx7sTTWUDo91jjaOd
	vCAY5aPf/WsD3ke9LR3UwrsFzl+RKQoQHi5zDz7jNZMo3ui0ouwU0Tz7QUCQyKxemgkTpv
	5U5gpHqF+cKEW0k0+jPpmGYLSw6fkiU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797560025;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=2vjoIZuwnNxGIWFhleFhJiwpwUj1eIdbOhahhG25EPQ=;
	b=M4do7ZxvsC9Pz6vV6M7Gz4NWB76Yxr0Cv60FFbPombORiuR4wx5FfZTVaF0dipuMFy7NkH
	tB2Ioeq4zZ/IoXp6TiZLd7gxVectf5FqO1GlHFwRK3odLcyB9pH8luNlrllQLukbJHUGrb
	13XJGFIRUoGKk9nj9M80u9ZBiSZWTRg=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=LH7JNpwy;
	spf=pass (imf04.hostedemail.com: domain of chenwandun1@gmail.com designates 74.125.227.129 as permitted sender) smtp.mailfrom=chenwandun1@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pj2-f1.google.com with SMTP id 98e67ed59e1d1-3b863a0a63cso830745a91.1
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 18:13:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797560024; x=1798164824; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2vjoIZuwnNxGIWFhleFhJiwpwUj1eIdbOhahhG25EPQ=;
        b=LH7JNpwyGW04dkLVdbNBGr2seUKoDK1WOMHwdBZpvEDUeU1RKTVbFW4LZQs4l9CBPa
         wAB8jVT1BUPr4fI0B84fcVOJe94j54PQ6P06J/SDQseD6CQ4rS/lH1BoravUvwvnzaQR
         MAW+GW08+Pf2GaiSn/oY2r1DkgGci+cYQYZQJrOc7QfxyjuBoYXuqXXKHIVZVtzzn+pB
         umMggHnlwTNpDZMDAC0EZkzfQdWMfpRMRjnRI0e08Fk/9NWOQwhMTMvJz8wLACAdK1cX
         U1MOSYpycdZP9igXe4n13lTIviPCLxwGx40K8SM4nNgp03F4KtYZ+3VsCHKVwTvx4Kcs
         GwFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797560024; x=1798164824;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2vjoIZuwnNxGIWFhleFhJiwpwUj1eIdbOhahhG25EPQ=;
        b=1Ye2jpFJ0Ef1uZqWBXarj4TU7LO1yNGgaZvNpCDG7CPvFj87vH1nF7xNBMx8ZDo1fX
         5M/pL5b/7gHzWjCab8dfkrzKGzCcAIoycFX0SLu3XShWrF0X1FN3vC4ufs0EIthMn13m
         QKLj7fNlcRvG1jEWYARKYnH+oIGp0+R8l7rgcu4IVAFKlFCVLHJIab8vpfi/AldUUuZj
         V1KErg7+F/iItJ//5MEmzryaIQOyHJs9L0OmqCWyKxZ9uXf2sajYhn6eWva42eDb3lga
         8AiRvNZAWvCKsqRmpmqL7R8u0lniVBKGaGaiwU0h8rNH6IsJJOcpmGcVbdrwDOYdMS/z
         5teg==
X-Forwarded-Encrypted: i=1; AL+hErHV0wvqpe6JvPBacwkYgdCUl63TbVKgX5NeeISc2v7nhA12aCnewcVVzxyVXtMY4aiBUCgfdX9+cQ==@kvack.org
X-Gm-Message-State: AB4q+uF8HszviSnMWo4yCMmifHLI8SICwROtehuaGkyQNZ6Ps7xnw5Ec
	qMihxfC6RoliKfCJv2ttg2UTJNAte92iz9ZpCrkI8LZi7TRS7ObMmXyv
X-Gm-Gg: AZFdTZfYiRLsRJt8NUC75ElPf2Wftk1SphUAX9I70rZPoBIsrHqmuoBtNb0JwBJOW8m
	hSSoPkEubfFC/ZIPm+tw3hfxxF2OJGHkUmHJirCxjU1SmsHp5TJjTCqReqv7rcutKZqI19oEJGT
	ZlJOXSKT2sYW3MAy5O58Kc19pajQ2n9iczZfCHRWvvlv75yJcZ36slhheNsltDH3mqiian8MuCY
	8tSc1crIEf9e77J9f0QCNV/OrGFFQxzPFPMSg647WwT1HLpJjvKpHowreOGL8xCyZb/vLfF9P/o
	OZEpPd7tJO0KerAZeVH2VSuVbRFeNRNQc3XmMvmJ7wKZklP+bRU7jL/qd2Wl3KH/+b3dyDamsYo
	myL+8i3tepGvuMswOLPTWDn8QlsJfDD0qv0elitYcSv7mgbnWcF7c6Whg7W9c0IeH/ytbtUtI6R
	ODTw2fFWFlgCeqSqwQReN36Q5Yq+pSFSHxVPT/Kytq7yYeh7MFXfsFZnKjz/Bg9rnC5zA7HJyYx
	5ZYHSs/R56n61XIDWw65MeeYF2p1iaSVm93O+0OTZ3lZ5o4ryuEqNKNgmffJC5UYBHHuKjWijCs
	+3iNIAHBN2n4h+YOY9ah9M382deC8D/7BC50BwnOq0tOSUoLdqI=
X-Received: by 2002:a17:90b:4d08:b0:3a8:c0cd:57fb with SMTP id 98e67ed59e1d1-3b970257538mr2933352a91.42.1797560023580;
        Thu, 17 Dec 2026 18:13:43 -0800 (PST)
Received: from PC-Lenovo ([122.11.210.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b93531d3d9sm18392871a91.17.2026.12.17.18.13.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 18:13:41 -0800 (PST)
Date: Fri, 18 Dec 2026 10:13:25 +0800
From: Wandun Chen <chenwandun1@gmail.com>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: vbabka@kernel.org, rostedt@goodmis.org, hannes@cmpxchg.org, 
	akpm@linux-foundation.org, ljs@kernel.org, bigeasy@linutronix.de, clrkwllms@kernel.org, 
	hughd@google.com, Alexander.Krabler@kuka.com, liam@infradead.org, rppt@kernel.org, 
	mhocko@suse.com, mingo@redhat.com, peterz@infradead.org, juri.lelli@redhat.com, 
	vincent.guittot@linaro.org, dietmar.eggemann@arm.com, bsegall@google.com, mgorman@suse.de, 
	vschneid@redhat.com, kprateek.nayak@amd.com, surenb@google.com, 
	brendan.jackman@linux.dev, ziy@nvidia.com, matthew.brost@intel.com, joshua.hahnjy@gmail.com, 
	byungchul@sk.com, gourry@gourry.net, apopple@nvidia.com, shakeel.butt@linux.dev, 
	pfalcato@suse.de, jannh@google.com, riel@surriel.com, harry@kernel.org, 
	lance.yang@linux.dev, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	linux-rt-devel@lists.linux.dev
Subject: Re: [PATCH v3 0/3] mm: avoid migration stalls when accessing mlocked
 memory
Message-ID: <aySOW6bAP9rbm1X_@PC-Lenovo>
References: <20261216041725.3378564-1-chenwandun1@gmail.com>
 <54060580-ec54-41e9-a89e-5c63afdc5fd4@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <54060580-ec54-41e9-a89e-5c63afdc5fd4@kernel.org>
X-Rspam-User:
X-Rspamd-Queue-Id: EC83D4000E
X-Rspamd-Server: rspam03
X-Stat-Signature: ip5too13pwf4czuurpncypmfydf5d5y1
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1797560024-616404
X-HE-Meta: U2FsdGVkX19m3SdzdFmRiiJ0E5FAfU9N+vXtOE2T0+sL7Zeq5pKJsfjoYO5IT4R8Yd9BR52uWnYyMZbcuf59b9U/2Aww0FtIaRNFmbJLY8/bvhTM4EmMeJPYhKqpJ1nQS3cnMdyjOmgMmkI/RnOsCibeo81pU0BQN6RUonu0Z3BHU1wdGbRtjWhZRKcW2onYRmfMUN7+J6zqK34Tg0OI6PmVU1gouecu/eC0jqw/Lceln/Xd4D7MLJGLsVpbvXfe6ObUssAY7ghruYPAFZIaaowyFty0t5q7Dw7QLoUkyWTJQ/mBNayUm3h5q/NuVAtAk3rPunxFOAprzbUtKPMY/9kTUtI7SRQ/NjZYTK6x8TEKob2Hn1qqO7WlSra5PoCXiJaGtY52ZSeeU9eLuK2g0hPlvVKKJ/0FqGLyyjkKMdun9XVNW6SdvIOTWpYjSEm++h5r1/lLaE5XzFhdLPWk2YgAgIbKhvypcc7fcxGL1TW9pTX4tDoa0i8LnQTWgRPhsy27FDpPabSNj9cIB0haQcv7+DfFx8sPoQgCT3RFVPUoKiLr+HlPW0VMDEYcmrTnTJP37ddUHeyw34T+qn21Dx4pmnbAGGVBL4+6Q26drnwUggwaNQ2cE1G9VzVcjOJBdo1FOzAPwFGSYvq1MG54nNyVYhE2xT/pt0Guk93U2rnsvfyk98MgzQDfh0dEp0l0ZMHiltYBMWYHN2mZJVFGQp91jl6TB2VVmx6mlhmSADzsoIwxMeu7Co+Zp6ARms04NtsSwcMYcMa/2SXEjr/jAZ/GuVABWLvnHMIBOzS4O6YRMZWsKdfL4z6zuUZXpIqhKXwKXu/9vG8HNtzVQRF9XgDCTYmETY2Fy2BGyo674jnoijvXmHvP2vU505niGAzJpotzcybT1gvtFHHx2wJDH6/mB4xjHDuxjG8oanmbY7kakBDVi4ZOx+5gSEbBm2p+MYP6O1kVHcn18Gkfj3l
 V2puWdyD
 jlTLZpdw0f7bVJ2cFViVXwONRXiKPDywiHsBijeUc+pjzizruR8yue+JIMKehOWVUGAbHIY7hd5Bh77gU8S93vr0ofqNpPRj7h2yPnPnhy2Rn6NMfAPalAFn+SzaRHdQ2YfeNL+UjbaapNcdWNkgrlFSqmzvWi7ldbzB3LtQJlOjEJLN+o63N72oMpYZpUoVwj9Dg1063j+A4P2y7rZJei1Z9wuOIBKO6Z4EWofLpCtWoa1duydFYBnfLHBWd0guNsZFd6EP9S+2lSmr3xtKtf+kzTbOSDZ6IDye2M45ynxHXWum4snYm6RMk6/pyZMNfQI2EyMdEKgKy8V6tqq8Kuusa2TB9gkyrYKcaLD8mZxg4GROk47zGB+F+PsidZMFhUNv9C1bysx4f0Zr82lOr/iQ9Kzvl84vU9oZ0s+AoeYytOAiT1yvKeT/GQQi59UA39kYf3cCceyJ84zENLk+KAONFKoyEP1qdke0us1K8j1zj4e9VMlTUOKSdQNMOHVxy6GFRPfuFhhGR5A4ewHGYWNQAzSn47QBMko4kCJPka0TnNrmybXez0Rbg0Vx2RPlSvPPvCC2LrYDwcpfGEywu4JtssomyQCP/UuIQJBhXEjYyq20ot6zoELUBSYDQbfY90Jk0YVqYFeTFZa5Pzb+/1Hw2x7zRDDkzfIFfjTK+7AH/uAMJchZzReLizdKRULE5kznIAT5zON5IqzpEk6rDrHM1WxCy3HQXsz8rREuk50RsgYjyxO71VJoIClyq+5WaakMkxubsHkxP2yO5V+61b50WrWWV2Zy99NtKC4KjYDhEBkKaSLQlNPBlasUTc0VCXVcJYk35L6Jw9YIvw9EheS7cy8GT81VojONEMaAeb5NTtDCQEPKzk6jDww==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 03:32:04PM +0100, David Hildenbrand (Arm) wrote:
> On 12/16/26 05:17, Wandun Chen wrote:
> > From: Wandun Chen <chenwandun@lixiang.com>
> > 
> > Real-time applications mlock memory to avoid page faults. If compaction
> > installs a migration entry in a locked VMA, a task accessing the page
> > can still fault and wait for migration without priority inheritance.
> > Alexander Krabler reported stalls of up to 1.1 ms during compaction on
> > PREEMPT_RT [1].
> > 
> > Even with compact_unevictable_allowed=0 (the default on PREEMPT_RT),
> > compaction can still install migration entries in locked VMAs and
> > cause latency spikes on RT kernels. This can happen in the following
> > cases.
> > 
> > 1. The mlock LRU batch sets PG_unevictable after PG_mlocked. Isolation,                                                                                                                  
> >    which checks only PG_unevictable, can select a folio in that window. 
> > 2. Even if compaction also checks PG_mlocked at isolation time, mlock can
> >    still set it after the folio has been isolated.
> > 3. A partial munlock() can clear PG_mlocked on a large folio while some
> >    pages remain mapped in a locked VMA.
> > 
> > The series is organized as follows:
> > Patch 1: adds a per-task context so the migration code can detect
> >          when the current task is running compaction.
> > 
> > Patch 2: makes compaction skip mlocked folios and check for locked
> >          VMAs under the page table lock before installing migration
> > 	 entries.
> > 
> > Patch 3: makes the mlock walk wait for migration entries it encounters
> >          when compact_unevictable_allowed is 0.
> 
> Why is this so complicated? For try_to_unmap() we already have we already have
> TTU_IGNORE_MLOCK to decide whether to refuse unmapping in mlocked VMAs (and to
> restore a missed mlock while at it).

Thanks for the review, and happy holidays, David :)

If I understand you correctly, this is basically what I did in v2 [1].

I passed the migration reason to migrate_folio_unmap() to check
whether the migration was initiated by compaction. If so, and
compact_unevictable_allowed was set to 0, I passed TTU_RESPECT_MLOCK
to try_to_migrate() to prevent installing migration entries in
mlocked VMAs.

However, after some further analysis, I realized that this approach
didn't cover the split path in migrate_pages_batch().

migrate_pages_batch() may call try_split_folio() to split a large
folio. For a mapped anonymous folio, the split path also calls
try_to_migrate() via unmap_folio(). At this point, we can still
check whether the VMA is mlocked in try_to_migrate_one(), but we
have no way to tell whether the split was initiated by compaction
based on the existing arguments.

I was reluctant to pass the migration reason all the way down
through the generic folio splitting APIs, as this would couple
them to migration-specific details. That's why I introduced a
per-task compaction context in patch 1 of this series (the
approach I took in v3 may not be ideal either).

[1] https://lore.kernel.org/lkml/20260707125925.3725177-2-chenwandun1@gmail.com/

Thanks,
Wandun

> 
> Can't we just mirror that for try_to_migrate(), and fail to unmap / install
> migration entry when walking the VMAs+page tables?
> 
> -- 
> Cheers,
> 
> David

