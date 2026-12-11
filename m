Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8CBCD606A31A
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 06:02:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osandov-com.20260707.gappssmtp.com header.i=@osandov-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=bJZdS6HX
Received: by kanga.kvack.org (Postfix)
	id 907476B05C4; Fri, 11 Dec 2026 01:02:58 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8B7436B05C5; Fri, 11 Dec 2026 01:02:58 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7CD8E6B05C6; Fri, 11 Dec 2026 01:02:58 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 525D76B05C4
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 01:02:58 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 47964C093B
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 06:02:56 +0000 (UTC)
X-FDA: 85530658752.21.C4649B5
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	by imf05.hostedemail.com (Postfix) with ESMTP id 5BB8D100007
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 06:02:54 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=osandov-com.20260707.gappssmtp.com header.s=20260707 header.b=bJZdS6HX;
	dmarc=none;
	spf=none (imf05.hostedemail.com: domain of osandov@osandov.com has no SPF policy when checking 209.85.214.170) smtp.mailfrom=osandov@osandov.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796968974;
	b=XJDMo17URSxfv1t/5drox7SMSLmxwX/TRw77jV1u5oWzzQoelR2D9WackZ/qalffE2i+4R
	ztJCt2Ik/zTdA2IiiwksZ4RBlid9DjIP4RqV4j81LPe7mu0zhxmUlULE9tFTsfAwY/A1Gk
	6ToYyRs9/QYPJCD4om0qtVg0G3C8dok=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796968974;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=sGcCbmSS8k1aZ/eRDZ70wQJ2tudweivXa/7Rt4DjjeU=;
	b=dVGekITrHSk3jznwH6FkkOtydaW6C+DU1TABrMqPLIcLiXPhr7BPi8QawKBOMVe/GZQXaW
	CQwTRTEO/hQz2d5A/MHg8p57Lmagv5hRjEKmzesG1ykVRll8/7dCb9vQXVWPmq64mts0lJ
	NtFTvGCQOYCPI+gBtNxIm61DrCkp0Nc=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=osandov-com.20260707.gappssmtp.com header.s=20260707 header.b=bJZdS6HX;
	dmarc=none;
	spf=none (imf05.hostedemail.com: domain of osandov@osandov.com has no SPF policy when checking 209.85.214.170) smtp.mailfrom=osandov@osandov.com
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f02ec4e3c1so952075ad.0
        for <linux-mm@kvack.org>; Thu, 10 Dec 2026 22:02:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=osandov-com.20260707.gappssmtp.com; s=20260707; t=1796968973; x=1797573773; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sGcCbmSS8k1aZ/eRDZ70wQJ2tudweivXa/7Rt4DjjeU=;
        b=bJZdS6HXFPvsymYyr7ASuenF78voaD5xyYVNV1YkGYtTQ2iA5ioQp066EebVAsjFor
         XMqtWKe0GNsH1r0v6jMzp28PXLVeLY4/121f9NopA1Dmv6Zif8jCB6c+/s0/Iii+pY/T
         IeqPcX66niCd835J1KiF7CAo7+I4ioCifs31Tjpx+TSBY9RNdKRN6mXdwMHJJzqsDj/W
         U42595b4b4wTzWnWDC9C1ylbveYxqQsytKX9R3fjxtUW7vaXMS/8EinInNeJmDcrlqEi
         iB+LIzDNK7AQMZMIOx59nRNhRtEj7MJL45HwBS2U1sCd6OcKIKkbIzYMlIDO+j2qqKs5
         52FA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796968973; x=1797573773;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sGcCbmSS8k1aZ/eRDZ70wQJ2tudweivXa/7Rt4DjjeU=;
        b=Fg3KXo7HsjF9mJvBy3T5H9I2aVaxWC+KThZr0HEECnTL4tOnz9Oqaehaa4/px59ddl
         ebQOaFWVnicyq678gjc4EtWWYKCBIzlhR9t064XAtNBM1E1rnHiUIABxwNAGYWimDl7J
         n+ojLqb8URj1GoUFqB+hRT/1+IqP4GFgWuxxUniKYdrTCW3I/CP8JKeM2SGhqIrujnF+
         Nh+BpUzpbizXFt8OPnjMlKQBESj0HZBz1jVkv3p1Eyqc4L+QytOXrgN66nhYfgR8XcEd
         3NFuj9CBOTuGJ7SEZe0DlQ0cFiRSX4qbLE/fC/F0UCbWpV8T3wE7wZBSQ6pEufj4FsYF
         iOxw==
