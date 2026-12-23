Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 43138606A31A
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 13:49:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=PQ3pXEfD
Received: by kanga.kvack.org (Postfix)
	id EAC1C6B00EF; Wed, 23 Dec 2026 08:49:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E83C86B05B0; Wed, 23 Dec 2026 08:49:22 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D71E56B05B2; Wed, 23 Dec 2026 08:49:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 77E436B00EF
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 08:49:22 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 0317FC0624
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 13:49:21 +0000 (UTC)
X-FDA: 85575379764.09.FA90A99
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	by imf07.hostedemail.com (Postfix) with ESMTP id 0B71640007
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 13:49:19 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=PQ3pXEfD;
	spf=pass (imf07.hostedemail.com: domain of chris@chrisdown.name designates 209.85.221.50 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798033760;
	b=BObGIvi6p2ygnWpRasSPTaRvhiNdXg4+PM5ByWHiA4XUVjkxEGugtchBNM7VOWTimALhBb
	lFwzj6VPJhqxP4LkBCcK2TSQyrfk4yUx158X0iax2rEwMrYYZ42/cYMCswtpVClUd3ai7T
	a4QDYO4GyUPMxHQP+LkDzSBeYvKEhIs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798033760;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=VsR7q7Fmuzphs1oe3AWY8vRAwI62Qgs8qzqtSprS3Pw=;
	b=OZWfrTF2yXjt9GAQ8+D2RHfdZOzphNEZzW6uAw+RuHIQfuTZcJLJfQyOQR/17wLwXDW0QF
	cDQsMCDPdSKEiZiOJOnQuhtpEhE3GRNF25+c1QiSqu2PEdvGuJ8sPMw+svWa6Bc4okisk4
	NsUkmwmo9pcj/xF3affhfoMrRkoMrKA=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=PQ3pXEfD;
	spf=pass (imf07.hostedemail.com: domain of chris@chrisdown.name designates 209.85.221.50 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4f10ba7c9beso1257029f8f.0
        for <linux-mm@kvack.org>; Wed, 23 Dec 2026 05:49:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1798033758; x=1798638558; darn=kvack.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=VsR7q7Fmuzphs1oe3AWY8vRAwI62Qgs8qzqtSprS3Pw=;
        b=PQ3pXEfDcF5+kdoquEC/w9M/jSUBDlFxsMW9n7tqf780At0h0OhSA6+yeeCXrEZl/N
         YPPOBTN87bmjjx7EMls3bq5xNJTC00qNwv4qJTtAv1UJEavPlqRJcDzvaMeSmdxGY4I7
         6HR2bh8cHINQwQLKECyheChJzSS9T805E6b0w=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798033758; x=1798638558;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VsR7q7Fmuzphs1oe3AWY8vRAwI62Qgs8qzqtSprS3Pw=;
        b=UrGgpY0kTngg+6xJWYlrxukVhvq8H/CatHuS2eJCZColEh5AglC/kz/HjdD1DW8PHl
         6PXHhHww45+gP18htl6x2QGnw8/iqtcrxelJuDJDNSVNUi6nsfKrEKe81VF5R4NZzp/a
         PxlhUZqvajmCR1kRalR47KJcHy9je3mMMTH9Wn5A/xDCG/+lebXOaS4QMylFwg8yJjjJ
         6PLC1rfGeO4L3YWVOKfq7EFuIZ3WEVzPc1rSwbXOFVGaLbyDY3etNdkVS3Kp5I3n/zMD
         U7o48Yyk2pG90U084XCLo510OYBXTdU45BhGonNHAU3aJbpx8rGZk10XUUse/KUF8gN1
         +Zrw==
X-Forwarded-Encrypted: i=1; AL+hErG36wdZRpwbwjqPsVgijkxOCNiG5CW2N5BlgrNL0PbqXjd5aZnrEqs9KZGCWtbGp9/OUS0XzXs5gw==@kvack.org
X-Gm-Message-State: AB4q+uF2rQ0jM2hHvxFMt4k5C+jkbrVNc9uGb80S3Ntua4x3ouagxQww
	IbLzwfu1vC91PFHF/HvrtUi2mrHAnxSK/uyMMOL9oE9PLUSCbXmoa7FiR3WDQsjAWuQ=
X-Gm-Gg: AZFdTZf8tdoisVHGdTlcSGaSvTTuUkXWpddFIVgvm8ORB/sQi6stMoEEGmb1jjhLDQY
	WP1BwESxjuT6s4T/pg2PNENw+9YMhNj3gxyl1u8E5IlMfBUXURCHSHtQXYyCYFvKpMaOcP3/IWJ
	xCvwY6uuqz8jrTSpre1d6iqbJTq8OvJak9J9R3b+rVUHBMXTsIAmTzfCWttZ8p7rD8mlEB+Gnvq
	mkHNK2Iyy7fpRDTQ4shtktmJSXLjPeiJfHXHUvG60bs4t3e2QUcF5W0Au6DdX1gHLOjPY5BcLGp
	aW2/BEhtr9Z4M4sJcIg0IoOJzZmSpmKZOFSlWY9JDiVRslOcyi5+Bb4tBLPubsEKWlnWio+D/gH
	WVOU2lnQFcGaoLmLQChl7Oz2Db86hyth7e9QKrZlQ/YYansPYxSXXvtopO/cfpZAllDbh/W9sBT
	DYNv74ISk2PlM1C0q0hpSwc6jHsW3qo1OI7YlW4rkhCBa9DFGRWHWxVwaZvvpFxE5TpwrGcZ9G+
	qskXEEQyqA3TqgyGq/joJadVGoEFeOAYfJrUMt2vmttrhTAt7uAZu3Qg9ssAtrWfDFnuAHvms+z
	xZHZlhEhSZf+tcQR+SLx7LpLcjGQN2o5rb8xG6XyMuYBT7zeORxkQ2hZ9i2KO7kcesRZD4pygkl
	NthXw4qBE70llsbp8KOA1KGflsIfxMd58ZPbhhEEwEmlyuA6Dk4IWtAGCh0ylLYL4N7K9ytffzN
	v80cDnJmUZXDNlhwjNVhk4UckkyeLFCCw401YarWUVof6piYC55aZ5jQ8UcvLNTdkoDtHzcrA0b
	HpG+PpiD8S7
X-Received: by 2002:a05:6000:2681:b0:4ef:dbab:1696 with SMTP id ffacd0b85a97d-4effe8c38c1mr10359356f8f.18.1798033758296;
        Wed, 23 Dec 2026 05:49:18 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a05::c01])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef7e07b22fsm30351628f8f.44.2026.12.23.05.49.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 05:49:17 -0800 (PST)
