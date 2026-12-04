Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 99CD7606A68D
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 08:39:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=BDeqPf/X
Received: by kanga.kvack.org (Postfix)
	id BD1D96B05B5; Fri,  4 Dec 2026 03:39:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BA8AB6B05B6; Fri,  4 Dec 2026 03:39:22 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AE6036B05B7; Fri,  4 Dec 2026 03:39:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 480D06B05B5
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 03:39:22 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id BB7D31202B5
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 08:39:21 +0000 (UTC)
X-FDA: 85505651322.01.6E0FCE6
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	by imf08.hostedemail.com (Postfix) with ESMTP id 84FE016000D
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 08:39:19 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=suse.com header.s=google header.b="BDeqPf/X";
	dmarc=pass (policy=quarantine) header.from=suse.com;
	spf=pass (imf08.hostedemail.com: domain of mhocko@suse.com designates 209.85.221.42 as permitted sender) smtp.mailfrom=mhocko@suse.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796373560;
	b=XXuAkCg0Fe1jgHNnlxyQmSQWR99xdgPEuUCxYN3sYbRF6T+eRGNnJN6/ygDz3X+bpYoZRl
	R6WtURDtLcCrUchFoL7plo8aQEODYYshHj8M2H+zknJq2r0B6hbA+n+iYE+wPMpmpJyoSW
	Q4Saec9NtP0HFApVwoNScjEJ3uY0ZH0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796373560;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Mwdf4/pXzR/NCgWjqatfQQbVsx/ybeIbwEN41TLLDnQ=;
	b=jZ/i7vqp0bUSw27wi3C/rwgRuKQCMB+Ob9CKZmA5vBwpM8lpNNszqaw8NDLlLCIw85qoHd
	qun6cAal8COKwmT2iCSuE3cqFZXN5IKC9zbYg6nw444AEp+GyQfMJh9O6GnmjWTJf9QUW2
	tYlZFAEkKOdtvQev+kXvI08KcV96Abg=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=suse.com header.s=google header.b="BDeqPf/X";
	dmarc=pass (policy=quarantine) header.from=suse.com;
	spf=pass (imf08.hostedemail.com: domain of mhocko@suse.com designates 209.85.221.42 as permitted sender) smtp.mailfrom=mhocko@suse.com
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4a357b1c649so352280f8f.3
        for <linux-mm@kvack.org>; Fri, 04 Dec 2026 00:39:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796373558; x=1796978358; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Mwdf4/pXzR/NCgWjqatfQQbVsx/ybeIbwEN41TLLDnQ=;
        b=BDeqPf/XxOA22uybhsp1vwR4b1R3k3kVb55fc4eFSrOOAcFw99XelaDA2X+iXdkB4z
         AVIzxRrgOBboUukgFc3xYaF9s2MAlWdlomAJ17CQL+vQirELsTiVJl2X9TGSA4SIq8ap
         yyAJnYq8GexpBVROQt2OglE0v1Uv0O2ncGK6uFSBhPl0qRHiadcQd/Av5sS6NknCwaI0
         8i36gaU3jh86wLxXggfIJdbHrhAx+xacyfY43ZgGgThMUGXgoOt31zMtrdLdib6HRCu4
         c0NtI1xJ/wSm2HTAFe6c2rbinNsNUsbhQ/4VpAmCMLPjK3L9BMdAaPBEjNOk4vXvAeg3
         Qb5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796373558; x=1796978358;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Mwdf4/pXzR/NCgWjqatfQQbVsx/ybeIbwEN41TLLDnQ=;
        b=xleGKDLBfim42TsJx7kII7+vg8Lhlc/yTazE+lO/dy3Bk8mb4RkvRhtwe3fut1j/MG
         EZ8mHRbRA1HSS8oT0jRhxOWiyrmQ6/u6oJ7lsYJ+bHShvju16SduW8T+X2KTCG6MelcH
         9PflGOqqreYKqgNFr5bEM3Lf5MKFR0GErIn8yA/F8gVAbR+dTeP7xhJnArZdkw66DTFP
         5LKHK6zAT2VMrLVwAsIttgwimTB2NTn+Bh6Wrqg9Uy5RGgdrkXOszUtmSAQMunuMeVFl
         FAjjfHl6Y9LHPbnJ6gkn9oEjh3yn2DoT2zQHV9amjgu1AdBl+mLyGL0FOJvLWY1HjVzP
         3oPA==
