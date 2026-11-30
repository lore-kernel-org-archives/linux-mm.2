Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7C7C5606A327
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 22:33:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FHd7AseD
Received: by kanga.kvack.org (Postfix)
	id 2AFE46B05B4; Mon, 30 Nov 2026 17:33:49 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2883B6B05B7; Mon, 30 Nov 2026 17:33:49 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 17A4A6B05B8; Mon, 30 Nov 2026 17:33:49 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id DF01F6B05B4
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 17:33:48 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id D201B1C22CB
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 22:33:47 +0000 (UTC)
X-FDA: 85493238894.01.7669C13
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	by imf31.hostedemail.com (Postfix) with ESMTP id 142D420006
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 22:33:45 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=FHd7AseD;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf31.hostedemail.com: domain of rientjes@google.com designates 209.85.214.181 as permitted sender) smtp.mailfrom=rientjes@google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796078026;
	b=1Jk1FpWbZHGih+pjDRIsbIGKEnpFQTYsHFoXs43Cvrq17eaKftU+6GsxwIoKeURxDT1wQf
	KUCdUkOqxDsCJcX2Tklah/cvwqglavinrTneObcX/2cLu0pwUyKAIquqblYbdtsVArAGaZ
	F1Slzzxd9vIDzbzYu+IPtMPmrrBH8Fg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796078026;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=4If3ma6DG6s9MkWlTlW4MQOyyK2dWfZehSCIZuiRBJk=;
	b=SElZnTP0VmevyfUDPabMNnTBqf6Cdwi48wPe7PINPZqH4+Y1GRHtksO5q9XqVCeRDiX9me
	2sk7BfvvLM9Ir+ZmYGiBX1ChlhC2KsG5GC/y7t9TG24U8T9PN6GN7ELI3nJiatkVnI7Iu2
	6++s+dGkyW0/ggnT5fKYMRwt/dmytl8=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=FHd7AseD;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf31.hostedemail.com: domain of rientjes@google.com designates 209.85.214.181 as permitted sender) smtp.mailfrom=rientjes@google.com
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f0e8bbc7a4so275175ad.1
        for <linux-mm@kvack.org>; Mon, 30 Nov 2026 14:33:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796078025; x=1796682825; darn=kvack.org;
        h=content-type:mime-version:references:message-id:in-reply-to:subject
         :cc:to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4If3ma6DG6s9MkWlTlW4MQOyyK2dWfZehSCIZuiRBJk=;
        b=FHd7AseDUIRbG0qhgub+HkChH1n2qF1KKRXuzO66UtH/i8UfwEHlFSddeMTYFqfDdu
         bu0FCcNl5T+CNbXPe4hy1nx72XKQHop+qO7jW+UL9Aj835MLdDtmZGUpR43RihqYUjdO
         mbpZd9ohxLZ6WVLHQVWTlOADNInDpgUfpc06DuofsvYuyAxkeR2A/bjit2HVdg33Pebs
         4FhoQnAiiE2aWJkywb1Vm9CfupxndBMD9fTk9hrzP1FxUc5C0y9H6v3ruwAEE3LOVsOh
         zIQ96GXwX6lsCxP+DuUQBzQ5KuGr2mVL4Aubx8b8fNQMBh7nWiCnjsUGaelJNvSOmulh
         7/MA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796078025; x=1796682825;
        h=content-type:mime-version:references:message-id:in-reply-to:subject
         :cc:to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4If3ma6DG6s9MkWlTlW4MQOyyK2dWfZehSCIZuiRBJk=;
        b=otyv3gyMVbc6Cd+fhid5CeAh6MGK960MFBbOcYahnQlBQEx3+DKwPPqpXzsfSjxraS
         MNajTpS8ynRDQN7ZLMlZkHtR/sX8YA87nIQQbI8yWsMxAkfk12OmEd0Tmj1RkXCEU6Ub
         hQmBy0BIs/V6A7G4E1DM4BkrlAW8XEqcA7mXywiGwzz9G2fEMuhgmPJsxLkbGz7Su+3N
         4QkgG38T7R324V8y1kab/3VC2D0ToqaLIdYQyL6k3nvxJ0eqJelJUqYEgLrHtyTPZWCl
         YhXLhNKX63MhXOaqdD7lTCa93+rmkLOEO7K0UN0D9tssaJGezOaOMh9oJzxpUC2YAFhQ
         h9gw==
