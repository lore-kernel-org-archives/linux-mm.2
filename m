Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0774A606A681
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 22:30:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=elndy3Au
Received: by kanga.kvack.org (Postfix)
	id 340D96B05B9; Tue,  8 Dec 2026 17:30:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2E90F6B05BA; Tue,  8 Dec 2026 17:30:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2253A6B05BB; Tue,  8 Dec 2026 17:30:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id EE6F06B05BA
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 17:30:38 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 70317A0238
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 22:30:38 +0000 (UTC)
X-FDA: 85522261356.18.1A25FC9
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	by imf01.hostedemail.com (Postfix) with ESMTP id 652634000D
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 22:30:36 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=elndy3Au;
	spf=pass (imf01.hostedemail.com: domain of ptosi@google.com designates 209.85.218.52 as permitted sender) smtp.mailfrom=ptosi@google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796769036;
	b=6vkAWimiYw+5cYOvj+N8mZOzg1Y1U2gtiJyDj8gbitmAyXm99i+zyIxf6Cq1hE1utKpNqV
	cKDP3kAd2GL0WS/IFnGlt+WZfaHpTmRPQ0nUzL0VJv/h4xJPbFNgdjz/pzMUKRZrQP6kEw
	ZXeUj0IYMOYwE2QLSeCiC8HIVBF9Akg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796769036;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=jt4fASqtBbStg7mK94RHPJpDUBMi8JfI8/80nzziNe8=;
	b=vfnZPzJD+c/syFYcga5r2R+1wS95PRNwNc9vS8tpPQPjMHxjMpikRIrlnwyw9iLQjPebFn
	vCqH30+QBlUk9DfB2EvPLy/8DC0SyPldMx2OFgmFEehsjiEq57LA9CtKsx20tNxM1ig2Z+
	aMWDoo8djvxuQad0P7VCkwE4uYt2ry8=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=elndy3Au;
	spf=pass (imf01.hostedemail.com: domain of ptosi@google.com designates 209.85.218.52 as permitted sender) smtp.mailfrom=ptosi@google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c516a574bffso21780866b.3
        for <linux-mm@kvack.org>; Tue, 08 Dec 2026 14:30:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796769035; x=1797373835; darn=kvack.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jt4fASqtBbStg7mK94RHPJpDUBMi8JfI8/80nzziNe8=;
        b=elndy3Au58O7/dx/h51O9LcjRpmViKbqwSmeAs890TrUpCdhIvyccYgU9O+s10nC+f
         9D4RiRSIZbP0kOkN7ZMWmNI8uh/sz6Qy8bgrEK3snMCfr7sWIVOavF81Tlv7vMlfCh6x
         MmjPEQwzmYAwdINS/N/b0ET2mb7jjCr8E3kwUqJaZNY0K/FHEh19HaRMZcud94PAxb8C
         9UpyzNeZIN1VVcI6jDxE6/06XDFrsflWlblOfRC8SCqlBowe6M6M/+wAERTHnrYjLyYI
         Lon0A7543D2T4CxrMqnBDba2JCZNXsdXtlPs/TYqDTFSZ+g9Y/DKQlLQIhiWip68aRQ4
         4tZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796769035; x=1797373835;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=jt4fASqtBbStg7mK94RHPJpDUBMi8JfI8/80nzziNe8=;
        b=LkEET/qERi8iX8yS+3ujI8mHIvZ6yaQhLOukegIU33mvc/ydu5LEMOCeSZcARdR39t
         s4PUZA9ot4amyPxQoityZRURVSaCHnYjAna7q+xHZ6Ifg9H+MBGYFTIappo9rGt13urY
         JgV6EhZsfGrk8ZMUZvgTEwP+H3LOuah8154LtgT9jorKVdRKAqI+SK6z5hhMFpYmBsAC
         93HUF9FJM/NsfBu06bQvF0qGUIVvX7ScR0b1gEVxElrel38ex0kf/JUWY0pyusDZVBj+
         z9Mo43r1AAi0KAIQ3dxK63pmezJjjjNZv/UKnCCA8fLXFmgZFNXP5DawWcBPNzML6liG
         aupw==
X-Forwarded-Encrypted: i=1; AL+hErF/UNYJUEJdQHWOTXR5ZHO/04D6bdDiGsHWP9n8WU66Ds1hcIIe/BA1tnBYfYi8NCrh1/PgHG3eqA==@kvack.org
X-Gm-Message-State: APuU4Z/7uhn5hrnlyqx74rvyG3SBaQ0WioSZxsaMlpIuboVFEG+kIUu8
	gbSUfvK0xymlYvAlezWlFex7mPXSgQA6MSh0Ay1MId19+ivRNqk6Jul9s3za5U5obw==
