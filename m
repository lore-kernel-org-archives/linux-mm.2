Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E297B606A326
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 11:39:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=readmodwrite-com.20260707.gappssmtp.com header.i=@readmodwrite-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=QwBj6S0x
Received: by kanga.kvack.org (Postfix)
	id 6B9A76B05B2; Wed, 16 Dec 2026 06:39:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 66A1E6B05B3; Wed, 16 Dec 2026 06:39:22 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 559F66B05B5; Wed, 16 Dec 2026 06:39:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id CC7AC6B05B2
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 06:39:21 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id E54641605C4
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 11:39:20 +0000 (UTC)
X-FDA: 85549650480.18.87F339A
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	by imf17.hostedemail.com (Postfix) with ESMTP id 149914000F
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 11:39:18 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=readmodwrite-com.20260707.gappssmtp.com header.s=20260707 header.b=QwBj6S0x;
	spf=none (imf17.hostedemail.com: domain of matt@readmodwrite.com has no SPF policy when checking 209.85.221.54) smtp.mailfrom=matt@readmodwrite.com;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797421159;
	b=kjkjq3Xz0IaZa91yABhguT9pCHHWmuKvXogBdvpnZOJkH1cxVRYfTSEHOzfO0+GTG7bdJY
	HSjfSEonbnMEZSEomC2fzcgkN46eG89uFSZdtcsv1v3qa7/1YxmffIGcZepkuK719o/NF7
	q2zFQpF6vi/P2LpQIfY8RxsdI6E3Xzc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797421159;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=da3raA/JKqDzWHibp2W+z+C9KNo1TOo8z9Ddgt+qaHo=;
	b=tZS0XwvKKEP/Oom7BQ5nCt3WkXfAOM5pNeMV0T87iCFGjasVo475R4I4wHfRPINj7oCSw0
	9KfJDo9s/3guFwuOiY5gGwZfcVjHcUfex6UuhSj7OBi9Eg+L6lgPfAz5l1n3V6W9O31wCP
	cgWu/N4wYX6iLKouEfDKeTaBxQwyX+U=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=readmodwrite-com.20260707.gappssmtp.com header.s=20260707 header.b=QwBj6S0x;
	spf=none (imf17.hostedemail.com: domain of matt@readmodwrite.com has no SPF policy when checking 209.85.221.54) smtp.mailfrom=matt@readmodwrite.com;
	dmarc=none
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4ac08f4a0b2so1324521f8f.3
        for <linux-mm@kvack.org>; Wed, 16 Dec 2026 03:39:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=readmodwrite-com.20260707.gappssmtp.com; s=20260707; t=1797421158; x=1798025958; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=da3raA/JKqDzWHibp2W+z+C9KNo1TOo8z9Ddgt+qaHo=;
        b=QwBj6S0xycAV3UK3CIH0SLKiBDelWZKaTMlfwW254YyAkGlh6/G/v/TE0DOEUUDfoF
         i3LNZpusVOBn5AeuHFM0FKTDQPKKNdj3PEB9k1xzi+9UHS9TxcV1XrdjkuAFylaLs/wH
         a86dxHZ3uM5Mkuic9IJuFK0X2bvdemYVHoAbA1WDv5+AWaODLboaiyiWMRc4ZxdzZLGm
         GsSX4g0G4fpMbsD0p2A8zaeiHDPkQS00KGJAjo6O/FUTZnyfwc9Z8Uin2zehJ1Lc45SF
         1vTXyzQvW5Vsv3HnNcPDpa4RESNS1MZcN/hpDgWhQmFMGa+XxjOWKNHe3EgPO6t3EdMY
         LCuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797421158; x=1798025958;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=da3raA/JKqDzWHibp2W+z+C9KNo1TOo8z9Ddgt+qaHo=;
        b=D+gljiQIdmXoJ8P0Fq1gPT3BwczKM7XqGgv3u8cp7HMznaUHb2r/HGhVy25h1GE029
         HE46PtsYe9wZ9p7nKEBRA4MupeM52KJUdeEDvMJsZS00e/KaHxOxtGMn2mYGj+5gomfT
         m2s1rjwfdulW+kt1d9S+IZ4sr1QT9O4cQsn5cgzJKazXAOUlUZSovolu3CjDCKIwasY6
         ANeWpZzZTFJxqj5KRHuKDNr/ZZwkw9q3a0H7DQK+AmFotf85VKDwgbE8v4eP51kKNQxy
         wLAJia2+2gKvWihUxIZldcxVD39cwLdDEIg2CkixM4n5oCsAsw7ZeI6NakbEyH/PJwQc
         O/qw==