X-Forwarded-Encrypted: i=1; AL+hErGetfABjvijicdZQ6cLdGebLu1mo13yFAHoc2tqy+iQ2b676rfZKVUtn1fqdNoXm5iiQyjpjijcyg==@kvack.org
X-Gm-Message-State: AB4q+uFSQEYiQez6DhOPZCkAPTV2h7xYdhwk4a5c500MAhsQNv3dD+Q7
	mo9EjJDxdyLpO5thyb87hmvSN5bRnlqCuncVBmB8gdlnbpeNWhP9m4YTeC/F57uCn0U=
X-Gm-Gg: AZFdTZcoSmbm8Qu5HWRSzu+2BHgDM4JVSPFr6JJ3chmk0wMfDVANZxdXFJ12kimeYaq
	AHsfwxn7ipAnrMd1b7Is/VrVNV9GYqfqbrGPCK8354wzov74jWjxyVfLrH+56NomBMbNJx98A6j
	/yuuzysZmNzfGe5j6fZmntqd/yX7BU/fdHnv4yEyJLOyagLNqi8yOmp3cnk4toYhwKKap+9UnE7
	i13eZCSegzoGxP/17qnOH4OdKDq0rZ0y0d6CHukPIXQumT4JEwUUx4riTrIR3AK67DBi7Ft2eYD
	BvkqxZjnl7WDOJieuNhY6TqS/VaNUj2/aoWre76chRhsbWJN7xyAeFkKO3XrvucpmJDcPRpky7m
	dQM+iL3otfOQ/VUVCh6NA7wkVcedWgni38zwJ45OJAYECvdCpq2t4lqcTxe4SJIl7hDSA1MZIOB
	de1/y7NYYG7lDF/IOlnCWlJdx0XBMNTQt57Ob8sBT6aK5gTuYPIvqIhRWd+shzVvABYEsbLoU1g
	+6UtcIYwPaC4WJB/huqhZafkJgoPN/ZrQbkk5BrLuFPLgEgcK3HS7+1ayzTByWU5OB4ezNyKuPN
	U8m094ssYK2G2Ut07Y1PaCzXbi2bdxwSCyMKwrUy7yri66rHzvSwsrKijU1Zjs3KLZMa+t/wMOc
	6UBYgMrbTt8Bl3FPJvBwLQbhMhmQj24HwsohM5mO3K1OleK/F7aCt4+6iJj/lMQ==
X-Received: by 2002:a17:90b:1c02:b0:3b3:cb03:8740 with SMTP id 98e67ed59e1d1-3b8ba9b66b2mr2177250a91.5.1796968973126;
        Thu, 10 Dec 2026 22:02:53 -0800 (PST)
Received: from os-N5J97HY9XQ.tail2dda0.ts.net (c-67-185-21-237.hsd1.wa.comcast.net. [67.185.21.237])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf08f04asm1659513a91.12.2026.12.10.22.02.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 22:02:52 -0800 (PST)
Date: Thu, 10 Dec 2026 22:02:51 -0800
From: Omar Sandoval <osandov@osandov.com>
To: Aveline Noir <jm5905938@gmail.com>
Cc: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>,
	Ackerley Tng <ackerleytng@google.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	Zhao Li <enderaoelyther@gmail.com>,
	Joshua Hahn <joshua.hahnjy@gmail.com>,
	Karl Mehltretter <kmehltretter@gmail.com>,
	"Liam R. Howlett" <liam@infradead.org>,
	linux-debuggers@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-mm@kvack.org, Michal Hocko <mhocko@suse.com>,
	Muchun Song <muchun.song@linux.dev>,
	Oscar Salvador <osalvador@suse.de>, Mike Rapoport <rppt@kernel.org>,
	sashiko-bot@kernel.org, sashiko-reviews@lists.linux.dev,
	Usama Arif <usama.arif@linux.dev>, ye.liu@linux.dev,
	Jinmeng Zhou <zhoujinmeng@bytedance.com>
Subject: Re: [PATCH v3] tools/mm: add a drgn script to show HugeTLB
 reservations
