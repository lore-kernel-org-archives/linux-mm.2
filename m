Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 588A1606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 15:49:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=khjKQ0Do
Received: by kanga.kvack.org (Postfix)
	id CF8316B05B1; Tue,  8 Dec 2026 10:49:55 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CD04A6B05B2; Tue,  8 Dec 2026 10:49:55 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C0D456B05B3; Tue,  8 Dec 2026 10:49:55 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 8587A6B05B1
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 10:49:55 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id C7B7FA0BEF
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 15:49:54 +0000 (UTC)
X-FDA: 85521251508.26.6D19A40
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by imf27.hostedemail.com (Postfix) with ESMTP id 19C6740005
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 15:49:52 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=khjKQ0Do;
	spf=pass (imf27.hostedemail.com: domain of 3HycYawYKCC4UeXSieQYYQVO.MYWVSXeh-WWUfKMU.YbQ@flex--kuniyu.bounces.google.com designates 209.85.216.69 as permitted sender) smtp.mailfrom=3HycYawYKCC4UeXSieQYYQVO.MYWVSXeh-WWUfKMU.YbQ@flex--kuniyu.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796744993;
	b=HRBQdSM/h2Egtth3hy6YeIGvmw9COogiOlsMWlzCZP9mBA4P0KBsay116yWFnMD6sjTYAR
	OUZp9r5xUkvaS+R0Gw+x0Skrj4wIgDOHbFAu0mVT/lQDYrgsorXM7k2Vug5M6/UgI0Zncu
	shApcfC+gnGrIhzxvJpE2fcBuv9c6EM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796744993;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=UsCiwNitViQp3d0vwplxlVvOs29qOwTyvdlLWNOZWZI=;
	b=ZKIwyv0LGlVulw7fgvTyCjGg/XKWphkIXgnD4/xffFReToB+x6WTaACSPtN+I/D0Sm+Qk5
	RsA82sZBHDeOyNzmx6Ypjf6JzMfDtszHZIwhYl215pSL8Ba7UupLJh+ARdrDDZtCxUQiLi
	nB37jKX6qDdxdqZmcha6nGTNQkpnzUY=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=khjKQ0Do;
	spf=pass (imf27.hostedemail.com: domain of 3HycYawYKCC4UeXSieQYYQVO.MYWVSXeh-WWUfKMU.YbQ@flex--kuniyu.bounces.google.com designates 209.85.216.69 as permitted sender) smtp.mailfrom=3HycYawYKCC4UeXSieQYYQVO.MYWVSXeh-WWUfKMU.YbQ@flex--kuniyu.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b60de2726bso5127188a91.3
        for <linux-mm@kvack.org>; Tue, 08 Dec 2026 07:49:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796744992; x=1797349792; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UsCiwNitViQp3d0vwplxlVvOs29qOwTyvdlLWNOZWZI=;
        b=khjKQ0DoFeK3yfKDQs5yR+felVbkko8SfsKgLeOCXTYQuH5eferMcq6RpiFPQpHH5l
         SRmNo4XwN4szLkFcI5HB7RTFWUb9YvmBRJ9lW5x9ItxGmcfb5fwSfxTXnFY4ijVTXy7W
         6No5L9/Be/IE+jTFW9OkX6i4mz9G4Y7tQKxAmFYo9c7TUzaUOXvlX4DLvHYcAzpHfvIz
         QeV9czXiuxj79Jkeons9Os67djPj0BDg7W6qkybes+o4Zb/bBCpy0+oOLn1E/qs/5iLv
         bBcNAaTLV/MxxXfNuTFvXYzvcJzmq5TAEpDktf0dVP/3Hczq/85tTP6mdnTgNhE578mw
         p5ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796744992; x=1797349792;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UsCiwNitViQp3d0vwplxlVvOs29qOwTyvdlLWNOZWZI=;
        b=O8gDzwIi/3YmjwQkF266H/f2EzWbLWIgU6QFyAEwIeM61phqV3DEjTA2KpIOMilZNo
         d4gpf8VecTC7jNvV8TFqawkS3nFYcwWlcG9tCscdRJBuCer2tNzVSLO+yjjJjUt5U2ad
         iEUFA6u0QKlH0WaprDp7CSkCTodqsOZjzcKh6T/fbhJarKgSupdO2z1xpWhudWbdUQlV
         Px9iQms1BzjbhodYXdCvMG01YaAswXqqbMJgPXZTxgQPSd4a3GI4N/9+6WBp1/f0CXuo
         2q3fOK4mQukfUKXc6oluAxpWajeblsavBsaersUeID6BNckLWAvqV77Wz5R+pp3J/h5O
         iSeg==
