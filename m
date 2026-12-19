Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9D49D606A33C
	for <linux-mm@archiver.kernel.org>; Sat, 19 Dec 2026 23:56:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pentad.ai header.i=@pentad.ai header.a=rsa-sha256 header.s=google header.b=abdmf1u6
Received: by kanga.kvack.org (Postfix)
	id 98E416B05BB; Sat, 19 Dec 2026 18:56:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 93FC76B05BC; Sat, 19 Dec 2026 18:56:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 805EB6B05BD; Sat, 19 Dec 2026 18:56:03 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 588496B05BB
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 18:56:03 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id C50CE40F18
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 23:56:02 +0000 (UTC)
X-FDA: 85562393364.12.863D63E
Received: from mail-oa1-f45.google.com (mail-oa1-f45.google.com [209.85.160.45])
	by imf27.hostedemail.com (Postfix) with ESMTP id B7B5640003
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 23:56:00 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=pentad.ai header.s=google header.b=abdmf1u6;
	dmarc=none;
	spf=none (imf27.hostedemail.com: domain of k@pentad.ai has no SPF policy when checking 209.85.160.45) smtp.mailfrom=k@pentad.ai;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797724561;
	b=Yjv+QJTv8Dnqn5lz53m5v0ozovld7GZ3tqAPJLe7CjsEH0PebC8PNyW03s1LRPFsaeHKA3
	+T988EeVB5mdndyAa1xbCrLQZyW3KH+K52RkKrbMWM/0xeIYqyyydo/CEpXS0udPFSFVwY
	GlZkN8tcHbk+JYS8bU6ExHF5ljV6H9c=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797724561;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=5FaQe6MtGtu6e00j/qCipzecLtK51HnJmXI7+Ab9bgk=;
	b=1rpN/OaSMi6WX7XxgSTogFPRw5+O6pqgdQSqUAwlaMI5hoZ+qiemRR723g+cLdsH7gvGfw
	bjRovutCnAIRkgXiH//PyFmFaKHNOtPhfjCZJh5Cos33JM/i0XnpNBLSWwG4cwm2BcxcYi
	VdFXHkKlgnHjWHwrtxLC1zWwFgFX4Qs=
ARC-Authentication-Results: i=2;
	imf27.hostedemail.com;
	dkim=pass header.d=pentad.ai header.s=google header.b=abdmf1u6;
	dmarc=none;
	spf=none (imf27.hostedemail.com: domain of k@pentad.ai has no SPF policy when checking 209.85.160.45) smtp.mailfrom=k@pentad.ai;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-oa1-f45.google.com with SMTP id 586e51a60fabf-486f013db83so1171309fac.0
        for <linux-mm@kvack.org>; Sat, 19 Dec 2026 15:56:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797724558; cv=none;
        d=google.com; s=arc-20260327;
        b=Zb1VKXw1TdhyYZP/AcOqK0rCXTljtfbQf6LhQtL1xrTxgt9R0PSHb1NkdLZOCtgntO
         TN78X32hgxfLWkiwEq/LoVjbYv4hf7o8jp7rxojPckj7MeeUhz7lvs6nDrJq5lA3NIqx
         BmFLszjqzbY8iEwgqK5kQ4l1+GpW9XFMEyA4NeN+fNNnYK0lHFrao814WnjZ1XJysbuw
         d9TyvCLsx/w/u/TTs7mXLtqK2BXxo8B/7lWRS7yph/2gtiRTnTiy6pK2PAjZ5Y5QYqHG
         /vlUzw9A5uZo+fCfMbpcG2Ax/5LOYCC0ZYsiWFaE3mhQTGg8p43izb00MOocsdH4UDro
         9pxQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=5FaQe6MtGtu6e00j/qCipzecLtK51HnJmXI7+Ab9bgk=;
        fh=48YP7o4K8yunUYQlDJATtQsci9fYSMstxJKrQP3TWto=;
        b=cjiuUM1dLo5cSg8uY+4F4Gy7hQeIbc6WW9uq/eqyJaYyaaduQdV124uRHbE8P1LcZI
         dFHlQmPhyKy9f20Ca+dikyzHZw3vTpXJoPQA3ZnBLkvtqrO6MWcFxuN/Ra7jfyBVqmyL
         2gAbfJlEnJQzkosI9D+MWIgo6T+7GUVA0+0dCXC+jMDhnTKLr2Jt4YCHIlogFNHHH7YV
         zAhlLZ9KVZ1xOTTwBrjKiGqaNNIUjjZA2w4zTCgilkWET3aZzMhexKZCe62gZgSe54Yj
         6Oonb7pQOB4y1jyTX57Rj0qVmjZBw8OpIAtjNBsdGYZvS7WCrdVP0Yg/PjbgNgrWyRf9
         GuBg==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pentad.ai; s=google; t=1797724558; x=1798329358; darn=kvack.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5FaQe6MtGtu6e00j/qCipzecLtK51HnJmXI7+Ab9bgk=;
        b=abdmf1u6wFoUUufVSmEQ0knZnCd/CJtKLFHTfOS6HXhhn/Toa0tEjyhjzaZtGf1xab
         VK1ivilxF4ACNsWHKBf6+Ont1t/VtJyu0hKDGnMDJHnnctURCkq4RqWMldDRcGbaJ+ij
         MjIgJQFL1ngMkPW1gUR6RfZkFTuRUS9H9QDP8E9NSOp2h9T9sYuwd9C8ewiSQU4HnT8b
         RJ6ibDrq4C16r876S5ODV29UDdki12EwdMMRlldFuLtTF9zJKiPeTC5UWpnscuHiaKl0
         0le7H0RUJmmnhd5vOIhcO39BlS0jNdEcSXCHkDIzxt3uXbtXXEevo03Vn4fUQ9LYBRVU
         u+Qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797724558; x=1798329358;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5FaQe6MtGtu6e00j/qCipzecLtK51HnJmXI7+Ab9bgk=;
        b=eX2Hxba+x00ZHDgrtlK+V/cnsJ5oM3XRd/t2YeHdxONWB9IfuaBD+7gN4BY633urkd
         zT8KVhqWDSUhai60h7Q73wfl7qjCM11Zyubpu5Rns40q+HXv5wJJYjjZnmOXqmd2n7zj
         PYYYK4Ri8a7sa11DyULPGU/78eR95xZmL0UVvtR7aW/JIsntyl1/xGCTYwl/PUGt0F5H
         RQOsB0dL20w1VEvs1GFV87s5pILr7BZfESNX3cNXW/JncoxeOP9yF/KCW1N1YakeW21G
         QaBhWTJ72Gp/pnT9Z458zBaWxZx34Ww06w7TRmhD/oD7yhb1kU0txGZHGdcranrwHrW8
         3BBg==