Date: Wed, 23 Dec 2026 13:49:08 +0000
From: Chris Down <chris@chrisdown.name>
To: Barry Song <baohua@kernel.org>
Cc: Shakeel Butt <shakeel.butt@linux.dev>,
	Andrew Morton <akpm@linux-foundation.org>,
	"David Hildenbrand (Arm)" <david@kernel.org>,
	Kairui Song <kasong@tencent.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	"Liam R. Howlett (Google)" <liam@infradead.org>,
	"Vlastimil Babka (SUSE)" <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
	Qi Zheng <qi.zheng@linux.dev>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Michal Hocko <mhocko@kernel.org>, linux-mm@kvack.org,
	linux-kernel@vger.kernel.org, David Stevens <stevensd@google.com>,
	Ridong Chen <ridong.chen@linux.dev>,
	Thomas Andersson <thomas.andersson@gmail.com>,
	Yuanchu Xie <yuanchu@google.com>, kernel-team@meta.com
Subject: Re: [PATCH 1/2] mm/mglru: actually full walk on memcg_full_walk
Message-ID: <ayvRVLTTPVdunAjR@chrisdown.name>
References: <cover.1797540904.git.chris@chrisdown.name>
 <aecb4711f69942b318211b87becbd12accf42f87.1797540904.git.chris@chrisdown.name>
 <CAGsJ_4y_5wLjg9EXB4_K69R_r_Xz+HjvGQQ+LgiZ5ijNiErzRg@mail.gmail.com>
 <ayk65K650irphmo8@chrisdown.name>
 <CAGsJ_4xJ8T5p2Yj2HULYv2pdpB2zyUZzaBQ6t4kdjdWTUcnsyw@mail.gmail.com>
 <ayrHA6xJEcxwqcbu@linux.dev>
 <CAGsJ_4z60W1+MTZE7PeA3Nnh9=3v38fP51etnb6EWJmXbGE-9w@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAGsJ_4z60W1+MTZE7PeA3Nnh9=3v38fP51etnb6EWJmXbGE-9w@mail.gmail.com>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 0B71640007
