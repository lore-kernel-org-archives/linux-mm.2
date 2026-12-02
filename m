Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 507C8606A32C
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 21:28:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=RGjdP6eS
Received: by kanga.kvack.org (Postfix)
	id D8F026B05B3; Wed,  2 Dec 2026 16:28:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D18FC6B05B4; Wed,  2 Dec 2026 16:28:40 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BE0CE6B05B9; Wed,  2 Dec 2026 16:28:40 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 952E86B05B3
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 16:28:40 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 2213DA0507
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 21:28:40 +0000 (UTC)
X-FDA: 85500332400.23.7339AE7
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	by imf20.hostedemail.com (Postfix) with ESMTP id 276C41C000A
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 21:28:38 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=suse.com header.s=google header.b=RGjdP6eS;
	dmarc=pass (policy=quarantine) header.from=suse.com;
	spf=pass (imf20.hostedemail.com: domain of mhocko@suse.com designates 209.85.128.53 as permitted sender) smtp.mailfrom=mhocko@suse.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796246918;
	b=Z1M9kg2SO+LsxMt0I/cUtxrK7iL1EKr808IAaDgGysXFSBOz9hXGhRuzaUqjR98w8SsZjh
	Esu3yTtqCf/mjwdEK8N4rUJ2DHiwqjxXhhf6prMN5WkbkB0T9iXs4ld4/k/O9pviMz1Q0i
	kN9D21Ce/B9KcKERB/cS47ivoIsDKSk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796246918;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=0kGzKR5c5Y/5hdkPgSTssq5XehHAnfR41JGYw5+5GQA=;
	b=lxYr5H/jZ3g1yMKGYDHRv9ukpyzl2zZFKgAq0GBbGq0XjA9Yh6ILFvmk30Otu/AoYwnVJw
	LY6OpKfLZjFF3WOx58SdUlXQozAgIcu4oOrQVoXR31yEQbuunAWklGyiUs8avvMr7VhZPd
	bkSvW5I5PWxwqMz4HG2igFVjnPmYu6c=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=suse.com header.s=google header.b=RGjdP6eS;
	dmarc=pass (policy=quarantine) header.from=suse.com;
	spf=pass (imf20.hostedemail.com: domain of mhocko@suse.com designates 209.85.128.53 as permitted sender) smtp.mailfrom=mhocko@suse.com
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bb606491faso69851465e9.3
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 13:28:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796246917; x=1796851717; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0kGzKR5c5Y/5hdkPgSTssq5XehHAnfR41JGYw5+5GQA=;
        b=RGjdP6eSaN1TDCX51V6RMhG76bWeNmR6B/VhayqPfwEKWN6W43LmA8oJsUPKV9fyK9
         /tZMOeqCidxT1PzDRtrEhkud9rdERwaYF66Obtd+CqWSH8wBzEGq1r3Z2jJs6scMBKcY
         R07xMshgsRwxGjrJh6YnYTxgIWt7cAHgLLbnWU/tad6bJJEpoiDX31Gwn6JzSWZ3PiyJ
         8Y4kyNgJLcS7VWWKMyFbff+gSkvpFx4BscAo7K7DWPC0j2L4X430ExBm0u2MaPZVuR3n
         WACtQo7qM5srRl5BCL3B78Ai1YKwoWlwgsPSPQNQOEGmx42qzQ1SfXzkPSgFSoLoCb/V
         314w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796246917; x=1796851717;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0kGzKR5c5Y/5hdkPgSTssq5XehHAnfR41JGYw5+5GQA=;
        b=zwRgPbU9cu6rDVIhs7ItPwyKl+sLKJ5IgQuGBHiM1Y/JtMwi3oyLKKVVIFqsv8dNjJ
         2NwY7EPeVO38QzuBsglqT7bzan6C6iJVNylZDTK5h/ZLN7bFldGE6PIVjc9Yned/CQOv
         +Aw+mgeAKVMIsi319btOv5CDfDnqu8wcgTj7JbvaX4whcsBpTKRtVgm5mMaB3Z+4buAh
         Xt1mP8/Lf8JR31uWvvdYoW6bpUx7VT/Un9uh1VTyrH2nQFDnNYTjZPTicJmOJ0wDCFkB
         WJAGJVvJGXMSzzhpa8XEeN06X1ygNb7GGgfQYZiKtIaruEvcEQy7B4sD67w/9s0MUYND
         SjNw==