X-Forwarded-Encrypted: i=1; AL+hErGwn314HJIxFizHmlat/YNNIsOOOUJ6tGJtJ87DGkDDo8YD/qFREPZ91b50FrwGCxDdENsCKTpfww==@kvack.org
X-Gm-Message-State: APuU4Z9LopZXrtjBZqCAgNpGcW9KgedMaUojey2teFDGuS1IZ4t+d+9F
	ziLxlFc+jgHEFeW5IhRMfONowotXGc5rMTEVx2dXVeXXl6C1/dYPH2QyGP0vYnAvNA==
X-Gm-Gg: AZFdTZes+3gTe2l69zZx4UzbBcA9MR7ViSAoex3KySbKW2Z0cq2Bm2Rmw5PBAVqwi7B
	p4ydj7ZRTfabpjgboZ1CkVgAggq7GHoGrY+uoN2PRouMFwaa+hJmsiPsz18XGXETSaeXn5ioULB
	dKPX/Y9PkPp1P36d9R9ADZ9kiywWeDG4SgYCED0w6LtPPXFKy6vBi6poHAI0S4D9XI7dsdqXf7g
	i3u9Ks2A0Ai8RaX7O83rs9Ll9VIb/JUYfTgRqqoxV0t0zIj13n20LxGR2aPbJvH2CMuwdEu7b0v
	JIQSkVTO8HoSQauRj1+V3ZWksVRgc6PMMskLs9zyIArmkQQ+/0wdW/rWzMauI5//pAglj0I/o7C
	VyrPE9dzXmLslp0X9EEtP+CZlPtInpGajPvMZxjJFoM4lvr2uLmtKy1cHx9UwFyz/CUeVnIyBTT
	nX16GvTnx0UjyNKH4DGXRdQ9Dvo1Fc5P+/EYxk2hnw1FRvMraN2RriG6X+AOPI4rpsoef6p1wom
	TRvc5pyc1fHUNqCrfDWjCAuRgnXY49D8pk8ANtXc4htZdQrz8K4Qzl8mDdhhDS3K7aXYedqNkmF
	GfnEq8suMlCnmjNoFhEBd4fERQq0QmXeqi4dgKpwX8dmj+8tIUJZEFV6YzXoQ5oUiq1B/jErkJx
	jewGJS5jJCag6yr7r6tIBBtR7sQCsHBMoPtmiMTJqYlg7ycTNr51W95o0PxqzzB+9HsAZMN101H
	XM50NbJadGyJWkyH8+IQuUB0/R2Vy67UVvEsK8Yer9sz31QeuYvnJyga/PXdPoDVna
X-Received: by 2002:a17:903:1905:b0:2e2:dfb8:8184 with SMTP id d9443c01a7336-2f0665a6717mr31007135ad.11.1796078024149;
        Mon, 30 Nov 2026 14:33:44 -0800 (PST)
Received: from [2a00:79e0:2eb4:9:c2f7:c5b4:c05:2e42] ([2a00:79e0:2eb4:9:c2f7:c5b4:c05:2e42])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b44b6fe711sm24902995a91.1.2026.11.30.14.33.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 14:33:43 -0800 (PST)
Date: Mon, 30 Nov 2026 14:33:42 -0800 (PST)
From: David Rientjes <rientjes@google.com>
To: Andrew Morton <akpm@linux-foundation.org>, 
    "David Hildenbrand (Arm)" <david@kernel.org>, 
    Vlastimil Babka <vbabka@kernel.org>
cc: Christoph Lameter <cl@gentwo.org>, 
    Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
    Sarthak Sharma <sarthak.sharma@arm.com>, 
    Johannes Weiner <hannes@cmpxchg.org>, 
    Suren Baghdasaryan <surenb@google.com>, 
    Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
    Harry Yoo <harry@kernel.org>, Hao Li <hao.li@linux.dev>, 
    Roman Gushchin <roman.gushchin@linux.dev>, linux-mm@kvack.org, 
    linux-kernel@vger.kernel.org
Subject: Re: [patch resend 0/2] mm: kunit: complete the 2009 mm test suite
 trifecta