Message-ID: <axuSC88jPO60EwR1@os-N5J97HY9XQ.tail2dda0.ts.net>
References: <20261210-hugetlb-resv-drgn-v3-1-01d0c5d08766@gmail.com>
 <0b6577eb-f9cd-4494-8168-07252ad24c21@kernel.org>
 <179687823067.2.17019287329055344427.b4-reply@b4>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179687823067.2.17019287329055344427.b4-reply@b4>
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Stat-Signature: ghfbs4duki6yidhsfqeo59chty8fkr11
X-Rspamd-Queue-Id: 5BB8D100007
X-HE-Tag: 1796968974-804012
X-HE-Meta: U2FsdGVkX1+bBfIpTKqzsbN4/7+upTSSZcQQtGYS80CPtCHi+4QdYF+lZJwDyW6nF8Wrl75DWw1C6SRmxrgfD9vd404Go4Owe5PVj8/2gjqJ3moj7ZXqZMsyu3W+zHQPz4Z+8KWStyvaE/MQKz1yt30EaEPHcPwH2QFh5gi5/T6+ThPijCVQ0hJ1bzyMhW9QdCMG7MxG64Sm6LZkXoBQzad3kWTm0DnPpVGBcInDRzhB/+0R437DmUpsUSwzVw/TxATOwVrbp0LeBJyP0QoqeeVs1RYiSHvEot2tzw1DDvd20bVRyssvmuJJl9PZnTG6r9QpsF8AlORBEwzWbVY9ACqa4+C+kqZLvLnP9e2OAsvLD/GBSPduya+UFg2amq9Q6/JcqW3XhD705zBoI8otoHqXeaEisuJIl+eKF78UC3QwnUEWDtoX3mzMFex+68qf8bsdWGzk4ZR9bqboTpaprrPrsIQriEfK0p07JRkRpCEDz8GuAl2JxeKn4sXqG1Z14nDjHBa1tghQE/HnSNyfiLgKCs3bs5zvgIVky3VhNl9yNbv3J48OLFn1E0Ei/5TJ873OiYgWUDmcbRdv+cYSiQZEGZ/pRHV2TkbuWJOIV79+O/Acxng7XTirZru7OKjmJWYOGkTQeHud6EuOwQ4KbthT5TXYAi5kFzppKMrPlE/eV8ET8/OiJh8sCjjiWulra3/Qz6p5Pv+KJdqvynGFFCE+EYW693qgqJ3oJ164JO3UbXxd5ANWBBm0Kk3fluMw1zs0aD/Z1mMO+Dw14J2+6gmTRgR2I0aO0Ie15ZOOWHp4rYTEffNJ1ynh5s8k8mugi3ZlFqz1VyuwJ4a7Yx5m0IM1R68lg3FaMfmaVhn9cmV62TFXOcLR/T+FFpdHYvfEfc6VgK+Rfkz8+etoBSC1uHZ+V6XjB8hB+2QlD3ROzNHgv+Hk3pd8r8NXlMNObSk6SU64uN4lYHH+SNoH2Pl
 yjymFUd7
 dovnZxZN81QjYcqbNovlW7B3iomRieI05QqgzjWfSUz3p3fsyAmVRcJZvGeB/IVTgGt73vYMX23mw9XT0V7kJlsTZwGyFGzSBEjmNxrdrf5Mg3HXh3WWOeNAIFh8Uk+ppAH1XkN43Bc4F7rqPEpCsX9YIyQDrlp7oTxBSFkdStE/KPueRFlUElJWxpBOPHzVQyH0cK7GWY0AE/TanvF3qV32UCWRYqE/9fIH44Fn/2TMUbd9T3i3Wb1IPoPjAsmEC3gjOu1CDZjBhHO7BTmoBgbSVD4LIQnHTQrx5n9SdwvabB2yQdZf1Kt1Pznpmz4/8JPWugMy8tozYE/bHJsE+h4bUHEfn/bhtvAxaovGK/nU8UE0tEG5CiWCKQ+LzuM+69GrJDQAB140YIzkR/UX0LmFRJ+d7JYvnF/D3UjLWVuYeWhNDj3XLNeIl1MYefLhL+Q/MpyByw+Ev2daFv8F2ShEemxG02SCPcDa1PBOQHYSAToowlsJtdDzWEAjeKY9v/QYN1xzW8HAbZYPeFX8VeZ+V/EoMAP/mNSmxdeZvLZl/qDYcggYdb+SglVcLM1WlMw/LB9bSa4y/3HMM/qAozmznxg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 03:50:30PM +1100, Aveline Noir wrote:
> Hi Vlastimil,
> 
> On Wed, 09 Dec 2026 20:10:28 +0100 Vlastimil Babka (SUSE) wrote:
> 
> > The "below its minimum" part was a kernel bug, not a normal state, right?
> 
> Right.
> 
> > Will it be still useful in practice now that the bug has been fixed?
> 
> I think so. Even when the count is right, it might be still handy to be
> able to tell which file or private mapping is holding the reservation.
> 
> > Which I'd say makes it a better fit for drng contrib directory, as we
> > discussed on v1?
> 
> That's the part I'm still unsure about... If only a handful of HugeTLB
> developers would use it, IMHO maybe it won't be a good fit for drgn too.

The bar for drgn's contrib directory is "it is relevant to drgn" and "it
has a short comment describing what it is, plus the mandatory
copyright/license stuff". So the considerations about how widely
applicable a script is aren't necessary there.

Thanks,
Omar

