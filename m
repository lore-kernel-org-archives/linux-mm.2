Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8EFC3606A32C
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 06:17:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=TITcktMk
Received: by kanga.kvack.org (Postfix)
	id 82AB46B00EF; Thu,  3 Dec 2026 01:17:49 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7DB1D6B05B1; Thu,  3 Dec 2026 01:17:49 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6CB4E6B05B4; Thu,  3 Dec 2026 01:17:49 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id CD63D6B00EF
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 01:17:48 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 4AE34A8177
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 06:17:48 +0000 (UTC)
X-FDA: 85501665816.01.805CA6F
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	by imf31.hostedemail.com (Postfix) with ESMTP id 6F88820002
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 06:17:46 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=TITcktMk;
	dmarc=pass (policy=none) header.from=chromium.org;
	spf=pass (imf31.hostedemail.com: domain of senozhatsky@chromium.org designates 74.125.82.169 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796278666;
	b=BtaQNMGwlAYAMwIub6s6PeFxLugNWlHcu834S6jNtdsqX0WT45KzJiIAAwkIzWJFtzqRpu
	vQA7DzBUQicRc864bn1JKOD0Fr5cxiKIP3D5zlLkqB3CYFSjFbZmh4rI6hcUy1hCGe6z0v
	3gsdnz0n2NV+FZJQ9eviEEWYHHJ3P/c=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796278666;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=89AqTCWV2FDEornbUUKD2Ls4TcVn0KPrCMGWus45/1U=;
	b=7HFZUeQCFXFoi9R3TATDu9OLatHitnySETOXP+Iam76ATyk9LwT48hraiKOBmpiZf8nHny
	Wjwj+IG7xOxhKznuXE+nhrXrHlGVsC14PySjkl3QW1XCKGys1/K0GtEI14/jAUYCREvJra
	iw/in80gsqUDDkxOht8lZVV+AbYEC0w=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=TITcktMk;
	dmarc=pass (policy=none) header.from=chromium.org;
	spf=pass (imf31.hostedemail.com: domain of senozhatsky@chromium.org designates 74.125.82.169 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-386cf1041cdso15587580eec.0
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 22:17:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796278665; x=1796883465; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=89AqTCWV2FDEornbUUKD2Ls4TcVn0KPrCMGWus45/1U=;
        b=TITcktMkoiDUxgWr4LHUs/wwaBd7MEGNYooTLlUr+XpYxV2CF11PwFWsXhURQuOc9w
         CBpktJ/TiN8iKZ9Nh5ZiiaxIaeTDQzFBlEgktOXJRezHMnKi2QCzOQ5aLzCve6As0xb1
         fJYPtPGirZPkqL3qW4xmcnJruENL6Gugs8T5U=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796278665; x=1796883465;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=89AqTCWV2FDEornbUUKD2Ls4TcVn0KPrCMGWus45/1U=;
        b=0to+oktP1CSmDEX5SFwxXfn7v/VqETP8DXfH7BP+t48Oh14be+WFgfYY7rC/SYnyEH
         pMTz17rAHRblH1yc7uxiSXzsmWvjC4uh3zdzaQpgxAdyF7NLVU7D1OwqZZYxT54fIaWu
         CL21H70EhEA/4ZIarf69T/tWSK/uEcneVHWwDt4m8HlRaEGgSpuioDeYsGusXFmcKIZI
         AZVQb9a33N2Ni3M25X1qU7NnQumnW7I3kK+i0rSFY37+oMQT6rk+FonKUqLJKXY4BBem
         Eyod+yTOkvY3LE69MUTJ/fmi+jzIT3/D1mSfKEO+ykOnHZh/T9E9dVLbYWbZ87Jtp0eP
         aLtg==
X-Forwarded-Encrypted: i=1; AL+hErHL5CIGqQcj5sIaIpi86lQPEUIWIK9b0gz8+E05ElzmYOqNWWCCKBIQ1jNWT6Qlc0T26IUk+ZFAjQ==@kvack.org
X-Gm-Message-State: APuU4Z9ip+KqoMF79sCzGVeMfDoTzBQjOuL25nT1VcitFYm0MwaiFLji
	VsaIEVx275uUypwBkJ5QKuXhiztX0P9h6nZ67ztz6cOA4omVZ7ijh49aIu7Mballlg==
X-Gm-Gg: AZFdTZfYErvhD1LXWL3ZiPsm/KR6emv9SjqcjpSttJcNA0IGwbFnHxXfNVzpCMW2niD
	7g8e7K6rcTPGfyjy6PIN9uR/P6e+KjuxUllMiv/l/3Q2+tM5gkrwgUM/XsrA2C4InGmMsLrazg4
	T9+qikhOiHIocjTeVrPDiARpTWRUzOmr4L0bsV0cChuTCgC6/DWguz1qa+fHMk1DURxs4u0F+sW
	c4puU/cJr78AkkWsk1Sxth8G9DEh5B1F1Huqzps7Ik2ujdAYmeHGPhOr/OF2I4gw9hzZdD/fzk5
	J2+GPdHGK4a67i3N0h5ckmVB56obMqYXTXxS7uhmDSbBgQ+kjl+SOY0Mao3z3xIr95eCtW9Lsqg
	kcc22p0ZBZQ9r3jM86kHvbfEyDCkZaoZCqmLQkz3z/u8qOk8vNpbgL/cdIeEdEMxt6meRhT9wkJ
	hXLJ6ETVxGtH1jr4ZjrjY0qKx0KBrBGmpHtTeiChlEvH8jbZxoBPL2SUGRX7vKibaXfLpBjHH1S
	mGsEWRUC+IqaveFHFHvuOT4tCkU6UCzHuGmn9a8bEzPT/qJA/1eUuv5ckicvgPm3nCDKv/6z+1s
	W3RqyqPpfr5LJbNhOzh+O5c1wy0+rHErC34Ak3TT6c3gs8/VPKyuvvWaWl5gUF3FMf99
X-Received: by 2002:a05:7301:dd83:b0:386:5adb:ac29 with SMTP id 5a478bee46e88-3865adbb03fmr35711083eec.7.1796278665069;
        Wed, 02 Dec 2026 22:17:45 -0800 (PST)
Received: from google.com ([2a00:79e0:2031:6:e18c:e957:aa04:7114])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386aaae4960sm89066691eec.18.2026.12.02.22.17.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 22:17:44 -0800 (PST)
Date: Thu, 3 Dec 2026 15:17:40 +0900
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Barry Song <baohua@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, 
	Nhat Pham <nphamcs@gmail.com>, Yosry Ahmed <yosry@kernel.org>, 
	Chris Wiseman <chriswiseman@google.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Minchan Kim <minchan@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Xueyuan Chen <xueyuan.chen21@gmail.com>, 
	Xueyuan Chen <xueyuan.chen@vivo.com>, Brian Geffon <bgeffon@google.com>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, Nanzhe Zhao <nzzhao@126.com>
Subject: Re: [PATCH] mm/zsmalloc: remove shrinker
Message-ID: <axEI2AOKkQakQNG7@google.com>
References: <18ed2967f99a2eff.3137322e32332e3235332e313736.2c2157.0000sendgmr@google.com>
 <CAGsJ_4x9SGBQCy=kghFJRJ+06__kDcFvJedKLJ22tUYiNJOg6A@mail.gmail.com>
 <aw_SotsMY3wHiNcQ@google.com>
 <CAGsJ_4yuP2KhSnPzn00h9qDSjqTcs=QXmQvCbNWUPvSF9ezaVw@mail.gmail.com>
 <axDcRh5HUDWJQXfe@google.com>
 <CAGsJ_4yoogQHpxGigawTfMPEKL_A6OkfEfsmJHzDHLPS3FCUQg@mail.gmail.com>
 <axDhwDyXvP7jRmoP@google.com>
 <axDknU_Jp0asc1nS@google.com>
 <axDxrAla_MHEVROJ@google.com>
 <CAGsJ_4xFZQ1howBA-_GRwTP7n9MYmxObzAEMaTEzEGrK8FuPGg@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAGsJ_4xFZQ1howBA-_GRwTP7n9MYmxObzAEMaTEzEGrK8FuPGg@mail.gmail.com>
X-Rspamd-Server: rspam07
X-Rspamd-Queue-Id: 6F88820002
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: sezynhb7ebwpscrhhigmusr9s849qjbw
X-Rspam-User:
X-HE-Tag: 1796278666-545866
X-HE-Meta: U2FsdGVkX18KIq1fs//tawMK3Hf6mcPSfwP+zTEa1vMEcc9NsYU8LpeeaCa2J1AUxJYkL6GPYHrsnXZhypTqAffD7XZl5lN6CZk+ejS4AjMYIwAcOoaeH6ATqapzdwhWRsXNosmwOB3Ad1q31jY3t5EnvXVuK/z3SaX/oABduyXW/vUsFyFApL8iqy9VCBOOk95hDF9Fu6UrHY8cDLg52QI53oLI9AbEcgvP0f8gKyqvFY8jgmeONP+tdzpfg2M5cD0UAliXbomPrsbBrV0HfUuKZTWRsur5rT5zl8h87Nw7Xx3Ke6bJUTFkH4OZqQqJrrF4xl8ojNd5gCqLo9vMaknnkbXwEZ/KFfTTm9X4BEOnV7LJTo8gx3EtZotXHjTnYY04dgwHHS0KjaRX75XUQlEPueS4OzaLdJL5Nx4gonauNqJ5RnoI3uBG7k/HYT1lYu1EHsrQhDVgi66bsGxBci5xlGN2gNCR7ze16wng7gYk9RWHkXibvV+uS6+cp90K7X4S2VK+RnLDG9mhvC3BM5KMqKVOtFgb/ExETr0MYaSiGysxi8VKf0DFwekH3lklo+wTccLzToAlk6VgLDYzc6kuFEVXA2EOYoiK1dv9als9FCDcONdHttNy5YApu0r+I4fhBxiJD9WZRxH9egDZNiLeDdEarN5APGOSWW6J0b+2QO6LUjXraEPtulZpPqwvkuE1xaJv7PkI1nWZM5l7q91H9N/bfj23AWZgJA1+suLt/O8wuyzYg+NeDBEnr8amMM1yUr0Ta95RUeS38OeCOC7qi+S2+2GG5RI92q/PXCJZ1Gha5mm7Us9OQ7uEjsef9RmcuZhZAj7KF9lpZlqrRkcBrbUySslGWq3Y0oDjvqCqIvpuvl0dhLHw1FvTgSncx5h3KowbKKwa0fBrpv0/xo1aappf+IKInCKCNAEPzZwQJwZg6OoksSfiIt0Z5M2hay4u1a+L7Vr5salUr8t
 xTInorqi
 EOR8srV5ff660C7okdB30g8e60wpozON0sJtF+Ev8KnFrdgX0f7/5w3oXdRUhLvnCn9tMKLOWuxYC3kEEbZOBv2l0riE+ldTAzKTsqmkXKj3o6z6++F8qW3xMdxQLxpJpI0Dy6IGdAePILM9abuQPyb0nkROaY6CsjZriqe1pOH14fV7pzkX0S89RB4xqPvvOSE2u/DxqXgQ/Ihw7c97KDvgcocvOjSx6Wqv4ViTMgy15LLEaxvyDY4ebd/oMyx1WB+c78FJdyaCPWBS6N/TnNC42DeadYvxlzpLBlqVy7vHR/aQa7DDPk7MLO+jTtJv0RmBQdOQKHG8yUBPwrN34dcEZVoMqPRlV8iA5oca7EmvLY4JeytqZhMJdP9bfXTpxvXU8y6sBrBLQcieK9WYIFfVAMX5JyqieM1fb9fyz9+KAVvCA49iMj9YDTTwAzZwU8FIxQcGlMw/DWXSDyaVY5u/jO5w+G0HGIzdxJnqB85bFcpeshwmhE8Wl0bHkYQaaN/GwyLzyZWY4rlsvqbqHHkZgkGui/zpQq6k7n+N+atikTGKEwOWxW5Vu+1V+3WzLKawBqxSWcmXLHK0T2Kmyt128tnsBPO6oSQZzMdJgNwJO6ZKMfsI8hDSuzzyXvf8rbewRpTm2XG9n0d2tqMpVVxYdkw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Barry,

On (26/12/03 13:10), Barry Song wrote:
> >  static void __init zs_stat_init(void)
> > @@ -1461,6 +1471,7 @@ void zs_free(struct zs_pool *pool, struct zs_handle *handle)
> >         struct size_class *class;
> >         int fullness;
> >         struct zspage *zspage_to_free = NULL;
> > +       bool kick_compact = false;
> >
> >         if (!zs_handle_is_allocated(handle))
> >                 return;
> > @@ -1481,6 +1492,10 @@ void zs_free(struct zs_pool *pool, struct zs_handle *handle)
> >                 } else {
> >                         kick_deferred_free(pool);
> >                 }
> > +       } else if (READ_ONCE(pool->compact_threshold) &&
> > +                  !delayed_work_pending(&pool->compact_work) &&
> > +                  zs_class_can_compact(class)) {
> > +               kick_compact = true;
> >         }
> >
> >         spin_unlock(&class->lock);
> > @@ -1488,6 +1503,8 @@ void zs_free(struct zs_pool *pool, struct zs_handle *handle)
> >         if (zspage_to_free) {
> >                 __free_zspage_lockless(zspage_to_free);
> >                 atomic_long_sub(class->pages_per_zspage, &pool->pages_allocated);
> > +       } else if (kick_compact) {
> > +               kick_deferred_compact(pool);
> >         }
> >  }
> 
> Hi Sergey,
> 
> Thanks very much for the quick patch! I'm always amazed by how
> quickly you come up with patches :-)

:)

> For both zram and zsmalloc deferred compaction, the kick is currently
> in the free path (zs_free() or slot_free()). I wonder whether we
> also need to kick compaction from the allocation path.

So allocation path doesn't create fragmentation.  It adds a new zspage,
but only if other class zspages are full.  And that new zspage with one
active element is the worst case, but there is nothing to compact: we
have all full zspages and one nearly empty zspage.  Am I missing the
point you are trying to make?