X-Forwarded-Encrypted: i=1; AL+hErEpfOWL1vIVnSAy9pjFoDCkFtGHZgAQlWMtscdrSmINePdu/4svEws121MtD5FmAuWvDQATkJQCgQ==@kvack.org
X-Gm-Message-State: AB4q+uEvHUbOGxPtPf1O9yxO5Xt8z4Kj+a+Kxwpjy4HoBxsHXtnf/yf5
	IPBLB5KL+xyVx4hKJ32UdkTyLfLlB38PHo2zgRMFAOBYgL7PWjQLLYzRMTPVL1dMNv2TefyZe40
	klaY45kNxfy3VhXdKEbA+7hG18in0iSVuG6r9QvG6pt4=
X-Gm-Gg: AZFdTZdBgqF2N+2GEg1istBbxx514kXREXJIEYyoMyzx2fF3HCNVVF6p54Mmchub1P6
	j1LCPLS5u/6/zHXMdgZ02EFMG1vNQxvZXhZp8tDDPiVE4uuY4DYSDeoDneMngKXZKG5fHtaVaTp
	aNWi+4hfHiJbeNW3MAcDHi2UZ/04L3H+1JuGi6mz90Hqc/tGlmcXjF+OMAhQjeP6TKlX965r1Ae
	i3AVhlAx1nedYO4RTCgLEWCz9LZZkZD6KtNFLQV/JRCRPeVb9xzJMwBI1M9S6kXyoWYhnzpN/Qi
	Ob7zYcG1q9TQimgeZvJsjIlqGoqxQuhxj5Y+YvH/q0zCB8ZHrYWkhwWs0BlE7ZYFA/1RHyyx7ie
	tnId//MuPm/WX/nRwXbZgVK4Rn567I30K0sw86vaTxUjijzLp/YO5PbRIjt0=
X-Received: by 2002:a05:6808:13ce:b0:580:3771:bd3e with SMTP id
 5614622812f47-5856877add0mr2144022b6e.4.1797724557569; Sat, 19 Dec 2026
 15:55:57 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261218220842.97513-1-vdubeyko@coreweave.com>
 <ayWy1VwicI2CWpl_@linux.dev> <CANR4QdvKWFm3EfhSGuZb5guXqncqNm7gjUu0qnMs9A5VG-FO2w@mail.gmail.com>
In-Reply-To: <CANR4QdvKWFm3EfhSGuZb5guXqncqNm7gjUu0qnMs9A5VG-FO2w@mail.gmail.com>
From: Kendall Clark <k@pentad.ai>
Date: Sat, 19 Dec 2026 18:55:46 -0500
X-Gm-Features: Aa3M54qPRcRgBRBbM2UjNDvg5ynH6nnjSBZX-RFjHl1lhdIlRPa7a7PAlJrzFoY
Message-ID: <CANR4Qds=kqfT=X1ZDjRSVd=f4PYyquHtB-idomTmRcBc+Oi0Bg@mail.gmail.com>
Subject: Re: [PATCH] mm/page-writeback: flush memcg stats before throttling on them
To: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Viacheslav Dubeyko <vdubeyko@coreweave.com>, cgroups@vger.kernel.org, linux-mm@kvack.org, 
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org, 
	slava@dubeyko.com, sdimitropoulos@coreweave.com, bly@coreweave.com, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Muchun Song <muchun.song@linux.dev>, 
	Andrew Morton <akpm@linux-foundation.org>, "Matthew Wilcox (Oracle)" <willy@infradead.org>, Jan Kara <jack@suse.cz>