X-Gm-Gg: AZFdTZdBAQQewCyo5IEN82IibiqsH7A7WU9ANNzisC/APoR8dpYLffEHe7eq0ypUIJA
	1QfWGJ9m4GhKk4JNZZRVogidPoBzu/6y0tVl5lPKtpTqLDvMqgVh3FwDKhQrk06VW+WrtEMacr/
	dWl+hFPPCIAqNOY4xsZ1NHujiSILVqRwTtD9n+yhSqEiw918xv3IjOlb0UQ8R/gqWaX9vYRvCJd
	0IHM8fqAdaipJfidurYY/NPeoPal7NyItHueBK++TIH9ScyQoQcfoUK44gjPvfEeyXrc2wNadoS
	Cul+LR0T6I85xZQ5vG+UMmtsq23pDrKkX0eA0YvPEgRX+9GyAJOe/fpnrghazm9vU9GwT7t8I5N
	nO/84SW/Z2kt+clj4g+n5dYP5LXYRA5jhqDV1mhy1tJpFewiQRAirTzxaXPCYqToLawHbr3kJh0
	0dkcQaBNh2st6ln6F4LIfKmWef/isfLO8P2Jeb0ET8c4Pvaf5+rJA/kwbdZ1w26LU6peliH8wLy
	dAt/ooBej9wcI19Av6u8BRcQ3zMk5g86t6zoHU/h4cgwJpvnKN/NKDXybchXX3XIAriX1xsXRze
	wA24ERH7/RNGBk+QLPfJvT7x3dtJoEz7wlcUBIRP4/8Va6N6O6U/aax//cEkCs7FljKWdbOERZ1
	SivYQ1P/1
X-Received: by 2002:a17:907:2d2c:b0:c46:6a50:40c2 with SMTP id a640c23a62f3a-c55966c9a29mr64870966b.39.1796769034666;
        Tue, 08 Dec 2026 14:30:34 -0800 (PST)
Received: from google.com (202.70.147.34.bc.googleusercontent.com. [34.147.70.202])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597981690sm19955066b.7.2026.12.08.14.30.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 14:30:34 -0800 (PST)
Date: Tue, 8 Dec 2026 23:30:30 +0100
From: =?utf-8?Q?Pierre-Cl=C3=A9ment?= Tosi <ptosi@google.com>
To: Andrey Konovalov <andreyknvl@gmail.com>
Cc: Andrey Ryabinin <ryabinin.a.a@gmail.com>, 
	Alexander Potapenko <glider@google.com>, Dmitry Vyukov <dvyukov@google.com>, 
	Vincenzo Frascino <vincenzo.frascino@arm.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Suren Baghdasaryan <surenb@google.com>, 
	Michal Hocko <mhocko@suse.com>, Brendan Jackman <brendan.jackman@linux.dev>, 
	Johannes Weiner <hannes@cmpxchg.org>, Zi Yan <ziy@nvidia.com>, 
	Catalin Marinas <catalin.marinas@arm.com>, Ryan Roberts <ryan.roberts@arm.com>, 
	Jeff Xu <jeffxu@chromium.org>, kasan-dev@googlegroups.com, linux-kernel@vger.kernel.org, 
	linux-mm@kvack.org
Subject: Re: [PATCH 3/4] kasan: factor out __kasan_unpoison_vmalloc redzone
Message-ID: <axiEv_B55mcqaZAQ@google.com>
References: <20261201-kasan-poison-pages-v1-0-6b262a1e4c2f@google.com>
 <20261201-kasan-poison-pages-v1-3-6b262a1e4c2f@google.com>
 <CA+fCnZfuFwJbn9ZBNewDLH1UiuF_hyGLAuHi8RT7VbhRS=-1Pg@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CA+fCnZfuFwJbn9ZBNewDLH1UiuF_hyGLAuHi8RT7VbhRS=-1Pg@mail.gmail.com>
X-Stat-Signature: wqxermp3ucto181i6og5bew3fd4kfb7a
X-Rspam-User:
X-Spam-Status: No, score=-10.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FSL_HELO_FAKE,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=no autolearn_force=no
	version=4.0.1
