Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A8719606A335
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 08:20:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=N1P05pA6
Received: by kanga.kvack.org (Postfix)
	id A45D46B05B4; Fri,  4 Dec 2026 03:20:07 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9F64C6B05B5; Fri,  4 Dec 2026 03:20:07 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8BE996B05B6; Fri,  4 Dec 2026 03:20:07 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 501136B05B4
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 03:20:07 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id C6A8F14028A
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 08:20:06 +0000 (UTC)
X-FDA: 85505602812.29.5503E2A
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	by imf18.hostedemail.com (Postfix) with ESMTP id 9997F1C0004
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 08:20:04 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=suse.com header.s=google header.b=N1P05pA6;
	dmarc=pass (policy=quarantine) header.from=suse.com;
	spf=pass (imf18.hostedemail.com: domain of mhocko@suse.com designates 209.85.128.51 as permitted sender) smtp.mailfrom=mhocko@suse.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796372405;
	b=oP/tLOEBynGHmzwhPvDDMPvJ0ilIhdR+nfCiT24gpiKgDSH85JmjKpDhAx4JExYfkTd6sg
	qlexC8UcZCeVfPqacqUo24C7qWaH2QBAjoglmG+n+id0IItMORXjSey8uiiFjso6k+pEH+
	MqEAYZqyyrIf62tCh0l4J/tpixBb9k8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796372405;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=NziZmdpOMD8l0d2yGCnII08SrWmuy7lrep13r52Ww9A=;
	b=aeHdMmC6j8nUPLQOe3uS5acBWXhWxU7rOU4QImpuR8Ryo1MHcuI6Jqh/yAQa2bndAj2COk
	gSaHZrQOu3Mr2B8qhYt9KrIh6jWUEELqZj3CYF/cnuFeXLkpWj6ZiV28vGdLF3CjOfQN1I
	z+Ou0/dpVYKqijGXnb0WyFu3SBRBFDM=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=suse.com header.s=google header.b=N1P05pA6;
	dmarc=pass (policy=quarantine) header.from=suse.com;
	spf=pass (imf18.hostedemail.com: domain of mhocko@suse.com designates 209.85.128.51 as permitted sender) smtp.mailfrom=mhocko@suse.com
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bb606491faso1806335e9.3
        for <linux-mm@kvack.org>; Fri, 04 Dec 2026 00:20:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796372403; x=1796977203; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NziZmdpOMD8l0d2yGCnII08SrWmuy7lrep13r52Ww9A=;
        b=N1P05pA6zK1gv/gROWJERdcK2Q2cz2PNlU35MUFbjDLgpIjvtbAVLufQIDmxdqqlFx
         MKMkEt9tQbyvYStBRDhLkUlBYX2p+SY3JvJSON3uUAZpsRU9ig75VWotfdX9qX7E8ilO
         mCopqbY7ZPsGaxG/S68jqaERedr3xJHke4HC+36SsYm8R+xdwJS+yuMq95oJXUqZVNfk
         S1jUmo7ly9PvlkbWEKxSZAV6eLwp+ZjGTaW9Zw4UHuT9CZLL0dOhQrCiEf8zFGnoYUy9
         PojoPwBHd8IN94qCGRqOvMbMCJxnhrU2TIuBd9zi7jLOElRVPF31z7f0EbqfRTzmLTcl
         9Eew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796372403; x=1796977203;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NziZmdpOMD8l0d2yGCnII08SrWmuy7lrep13r52Ww9A=;
        b=VYJqe+a4/a3l/DImTLdg8QmPg/uLg/t65KzNgnJtCMr2ZwXOLaB8ar1JaU84TvqTm/
         uJjq+2cB4zXFiQfQZVLUE/a8Lc9id52YRbFR5DpZ/CNNjM2AHp0Nhiy7wnrea/iYLHdi
         r5f5033Jb2rIynh8qm+FUl8AmWnUU571bgVO+7iEmUDRUiHh7+1738rLQSe+eqCj2t0n
         USe1LhQPEo3eP9nndthMujdG8M85cdblM+BX/mAUwmmVHmeOQjzX2bXslvNHw8zLdTtk
         cdfh0Z4F41PDaWtGiQ6P0j4joeyV5NvKhzc7W6jtknc0O5i0MIk4BoSF8M36etp92f5w
         WgoQ==