In-Reply-To: <1a4f2c62-5e7d-e8db-792c-94da59486b35@google.com>
Message-ID: <5f42d36f-f691-4186-7fcb-2241941a5bf6@google.com>
References: <1a4f2c62-5e7d-e8db-792c-94da59486b35@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-Stat-Signature: br4r9urmrpoa196n4ckmyybtb9gjih9y
X-Rspamd-Queue-Id: 142D420006
X-Rspam-User:
X-Rspamd-Server: rspam05
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796078025-98872
X-HE-Meta: U2FsdGVkX1+cQvHa6ecrytrIkLHJ9jrh5HcQVK34MlFtkwYG0G2UmtO2EiDScugD2lLy1j2NE6HTwzKevp/9hiq8xoSdi2OzglQinrIZ8yTkM0kaf8Inp/Xz9lUDYfaRHJawBEnPL0whIJ42AftQBjSbk86wLtR1BTKn2d4uYl6g8klMRoYs6ZT3UxFt+llo4AL15XGn//lY97/nfBU3PEAtwNd4MK2x+i8bJunmW38YRwk7F1pqfT3DVbS8lneXRTQHgqiShEfTpKxovRobBOvIx/DJ0Oy5OeiGUDJLJFwX9zBGucNXgaybz6q2K4c4u/G/qKfc2yT4uYB9yGTs8STkG4bU3esQ+mEmlrMsqWIcAXCiS6YkE5TxQGSBhZHpBQ9Nc3QgAIk0FHDYKIb7MW8WX6Z5nSuS8k8w5vWnixHD1dWHnFbJc7v2+71ppx6wajKXBUL5Oi1/+vkN0lIgt5X3mNZFfP4RrKsK0aPI62jaD5EdxPSnnk67v9Nsi2Y67GzQ56WqGyq1NfqVCKGdUqUeqf+4sqVg65XrlUXH+cMIMXQXK8j5LqfkcyqooPiKnrhsj0Blm9z6edCWKJFwJ68YeHynOI2cLFjO2Ipd1VXy8wSpKEKEkWzLelJiAkAxW8GARCVcCZ8KzRWJ4BFqWjukEiuRAPTqfvDlBt6zk2tlBu7r7XZNIDHy8/7xzBqvXoyg+peDU+u8e4i9u0jmAb2CuXqj2gan6OQU5MtZth0XGR5KHTtO/qtJhuZKUPhZTsZvn5GIgMOQw1O8sLP5iPXIuWZaN39Az7tTZXhSgd3Lus08cOGfkB8j3IU/11qTIz0i6ViFqp0SbfizgIecLGptshA96F3oYi0OHjJvw6X6N6fc1cFYr/si6JCesENf8xkBqJelwOlSzc8jLUtTi1SAl6HEYN+gSHmt5FY9VkN/7lvHsKcKWomEqfzqb09Rdk6omC31Leb4dX+6meS
 2oEieCaK
 y2zs/o1phdQDAbka6hMfV/fDvojvsWXF8XP5uyPnOyjg54mekSfCDtyG59ayFSholBlsDMizkson4bGtY/jPCxjeWi9ADlR2tNIgqyN0F88G9pSbyzz+HbmlTY6jDrRFxi2oKO2fW4uJSyS8eWu3/u5iTnR31MHDHI0jiRMhE6ZkEU8gYxsw4W1izLZ9Lkfyu7cV666sVJi570pxEM6P+LZxo446V8JdjNWreEsvv1XCPORWblCa3QGTzadfwy38AmB/vb3a8ZjmV3D/PpcQbkoAsOMklvGj7QQb0BG75oXzbfVTqpxTPsty/ygIvwNqb3i9G/g7NNJ9EnUI/ABJRUTkAdj/7/H3qVz1fD3jmH0pnjXDXY0ufN36VwzUDYFIuytK3dYXB9RTn+Phmr66hIBMPd0fQnIqZDf3rmGUr98pkprkdOuW6Qu+E/tf4ocG20Cvaf/DOZZa8f36AiRgwbckH77lIS/Smx8z+oKfuZhUwutXxeyF5RlFbRgq/t0wQs1DB43TWcvCdLt3Mjw/5dZT6FgiVF6yK0rMDbPs5TI4KPryvXV+8srSo1R+KEVgXttlq5noMy1jI6M4NnSzRR5+ZJ/8Oh6lIR7/D
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, 28 Nov 2026, David Rientjes wrote:

> Follow-up to "mm: vmstat_kunit: add synthetic benchmark for mm stats"
> staged in mm-unstable.
> 
> These are two additional tests from 2009 that we've been carrying
> internally since then.  They were converted to use KUnit just like the
> vmstat variant.

Sorry, this resend series is obsoleted in favor of the v2, please see 
https://lore.kernel.org/lkml/20261129212551.1812084-1-rientjes@google.com/

Sorry for the noise.

> ---
> Resending with email threading.
> 
>  MAINTAINERS                 |    2 
>  mm/Kconfig                  |   26 ++++++
>  mm/Makefile                 |    2 
>  mm/tests/page_alloc_kunit.c |  490 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
>  mm/tests/slab_kunit.c       |  614 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
>  5 files changed, 1134 insertions(+)
> 