X-Rspamd-Queue-Id: 652634000D
X-Rspamd-Server: rspam01
X-HE-Tag: 1796769036-855693
X-HE-Meta: U2FsdGVkX1++ZEWUBIKAJQ3c6scysNrA89lddI+RaGEX33kLz4M2CSGgrLx0QwwmepYUFwPdNxjv7z+BaRS0OMBl16gDfljR/ety7OwKE9xEqaSqBOeInwa9UQpvn/w0FAfy3vHxGS3wRDV3DL6IjxTy0hQlKA+/XdMO0r6vy2L/6V2ZBlUm2XZIoLn1rNnKtRyTSBtxiHHitsI86uzVMnOtyQRX5N+mmnVMzP0Pumhc0MAbgKG0ljWNMNVGvPown6w+TIF1yx6/qRwU93TT7ZqGFDKf9GjvHmc+0jj/NDs8ccEXDt8Z7MXro/JVJPVI/yg9qx3sT7hGi7i60qrzjTYNHhho5QqNXARnY0dm9ch6KYPEXjhDHFiXyZL/OtDQHrsFI3uMif3NnCQBD0JTK1zLml+A4/iGk7MC/XFvDJha/a4+0DKvDF2MqS1zi+kmmxh+M6KocOjvNkfIKuli2SKZX0q2cL2jaKRYQihrKJPGDPtB64wa8QEITgztbBcLSDC5DBMxa/Ff0Tbl2TV88x+33xnGBeUkQUkoe1Cwhx9LRKTBk25Fqufidz3CbwQvB81e/JL3NW/XGPR95j6JLK0SnXW6xRfHQMXWAF+M7RKVB9b5R20yVIWVHpZ4Kjj21Xhx9alZ6qi66b+5YSITAtJx1LEK5bbOH/weOAnoAchutFSKU3kPRnwZvdp6Jljs3fBsvbEeVEFcROu6tQdeq/X12C15iXZ+a5bjJkYQgd6sJG8Z+k5OFUEK3aW7H4oXrna7yB0zZV2td9gawuwgNnsUqbHHf40JPA6dfsY9d1WNWClUFKhcIlyPyy0mcAZPh/r2p1XInauDqavSv5gdwelAGKyd/HrxOsotzr+llYfpOnQwo3cmheJIa6fXkc5nggK2X+zc/5QjgeC01UI7K2wVaf9YuuRXSctzUVj+nY3/wHL+DFXQvACTgTlnPBXG9/o+67ckQTPEKM+UJfN
 5VyExSV4
 /C5H8tLnyAodDVixoJlWUXvirtPo27tKkj9iYX/u1y/ZWQuZfRkza0p4Op5llSpvB5z43cvsLw/nWFnjorb1KIi0pC9flBHcuCabcXWHHr6t81xaJ1PRmZoQB3VlrtpAKGUyCHqQieb9GJwNWSI6fSaYH6HkWbQfp+5O7Bv3oS3hUwBd1pqKeqAw4QJlnTae/gu+WjzUmJi9tHkJKEk76hQ44RcK4C7rhCWuh00oWfGqqFG68NB94pXjL5WPFsPoolN2j960p7+YLStztjTVlABg8cBuI1Rvkcw2Vn2TXNk8Flj6lKa9NTIFXttKroKwQKxLTch2zmxXRMbiz2X2atcUblMxZ+58wVvGI8u/zw2yzLn7ue+hiuabkbjK3R+5UFspr/wrorAoRmr8dTzOc9Vq20bl0Sxbmi0EhgWRvAILcU8zfzRlza+dJ+6hWo/WABum3DZbHyoHlZTTwX0fQg44NTER3FwOkyd+JrROXe06F18yvQXEdvqPOwINsCYb2B5aRye4cHEk2nb0tCFNMAijJCnThzUMf14uN40yHsZMD7Opjrz4cDdpMItfS9to70HpOW/UbM99gF7iqN/iH1/ZACPy7QDmITHlIuq0DVBB38FvabdhXz+LhzvPukb2jlbnTR2Kbx2zfb5vaz/5m/UUkcnUk8LEq2aRdXszdtAtpTvsr7hF/I/cEzrB6bi/xw+zZsqtNL42zsp/ScZLJDkU0zrKNdqxutBAaRsWhUONzQpONSmUyreFy3A==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 08, 2026 at 08:50:35PM +0100, Andrey Konovalov wrote:
> On Tue, Dec 1, 2026 at 5:00 PM Pierre-Clément Tosi <ptosi@google.com> wrote:
> >
> > [...]
> >
> > +static void poison_redzone(const void *start, bool init)
> 
> Let's name this function as poison_vmalloc_redzone (or
> poison_page_redzone?) to align the name with the other
> poison_*_redzone() functions we have.

Makes sense, I'll use poison_page_redzone() in v2, since it isn't technically
tied to vmalloc.

-- 
Pierre