X-Forwarded-Encrypted: i=1; AL+hErHggy6xA2KAF9Wr8DFT8Wo0vL+JpZ6KKGs62gRMJZKDA3fisBiofnM6F4JxPQ96PjiFxsz3icZX+A==@kvack.org
X-Gm-Message-State: AB4q+uHFpo/eolXP/vBYaTU3GrR6H99XxIjkWyqhjfUHx5vHM0ZWRmb5
	cDKMOoIUytoGpQPHHw/KkgANOP8LorL5tw2/ZCuILpPzIz0Y8V63YkK+xdzvlPRdPonk8kp0NqT
	fQspVZA==
X-Received: from pjoj16.prod.google.com ([2002:a17:90a:9090:b0:3b3:b733:4d9])
 (user=kuniyu job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:570c:b0:3ac:ffb8:183b
 with SMTP id 98e67ed59e1d1-3b5e06a2a1fmr12890070a91.51.1796744991680; Tue, 08
 Dec 2026 07:49:51 -0800 (PST)
Date: Wed, 9 Dec 2026 00:49:51 +0900
In-Reply-To: <20261202-tcp-perturb-kvmalloc-v2-1-03af5be7b237@amir.fyi>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261202-tcp-perturb-kvmalloc-v2-1-03af5be7b237@amir.fyi>
Message-ID: <axgm1QpGXowaqNaY@google.com>
Subject: Re: [PATCH net v2] tcp: avoid table_perturb overflow on single node hosts
From: Kuniyuki Iwashima <kuniyu@google.com>
To: me@amir.fyi
Cc: Eric Dumazet <edumazet@kernel.org>, Neal Cardwell <ncardwell@google.com>, 
	"David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Muchun Song <muchun.song@linux.dev>, Mike Rapoport <rppt@kernel.org>, netdev@vger.kernel.org, 
	linux-mm@kvack.org
Content-Type: text/plain; charset="us-ascii"
X-Rspam-User:
X-Rspamd-Queue-Id: 19C6740005
X-Rspamd-Server: rspam03
X-Stat-Signature: 69rsskt3e7jzertihnmggoa835bbcz1g
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796744992-331292
X-HE-Meta: U2FsdGVkX19brq/LAKXmXuJoSxIPwqKgrrKME4vrf9TAIsc6PEqTVbwc0mqMqvXypPg1xelZS0RxIxvlNJtcxRoqLtnCjCK/Mb9rk1GwEbLGNYt7VSNV2WD0p41MelPVvB9+ss9FabdfAOAh6eTEcrnqbM2LNN/kSttPDM1hj9kkJWFIUKTQe7EXmDYS1MY5PmXNHEjcMXtysLq/U9cFSY9mOEHxwhY6CJqWC84pIGg2x8vjmK4I13iymy3zALMmG5yHtPq8GQZj2AB890hbiYFEUrz3pqV8D8HWu/6sEu2f6ojV+9mDXAoa/S0zqLe9XpUjYJwNPjpL5wN6YzsTvetuPyW+TN/Q5V4xtmv32TsMyUAqvg2qGJgMJpd1yYwr7VgS9RGSLJdeHltUD2dOPSaIZ9St2Xgsml1brJ+jDt/Ky7VQ6mYfF0tOk5ewWPLa773KWLivbp5U/PC3/KwsC5Llq6nbjezhgW6UsO2/4OkozOBNjanJhp0FW+9ixqvkK5/OIF5BkF9mDZinDSG+VF23dQpYReF3E1xtzGUkmo/9YdP29Oe4htGCgchW14nwxczLjZuPRj7GoftJH65IXVPDsR5sG/7N2iT3BeNRkO6iMyheOA8wpWokRzZ5Cg8PNsKShirWQhOlW4RzxP/lkHdBQ57r00zk7Z4sVUaRcXcuMWO87xR1DfJDWQKZck/5xeTK99tjBRcRO8Gafn/PS+fqOXJg7/yk98FjpQQ2Fniwm1c8O3JjG4ISbYpBgfWMZcDEeACN+X6iZu36xQnkYwDf1VceEogLGnWGH67pSbqHyHAblUGBsjAHTFh7qGr4/5M0B3j90hBgu9GnYF6GC5j5vhdq9nygIid03PeqD0dS3rXmDtgUpCX8kB2hPccmDA4r99WMQjLAVxmFIzO8M9NIhDUD98As8XMyhQ+Q5eEPKPHCHr/e/MjDfwJnWaP3wjG25IfZQWwIi6CRNGi
 755OQKd1
 vTcXSxzBCZr1OKBcVEew2USM/rDWnKXqOt3R9iA/OLuN+HbPw9Q8CKeulp4rF6lsr4xBTobwQZt60R075R4pQQQrMnQxNf7pbuNLiwz0IdsQw6dB/fCUber04IkSlEzC9IK6qFBXYSLaydkXcOVRd7jmMmiOgGWj6uk+a0DiLCYb5yd1N+a4416XMrTrDD4PMEfvRSZLKU+vWjlH/SVFALpTzvgvo49mv8RPBE/jIFiQPOTQk2qnU6mujSwwWo9f/BNWGj/DiZWCEpgBmhptsEHuZezBfgymeFvHVgFfOaLAE2zhSLJ/FamltrdDE5I6SbkczPrIFLuoUBbVoI1tudGWrHOmAqN6pi7pQNgAjMkExE8CNamOm/MQJmiYoZPEJzwJHgOMuIhUitg2oEaBkoH5OnUAx3q7wWKJ04D67YmgmwBRcehcYhytFjkexYaqkbQIsM3Y0mDrE7HbccOtqBPXMmGAeBJTLyqpt7SZf4AUevI1eGDjwYgF6qjN4nSCyA2eW+fLaf6/JSi1pNVgnzDim0GeEDjIjrA0pB2D+NQvz9X3JmzjaI7aGR6SJpa9bvkPGU4KC6MbM8xyN11jTp+dYpxfyXWMwi7LD3wbajLe1+2oKK8/21cGu5nNTIHb9nDoQH7GHvc51tZsofIG/OHEY5KgPXvPPqctFEyoHpHE/lXhYZjkf6f8PwPGqYL4CKJC/Zb667/GYZKhSRSYeIV7zWaivx7Hi2mc74WXTnT9/vrn1avwJxWDVyrPVJjqYEeRblHeMSYSe0dqgLg2yyYm0SvzAC8COz/9bIAZtE1/MVeZWufkc4x6V8TG9BHXthh8CYcYNPH0vaSFHZkwlvfocNNkZ+ylz/8Q7T32TmRtviWLpZyPNJb7+9Q==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 02 Dec 2026 19:35:03 +0000, Amir Hosseini via B4 Relay wrote:
> From: Amir Hosseini <me@amir.fyi>
> 
> Since commit e67b72b90b7e ("tcp: use alloc_large_system_hash() to
> allocate table_perturb"), table_perturb comes from
> alloc_large_system_hash(). On 64-bit hosts with more than one node with
> memory, hashdist is set and the table comes from vmalloc_huge().
> Everywhere else it needs one contiguous 256KB block.
> 
> When that block isn't there, for example after many HugeTLB pages were
> reserved at boot, alloc_large_system_hash() retries with smaller sizes
> and ignores low_limit. The caller is never told. __inet_hash_connect()
> still uses all INET_TABLE_PERTURB_SIZE entries, so the first connect()
> writes past the end of the table.
> 
> I hit this on a single node QEMU guest with KASAN, using fail_page_alloc
> to fail just this allocation. The table was halved to 32768 entries and
> the kernel crashed on the first connect().
> 
> Switch to kvmalloc_array(). If a contiguous block is free, the table
> comes from the linear map. If not, kvmalloc_array() falls back to
> vmalloc(). Either way the table keeps its full size.
> 
> kvmalloc_array() was also proposed in 2022, but
> alloc_large_system_hash() was picked because it spread the table across
> NUMA nodes. That changed with commit a06157804399 ("mm/vmalloc: request
> large order pages from buddy allocator"). Now vmalloc() takes the whole
> table as one block from one node when it can, and only spreads the
> pages when there is no such block. That is the same case where
> kvmalloc_array() falls back to vmalloc(), so NUMA hosts lose nothing.
> 
> Fixes: e67b72b90b7e ("tcp: use alloc_large_system_hash() to allocate table_perturb")
> Cc: stable@vger.kernel.org
> Suggested-by: Mike Rapoport <rppt@kernel.org>
> Link: https://lore.kernel.org/all/aw7fxwCeHX5jFYW1@kernel.org/
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Amir Hosseini <me@amir.fyi>

Reviewed-by: Kuniyuki Iwashima <kuniyu@google.com>

