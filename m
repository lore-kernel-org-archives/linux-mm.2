Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C986B606A31D
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 02:09:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rVLiwZpW
Received: by kanga.kvack.org (Postfix)
	id 7AD316B00EF; Tue, 15 Dec 2026 21:09:08 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 750366B05B1; Tue, 15 Dec 2026 21:09:08 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 625316B05B2; Tue, 15 Dec 2026 21:09:08 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 395266B00EF
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 21:09:08 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id BCB61140870
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 02:09:07 +0000 (UTC)
X-FDA: 85548213534.19.954DF13
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	by imf19.hostedemail.com (Postfix) with ESMTP id BE6D21A0007
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 02:09:05 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=rVLiwZpW;
	spf=pass (imf19.hostedemail.com: domain of nogunix@gmail.com designates 209.85.216.53 as permitted sender) smtp.mailfrom=nogunix@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797386945;
	b=gkCJMaesAXfFG2MTjoE43J3wWK/Hi1Q1oe0IIFkjtkC7F4KjUqJE9AJqLJLKYjZOWC60U3
	jNTdg81UM3ksbu2pZJBPG4+EvggaS8Kk3dD6d1xODVhBfRCQDb70LmioHDMVb9iuYnHggH
	5UP+OsiFLXc42StuoybtWB7JSdZzhXQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797386945;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=HKb7aW5/33gXogEdUbXurMck+y9OP1mdVGe/LESh6t8=;
	b=5/qQppQsPJ79YGWwKg22FV0F6uxsMAhU1A1x+MbGjDtCH1tVkPS5/aiiQCFVd/hoA2SofB
	yp55k2NLqXKFOYFKTVDMMhpsCuN+boFnBluItN+8NClSJr6ETz8Lu6yemrpXUf1jUJhHJh
	fQfNo7x7mWDcJoDKtWmOuV6x/0XpnHY=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=rVLiwZpW;
	spf=pass (imf19.hostedemail.com: domain of nogunix@gmail.com designates 209.85.216.53 as permitted sender) smtp.mailfrom=nogunix@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b8f071259fso202946a91.0
        for <linux-mm@kvack.org>; Tue, 15 Dec 2026 18:09:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797386944; x=1797991744; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HKb7aW5/33gXogEdUbXurMck+y9OP1mdVGe/LESh6t8=;
        b=rVLiwZpW5877U9G0vIq+WFg1GDsT+jBNQ65Ih2gLGjM6iT7DVFBkxYj+Dw1T49UfOQ
         VyjAuSCLvfG/16zUXZEinptxl6rce43bew6G5pzbp/h9XFrMNAIFBRYyyZZblGhf0x/G
         o0FGVCYj35MPbWDThHFJ4BfktmY5C2wprCua9MAcnlcUzBDtdR24TNqj3MvZLf1jDIu1
         ByMYav3ZFaDAtzNWo1KE0Bs8GkgzqoZFlWICo0waROwoA27btwraI2zdlGZ/b8NFLjf+
         O/WmDaXRiehXYvnjTtOJYI1FUIWPq1JCgISn0bydyhk3paCdS1XVm1hrzFvXIhVBt5kW
         d9yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797386944; x=1797991744;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HKb7aW5/33gXogEdUbXurMck+y9OP1mdVGe/LESh6t8=;
        b=EcQkJaLsV0Cs1U2VGpeAKyWRj9EY1g8PtXu7QQg/czHH955zzreac9EmHDoadGHKD4
         q3rPK3CVWWtbXlUpAjZuc8O2N54WxNpNLmkNQ8RjkcV5fK+jF6Bc7bLAcOG4k5W/MRya
         YKinEHEThA8eqlksy/5eF+DmAhCdx+AT9+tMNZRYSKV2NYLw0x6ZFTPW4SGW11/wABuv
         LzNaF/9ck6OWWxNEDp/+i/yQoByKvv2fTjEfk5JPDyvzbcKyfmRA7r+SmX3InH/knMlI
         j8qRjETIDC29iotsknA90JTjMm9Sp+UYp+EjyVtwczDPbn3damDQTpHbuHm0M6MnssTC
         C7xw==
