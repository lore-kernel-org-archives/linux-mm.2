Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B8BCA606A32C
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 17:24:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=R+HGWQ6v
Received: by kanga.kvack.org (Postfix)
	id CF4656B05B8; Thu,  3 Dec 2026 12:24:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CCB896B05B9; Thu,  3 Dec 2026 12:24:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BE2CC6B05BA; Thu,  3 Dec 2026 12:24:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 9182E6B05B8
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 12:24:13 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id E33CC1C4168
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 17:24:12 +0000 (UTC)
X-FDA: 85503345144.27.93F5E32
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	by imf31.hostedemail.com (Postfix) with ESMTP id AF65020007
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 17:24:10 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=suse.com header.s=google header.b=R+HGWQ6v;
	dmarc=pass (policy=quarantine) header.from=suse.com;
	spf=pass (imf31.hostedemail.com: domain of mhocko@suse.com designates 209.85.221.53 as permitted sender) smtp.mailfrom=mhocko@suse.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796318651;
	b=oaEGbj5yIyAx0d+Hr3Aj7t8qgW1B1hqDP/Um8eo2+7A5ak6BTa0lfHZYp0A79DH92GF7ro
	nQTdUW6OwBNMRA769mGqW25YgQ5nh347VM7WsY9BVVAULn/o6SNPk+f3v6QQreJ1PZcACI
	tRsJGFde//UEVBLpMF3/Eke13nruHmk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796318651;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=0jsay1bOWF0QQjRr0jOwKSdmFmeZeXb3ajOJbKJd6bM=;
	b=VsDhutGIzWnnbtsbc9ZAmmD6+qitRLFNQCElFrxS9MheGqLqbRC3jmwBIAFonGe9FWEQ5V
	wvNJ2E+tw3z/rNkP5I0obQ9DpeTgWU7NLDfN2uM0Y/4PjanfLGJZduq9v7bBbFER5Kt9+9
	t9gomQTTDXjivZ6XvOCyBn4HNSM6xBk=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=suse.com header.s=google header.b=R+HGWQ6v;
	dmarc=pass (policy=quarantine) header.from=suse.com;
	spf=pass (imf31.hostedemail.com: domain of mhocko@suse.com designates 209.85.221.53 as permitted sender) smtp.mailfrom=mhocko@suse.com
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so58246f8f.1
        for <linux-mm@kvack.org>; Thu, 03 Dec 2026 09:24:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796318649; x=1796923449; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0jsay1bOWF0QQjRr0jOwKSdmFmeZeXb3ajOJbKJd6bM=;
        b=R+HGWQ6vXdgSU8BFywkbg0cKEUfvePA8zp9Am/Kt+GG41qz0JM+8ru9pMdI+wOeOR2
         GwOBpsS/dtiaxBNKSvhLYhYq8nrRmnKEH3U7KdC8kaT6Ao3wlUjNwoFEkFWCOMZutV0z
         rnqmcRn33q4fr/44EWwujTMtna6XmheUdJohHXYV7aLW8V5jSA63iKiWlaO5Vcnn81qT
         Ilv5aZoQURJLx46D5aWyPhVwwwg71rL8hHDyOJhAC/Sk5MjCccekJ2Kb40PpD+qzG2j3
         VS/lBfQ5NTFAFH54ZsH9pj+oPbp6zo/MSD0VEZLxhbrbTUFNLhNrVer44Gp49T6SzCaK
         XX3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796318649; x=1796923449;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0jsay1bOWF0QQjRr0jOwKSdmFmeZeXb3ajOJbKJd6bM=;
        b=ykxOosY3EZmBru+jSh/mfg74AKlrAL1eDFLwwXhwoxPP1mjb+TMYH7xMaYhLKxu/da
         lW01kzoLw8ocTKzhw5ZMWq0t2QTPcxe/TSwWz4X25XIYwusII4kqIZQSBM+Dlqptp6HG
         IEdOiLD2HT770zKxNWzqX4r3rkkrpuLdz3M9tE32jymW4dqtsn0RzQE3TJK+CnF3C0uj
         +xqTdNSGMJU7MWZJfvcbULbYyFw4T7baeOD36y2fel2HqD4AHj4HGw7mNEC0JGUp4HQT
         SHkGUooE/+5JoZfNPzx1V94/s4DRLtEinYKWeojMmdQTTyS11wrmdCDqOuL2ZRCwi0Tq
         4b7Q==