X-Forwarded-Encrypted: i=1; AL+hErHqvN6l/1cMKIiLRJZADhn6V5nUjofSt0M8lEXE+U1sES+DXHVuAe095WP/dXnAErzszFIOvy1hFA==@kvack.org
X-Gm-Message-State: APuU4Z8w89ZytE6uF+0zFoQBw7EkxGWz1U9zisvdcC9ZY61bWwmCQmKy
	E5DxIN6gJJj/KHPZW7/GcAg9Rq+N9WUmyOu8eecps9+ggQK865O4x5pO3XrFntABx0g=
X-Gm-Gg: AZFdTZcTc9hogUNJu9zQpKM9G1dTequ0q6NmPBWRsDnTa8BBXwMW+b1Yk87qCl2+bCI
	8KFp8XDnq+PaYlql0ECltkWmCHtneVPuGaOXtKT4I3S/LnLwMJWdb9IgNuoyBcgtaJx5zzbz+n0
	GsHd/8wpjTTsb8K9vjVG2HkpX74XNgi+mtHETUu3uc8Etbixw7sK9vLXZktzlCl72jBh2lDAo2c
	pk4sXRv4p8DUglRu6sEa4Q4ECoKL0I/ri0IbkoWACbOH4L3WE5BKXdIYm1gij8owxRTLtmlsAO5
	wpeJbd840kVMxvnQTlpL/lGA6InTtLvAQwc/Brf40PItJs0oZMo9D6Xe9sb0BI3P5GjJkbWRUVo
	0CsTc/MHkaLwGFmDKV+e5lFohQxD12yWzpxmW0rSP6H07c/tC5sTTUloDQng4HR1V7AHnpX1Jq6
	hYNcMvxmhoP2VFHmZ3xLMUacs12dH8tbB4Mj5ZxJbIBdxaxSrgLHA8nhc8UpvfCuMe3LXMPG9/X
	gnWlhomkAm4O6MKtM4ls/CZyvR4mGTvZLVqFyLwViRIM6+ftiEPEFOo7c9s05MvFY9SOgZ7vDeI
	904NytGNpQ1w3bIzC3R56N6bJRINXzhjGsl2T5ODLg==
X-Received: by 2002:a05:600c:4746:b0:4bb:d24b:91da with SMTP id 5b1f17b1804b1-4bbeb8f8a2emr21664525e9.33.1796372403051;
        Fri, 04 Dec 2026 00:20:03 -0800 (PST)
Received: from localhost (109-81-27-207.rct.o2.cz. [109.81.27.207])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00792dasm137170125e9.5.2026.12.04.00.20.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:20:02 -0800 (PST)
Date: Fri, 4 Dec 2026 09:20:01 +0100
From: Michal Hocko <mhocko@suse.com>
To: "Liam R. Howlett" <liam@infradead.org>
Cc: sashiko-reviews@lists.linux.dev, David Hildenbrand <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
	David Rientjes <rientjes@google.com>,
	Ben Gardon <bgardon@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>, linux-mm@kvack.org,
	Chris Mason <mason@kernel.org>
Subject: Re: [PATCH v2] mm, oom: add rcu_barrier before hiding victim from
 the oom killer
Message-ID: <axJ3sdMKV0mzF5Fb@tiehlicka>
References: <20261202095450.296675-10-mhocko@kernel.org>
 <20261202212147.379270-1-mhocko@kernel.org>
 <sashiko-outbox-246678@kernel.org>
 <axEsTXWnUA9cwArC@tiehlicka>
 <2opad4tkrq4pwriih5gld6elvqmi3o26zdptgxhj24gvhd7lrl@3k2lrcnjhrgj>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <2opad4tkrq4pwriih5gld6elvqmi3o26zdptgxhj24gvhd7lrl@3k2lrcnjhrgj>
