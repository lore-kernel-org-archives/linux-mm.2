Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D9F64606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 22:45:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=ZySA1/W5
Received: by kanga.kvack.org (Postfix)
	id E9FE56B05B0; Wed,  9 Dec 2026 17:45:46 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E509F6B05B3; Wed,  9 Dec 2026 17:45:46 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D66E36B05B4; Wed,  9 Dec 2026 17:45:46 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id B60366B05B0
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 17:45:46 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 55DC1A05F0
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 22:45:46 +0000 (UTC)
X-FDA: 85525928292.10.27AD0C6
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
	by imf21.hostedemail.com (Postfix) with ESMTP id 429141C0010
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 22:45:44 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b="ZySA1/W5";
	spf=pass (imf21.hostedemail.com: domain of gourry@gourry.net designates 209.85.160.176 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796856344;
	b=LE+Zs8SAug9x8viXM3UbnIG9zLzO+rDYdKRY/zcnbBRadBlGFJiDBYdwD3Nc3JzLEjqgoD
	117HVwt/CVlVOniF0ET6wK92FnuCk4rRp+Cx9hMAqBKJKCHoDzpBq8RwXSec5WgqUjqUuz
	K8KQrhLmtYbe61k1bdxwQJPip1UPqPw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796856344;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ounY2iWxU8c8rD6R25UMkMnyDq8uEFyZLU4k6oZpOUg=;
	b=phBfBIN/9swRRzXEStkoizNINzPfZJbWkkbyEvFarmw18KLL0umhD2kjX05uIrw71t6ZLj
	AJuKLRoJty+EmGb/a4GhXDh4XS0+WumB8JCg70/cMSaPSEmvk+V6OSxLAvRjki2S5A4Sv5
	Hlzof2ZBXRe5su1A22PaJX81iEzehRI=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b="ZySA1/W5";
	spf=pass (imf21.hostedemail.com: domain of gourry@gourry.net designates 209.85.160.176 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-5361e313e63so13727661cf.3
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 14:45:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796856343; x=1797461143; darn=kvack.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ounY2iWxU8c8rD6R25UMkMnyDq8uEFyZLU4k6oZpOUg=;
        b=ZySA1/W5F6AtnOiRaw6ZwdaNhcQxDV/emlyVyXyUolq2o8ZLlPU7tt5dx0vkYHrCD9
         aaASIzWaJiRBD0SCNBGCeTZfIZcKJa7PITyBcB54QG/zbYmzR8+YCo5bm72/53gjt1BF
         kJSK8W5Xxjqc9abtFqHVZ71EfEA9OaJjTYO2VZhGx4ZZ1Mp3ahPJzDR7683OsRPCZgFK
         RANJneRbKMTFSMAN26PpGO1PSzHblJJjoG6E+T4QG+yirfPpCcFrKyKHB4kwN6K26HFS
         p7IEzXPQGvgEIW9jsih8BrKYulrJlYrZg/951rIzgfEoIGmY2Gm1uMp0oDkQYKvWxHq5
         GkPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796856343; x=1797461143;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ounY2iWxU8c8rD6R25UMkMnyDq8uEFyZLU4k6oZpOUg=;
        b=wqfhCtVcqcn/spRJSQRAQ83msntQ7UWRWykcM1LJmzgRfbnSsnHEbRNNUhf0wyuUnF
         kKC6XYV5ySb1OEtxBilGG10342IJ186UKy2++lFU+/3iQr/X3D7dEZahhBuiAcoUuYYa
         4aMdB2QaM9MCtzVq5Zrlp3tiIQwCUEemtLck2h435ZyI5O2+E56XW7zQOEfhCEsnYySV
         5UWbGTiHny+KamxT+M6qT79T8PwF35CL7qaZLcFW+L0giz8oZXnkk5sP2YiftkEam57o
         gshbSiYj+ykWeKy09FwA3Pf4OD4nIACw/3/sjc+GA3lCthsfbaf+5fuhknHXNYmjQ7Rs
         vTSg==
X-Forwarded-Encrypted: i=1; AL+hErGQGjrMgNKxtMtTHQ06vuGxOT3bLLp6Rj9i1zuaeND5Kkd6tATuJksq2R2bjkUtTpoDBxXh5CsZ6Q==@kvack.org
X-Gm-Message-State: APuU4Z/Qk0DvapYmesngeyhg7GUjRaaHjvbpbG5mBZyLXnGTzOLMCAKA
	NV4NLUY53SADnsvxf2donNB+Ic4AqRT16SQo57c/gyfujJLYZamu3g3henDNoyjV95k=
X-Gm-Gg: AZFdTZd2Vs47k7lGTVFDh8s8ton/DSDUoj9z0ex+cycYve2k5YDvmVX9S8CXkohSJBu
	eqJwFBFCMEmMhRul5C1I3Ukcxzyno+82SQjBC3S37aUKgc6VTWEa6wVRWeivfQyx5yR4ipsVEv7
	QKvbuG2NjC7cLZm6U2pGxMVNPZ6gx7XlN9SpzCzsKJpO2pUwh0dNLQkwjOxWWxnRbLLL93ONthJ
	dVxb60LTHnldz8ujVqJzLEQpwxrGo2q8Cb4isW7EjYIctV6ANqh0L1g7nLC5oll2G2wf6Gsy2d6
	ACqu3vuRT6jJmQnVNdaxZmMWx5CnqiUAyu7/gmpeuuLHrMArToIcpDiK2wvFdDu48qHOVRI5CoJ
	7CzLUFc+4qXYT7np8BgIECqv9sitonWUntKofdmRdhuzgQfCaXMHSPL8lWYBfTMyyBNEzR6+HPc
	ubl5oyn5S2oupAeHs23ksBp1d6iZbkNGm1j+FwJKDLm/nB1jhbz/mc4j+waVvdQYSrOiCHt3xKR
	R+d9XMJb1oib++16282Q800hZVTGBSjfq5DKd/M3is4X5q5Cw/5TJXEu/ALDalQ/J/XizeU3gz2
	IOxTjOw5moUyXT42ElGyx/wwmeapLzRY8dKKoYu6ZyyXICFSr1eVKgcsAo3ACC7XyncxdC9fsa9
	XqAyQTq4=
X-Received: by 2002:a05:622a:2296:b0:536:5004:6347 with SMTP id d75a77b69052e-55e7da43065mr62012671cf.25.1796856343196;
        Wed, 09 Dec 2026 14:45:43 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923c318bc62sm28111496d6.40.2026.12.09.14.45.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:45:42 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 2/4] mm/compaction: call set_page_refcounted() after
 preparing the new page
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>, 
 Michal Hocko <mhocko@suse.com>, Andrew Morton <akpm@linux-foundation.org>, 
 Jan Kara <jack@suse.cz>, Kiryl Shutsemau <kas@kernel.org>, 
 John Hubbard <jhubbard@nvidia.com>, Johannes Weiner <hannes@cmpxchg.org>, 
 Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Oscar Salvador <osalvador@suse.de>, linux-mm@kvack.org, 
 linux-cxl@vger.kernel.org, Chris Mason <mason@kernel.org>, 
 stable@vger.kernel.org
In-Reply-To: <20261209-set_page_refcounted-v1-2-9608eebc4f7d@kernel.org>
References: <20261209-set_page_refcounted-v1-0-9608eebc4f7d@kernel.org>
 <20261209-set_page_refcounted-v1-2-9608eebc4f7d@kernel.org>
Date: Wed, 09 Dec 2026 17:45:41 -0500
Message-Id: <179685634185.3270528.1208161136593763430.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Rspam-User:
X-Rspamd-Queue-Id: 429141C0010
X-Rspamd-Server: rspam03
X-Stat-Signature: 6zfsddmeuj95txirgzopdnspj7mtzmyk
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796856344-775831
X-HE-Meta: U2FsdGVkX1+H59ovnKK/VOvCankcSpty2V2NNf/MmhhXkSiwU5FJx8J0iomia2isdgl7OF5CC5lroPIMcptaL5G+hNmvQ6pP3jJxjHf8aexlRJYG/rfojtZAYCdNbUBi/F96zAVPjEtRcfUFYaBp0U9znk/1ZlY4W+i+3SDYPQwxp+CkHBaPTJw6JG9OCBNBzWpJbBBfOx37vn/3gh/PUhg290vPN4OLetco8JiY9KQRonQZDgerFMjoZfdfxwht9DHgzGUihZWtFoxqyMTS99fzIlV6NhwL7HZUIz6KFx6B6kVKU/CEoufOpyjvYCANuvJBJspfmT3wzrPv0RusNAxHRsVW8gUwGVxJSuWQqT1SB0cLQ3C/Z60ozlGdYFCmb5UyukJxo2sQ4+1Z1SByi7usthTqJthyO4W+zU9zm3lslb6kn0D211krM4gTXzYXHrX5iZr5OLkO5VjM4PBFddKduy39qkMjcEOswSqQo+2BZ/McwDmbMClxIevpoII6q6j+bIkMk4xJN9v6lBeIwtobfBzTbKigUbtIF8lPzzCgS+g0WJzlWbJ6ZgpMNAbPlDMeU8KJMtNum/rRD6vUioWKqj8NETrQdT9rTuVmHFBb1LEQgSbpQhiA3joKApA9bYcbsyT4COf1RGDz9KHt58VbwmXfLOp3JKmpfTp14vksZwREb9Ikcj1yj4TJ3sI3Ya06NuI87VrjSgjQyykZORTXG7JyjXBxDU9L4lBzrppWgsUwndhUJfoKHhv4F4n3CLgrZiabHsU+eIoWmZo7ACTfG0E960tSjNBwHUxuffVY5bxPseZLL61yJjPf9h9ERCyDKxR+EsCYzr4eRhy5JcZlExpn4GcFyimY4g+n0TAtuexRlz4Rmn1kLPe43uC1Dk0Kdbh7F4mx3e++T4RwM45n87zAB9H3yrX9wLWBv0atzL91StT8lwg7BnxMrOqcStG49U5Vm5ffSMP7u/W
 oapAnFSd
 W4RYSxkfZdc2InbiiQ6xbuDSw7ivXBKq/eRtpkHAN/ZaxYxL9eGEVAPJGxxL1n7l13Vr0Q+iz7NKNNHoVzmzvcJH5dvTrs7KKaFcBRTjGPFVW5vOSeEjuG8ZWmBAGuRL2h1m/HuIulZ+2qd9ZGQh/zgtSEGrO24RRoEIU8EXLgiwFuZ0kIToRObSR/e1U6uswsL/B36x2iz9K5bnPcNk7rFVLra4hCKFmR8ENLAdxasaLWQl/hrz0fCr1aIuUR1baZdrQElRoZGM8vA/L0aMgwbztN6eXqm3bRiJuOKjNU9OdrurvKg1Ktf2qOuF/+ZGuWYZobsbtruRJSh3jZMqyI+AWQE1wPIDbCnYWRSx92ZlZMwjfVcjPnc9UOf3pArgsBlYzzLvmMBSeBtZkpQEoHaJ4TCjEDz5ynxHNrNzGoftajx9GCPgFvX2QaAfE0zFKzLn3fuM8KO1wMTW8i8hXb16so7mjdy2tpVnPupKLn35JgZyR0mZl2PrXy1CJlT5ju0tMDtlIHffUAo7OTxCmxziiCNW6iJZ4fXEUMiQSTPWDqabB9Y+eKSvE5G75kLsyXH8y
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-09 21:20 +0100, David Hildenbrand (Arm) wrote:
> From: Chris Mason <mason@kernel.org>
> 
> Speculative references, such as GUP-fast through a stale PTE, must not
> succeed on a page that is not fully prepared yet. For this reason,
> we changed the buddy to set the refcount to 1 (unfreeze) after
> prep_compound_page().
> 
> compaction_alloc_noprof() still sets the refcount before
> prep_compound_page(). Consequently, GUP-fast can pin a large folio while
> compaction is still preparing it, which can corrupt the _pincount and
> leak folio references.
> 
> Let's fix it by similarly unfreezing the folio through
> set_page_refcounted() after prep_compound_page().
> 
> This has low urgency, as the race window is tiny. Still CC stable, as it
> is rather unpleasant if hit.
> 
> Fixes: 733aea0b3a7b ("mm/compaction: add support for >0 order folio memory compaction.")
> Cc: stable@vger.kernel.org # v6.14+
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ david: simplify description ]
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Reproduced with a bunch of concurrent allocation, free, and compaction
with probe that explicitly does a bunch of speculative references.

LGTM

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
~Gregory