Content-Type: text/plain; charset="UTF-8"
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: 9ptio555k5xbjx984zng6f8k7f9yqb3d
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: B7B5640003
X-HE-Tag: 1797724560-667175
X-HE-Meta: U2FsdGVkX1/qB7ADY5YC7y4/Da1x0cb7lspj7ydsyt1QrjUkMaS3yZSDbEoMjOB5ZkzoxsSUCgH/mPyOdXOeE9/rCnm/JjRI9/5Gu26uoBuxwJ4YF5DR9oVuwLuBWOVS/o+m4q5fTD5G1ifqvjNkgqrLXcg++3xbIcNOnsUpdVPNso0LaLPixgkhopxFnRk1eLzbO0iod8GkckM8cUa5fMLZQnhDDeOiurLsrDDN1D92GjsAHzIh9wW6/HeoJA0DJjojNLvD7vZTaP5jWqqiU1Iq0gxgDXNTBR7DmMpGiVlPSDva0+HX/+veo4ugw3nFbsRlH1vix4xKUa6FMK610yuxH5dWVhGKkbqEcN0fvBxl2BzUNUDjCuxqLacvxO905v66Fxt5gv766+rRAxhSNR0jt+IvaGwJ26Z7YqYUHi3EyyZ1jRcpHOa496ycQ6uGwqu+WkxM+pvAfatWzS+clyR1Cg9DIWv9d3Km8H4UC2YtyD3O7jOj39PK4qUYeiU+y60expJoK96O1c+/GAyXpOf74aewQ+H9ZuJ68A6Kh63isTzoTR3GQm9+6T6gIbH3B0u1OUZAJlPLv6hjjX7CwIfLEUgURq2JeEXb/hJYInbIIHW3ZOgAgQuZjS2ffr5qqEQZ1dlP/v37OjIvvdTqlmWva20e64ULz8vj5uZzZ+W3ATPc21Ond1e+1bDdGPs2SQ6Pl40k5zAjGeEiQongVKMytmq4jf76rNNCf/lz4rrsI+EkXcignZ5cKoFtSLw3EVVok+XO/JMDsJ9b8Do058X4rmgnVbfEyMgSjWVWpEthJu4lm7661mL4rCo1l70M8k85I69TQBSxanBMHocFDWTLEjx0sPMrDlV9e9ZHGClNdYVFNylwbx4UsQIPgGes0TGtb+0/r67/dGDJfwMFWrWOF8VZLFzozLq3/+I6r3u8Txkfl+0sSt3Kf548ErmOYlqwt74QRM9bMRGz2SI
 AMh83uTg
 cof8JhQDKDzHPotTZoj+o+AOeYHD1SXNy2pAx8R0hfvL2/ESmF4jNOu9Xv1z1qMrdo2m5DjbnpUJS4rXmzALLEaj3TMWTRrIu0r1phk4iyffi8pq6Pkdn/tVPcdvkqAqbwjKqTKYPVjbRdnIZpMAuwKLmGAMVuMzpsknfUnL186V6IU64XDxyLRtJqUVjqpNT3Y/Z3ZjRWZueFT6AMag6OKcEDzPfTlMhiXLu4yGAiq6CT+UvU8m7mJn9MfmgPxgNAz2O3HmD7eHVKkEwynNbxOgEil53ySMazNESmBPV7Rts0hh8F9W+XacWJzqWGg6yMpqxLHxEA0qHyRkeX54ndZ8Y8zjoHmvIcfnjsLUbUAdp2Zdf+YoelcZYcg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Follow-up on point 3 of my earlier mail (our storage-engine load),
now with tracing.

First, a correction: the host was not busier than in earlier runs
(guest steal 3.4-4.3%, same as before), so that does not explain the
reader p99 result I reported. At 64/256 MiB dirty limits this
workload does not hit zero-rate memcg throttling on any kernel, and
the reader p99 is too noisy there to say anything about the patch.

At 4/16 MiB (the setting of the PostgreSQL "pressure" runs), I added
a trace_printk at the pause: label in balance_dirty_pages() that, for
each task_ratelimit == 0 pause, records whether sdtc is the global or
the memcg domain and the pause's index within the call. Same
instrumentation on stock and on the patch. 8 boots per kernel, 3
loads per boot, boots interleaved:

  zero-rate pauses            stock     patch
  memcg domain               90334      1476
    first pause in call      83648        13
    later pause in call       6686      1463
  global domain              30025     33519

Per boot, memcg domain:
  stock: 10575 26929 9390 2380 9691 6083 10991 14295
  patch:     6   248   80    3  782  324    24     9

Every stock boot has more memcg zero-rate pauses than every patched
boot. The global-domain pauses are about the same on both kernels, as
expected: 16 MiB is simply over the limit there, and the patch does
not touch that path.

So the patch removes the stale memcg throttling in this workload too.
What remains in the memcg domain is mostly later pauses inside a call
that already flushed. I have not checked whether those are stale or
real, but they are about 1.6% of stock's memcg count.

Kendall