X-Forwarded-Encrypted: i=1; AL+hErHLTBW6sCW36g+lcdkazAWdkfb5XoX8s14Qg5n4Rh/6dJ578UxkUimvfpXkLCKrP8TstIT+MglB+A==@kvack.org
X-Gm-Message-State: APuU4Z/m/dA7sa7Q+V169ypQ2JA7LfepMxGXts3gIrWeBPKk6BquoIIG
	2mlpqh5BS5tZHo+Z66+/SwmT4vacrUdm7xhaIb0Bq3j0ztf/Tj8yWFDZ0Djg2+Sd9aE=
X-Gm-Gg: AZFdTZcmmf36bHcTHhsSzI4SYBrylBHwI81otkUDuUhx8oEEgsV70EH+bONJKD9TEQS
	PWxcuAQneT/LB7ngBedcTtFmLiAicBBUPrErsR8Xzf4DYqULnqoHyLbaUUinTJS2YZ9IyVJAQzr
	P4ZXabCzbdOTvg1S+uCpX5et9gCZ3wIAue1vVTT16WNCaCVPIGOR73JwVFd2C1hnj3Ea5bsQLmY
	hz3co+K+0AyKwO/fy/MTrXxKEUjfGkVurNx99yrWsnL8I02BcTnGXSCQvAul3BNfJ5FExcMyiLK
	2yndEDb7fhXfBarqV+k3WNjTeOOd56F0qaPv7TJ9Grwqepu39xsdz+6xYSZyZwMsurhaLe2NC3H
	/++KgWWXVquIE+Wh6pZwRmLuLLYsGDVbGfHbXGxUm6hNO00TPvEOZ63DpKrB8HFDGyGWp+3fwXC
	hGSXi9qvmBNmCAbQrO3AApzXsQNqZOTuF+SM5aWbJF3+ElEGGbjzzX0kuXsvknBcGdXHQB/Y3ph
	1M6fwG1I1KeNZEUCz3/QnS1gjuXY6DBBuizAuNU5Jz0cAOO1AoCdtFa1gw+P9/lQwhPgBj7/vz2
	RU0pbUgWMHGXvjMsbiUQLVtmm8RH0Gkan7yFwgrF6w==
X-Received: by 2002:a05:6000:990:b0:4a6:c3f:9d22 with SMTP id ffacd0b85a97d-4d1ea4b3773mr2589152f8f.39.1796373558084;
        Fri, 04 Dec 2026 00:39:18 -0800 (PST)
Received: from localhost (109-81-27-207.rct.o2.cz. [109.81.27.207])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1737dac8esm4146441f8f.33.2026.12.04.00.39.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:39:17 -0800 (PST)
Date: Fri, 4 Dec 2026 09:39:16 +0100
From: Michal Hocko <mhocko@suse.com>
To: David Hildenbrand <david@kernel.org>
Cc: David Rientjes <rientjes@google.com>, Ben Gardon <bgardon@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org,
	LKML <linux-kernel@vger.kernel.org>,
	"Paul E. McKenney" <paulmck@kernel.org>
Subject: Re: [PATCH 08/10] mm, oom: wait for rcu_call callbacks before
 retrying reclaim
Message-ID: <axJ8ND3GiNx5Iicb@tiehlicka>
References: <20261202095450.296675-1-mhocko@kernel.org>
 <20261202095450.296675-9-mhocko@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202095450.296675-9-mhocko@kernel.org>