X-Forwarded-Encrypted: i=1; AL+hErGvyWuZgJ8SdynYPuXO7t4ldQn8bYc6wHhHWfdECOgIe66X6RiaVEEfIvmDJN16kUbx5K/MvaUb+A==@kvack.org
X-Gm-Message-State: APuU4Z8nc0Wo6nB+MZaPZmA2v9LSGpD/VhfoBmmycsmQO5ChTYFIXDL/
	ELvI/iCk7qlKpOnxGNSnq/HgPOqbrt7+BibEv/KEJ4g9rQnp9wjjA+hks0zBBbllxmg=
X-Gm-Gg: AZFdTZfXjskbSo7AD7XgPiT0YOIqgM2jwhVGlgi8GwlaA1EhXv5j+PhwEjGIi43b8pe
	pfLWFIE4coJaYuUF6cVQA2UD/nHLFL5Xb100anE+0kemzkLhD4owu3y0ajSELy8w5TtoqCHhYZX
	pqZ4BMXU29f59Gpkq3iw+LCSlTQKtxLtvwMPmwCIbWli9v3ZCoc3LnfUQ8DJ9iUmcLZmLGsZFOa
	3S0aQe8aSFLih2Dti3t8b3CimsSkIJilj1epJm9Y9ontjBZuGqTnvF/pkF9maMbcpENhIpDuLup
	vFzMakxbxzXYC5sMHrEY5wERg3jFym8PBR8exvOpu+Ib8nVVMbGBH9ED24PH1IjdoIprJFaf7x0
	oHwOGEBO3u/WyQ9oeBAEvyyba/CyepwrEGs2yKiLbQxWnRsF3/34DVnV5cVSx77BZrYcZ+43EVN
	Dh/wbwKR06JsMapo9Sqc4VRP/0yZmg8kBtwkCdUhjUVqM8417XGDeqZKhxlftHpd/TQsl8i6/Qx
	6NofxAJUsJxdzaNQyceZtzSVYJUGPOANmXE9+4cenVnUUEqE+KGyfMETHbEYHQRBHg3G8trzDBZ
	OKiVmVTVbfqZVXc98icXmJhkj4FgPB4TanqnsFHjrg==
X-Received: by 2002:a05:600c:3b88:b0:4a2:191f:7cbd with SMTP id 5b1f17b1804b1-4bb888078a8mr952778075e9.11.1796318649195;
        Thu, 03 Dec 2026 09:24:09 -0800 (PST)
Received: from localhost (109-81-27-207.rct.o2.cz. [109.81.27.207])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174d08d42sm287150f8f.55.2026.12.03.09.24.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 09:24:08 -0800 (PST)
Date: Thu, 3 Dec 2026 18:24:07 +0100
From: Michal Hocko <mhocko@suse.com>
To: Wang Wensheng <wsw9603@163.com>
Cc: vbabka@kernel.org, hannes@cmpxchg.org, surenb@google.com,
	brendan.jackman@linux.dev, ziy@nvidia.com,
	akpm@linux-foundation.org, chrisl@kernel.org, kasong@tencent.com,
	shikemeng@huaweicloud.com, nphamcs@gmail.com, baoquan.he@linux.dev,
	baohua@kernel.org, youngjun.park@lge.com, david@kernel.org,
	linux-mm@kvack.org
Subject: Re: [PATCH 2/2] mm/page_alloc: Move PF_MEMALLOC warning to nopage
 tag in the slowpath
Message-ID: <axGlt4RCRwaRDND0@tiehlicka>
References: <20261203142306.468748-1-wsw9603@163.com>
 <20261203142306.468748-3-wsw9603@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203142306.468748-3-wsw9603@163.com>