X-Forwarded-Encrypted: i=1; AL+hErHfGzDWT5FAUoOeqjG6BNUzS4S1Xk8nBsiyoWBfdAnE4AvNQG8vRCetZMHCQRmvVDai5sVTZ3xefg==@kvack.org
X-Gm-Message-State: AB4q+uFb9G1xNhoqwwBD3DE6GnSOftbBrMpRaSNxePEIhNvcdaMg86MF
	amrV4J8nBFK5c8yJ769M7wxwJNQIwS6RfR32EO1byLMndnkbO/ZuYXe+
X-Gm-Gg: AZFdTZeHcs62yy1usUXG2FdBE7tdDv/g8/V92OuSkzgObJUQqLL1hKrqlzB6lmIppBq
	tyD2VePMTtwsplJhsn13eX+8vEVRRsstWlrJj9PUsVJ3UT6ejOzPctLSXhONZ3B8oO90MjDqhos
	q8xL1/nn21AF4nkE5g0CFtQ3ZBHwB2MSbdF5d+QjDDOscKw0x8dxCAbL7YEkNUAennc8U5AEWyQ
	ySbfAssJCBzI5Wcu2zSi1xd0HZpsuaiv/jCVKF6RAWQYtJNmxM40SD52hrdE7kaGd4ALTKw0UeM
	IOEXXkSm9E0yQYz/eMhfcpEx7paikBDQ6tuKmtzLuJaKrKCY1OGK347scJNHbwF5Rw7VKjDyz8V
	hBBCA3+OZCA58TdB2tR60CUlzZTJGq3M80CrlGkLuOzKViMqL1obTNnjMd6MF0z3MRI7QU68ZEc
	EFr8VoAuFAdxyLhZF+/SQdlLULMAbw8ab23SeuT2wkRSSMyHX/rJxgZkfeQ6rxQXqpRnzDo1iy/
	RCozF+/lO8nvHBrxv99VSMr/K2RjHNklCH0ZQWbubhX3XTbFXlKb7x3llvTSprhZXBcS2uPW7yd
	GBhHWSr/suMWyTeYVx4cvz40yh+sz3QqxN/S4RjmDGYcoFba
X-Received: by 2002:a17:90b:2e46:b0:3b0:9a3e:bf8b with SMTP id 98e67ed59e1d1-3b9462e903dmr1812604a91.6.1797386944578;
        Tue, 15 Dec 2026 18:09:04 -0800 (PST)
Received: from elitemini ([2400:4050:d860:9700:75bf:9e2e:8ac9:3001])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3daf8c3e9sm726347a12.24.2026.12.15.18.09.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 18:09:04 -0800 (PST)
Date: Wed, 16 Dec 2026 11:08:58 +0900
From: Masaharu Noguchi <nogunix@gmail.com>
To: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Yosry Ahmed <yosry@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Nhat Pham <nphamcs@gmail.com>, Chengming Zhou <chengming.zhou@linux.dev>, 
	Andrew Morton <akpm@linux-foundation.org>, Jianyue Wu <wujianyue000@gmail.com>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, syzbot+8c0d16449ca24f4c9d82@syzkaller.appspotmail.com, 
	Kairui Song <ryncsn@gmail.com>