X-Forwarded-Encrypted: i=1; AL+hErH7dwRsy3jIBiOD7zRc02T7KvNGcXwLSiPjPud6xJlHeMr/u/FsIZoGH480U5uKHuSE/+0ri0PEzQ==@kvack.org
X-Gm-Message-State: AB4q+uHwEc9YPAAYJryaZokxrwJcoGwkuzzqjRcU7O1/Rj4jOIotcJxj
	0I+RWLBSflpcIh3GGxXGa3Pm+iwzLGji0shcMcaOoZRsRmnk+BcW2FZLYDX9pxx7QzY=
X-Gm-Gg: AZFdTZfWDHEGgF/tvJOVUXtar7nprrc7fGeK5rYcBxekqw9+3cn9DllfzJ+JXDvTO9n
	vYECV7A4T7bmr6M9KRgHAwUB3Ey0Y8i86KdaqcJDUmrAiqVbS164NbFjHA2k1xm4aMG0wMOiG9a
	9c2xcAzKykQgkuYLN2BRKrAvTpuSb8GZD2JYUoXak4xqUX2yT43az5k3I8DLQvXu4h3E0YgT9gR
	KVAveg9rkVuuutkl/WfnbsZBKdIo29JAhXnRY95UOkaegQqUr6U+uj9cZnQD2omYmfE3HO+8YUj
	bmfM78ApuyTZZeX6IJRQ2EG3iuOjLG+INv+U/2bFL70Nm849mUgaeOUNqrZ9EQw+FrHUAUZguDA
	glPfG0GYtFPxVn7iM/n3gYLos4VB+bPtYpTdh4Z+hurXIO/V4NVaCfddmP36qQscDy7Jje7Fw4L
	IRTdQkJ9CN1GG0R+LXZsDrvPGZbreo/mIRI2Fp9/3lNZ47UdNOb+Yg5orpFjUaTap51uIwCGlLW
	yhg2LF1+fNn/vLomiWQJYVADdn0e41b8slzONpe8lLyASIIkO6pVF+cEX3FpJoemSQe6yoKLsdv
	KfKP6gdqb0KudjQGeszvsOv57ggMzCKrBl6MOvOMRGs8akhXMlKYWumhtA==
X-Received: by 2002:a05:6000:184b:b0:4b7:66fb:b092 with SMTP id ffacd0b85a97d-4ea7fc2cb7dmr3646417f8f.48.1797421157519;
        Wed, 16 Dec 2026 03:39:17 -0800 (PST)
