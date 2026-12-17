Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0E36B606A32C
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 15:29:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=EM/D52G5
Received: by kanga.kvack.org (Postfix)
	id A3AB36B00EF; Thu, 17 Dec 2026 10:29:02 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9D3236B05B1; Thu, 17 Dec 2026 10:29:02 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8C2076B05B2; Thu, 17 Dec 2026 10:29:02 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 22AB56B00EF
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 10:29:02 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id A81BA1A0355
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 15:29:01 +0000 (UTC)
X-FDA: 85553858082.24.68FC550
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	by imf19.hostedemail.com (Postfix) with ESMTP id 82F401A0007
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 15:28:59 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=suse.com header.s=google header.b="EM/D52G5";
	spf=pass (imf19.hostedemail.com: domain of mhocko@suse.com designates 209.85.128.43 as permitted sender) smtp.mailfrom=mhocko@suse.com;
	dmarc=pass (policy=quarantine) header.from=suse.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797521340;
	b=z4pLMbvmZ7JdUou3MH8/io9Zbsy+9Dl4Nk3co+i/4PIh+IJ8DbkXRMJkCAMAR9VtM9mur2
	20f6S71UYJwvQOwCY5avAM+scI10KzgHu7fnq4g4vKcrFgB3s+iSoU2w2VnohPq0T/I9KJ
	RnQZqTTPkZ4LTb5iFea7nFCnQcaI+k4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797521340;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=FsTL03aWtHJnaRq9MVSAQTOV738ES9yd79cqKXR9pWU=;
	b=VVWYTAhmxwot15OMAIsF0YHayBAvqN+yfMgoE9YWQiXOVdhAbC5RC3jxx8+eppuPMNRGPs
	GJRLSc5+JBMsp+h18wvj10veqj6gL7tpLcrGq10cPYWRddyqreHZdj2nqelYrLlYBP64Hy
	YQKlifaFX9zhebIStp5y6fqCjfSpE+Y=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=suse.com header.s=google header.b="EM/D52G5";
	spf=pass (imf19.hostedemail.com: domain of mhocko@suse.com designates 209.85.128.43 as permitted sender) smtp.mailfrom=mhocko@suse.com;
	dmarc=pass (policy=quarantine) header.from=suse.com
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso8634595e9.3
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 07:28:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797521338; x=1798126138; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FsTL03aWtHJnaRq9MVSAQTOV738ES9yd79cqKXR9pWU=;
        b=EM/D52G5tttcdEnIrKoEbbh2uJRFlm06ykuFdm4eNC3oVbgamGHGwxvxLUAguO8K3f
         95eWQSBWRnsnZqKxTpfPn7m9+MxZq1CYjjIqt2DdmD8XZmLH1QIwyYG+vYGdd4NIv1lj
         EG3WgwII9rDCKU9NMvYy62u+cB6WZNSAyrJdcCwErJcqZlzNHekQ/VNaxOBrvzwRXdWy
         pEW+0P5F80QQff5qQcbLt9F2VADwaRHhBX2Ahyly1bhMuqZUXZxhntFADkDhRFse1AKC
         j2d5cPAZXgkkHql5sNO+avDscF1UOqUB6P5d0bFJ/ExYpddSaFSqV5daUB3RqGW8YyE+
         YoUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797521338; x=1798126138;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FsTL03aWtHJnaRq9MVSAQTOV738ES9yd79cqKXR9pWU=;
        b=Zw4pNA1X0gqR+Wj5q05xuE7L4Yh2e+YTNel80N/6t1l0JwwoIiKWaLSUwIEeNP1y84
         e5MI2EjMSOv0uPXaOnrzxeD0T5lLF/bBw6H2kljwPvRYJZzJuBENFu6hri7n23SdrzFA
         GLKOc5/0LuoyO1aDHLPnfXO6cxEZ5jhfErvU6BLPkKrs8YhdA8X65r33dcVzA1j71upb
         TOzCdcKWyA7pEDC4tnXkEONQS8w+lIA81Uayp1eftO4QXQSBxVj5OsGS6WcPQn+DaDbO
         951Jh/5Nivw8noHxFK60y7K0qx9HGmxC8kdveUJqVLUdorG3o0OrtxexUAra7D4MGKgj
         ZMJg==