Subject: Re: [PATCH v3] mm/zswap: make zswap_pools xarray lock IRQ-safe
Message-ID: <ayHx5u4qhw0LuxxQ@elitemini>
References: <20261213-zswap-pools-xa-irq-v3-1-ae34b0074e4f@gmail.com>
 <CAO9r8zPop5S72P5oz1dtBB91bHadxcnY8Un2Dfq02pqkEg1GHQ@mail.gmail.com>
 <ayHUhENJadzUReA3@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ayHUhENJadzUReA3@linux.dev>
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: BE6D21A0007
X-Stat-Signature: 59wuguhwe188yxwajy8ukke9s9qqi8pn
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1797386945-227540
X-HE-Meta: U2FsdGVkX1+UbF1WDKwvH+nbJmy/zSnVJpHzxYna+t0EmhRMAfSKlaHbOlQicwpGfV2A4x9eQCWGDHv99ZzR2rQQR2n57xd5s91hrluprbZnsnT44TlvHi/3Vz3iuJpcX1YSH0qp+LNu15OA3TJIOjB3vOv8vz5uobgO253/M0nJzcaqgeHKtW0ffROH0VpopjSlwcGVwJdTmtS0ZIsLBXxl5s0+BLfhTZWSqapfFtBsZOJ4gDq3mFoCY//Ps81LU2En5liXIXSlTLCxIlvPkZQsHOmO7q/zVdRqXhel8EabuFMWUq8n9Xb+q8P7gtxYYy+VSoh/y9xffsGjQgyEY+v/hZC0DdcNyFKv1bZZPgnQbR26mQvEHaC99inZUq1UR5mXiEH9ScQolZopbJ/MdekMQ+nQwBm6JgMsQOt+p/0M8Z13Tsi0LsoMUHb19sOnG+LnZXuuWekftFepfrpuHeiRjcRqFF+0ZLbXWpe5XOpvOZ67M/W0sQ3NNE9/mT25IE9Sjwz9pX5/mWpBxFEICJ02H8E08gU8cjMPqiTkljNLVtbybjPAjEJYHJdlpaORDlMDAUh4vnTqE4WFbEFZwOTdAqFho3xoOdNS08BaiAkP7OivJfpxeZIy7t6T/ZNlT7ox6P/ez8qoSGGsag9kfakbA/h9JK7UDds9heUdPCGFxu/nUBC9l8Niro08ksMJWW2GkYbwrJlGg/CuPKV0T3t3dDzEYuwNZDLAthGOc8dkYLeiKyi4SznjOm+OpxSZut3FDPqJtqPYvrsTZXL9aDQejdi4yync2NQ3mEdt8ZsdfEXU7xSRxCLmGHNp6EKxOXFv5QQ/aO2GuBzGL16rDVQwsQR9dAOFI5jAP3l7bhBpvcS7XsetG+mP7+bSVNVdBsM+3HFv68IFZWzV8Ux/pa30OtfcsjQ0CpEKoZ+0IrB5rT87jBr8bLTea/7gW5BEbj7ZRhNG8Rj+md6rz9Q
 Vu9A+rkb
 5OqF6wVjkqCCQt0Cbb5MC+gik/7Q8KaeD7vAfq6QjeJJGzndwx9U4W4UMAKZdqR+wu6ReOYpOWFUNh1NzTz/oymYDzvvaj4r/COEAKjXXq9M5eoc9jvHcnCXGx5nt2WQHXL2SXLtQR2yPzhzHeLU+HtDYDXdCmfLS8crbaXEsX5XGbXmnIaA6i5H0PISf1Q6csXKzwSNm+fb5dFVSdp+gzOycqbDEgAgsxtLqlcLeNUrpKi1L0s0z4LmaejVxyYDjd6l+xG0vTSWiBHEFECXNCOHXtXZrn3Eg694hVu5zEcwQmPY3UbftT7w1hKpjH4D6QT/4f86ggSePg9Vm1E03Nw6wxD467CiuaRbAEkVskSKQigfE2Q+I/P49weYozXE/wPWjHbfDyEhuxMiKRGUbGLVXhI58StnOP4R/17xo37stLdqiBaqWvdvWjs1HNIYyyqcF/YVGttqvvMZdLxHz0CMfZmV62mubVFyoQKeWk/NMc4n4D6Rcz9SMs8S1tkd57UQ4c81GMlM6QiU5+i2/kU34JDzz227qDfP5shF9fODSF57D1KHK1PQXdoqZsyegoC9dQNBdDZPjfFGgmH4u+qi6klLfaqUFbsxOHEZc/9wjLTk8imPFrRUvhgwukuQlgsT7j+4tMSKPYYye9nKcYGi6DIJx7fXzh2vJSyYGhQhZaNHBNTRuT3LrYzsQrFPnfD2OeGjpIerVPfSXziTI73Z7w14xWwRp1BcstfSqqK/6qE9P1arOYEXSiic9yDFIvU/ewA2hWFYlCXZaf5pXv+q6GGa+vrrblpNnfcb2JB92VzuAAWz+dtEbxbNy8AJWxzy1VDvHYcrviSb0AuQhZYHu+WVWGjAXGZISCwwRrYhyRxqO7Xc1qStJKw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 04:44:52PM -0800, Shakeel Butt wrote:
> I think you are asking if __memcg1_swapout() is the reason we have to disable
> IRQs and yes that is the reason. However we can fix it with the following:

I tested this in QEMU+KVM with lockdep (racing memory.reclaim vs
MADV_DONTNEED with a temporary udelay(500) in __remove_mapping() to
widen the window): baseline hits the exact syzbot WARNING via
__zswap_pool_empty(), and with this patch it passes cleanly.
Also checked the other swap_cluster_get_and_lock_irq() callers
(mm/migrate.c and mm/shmem.c) and neither reaches zswap_invalidate().