X-Rspam-User:
X-Stat-Signature: mqygrrdcfurykszuc1jha5sthqc98m3e
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1798033759-265353
X-HE-Meta: U2FsdGVkX1+1ByMJygGIQhAgpmeKw84t0LRz9hQgYDuiMt6OH6ieRM14458XJlLpNMQw+4L0jrVzHwE6QkW3PHLJjXTSAq1AR+474EddjXY3SR72G0+jCK8F88CxI//roxdAmiVWaa/TmurXknIpKU/cKydqTpUvhaOr/OBuXtm4jYPCqMBJvGYGT1V4+zG8kVN01EvFrTXNze2xdpzySB53+D08g0qc3uavwbz9TugkDfb5udoFhC8HtEwFScFD4UyRxdoMWMhO4lOB3NSHH4qT1AKIQa9/an3y1/Jb0qpdOy+4UElm4mHS69sEdPMxX9EKwjoXQPfRS2Jl92RzGUrpY3z7Xx+XrVQIyuelRTAFoUXaTk82vG81MsRUw9a1MjDww37y3WABGWLsfiNHmrF76UQg2O0BbISLerhy6OcUZOIe29DASR3OAljtqL4dUmWYB7V+3nv8JPr0FVySlvP1h3LXxxkWZMrK1CmoMcgqaqChlDSIe+KX4wA5KVMRKz0ErZTIDYFmMaVIeq2dO9AUIB+8uu77Fun65okb3Z7k3v7gjxQ0n9/05roVjspBuqne1h8LA6SWKU/64hImUwWBho6b7/tO7S+yr9MqsmbKEKCZpQCt+pbrOXWM6dIQdxhoQkQ1ohLuxd6X8qt5CWm9xWVQ7NK2rVx2+v/QuCYE9vySrsQFgcXArD3IB62GsADEP4zXs8etq+sLLu+akr6LBgLEJf8MWmrgBftFn3y3oQ9tnwCpt41eX57QS3eqnq+cPw457kCWEF3Cx7/CT3lVCvIn99h2BSkVe1GOLzGfez9KKOLQpTuzK8V1KkUWZeJl1JEu6R3GTRFVVAz7+vtvZx6cT/4TWMGN7hryuDMvpqaemdAttXTXm9mwFSo4LNSO8r8rYuHbOuwK7kgL53q+G3u8Cg9POemPij0wIJw0M2Dllp/+oGcEUtxHNcMBdxjvV9EF0Q/i+xZLncF
 pPhfNrZu
 ic6ChqhXVMGe+0CK65CatMb7UVPLYGkmaNu9n8kj7S8ovunCOdGf3e5nl22Usrb5pIQI0eDez2+LDYv+l7YvZQ88BJ/swxZgx13wtdVXW8Hb16PPre+GGL5ZAO4vInHdTsZ87ZCn4vhk/105zf82iGIc13C/JV6fX4VEut/EfnP92VrGdPaHmGCeBqdPvYY+w9UXS16AruLNw/4kLN1Sfk0gFe1FIW5GCG9O2e8IcFhWSW8kW3ZY9+fphVn9wOv2fDChASjq4ODq+z689xPHxuHKzYHNAS7AdnQmsdIzD2BO3baz6f4FrAGqY44GNJ4vslrZyR2fgFPd8TUiyHRrosPxDMG6az5Sz/n/+sGdiWG4ZSw2hIh63u08xaTVuUVW7DJ/7rMIMXanYxRsjBq2rM1UQrwOU4uhzEXA7jKuY/AXZFAym92XSWWT1FbQ+l+ewko+dUp1NiV2JJ5ENxne2cBKoNRS/ps/mvHVSiff8gBFTFhEp/lWpCuaaGD8nZQm80fws1eava9CWNVw981uo6W1jxRn1pNTJsAMM9r2twzzEXYg0NGPWUQuTs+kz/x0nYN5LTd32jerhj6EY21uJwYAf2rjMW0XNkFHbbAE067KZMNjgGJ377PdA/aTF7/4/3jleRj2RMi28b2K6+1MyhyK1akjG4cRXH0tB5bstZiXPV+7yAJ90PgWWE/b+wXxelzxH8dXBuwkd1Chkvs9LRyA+n3RCZ8Z++FhNOnFt0bEFWClUKwCEqt/MONcPlXnXq1EaRQKBxOF3cY+oUWiLVt7izw0q6U86qErQbgaMyMQuat6RaEO1lsweTQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Barry,

Barry Song writes:
>My preference here is motivated by a real latency concern. In fact,
>the long reclaim latencies associated with full memcg scans are one
>of the reasons Android-18 is pushing to move away from classic LRU.

I agree with Shakeel's point, and hopefully we can satisfy both (but most
importantly memory.low semantics must be preserved).

Ultimately stopping at the target doesn't change when memory.low gives way.
That still happens only once reclaim has failed (that time without
breaching it).

So to that extent it may be possible to make shrink_all() stop once it has
reclaimed enough in v2, if that would work for you?

>While we certainly need to fix memory.low, I don't think we need to
>rush into adopting a particular solution. I'd rather spend some more
>time exploring an approach that addresses both concerns.

Sure, there's no rush. Stopping early leaves two problems:

1. Each walk starts at the root, so the same memcgs always pay first.
2. Without THP, direct reclaim still averages is about 4x slower than on
   mm-new. Most of that goes on trying every priority twice before
   overriding memory.low.

I'm happy to look at other approaches if you or anyone else has any in
mind. Let's pick this up again after the holidays. Have a great break!

Thanks,

Chris