X-Forwarded-Encrypted: i=1; AL+hErHLr/Mj320ShOTgwPVuh1uQBCUIqs2K8ZWp8TPt23toVxU+b0LNZAXSme8JaG+9edmW/izoWW6gQg==@kvack.org
X-Gm-Message-State: APuU4Z9glO4d/WaIp3/yFgjDOt5fHmoXy4lauiaJnH+DnAdK0MHZiR4W
	z5beHJmYvNFRQTitjp58kLNqCeVdtQaOnE/6atC5kewW9171+jzlpYYybUW+2IXF45Y=
X-Gm-Gg: AZFdTZftWFfWllzgSFH8Sg/BVsH0lZFsKBwuqfJajc7V56vcwCRT7vd8/aM7YzYN14r
	Iit1jOKsuVXS6dGbIej6tuGLsWCxYOy9s3dvysZwCVi6SeiWmz2jIaYz+IvSkFGxHFuUX6SciF2
	kJkh6sP9M5vXNnTjuVPKTagUYHNt52im+GiHv8B99DQV6Wl/xu9acGlxyeY22LS+Ru4cWlCU8HD
	vfxzwdD5hvRwkXy9YmUZwHLKbEHDgF3Uxo7qUKGyBCq8dlnbwDsbR7pMhinkgmwZ8k91U5ozGEy
	+rZwKjd1qYojd4FVrsKyVEO7JnhAnO+0NDPgYbnQ44rW42p2FdLexJKPTqFEhoy88uAB+8rvVSu
	Ml22QXrQib+IB0r2TIwVXeG2+WcYcZaH2SKlDUA0RDd4VR4XtZuj35bWNpjU5kE7MSkc8A+8PtA
	O+qXXtONAQ0SVczIIzHsx+grLhzEEwLw37VXTsmvVpIQsJd28v5PG175+agiFutXn/DgGC2d4WU
	AZWtdUsqSDeCsu3e7gNln0tCOaX8Z6X/ZHr3noOPgbu3id3FaOPxJvY9mhLtl/wJjvfWW8oAtUa
	AUtUvBoKhLjUPd+128ZLYKnzEXeSG40adnqoCKo=
X-Received: by 2002:a05:600c:1d86:b0:4bb:6a5a:7824 with SMTP id 5b1f17b1804b1-4bb8892099amr871415905e9.30.1796246916603;
        Wed, 02 Dec 2026 13:28:36 -0800 (PST)
Received: from localhost (109-81-21-11.rct.o2.cz. [109.81.21.11])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00a2f98sm17598715e9.9.2026.12.02.13.28.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 13:28:36 -0800 (PST)
Date: Wed, 2 Dec 2026 22:28:34 +0100
From: Michal Hocko <mhocko@suse.com>
To: Joshua Hahn <joshua.hahnjy@gmail.com>
Cc: David Hildenbrand <david@kernel.org>,
	David Rientjes <rientjes@google.com>,
	Ben Gardon <bgardon@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org,
	LKML <linux-kernel@vger.kernel.org>, Chris Mason <mason@kernel.org>