X-Forwarded-Encrypted: i=1; AL+hErGVbkclDz4ya+751I/PCzJedD7IgxywrL8xYLr3OlkhYOHxReqnh/rRmFFMpXDNbHSufZRpfFQQbA==@kvack.org
X-Gm-Message-State: AB4q+uEQ/LwvOO4s9xM+N9jeMGCwJnUCzzHNSQ8deRDS7KB6hBmQCpyh
	2d1PRfzmUmUxgTE7XOzuxec7iAKNOl8TUJwqvRUzTn9oNkRBwRQyd4grFKXeF4eEcbY=
X-Gm-Gg: AZFdTZeYtxeeYcgLuUMuY3ovbY7AyipeUzVKuY5kGhhrYrRvzZuZ4iWp7bazle/2vOU
	qZfPj2tdPbh8ybvuoj0/AH07REuCmxSxNVdmxCb2JTpzyYKoZ1tVAkln/u7at5x+St5CuTyZ5ib
	hki/3RFKIHnTaf5gkzd6BbtCghaVg5NWwHQIeRk8GVK9Xg5clGgkSEH3VJHQKsc2da+3rqFElSc
	D7O5C3WRTzYhR6Ua0N1OcrEs3CR6suEecf1tVJq1nbDT7J3k8v/skeRQGi/3PJEF2NRY+diUfmA
	qejnS12lE1kYd78OAZBwdZdbKePZ6F+u0P5fv4ROf4G7KGmHqLM6XaTkbbD2JRZNW1XuIZDFpXH
	K6JY7F3gVqLugAs0c39+u2XYvGCk/vBiKiIh2RZtKfY5tinKhm1uJ7YvE0rboAE+3t0O0mpKyeu
	hkUNlXSxSaaZkRn++yQYUEBvUokkM8vQ8Zh5mYs1bfiZWpp96zNLflK5p8XkL2my6ryv9cGeBtk
	zfdNoQvxrm096MnnRrjv4rGLIwvE8pb1K/dKjbxfnbVlJUksIfK3d3DhwAbXlxejL1GAxsLmUON
	WUcXh94+35PXRo36unV6WwjcnuSRR2IqlWg1ia0dqLQ2Z7zwLvS7EMlVIyuCEYI5
X-Received: by 2002:a05:600c:354c:b0:4a8:cb23:f71b with SMTP id 5b1f17b1804b1-4bd9e0baca7mr42419425e9.18.1797521337988;
        Thu, 17 Dec 2026 07:28:57 -0800 (PST)