X-Rspamd-Queue-Id: 84FE016000D
X-Stat-Signature: cu9aty5jp74q8bcptsc5fzgyirm7anhs
X-Rspam-User:
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796373559-314148
X-HE-Meta: U2FsdGVkX19jTuABXo7jVCH5hN5ktlepU2xmRajmZ9e+/mZiXzOhQFUKdXbspj8UKyqxcX9tm0ZYhNHMH3ejnG51EpaysC2jfMvcE+o0wEWv7SZzd356MUhubWCP8siZH5w3AZGYeDYoR0jquorGZdHFDcAbBSYOGWQ9yrlHadCGPUfDqzd/y0WnBh+K6FxKXQmfxYRJPC+QhCU1XWN/oLUf/uA785NP0rSGCjR5jydnf5J0dNeK/tFmIEZgJU5unt7eDCKl1txbdfuGvbSmwGVPV1yF/XGQT4qitvlAs6YS8Kip4vaQl0EAvhuWJFrXQjVfp+dKs+MItQYiPyZbipzb5h6cWgNCC+os80kPvkRld9egnMZJdxP3NjH6iSOsY3kGh3pE+OuRvPhH4xJSXZZI88eWcPEL3WO0mmSpPVaZYyfk8ignGS9+WM+6rl3M0x4q13agSzwTwzd1VXtDWzBLPGeMDLYpMpZ3ZhvXFdulPE055ta9EMuIGZ24islIqRPdpb5e+4niQvVz2JXzZ84cvIpTA0yoBj6C/opoaSpCTv5d4LZ0GrMaT2VOLL8i3DyvH0d4w2Wo1t2Jqr+CkwJS3BcUa5pi/LgYwHmPC08DSpsQXEKmnm1vILQRlrlk+KRmK99zrv/EOBCzJIq/ryUDB8ek71WoACpQGgPDp1/TYQKwdcgiNihpoCcR5kWry/vP92hPnvjb2zIu0/FCnvA0NBZim+i1YDu6jRq/n5BgM0Gz8noZlkeAwr1RsidxXQBsICrZECCMgpFQvnZs9NWJBX2Oiwp0+fnXfPJhBext++UfhtQAiT50duUy3+hRTFjzHR3FHWflu7rfJ1eL1tBGwOxOqtblO8FT9WKZpEMDhVAqJ2ZaOkeo7DEyif7LsXz1djKapnGMT34tBHPd3gMFasBnriBLw9kChsNnEQ5IuMV1r/0//aZT+/6aWJuKHZR3tYTVWeMwJzZGd2e
 BTWDJFFw
 Nsz1jDOT1ys0Q0zblFEpZeV6+UodkfrT8ZbszoAbQdAHA9AWzm0CTeiwZ7oZ096Ts7SnHkMA5gWMfmEvdYC+4Ej56y3hO0KtDJSa7y+psndbWJWuluokVNAclyokNW5VGeXfAqo3G2Bzu96TUb1ftcMhByblOd69l6hc+7bR7t+ovCUY5CkTBPfc7QZFNIp4Mvl2+oXFc4QhoUyQ0BB3f8f4eZmD4JRZV9w5tedG3PwT5SEJOl1Lmjx/aGvRP3A4Vhc09KYS8xeEtRCpHn2qip0W4QtOedtN3tkknKxFY3iNUfh8HZwrpEBtczLB4mi50/GDBcE0zGllaT5IPgy/3dERRSanzzKHBVdsXlsa55aKiEl9YtTGtNT94/NTl8vDyQHXhfxV2T5HiZjr3odcYKndh4mJnu7mILtLKi828HxJpGHuVT8nsp8gV9OsrDm+Y9vE/ODF5LHj31c46+D1E0cUS0i6z/tpynSSPn/qf4W0b+n6b37q7p61fiU1OLWxvq0cxu0qIh7vvR9lf77OvRvujnQrXXOiX017yfASiNpVT/b8N5deVEoqcpGxrLHX6sk8djO2mS/4BeA/DUTUYGhykWYP/vwdcOoeoelgrmJK/fkDaG7y5ryRkx4jxnrIGlXUcVnEtNJwVGj604/ZkraCu8D9WOgWWctieA0tQZc1gKrrPQDuRUXTc8xV1oUSp1PJHo1XtcuuIjvQ=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

I am dropping this patch based on discussion with Paul and conclusion
reached in https://lore.kernel.org/all/ed6c5f64-7afe-45a2-8d18-e4e1c0052840@paulmck-laptop/T/#u

On Wed 02-12-26 10:54:01, Michal Hocko wrote:
> From: Michal Hocko <mhocko@suse.com>
> 
> Memory reclaim can miss quite a lot of pages freed through call_rcu
> because it itself doen't trigger RCU grace period. cond_resched() is not
> sufficient for that. Call rcu_barrier to wait for those callbacks to
> execute before retrying the reclaim loop again.
> 
> Signed-off-by: Michal Hocko <mhocko@suse.com>
> ---
>  mm/page_alloc.c | 3 +++
>  1 file changed, 3 insertions(+)
> 
> diff --git a/mm/page_alloc.c b/mm/page_alloc.c
> index 6624293e4d78..399a7682b2c9 100644
> --- a/mm/page_alloc.c
> +++ b/mm/page_alloc.c
> @@ -4701,6 +4701,9 @@ should_reclaim_retry(gfp_t gfp_mask, unsigned order,
>  		schedule_timeout_uninterruptible(1);
>  	else
>  		cond_resched();
> +
> +	/* Wait for any potential call_rcu memory freers */
> +	rcu_barrier();
>  out:
>  	/* Before OOM, exhaust highatomic_reserve */
>  	if (!ret)
> -- 
> 2.56.1
> 

-- 
Michal Hocko
SUSE Labs