Received: from localhost ([2a09:bac6:37aa:ebe::178:1e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5cad0e11sm5343092f8f.56.2026.12.16.03.39.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 03:39:16 -0800 (PST)
Date: Wed, 16 Dec 2026 11:39:16 +0000
From: Matt Fleming <matt@readmodwrite.com>
To: Alexander Potapenko <glider@google.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Marco Elver <elver@google.com>, Andrey Konovalov <andreyknvl@gmail.com>, 
	Dmitry Vyukov <dvyukov@google.com>, Oscar Salvador <osalvador@suse.de>, 
	Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, Hao Li <hao.li@linux.dev>, 
	Christoph Lameter <cl@gentwo.org>, David Rientjes <rientjes@google.com>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Catalin Marinas <catalin.marinas@arm.com>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, 
	Simona Vetter <simona@ffwll.ch>, Jani Nikula <jani.nikula@intel.com>, 
	Jan Kiszka <jan.kiszka@siemens.com>, Kieran Bingham <kbingham@kernel.org>, 
	Omar Sandoval <osandov@osandov.com>, Caleb Kan <calebkan1106@gmail.com>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, kasan-dev@googlegroups.com, dri-devel@lists.freedesktop.org, 
	kernel-team@cloudflare.com
Subject: Re: [PATCH v5 04/10] kmsan: use stack_depot_fetch_into() for origin
 reports
Message-ID: <ayJ4P0vAxhms1wF8@mfleming-Dell-Pro-Max-14-Premium-MA14250>
References: <20261207133807.3175503-1-matt@readmodwrite.com>
 <20261207133807.3175503-5-matt@readmodwrite.com>
 <CAG_fn=X-3GqCjG0F56BxtjOyZ9iY4ZYc22SN7n5kMksD+WyGSg@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAG_fn=X-3GqCjG0F56BxtjOyZ9iY4ZYc22SN7n5kMksD+WyGSg@mail.gmail.com>
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 149914000F
X-Stat-Signature: rjzo3s1883hf4uir7rsw4ddx7i8w9dz6
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797421158-391900
X-HE-Meta: U2FsdGVkX1+N8sWwjyqsHDU2frNo+CUyN2XXYpfR/Wi8UHPhCvTJF4bVxfTORSqsQrajefM62mg9ugNujK4+6u8RhL5936xCZKCAvqiPqXqtPJjc5ME0noghhxF7shyO4mZ7wkjTP4hetXlxN5QPHtmx1zW+Bvlh2OidQZ3jbpZcuaG0PSOcfgQ/Oszwc9v6oEPSWgkJWiUY03YxSVCaS3/+OkGnET161qF2LgNXFw1e2ClLJGZeAcxN7hkXaPT+fKnt71H7FZTN0E2N8aaEOGvw7IySWxmlRV25joz9/hPiRs2zaWt0AnRJ8l0b5/wNuHhgflololWWVYTk7HlNJINj6mVZj/Y9DvjQimLymXXDlC6P7y66qI4+LFP9EX66k6ZDx4mw3kD9MeMPmQOUseywK6qqcukRdlGazpxQfzLtKIYOcG8zQJZIu0XDTdTRZMbs7AgjYODp/YB3fzkogUrd8+Rd2Y1GR4pGeAgdnv2t+fW0x3leM5Fs0i0JbtBiiHuP+7rfJtfnJx7D0Ub10k1rwNCV3GM5Y/9u861NzK26PXqRveggojSrDovRraL6dJar6kDizTU33/zvKfd11MbA8F13uGypKaKZ8k89EUUX+BusFs13x3swza0j3PL8bV6BMQA4nBLchcX7Yt85nVrCTLGm0JzQ1OVO+7wDNq5svheC3k0RB6etqDJJeJX3Dr4skFKaAi12jsXcyBsEHGE6qLDYDSnYERcVnbFGeyD0R3yEgws3byqQD2Xcq/9OMeVFlhmI6qWeNBWZ8kPZ5R+xJyU0vRoZsGgQIiesThHFQ22MevBzp5HIYFX2iWL1VLb2OLDkSzo37GJwwSTZmMING0oJsfDJYitAq6fWfVssLne+V/LLA7f1dxYbdiTEhs2Q7WJmg3LGeELixsZl3JPK1KiWZM93ozICKZQRFZ+94m+uYokZEwPs7t1ziqdyRgdMoXVYJzixO7YEfgL
 PUvLmMo6
 1lvS9e9+Wz03XTaIePCE0unQ2QgFiyx1kFgykx0okhADIgtWOe6kkjbnqiTeD3vuewx9IV9yBgoCBtovan2d96wgJ9Uiq30OyhY4ys4yhQaPNHV0ZmqUKvM5bX5VPog3bx5//QUdB5fU5uu/koabkKl88+xjsj3hQwlY+iGNzbL0h1MQ6Nuf7dKXyjtHpZ/NHNVgzCQ1J3FkzpDmECqHvyPBRxQvCgbwP3ELUSwY0+xrvos2szSmI6a5yV194IDf4TJvyPNDq9M1wJf+KttWTUCCg+ydqsWbyXP3HS2df+QnLaB7EbDCBCGSG6895ARrRw9iSOtqBzPi8NTwNeYR+9A2mV/2MN5dU3ruOPTg3DrqHgZ15o/vqeaNriEpPoEtiwSz4Ih6EA+59DSfntBD3PMgGv84n3i0HLFGxXQr9XwWcC79MucFPCfEpZbYTMO88+HOAguvzmLBC7QNMWcwM/m7VxKZWb1fL1cjcYji3/Mv3GThvBdfHKpl1VqyqN2LyLsr/iv++fJPkr/xH/UNpoiYLppp9swSuwKa5zcuqBt5gkkuqG7vIdot3FWDx6iynFURm+yMtQY96XDtddgxN2nNAQQVmjthPvmB+Ho9a1ly7H2CB9RwkG3JA3UlSvWuKBTCd+A0qrRnuq4L72Tmj5WZ3iuhPzM0fwyTaLuoxdXq8diHNM4dlqbfxq2Vc7NRc73tZGV5SheZCmExUy4YYwyhGVVy1Cs+vUxASJAiCN+41fmqVpYC+8gVSF+7hrDR+I0Ci43kKkgNnhUWDmURAtwcdofuWXRvibMWQ
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 06:16:19PM +0100, Alexander Potapenko wrote:
> >
> > Update test_stackdepot_roundtrip() to use caller-owned storage while
> > retaining its frame-count and kmsan_check_memory() checks. This verifies
> > that the copy-out API returns initialized entries to instrumented callers.
> >
> > Signed-off-by: Caleb Kan <ckan@cloudflare.com>
> > [mfleming: reworded for compressed frames]
> > Signed-off-by: Matt Fleming <mfleming@cloudflare.com>
> 
> Reviewed-by: Alexander Potapenko <glider@google.com>
> 
> 
> > -void kmsan_print_origin(depot_stack_handle_t origin)
> > +static void kmsan_print_origin_with_buf(depot_stack_handle_t origin,
> > +                                       unsigned long *entries)
> 
> Would it make sense to explicitly pass the number of entries here?

Yep, that's a good idea.