Subject: Re: [PATCH 01/10] memcg-v1, oom: do not sleep in worker contexts
Message-ID: <axCNgqe_sdvlbQFk@tiehlicka>
References: <20261202095450.296675-1-mhocko@kernel.org>
 <20261202095450.296675-2-mhocko@kernel.org>
 <20261202191536.565275-1-joshua.hahnjy@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202191536.565275-1-joshua.hahnjy@gmail.com>
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: 276C41C000A
X-Rspam-User:
X-Stat-Signature: 3tepxj4mm9xtoi4jxnybznkixbzdb8tk
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796246917-817029
X-HE-Meta: U2FsdGVkX19r+qf6wCN1C073RNV5DKyeh2mpq9gmcy030l2Z6E/LCdkAgsFCIFa8312gO1QEWPP4jqV1k/JQAcOyyeSLeOuSuixrirUaTZiqnao3gl0fxk3zgT7ZpAZZhdhC5GkEwAtrjDM+4CDJhu0loERufeFipaN6hFyNPJzlehtejPLL6lY5aAO8SzLej9aFfg6KnHBiJhxA8KsaRIVDMJepUyAndMA62MzeJeniesN1v9Fu0X0LqXW5fLYa1ZamqrlIwNyZkPYXtQ1xJNG/m2uAfbemj+po1818NuVJwU2pX4Ru9klqw2CPQWtkrEm/ugBxG5riRpaDZHkskyM4e1nem+rzIbrAMRzXSFa+jw8jXMTONQS00vu7ZsVLjqgur+pSZqLdotEVkGJYcGyddJBmBQPAOT+xPvW9HKtbmIFQcmiZa8r/EYGDzhf+hEizlm/OSrvn5Pq2kVwSLxqTpLBpZE8NUz8IhPTaMXoArIB/w3fJkWV6kr718EPKy9qQ6WiEI7Aom8SfgMYaz6AhEu2CYajRa4Ij4cf/waCjJf8tDpLUy+9fNiDy6LkH3VATuZ4ZwZmvGV+8ShbWBjYorPxQzvIDU4tjSaDe8IjKTE3SyhHDCrGHMT1DCLmnjC5EDi1yQYaHVBy4Y3NDyreSYRY+Qrj5Ajc57wZR5YJiuu+j/eYsS+uONZ0Zun1Anez1HdalHu/+w+QcrCHGvy2doy9nAiiUfVSiT3HQ9H1kePXck6JpHups/ERI5s/CeTb2eg2P5dFNL9eeCcIcm8X4du4aL9L6y5vkxIeabh1mZjhGsk0VHU4PLuvRfG9KGLgbwt0RkvjYZmsFmC+t6hHK5XhSDkx3bQUkwg7MASkeyZiSQOto0U7siKIAk6urmc+w2coTfFAx+hvsZncDhkqhRTHOQsNyzm5pzR6wYORYRtDlGAwjVivrrfMlf7y86azhBVW05wlKAqHlJEv
 1tR03amp
 wDkRmhc8vfaIblalm84kZ8zr3wK1/5W5SowHsUWTdDx/MH0NZLmpMarTt8FacgTMY7P7jL3PFFGJLjET3QrWG6fu9nQCiIhY1i4r68mZlqfJXuo+th5BnhPmP/knfvWMVwUM2UXky7HYCIFSt2H6BcNWNtUSQx25Sbdew4dC2gUoFX+dNlCnjVLK6RakF9cENBbymggMe9wUCrwL98PCD1h5ZYEPjwMQ7bkJr5Se5MyY9mciU53l9AcLD6/PKS5GYeVWHBJ8OHyHe8KDXFgb+SZ6E9Wnr11643U0EsgtpL88GijazIDlXumYAwy15sRToOrwINrxd3vJXNq6d2j8LiXfw4cGxhI3CvKc5rqLO6ZWATzPoj/AzIKQ9PGX0N4mp1uroIkkiOQ/xEr5GGmMRonjJItPO1pzED8rJcVTDFsg4JuK628Q1DM9q4bnyMhPoo9HpxreKnwgVGmJ2Ns/P7dHUo98MSCvubUpLyyT9M5VTtMEkTgU992ZNwDgruSK9fckMGuZXhfraxPymngo/z/lEY6h5QuDkj9MlHeXJn5gyNYVKUeEqChJCfzMZ6t4u0hiIC3myte1FuxJr3ORNcFqf9L11hyClxlHEk/nd2rYxvENO+QVTyHd8ax4O67XBseEH2bdYyhjLbaEMP+UWREc0dLMiDz8ZVYVAjTeb54KYKetvORxDXFfecI6VpgdqrsCg7pEqTH5G10T38NJGw3sOuPyVdrjdOJmSTdt2wwrF11rcRXQk0rjU7n393Cq7zc1v
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed 02-12-26 12:21:55, Joshua Hahn wrote:
> On Wed, Dec 02, 2026 at 10:53:54AM +0100, Michal Hocko wrote:
> > From: Michal Hocko <mhocko@suse.com>
> > 
> > SVA device faults at the limit of a v1 memcg with the OOM killer
> > disabled can leak a css reference, or cause a use-after-free of the
> > memcg.
> > 
> > handle_mm_fault() enables the memcg OOM handling for FAULT_FLAG_USER, so
> > a failed charge can leave a css reference in current->memcg_in_oom. On
> > VM_FAULT_OOM the caller has to drop it in pagefault_out_of_memory(). But
> > iommu_sva_handle_mm() sets the flag for faults that it handles in a
> > kworker, and never makes that call. The pointer stays on the kworker,
> > and fork copies it to usermode helpers without a reference:
> > 
> >     kworker                            usermode helper
> >     =======                            ===============
> >     iommu_sva_handle_mm()
> >       memcg1_oom_prepare()
> >         css_get()
> >         current->memcg_in_oom = memcg
> >     call_usermodehelper_exec_work()
> >       dup_task_struct()
> >                                        handle_mm_fault()
> >                                          css_put()
> >     iommu_sva_handle_mm()
> >       handle_mm_fault()
> >         css_put()
> > 
> > Fix this by explicitly avoid oom_disabled path for workers. This would
> > simply fail the charge and bail out without triggering the oom killer
> > same as if this happened outside of #PF handler.
> 
> Hi Michal, I hope you are doing well. Thank you for the fix!
> 
> This was a fun fix to review because I wasn't entirely familiar with how
> v1 handles OOMs when the killer is disabled, so I got to learn about
> this mechanism.