X-Stat-Signature: sw3zbuu5qjdeeyzc4zk17ydjpnmjd6cs
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 9997F1C0004
X-HE-Tag: 1796372404-520105
X-HE-Meta: U2FsdGVkX19Yq6kqfZ+U2IW5t7D95c5HkYjttHuYw0hImqcqlbKuDSzf9iuXPb74/K/4BHSwsejV0PeO+k9JIKzQjZdnVBR+Es4qYVvno/TRf69fD9u7vyR5L+MEtIydrQvJwbbRGfqzxjwVeZs/byorrQQZi5sjZxzrIc0lPslljdm5k3CAMXMB/SYgaOHkAW75iNNieMyCIkbsuSf/2d7k+LUMkEaERS/JPH9QSE21+xinmtBxfzlrSR0r1JAxbzPRc60hLsL5WPozKdYQr7hjwbN+hMhuopLXkbgH74psmPxFAXSSDA/Wp3xhBE60Dz+hpOhmqRj5uVmAUZckcfEWknQpFdXQJWsamSVIDgw91szw+jklyP203zbAMfEnfLEVpg6O0MSUvSGCwGHQEl/wQopybPPIeVyW3XIihlWSq2M112QHPm4FwvoFKWJqtXkxFKLI0OlOb4I6iAcDFyVcUb9cxp6Al/6wrxK/Yqt7tbAabdrnzNPVFBYggZqti1kBBpQX7e4L/3YZqwyyp62a2QyrVyO9JpkclynnQVuyTpGCXmbmxxX7J1opTACOAnUSJA5YAspvL1N+7xfJXwkQIbB80k68+PR3Xje4dfVu5BGBpk5OKYfVhLpRoUvgiwR3TUbFXo9dInfUKq83Yye3Wawz3aDNOIopDl6wuBLxiga2krGmFw+8Yc354leCytroMq5HLOC6pXcomR+eksaSYpFKAV9RfXde3eb3j944504K59ykonFf/BL4JJGK2sc5R3gJ+lhWMbxKXq6YcJgBUQREGEx4vqGET606HMVKbKl3pqLdRp2JT0udq7pQGvRnO4SmjZfqnWlp3Fla3sGKurWHG2Rt6XcoZKDEBUww5AMLtrEKrhZwePWjL8qK9Sd2aV95cpN4fJyIix4Cp2n1PATC45RXefyBjgmrtcA4Y+5Jk0S1al/BZoyfu78PWoEEtGy9FARHAV94NUT
 tVaUYPNd
 KApzZWB6H99t7DQ8wh6EGURO2YPPrYXF7yEUJwC5EQeYwMTUW02nP3Kyi6hssUoLa3nVcR6O2OjS8/qBYHlvab/PgkCWIoeyiSw7lkGG6gZNKqGPYtY+PULjlhMydrBfTugV4GENk2aHM3SlI3dInjXZIs9G7bofv3tseRjfqSlzTrjdIUXWeuyRb0xyB7BgfaA7/IRfYhmO9ObSpOYtXM06JyJfwKZQYttQicNBozPz3SxQfsmd6VU6KcWPDYpdmO5vHtUXV7oz4iSyCwIqoSBRndZGr2nThab4r3j2T5cQr8zlac+mnRTECM15mDwHXAu0bTT8KyIUiybWp/nJG721cRNVjZmDY2s1oj8k+ALne0DxUsKiAHLqk/k4LfC/lmN/fD5/aVVd8PMyWP8YaG+CyQ3uT88Fd7rVOQUtB/uzYV76vueP25/DIJzsWKn01PAmftCe2yKVh6Ws0522YYEKrV1ejPOp+RUZU54nnYWeC/CKEkRSUC1LmHo889Ox6XNyjdqGcAHEAq9u0CEi9polWAE3GCe6JnNWIN3Im7fvYAt+Q7Y3sBY9E9Ia8+umrtwZ9oKRlnXT/YYlwjYE5hQHj2w/6RiV/uVdIlAhOnAblVmdbxUiKeYQNkA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu 03-12-26 23:06:05, Liam R. Howlett wrote:
[...]
> > diff --git a/mm/mmap.c b/mm/mmap.c
> > index 0b19c720473a..eeb39eaeb23a 100644
> > --- a/mm/mmap.c
> > +++ b/mm/mmap.c
> > @@ -1330,10 +1330,9 @@ void exit_mmap(struct mm_struct *mm)
> >  	 * Free the memory before marking MMF_OOM_SKIP so a re-triggered OOM
> >  	 * killer will only skip this mm if it's already freed all it can.
> >  	 */
> > -	if (mm_is_oom_victim(mm)) {
> > +	if (mm_is_oom_victim(mm))
> >  		rcu_barrier();
> > -		mm_flags_set(MMF_OOM_SKIP, mm);
> > -	}
> > +	mm_flags_set(MMF_OOM_SKIP, mm);
> 
> Since we don't set the MMF_OOM_SKIP first, doesn't that mean the reaper
> may continuously find this mm to try-lock, then fail while the
> rcu_barrier() is running with the mmap_write_lock() and rcu's
> barrier_mutex?

Yes it can but keep in mind that the main point of moving MMF_OOM_SKIP
is to delay the next oom victim selection. So this is a desirable
behavior. Even if the reaper wins the race manages to set MMF_OOM_SKIP
on its own then we are not worse than before.
-- 
Michal Hocko
SUSE Labs