X-Stat-Signature: q66khx6mi3mujccrudtbun47z4yksyt6
X-Rspamd-Queue-Id: AF65020007
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796318650-603388
X-HE-Meta: U2FsdGVkX18mgTGvn5x1J03NCfbipMgFg8jySIqfzkOOjUlZYpBW41jcxJKrB4Hzfclhnin5/S1d+f4TmgQ/pajiq2SyxIJyxQFB/bhW8ac0JNyG3N5IXxAKSw92VHQBLFnYWfvfI5cKvabyAf2iiBedpOyk09H/xURCC5AvaRnTuEhfr0CRBQbtR7J9sW1UGC2ePaSqvJZsVb+RYrbIPxPteJQzDr14/IUEYiVf40tkakAUr3wPwl52VYs0EzhHYs/a1Lj0iQp/b7jEI5D0L/a1J/Z/kRGDw9TXyuvVv1enUpT8S2vRgnlJASS24R4+aL9YSmurblmqNTck4STl1vO/r5/BL2W7K8L84rYdY9Ojit/QYMFsS0MeWPT0pJvoK0kQinrKhx7CTPp+3mD79TNVwqDBCgF0qfNZz3aPCf7tIwEb6lU4hcEvnD+Z0r0kyDDHru9z4ipoSzEFiv3s+FRPmVtRseuh8jyEWFAWTfMYG6aJnSaFC/MAWjWUml4Yxy0uGO9xP5fSQO1EqiLkm2bPd3MiEiX+XgJLM3heOeKAw4hxF3VD8nDidF3zesHyAO4dBwBwhQ1Rf+xU9vkjeS0OBQKs2d6ipPwblPkW0w4PxM3PkxX+YLLok9XsbO6gbivH2bNOOWdaXQDOsQLMRF58Syb3UGMUGS7ybPrsO+Hja0XRg6PMqLfy34MK5qwbV/4Aj2oKpnLTzoPUj6oymb6iJW8NUl8CCtek6kL4/QTblWc2WvTPBwGjVvy2WKWNiqGERq23yT84rsvTnZVWipGExGiSnCZK7nOqwOGDk3DtkBSqh5UkJ3s2HP6ylZXPf5JEI25JS68D+uCEuNdSrgSOArHKRkRNp+Yn7YeQKvDgPFEx7UGjTAi0lCghstBFV8dJhoaNoJHLlnSRykHJKCkbgMMmuGBqW7SBGoWy6XX7XqGRBZeXbi28pm9+wJnGxBro8uyzyBkAXmUzPxa
 C3THndXt
 vHG9T0nfHFIojktox1nweiWUBCZu4k9m2HN3f4yxUBCk8s/WGDGKnvjnmx8LO8E4zCTwhBr077Mdxbkza1WfPeTEKZrRIfRWazaBWw3iNsa560EKy9VuQV/cfFMkP3Ug9Dy3qhLrgYRIQVKXX+z/XPmmhKpi8jm3P9amhLAX0DxTzCZ8dIH06Q/mIG8/1LUc1fKPiKFgLuHl4FDtg7hvWFX6Wlx0lxuAYQPrMYXDnrxoxFe9dys4HH1udbX4H6vMFXD6yNBfnWOlWINBZ+G86WR4mWyBaJMuCz1A8w6QGmGG3oqU24WQatKxnZCJFEV2k6dt8xqdr75hy5Dde2b+EKekfS0OnY2bhHO86brXlScy1feL/QVPz9rOVOUJNVGt8ATYO54uAPI3sWG8lWi9Lp5NPVbDU3yargju5iZZ0P5MdBAYteMnnq6DQ8Ui6LY2RHZHCW0HVcQ2IAuLL+G2yYQ8sfuuO6cXfhK47UgCsAezmr9gubrDVwO1uo8uTvk2dEFhHbmbLNsZwK5gau5/QU51sPcHreUu2mewDFdOXnwqL2nhZzorWhgVaRm8xQycvwxrouHjECHKSAam/ypd5q5vuX5Jh/Ee9n/WBRV6N7EI/sxlmQBBrCWsd39EHT14BHZpk
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu 03-12-26 22:23:06, Wang Wensheng wrote:
> It is not uncommon to enter __alloc_pages_slowpath() with both
> PF_MEMALLOC and __GFP_NOFAIL set during memory reclaim. The original
> warning was placed where an allocation attempt had failed, intended to
> alert about a potential silent stall: with PF_MEMALLOC, direct reclaim
> cannot be performed, while __GFP_NOFAIL forces the allocation to keep
> retrying.
> 
> Commit 903edea6c53f ("mm: warn about illegal __GFP_NOFAIL usage in
> a more appropriate location and manner") moved this warning to the
> very start of __alloc_pages_slowpath(), before any allocation attempt.
> This causes frequent false positives: PF_MEMALLOC allows allocations
> to ignore watermarks, and the fastpath only checks the low watermark,
> so the first allocation attempt inside the slowpath is likely to
> succeed.

So essentially you are telling that we shouldn't warn if the allocation
just manages to succeeds because there are memory reserves available.
While the intention of the code is to catch the unsupported GFP_NOFAIL
use from the allocation context. See the difference?

-- 
Michal Hocko
SUSE Labs