Received: from localhost (109-81-27-207.rct.o2.cz. [109.81.27.207])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bd7dbb6sm211522695e9.1.2026.12.17.07.28.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 07:28:57 -0800 (PST)
Date: Thu, 17 Dec 2026 16:28:55 +0100
From: Michal Hocko <mhocko@suse.com>
To: Josef Bacik <josef@bacik.io>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	David Rientjes <rientjes@google.com>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Alexander Mikhalitsyn <alex@amutable.com>, linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] mm/oom_kill: don't trace the raw value of a kuid_t
Message-ID: <ayP_t6sx_bRHmOWI@tiehlicka>
References: <20261215-b4-oom-trace-uid-v1-1-848fe92db73e@bacik.io>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261215-b4-oom-trace-uid-v1-1-848fe92db73e@bacik.io>
X-Stat-Signature: 7sir6msfxbmsqm5b4oujb5wf6rf7b4rh
X-Rspam-User:
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 82F401A0007
X-Rspamd-Server: rspam01
X-HE-Tag: 1797521339-85577
X-HE-Meta: U2FsdGVkX1/NFkQUOv/AU2f3LX4nEPWRYWDYHXezqUZY2r0kkmT8ZMCYtqg6972OTmU+VftdH+an9pTYtNF70A00+rl5dhVQoa2H7hEbC7KZH6nYkQwClx8iYVvm9dQJK3AnHJyEiLlIYBIhrBVDrPyw7kSfIg4bYVDRhxfN9fK24T81329NL7Rkf77s491FRg5RinSTGlAsry1cbhuboH1nxtMvz/rLywPgeC2Wfen8nS9TTONl2HV5HmKKKbcS6nFXnVnEHGl/5hxPEM0VHMiYtoCH5TvPkG3Pzyh+R1ppHffQx79dxERcsUEI4Ek735RAtP159IJoYk+kzQOJXPe4t3C33kg1Msmcn/Lm+VIXviOPQ30ufSnlDdbpWNxFo5dnG6VusdCOL/9vg7CQVWsuQM4JMn6512P10dmCCucWi+smhuAas/uVUc+NOe+6hSNwMWZ9Q+OHJitucyPZ/sJrGo+OJe4/omBCl7jzsb36YkJOMvxEtgwL4rx9fI0kEoziqsqrMHspxwZQNRO1s/MgkVwiSOkfol7dQS8NVv08b4fRHGQ940K29iW9Ffv6rxq0GeDXu6DEGEKWzD9RHfch+kS0ZjEGtuBYxgQykoZhc36rF5WDA+8fCC72CGwIasN6bsTwB+TuO0PgxrQsb1aafS5zvFKHJ/9Kj8CBXVEQLJg9DBRVBv1+ogwb1/JhXrEe3/mNgc85ic+8fJ9rx8Bhj879Pt3v0ok1dnKSNBp6YQ09szpJPYONwJH5b3owHEYhLlQBXDhRw4zyt3I9Gn/klKv+7Bkwav5NBmp93oVo5LHSn1Aq+JQMH51P0mREdSSgqBJaeFtKpT+w5muQ+Nmcrhx+1EJ0RHjVKjD15txwapd0e9sKSg4+2Due9Icr5TLyn82jin4MYiyKv//oJArfKNKRi76k1mokJDkNTZhiMd53yULu6jnlxhLjcvJmPuyrga1ypwNdaX1i1ZV
 2z+MOeL6
 qHAxvV5RcxI3nHt/DEad7V/G+LSYxRY8behSfT5/L9CzK5+WlB2Z45vA/BhRUO6GtxymmC9TqHtcbGVsHsPVuOTj5gN3FTTBhaKZ8EPknZ4deiyhnExKU3l0QCRkmJJk89cCmSNPZhE0G0WPKyGghqkkS5rUpqOrawVQ0yo7/7RbFNVVCEIXOlibVLGsWpauKaQkrlA+8WU3ZC1boD7EBJ0F32LqYgR1r7OQ7mgJBeigzmCi7gPfn1CBJAIEQ9GSDxegb/ARkWRaRj70RV5MAScZLj3mJ9tADxz4WGqaUoi/kOUXWzDPGR8BkHsjoTVdxtJO48ydF0WNpoSzoOs6r6fku1KOjZAi9mBB44tHSkCE1Okn3gwvly7oGDKIjKcTvaubrR8pDCR3qHlv8rYA8rGlEYD510nbu+10f41kE93MXjidMvNbreqDsTAPsasoebaUhmtR9jRzQkBoINnOfTHJEb4QFf+UEfClbv6vX2WiUa5Hp7ftdgsOGKDvNqVE+h77T/eqiwK1REV6F7HsDtdDdlHL+zPG8rXj3N0jada2jtnrVRdFlTUukX4DRuSQkaDpeBB+0/wuEIYSCSJ+q0UQWH6Ma0NHTMz9mpllvbaXEpteZWJxZqogGc28cS8WRrV+sP+367TUu1A/ZulcMCoe4PX2k0hD2RZbttxfW49NkafU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed 16-12-26 15:17:53, Josef Bacik wrote:
> The mark_victim tracepoint has the raw value of a kuid_t, which only
> happens to be the uid in the initial user namespace.
> 
> Use from_kuid() instead, like the rest of the file.  No functional change.
> 
> Signed-off-by: Josef Bacik <josef@bacik.io>

Acked-by: Michal Hocko <mhocko@suse.com>
Thanks

> ---
>  mm/oom_kill.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/mm/oom_kill.c b/mm/oom_kill.c
> index 5d48bd862c27b..55804b3aa2d2e 100644
> --- a/mm/oom_kill.c
> +++ b/mm/oom_kill.c
> @@ -764,7 +764,7 @@ static void mark_oom_victim(struct task_struct *tsk)
>  	thaw_process(tsk);
>  	atomic_inc(&oom_victims);
>  	cred = get_task_cred(tsk);
> -	trace_mark_victim(tsk, cred->uid.val);
> +	trace_mark_victim(tsk, from_kuid(&init_user_ns, cred->uid));
>  	put_cred(cred);
>  }
>  
> ---
> base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
> change-id: 20261215-b4-oom-trace-uid-f7d694a2038e

-- 
Michal Hocko
SUSE Labs