Thanks for the review. Yes, this feature is quite tricky because it has
loose ends quite far away and a unusual worker context change while
sleeping inside a worker makes this hard to spot.

> The fix looks good to me, thanks!
> Reviewed-by: Joshua Hahn <joshua.hahnjy@gmail.com>
> 
> And I also reproduced the issue and saw that I would get a KASAN
> slab-use-after-free before, but no such error with this patch applied.
> I don't have easy access to real IOMMU or SVA devices, so I wrote a
> module to exercise the path that you note in the commit. It just
> mimics iommu_sva_handle_mm().
> Tested-by: Joshua Hahn <joshua.hahnjy@gmail.com>

Yes, this is the most trivial way to trigger that. Thanks for trying.

> > Fixes: fc36479db74e ("iommu: Add a page fault handler")
> > Cc: stable
> > Reported-by: Chris Mason <mason@kernel.org>
> > Signed-off-by: Michal Hocko <mhocko@suse.com>
> > ---
> >  mm/memcontrol-v1.c | 3 ++-
> >  1 file changed, 2 insertions(+), 1 deletion(-)
> > 
> > diff --git a/mm/memcontrol-v1.c b/mm/memcontrol-v1.c
> > index b7f286888507..f2391eea4e0d 100644
> > --- a/mm/memcontrol-v1.c
> > +++ b/mm/memcontrol-v1.c
> > @@ -1100,7 +1100,8 @@ bool memcg1_oom_prepare(struct mem_cgroup *memcg, bool *locked)
> >  	 * victim and then we have to bail out from the charge path.
> >  	 */
> >  	if (READ_ONCE(memcg->oom_kill_disable)) {
> > -		if (current->in_user_fault) {
> > +		if (current->in_user_fault &&
> > +				!(current->flags & (PF_WQ_WORKER|PF_IO_WORKER))) {
> >  			css_get(&memcg->css);
> >  			current->memcg_in_oom = memcg;
> >  		}
> > -- 
> > 2.56.1
> > 
> > 

-- 
Michal Hocko
SUSE Labs

